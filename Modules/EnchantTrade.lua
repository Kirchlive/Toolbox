-- Partner slots are evidence for suggestions, never a source of craftable reagents.
local TB, L = Toolbox, Toolbox.L
local E, key, target = {}, "ENCHANTING", TRADE_ENCHANT_SLOT or 7
TB.EnchantTrade = E
local trade, current, accepted
local handoff = {}

local function ReadSlots()
    local slots = {}
    for i = 1, target do
        local name, _, n, _, _, pending, id = GetTradeTargetItemInfo(i)
        local link = GetTradeTargetItemLink(i)
        if name or link or (id and id > 0) then
            id = (id and id > 0 and id) or (link and tonumber(link:match("item:(%d+)")))
            slots[i] = { id = id, count = n, link = link, pending = pending }
            if i == target and link then slots[i].loc = select(4, C_Item.GetItemInfoInstant(link)) end
        end
    end
    return slots
end

local function Materials(slots)
    local offered, loading = {}, false
    for i = 1, target - 1 do
        local slot = slots[i]
        if slot then
            if slot.id and slot.id > 0 and slot.count and slot.count > 0 then
                offered[slot.id] = (offered[slot.id] or 0) + slot.count
            else
                loading = true
            end
        end
    end
    return offered, loading
end

-- Identity is scoped to the current session. Never infer a partner from the player's target.
local function Partner()
    local guid = UnitGUID("NPC")
    if not (issecretvalue and issecretvalue(guid)) and guid then return guid end
    local name = GetUnitName("NPC", true)
    if not (issecretvalue and issecretvalue(name)) then return name end
end

local function Receipt(state, partner, slots)
    if not partner then return end
    local offered, loading = Materials(slots)
    if loading then return end
    return { state = state, partner = partner, offered = offered, gear = slots[target] ~= nil, time = GetTime() }
end

local function Complete(snapshot)
    if not snapshot or GetTime() - snapshot.time > 30 then return end
    local state = snapshot.state
    if not snapshot.gear and next(snapshot.offered) then
        state.receipt = { partner = snapshot.partner, offered = snapshot.offered, untilTime = GetTime() + 300 }
    elseif state.receipt and state.receipt.partner == snapshot.partner then
        state.receipt = nil
    end
end

local function Snapshot()
    local mock = trade.mock
    local slots = mock and (mock.slots or {}) or ReadSlots()
    local item = slots[target] or {}
    local offered, loading = Materials(slots)
    local view = { link = item.link, loc = item.loc, pending = item.pending, offered = offered,
        simulated = mock ~= nil, live = false, rows = {} }
    local receipt = trade.state.receipt
    if not loading and not next(offered) and receipt and receipt.partner == trade.partner and GetTime() < receipt.untilTime then
        view.offered, view.previous = receipt.offered, true
    end
    view.own = item.link ~= nil and not loading and not next(view.offered)
    local recipes, count
    if mock then
        recipes, view.live = mock.recipes, mock.live
        count = function(id) return mock.bags[id] or 0 end
    else
        recipes, count = TB.Recipes.Get(key), TB.BagCount
        view.live = TB.Session.IsLive(key)
    end
    if loading or (slots[target] and (not item.link or not item.loc)) then
        view.blocked, view.status = true, L["Loading trade items..."]
    elseif not mock and (InCombatLockdown() or TB.Queue.IsRunning()) then
        view.blocked, view.status = true, L["Unavailable during combat or crafting"]
    end
    view.rows = TB.EnchantMatch(recipes, item.loc, view.offered, count)
    if not view.status and not item.link and next(view.offered) and not view.previous then
        view.status = L["Receive the materials first. Then trade again with the item in the non-traded slot."]
    elseif view.rows[2] and view.rows[2].match == "exact" and not view.status then
        view.status = L["Multiple exact matches. Confirm the desired enchant."]
    end
    if not view.status then
        if view.own then view.status = L["No materials received. Enchanting will use your own stock."]
        elseif view.previous then view.status = L["Materials received from this player. Check the item before enchanting."] end
    end
    if not mock then
        for _, row in ipairs(view.rows) do
            if row.ready then
                local missing = TB.Recipes.MissingTools(row.recipe)[1]
                if missing then row.ready, row.missingTool = false, missing.name end
            end
        end
    end
    return view
end

function E.Close()
    trade, current = nil, nil
    TB.EnchantPanel.Hide()
end

local function Refresh(status)
    if not trade then return end
    if not trade.anchor:IsShown() then return E.Close() end
    current = Snapshot()
    current.status = status or current.status
    TB.EnchantPanel.Show(current, trade.anchor)
    return current
end

local function Schedule()
    if trade and not trade.mock then TB.Defer("enchant:refresh", Refresh) end
end

function E.Open()
    if not trade or trade.mock or not trade.anchor:IsShown() or InCombatLockdown() or TB.Queue.IsRunning() then return end
    local ok = TB.Session.Open(key)
    if not ok then Refresh(L["Could not open Enchanting"]) end
end

local function SameOffer(a, b)
    for id, n in pairs(a) do if b[id] ~= n then return false end end
    for id in pairs(b) do if not a[id] then return false end end
    return true
end

-- Called only by the chosen row. Revalidate the trade even before deferred updates are painted.
function E.Act(id, view)
    if not trade or not view or current ~= view or not trade.anchor:IsShown() then return end
    local fresh = Snapshot()
    if fresh.blocked or fresh.pending or not fresh.link or not fresh.loc or fresh.link ~= view.link
        or view.previous ~= fresh.previous or not SameOffer(view.offered, fresh.offered) then return Refresh() end
    local chosen, match
    for _, row in ipairs(fresh.rows) do
        if row.recipe.id == id and row.ready then chosen, match = row.recipe, row.match break end
    end
    if not chosen then return Refresh() end
    if not fresh.live then return E.Open() end
    if trade.lastCast and GetTime() - trade.lastCast < 1 then return end
    if not fresh.own and (match == "none" or match == "partial") then
        local confirm = trade.confirm
        if not confirm or confirm.id ~= id or confirm.view ~= view or GetTime() > confirm.expires then
            local prompt = Refresh(L["Offer incomplete. Click %s again to use your own materials."]:format(chosen.name))
            trade.confirm = { id = id, expires = GetTime() + 8, view = prompt }
            return
        end
    end
    trade.confirm = nil
    if trade.mock then
        trade.mock.slots[target].pending = chosen.name
        return Refresh()
    end
    local api = C_TradeSkillUI
    local info = api.GetRecipeInfo(id)
    if not info or not info.learned or info.disabled or api.IsDataSourceChanging() or TB.Session.IsCasting()
        or SpellIsTargeting() or (api.GetCraftableCount and (api.GetCraftableCount(id) or 0) < 1) then
        return Refresh(L["Enchant unavailable"])
    end
    for _, req in ipairs(api.GetRecipeRequirements(id) or {}) do
        if req.met == false then return Refresh(req.name or L["Enchant unavailable"]) end
    end
    trade.lastCast = GetTime()
    if not TB.Session.Craft(id, 1) then return Refresh(L["Enchant unavailable"]) end
    -- Never accept a trade or confirm a replacement. Leave the cursor to the player if needed.
    if trade and current == view and trade.anchor:IsShown() and GetTradeTargetItemLink(target) == fresh.link
        and SpellIsTargeting() and ClickTargetTradeButton then
        pcall(ClickTargetTradeButton, target)
    end
    if trade then Refresh(L["Check the non-traded slot"]) end
end

TB.On("TRADE_SHOW", function()
    if trade then E.Close() end
    accepted = nil
    if TB.passive or (TB.Recipes.Skill(key) or 0) <= 0 then return end
    trade = { anchor = TradeFrame, state = handoff, partner = Partner() }
    Schedule()
end)
TB.On("TRADE_CLOSED", function()
    if trade and not trade.mock then E.Close() end
end)
for _, event in ipairs({ "TRADE_TARGET_ITEM_CHANGED", "TRADE_UPDATE", "BAG_UPDATE_DELAYED",
    "PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED" }) do TB.On(event, Schedule) end
for _, message in ipairs({ "RECIPES_CHANGED", "SESSION_CHANGED", "ITEMS_LOADED", "QUEUE_CHANGED" }) do
    TB.Listen(message, Schedule)
end

-- Snapshot before the trade frame disappears. Closing or accepting alone never credits materials.
TB.On("TRADE_ACCEPT_UPDATE", function(_, player, partner)
    accepted = nil
    if not trade or trade.mock then return end
    if player == 1 or partner == 1 or player == true or partner == true then
        accepted = Receipt(handoff, trade.partner or Partner(), ReadSlots())
    end
end)
TB.On("UI_INFO_MESSAGE", function(_, kind, message)
    if not accepted or (issecretvalue and (issecretvalue(kind) or issecretvalue(message))) then return end
    if (ERR_TRADE_COMPLETE and (message == ERR_TRADE_COMPLETE or kind == ERR_TRADE_COMPLETE))
        or (LE_GAME_ERR_TRADE_COMPLETE and kind == LE_GAME_ERR_TRADE_COMPLETE) then
        Complete(accepted)
        accepted = nil
    end
end)

-- Test fixtures have a separate anchor, inventory, profession and action sink.
function E.Simulate(anchor, mock)
    if (trade and not trade.mock) or (TradeFrame and TradeFrame:IsShown()) then return end
    trade = { anchor = anchor, mock = mock, state = mock.state or {}, partner = mock.partner }
    return Refresh()
end
function E.EndSimulation(completed)
    if not trade or not trade.mock then return end
    if completed then Complete(Receipt(trade.state, trade.partner, trade.mock.slots)) end
    E.Close()
end
