----------------------------------------------------------------------
-- Toolbox - Auction
-- The Auction House part of the shopping list: one exact-id search per material, a purchase plan per item id with
-- one-level craft variants, and a purchase state machine in which every spend is the player's click (player rule;
-- StartCommoditiesPurchase/PlaceBid are restricted anyway). AH events are registered only while the AH is open.
----------------------------------------------------------------------
local TB = Toolbox
local L = TB.L

TB.Auction = {}
local A = TB.Auction

local PRICE_TOLERANCE = 1.05 -- Blizzard's MAXIMUM_PREVIEW_PRICE_DIFFERENTIAL: a larger rise is "price unavailable"
local SEARCH_DEADLINE, QUOTE_DEADLINE, BUY_DEADLINE = 15, 10, 15
local SENDS_PER_MINUTE = 95 -- the AH allows 100 throttled messages per minute
local MAX_PAGES = 5         -- RequestMore pages per item
local MAX_RESENDS = 3       -- resends after AUCTION_HOUSE_THROTTLED_MESSAGE_DROPPED
local SORTS = { { sortOrder = Enum and Enum.AuctionHouseSortOrder and Enum.AuctionHouseSortOrder.Price or 0, reverseSort = false } }

local open, attached = false, false
local plan, scan   -- the last scan's purchase plan; the search in flight
local prices = {}  -- [itemID] = lowest unit price seen this session in copper (Shopping's AH column)
local MAIL_DAYS = 30 -- the mailbox returns unlooted Auction House purchases after 30 days
local sends = {}   -- GetTime() of every throttled message in the last 60 s
local generation = 0
local version = 0  -- bumped on every change; A.Plan() recomputes at most once per frame and version

local function Changed()
    version = version + 1
    TB.Send("AUCTION_CHANGED") -- synchronous: purchase states repaint at once; a replicate read sends only at start and end
end

-- Display status -> label and TB.COLORS key (the logic never compares labels).
A.STATUS = {
    WAITING = { L["WAITING"], "muted" }, NO_ANSWER = { L["NO ANSWER"], "danger" },
    IN_BAGS = { L["IN BAGS"], "muted" }, IN_MAIL = { L["IN MAIL"], "accent" },
    PRICED = { L["PRICED"], "good" }, PARTIAL = { L["PARTIAL"], "warning" }, NOT_FOUND = { L["NOT FOUND"], "danger" },
    QUOTING = { L["CHECKING PRICE"], "muted" }, QUOTED = { L["PRICE OK"], "good" }, QUOTED_UP = { L["PRICE ROSE"], "warning" },
    BUYING = { L["BUYING"], "muted" }, DONE = { L["BOUGHT"], "accent" }, FAILED = { L["FAILED"], "danger" },
    UNCONFIRMED = { L["NO ANSWER - CHECK MAIL"], "danger" }, CRAFT = { L["CRAFT"], "muted" }, SKIPPED = { "-", "muted" },
}

local function Num(v) return math.max(0, tonumber(v) or 0) end
local function Secret(v) return issecretvalue ~= nil and issecretvalue(v) end

local REPLICATE_COOLDOWN, REPLICATE_WAIT, REPLICATE_CHUNK = 900, 60, 1000 -- the server's shared 15-min full-scan limit

local storeKey -- realm-faction, computed once per world entry (price lookups run in sort comparators and the guide DP)
TB.On("PLAYER_ENTERING_WORLD", function() storeKey = nil end)
local function Store()
    if type(TB.db.prices) ~= "table" then TB.db.prices = {} end
    storeKey = storeKey or tostring(GetRealmName and GetRealmName() or "?") .. "-" .. tostring(UnitFactionGroup and UnitFactionGroup("player") or "?")
    local store = TB.db.prices[storeKey]
    if type(store) ~= "table" then store = {} TB.db.prices[storeKey] = store end
    if type(store.items) ~= "table" then store.items = {} end
    return store
end

-- a search keeps the last full scan's book (b, bt) of the item
local function Remember(itemID, unit, store)
    local items = (store or Store()).items
    local old = items[itemID]
    items[itemID] = { p = math.floor(unit + 0.5), t = time(), b = old and old.b, bt = old and old.bt }
end

-- Items a full scan keeps: reagents and products of the cached recipes, wanted teaching items, the manual list.
local function Wanted()
    local want = {}
    for _, cache in pairs(TB.char.recipes or {}) do
        for _, recipe in ipairs(type(cache) == "table" and type(cache.list) == "table" and cache.list or {}) do
            if recipe.out then want[recipe.out] = true end
            for _, reagent in ipairs(recipe.reagents or {}) do want[reagent.id] = true end
        end
    end
    for _, item in pairs(TB.char.wanted or {}) do want[tonumber(item) or 0] = true end
    for id in pairs(TB.char.shopping or {}) do want[tonumber(id) or 0] = true end
    return want
end

----------------------------------------------------------------------
-- Bought, not yet in the bags: a rescan must not buy it again, also after a /reload or relog. Saved per character in
-- TB.char.mail[itemID] = { qty, bags, time }. The bag count rising above the lowest count seen since the purchase uses
-- it up (bags do not change offline); an entry older than the mailbox's 30 days is dropped.
----------------------------------------------------------------------
local function Mail()
    if type(TB.char.mail) ~= "table" then TB.char.mail = {} end
    return TB.char.mail
end

-- units of m still in the mailbox; reagents used before the mail was looted must not hide the arrival (lowest count)
local function MailLeft(m, bags)
    if time() - (m.time or 0) > MAIL_DAYS * 86400 then return 0 end
    return m.qty - (bags - math.min(bags, m.bags))
end

-- read only: the saved entry is settled on BAG_UPDATE_DELAYED, never while a list or plan reads it
function A.InMail(itemID)
    local m = Mail()[itemID]
    if not m then return 0 end
    return math.max(0, MailLeft(m, TB.BagCount(itemID)))
end

local function AddMail(itemID, qty)
    local mail = Mail()
    local m = mail[itemID]
    if m then m.qty, m.time = m.qty + qty, time()
    else mail[itemID] = { qty = qty, bags = TB.BagCount(itemID), time = time() } end
end

-- keeps the lowest bag count of every entry current and drops arrived or expired ones
TB.On("BAG_UPDATE_DELAYED", function()
    if not TB.loaded then return end
    local mail = Mail()
    for itemID, m in pairs(mail) do
        local bags = TB.BagCount(itemID)
        if MailLeft(m, bags) <= 0 then mail[itemID] = nil
        elseif bags < m.bags then m.bags = bags end
    end
end)

local favorItems
local function IsFavorItem(itemID)
    if not favorItems then
        favorItems = {}
        for recipeID in pairs(TB.FAVOR_RECIPES or {}) do
            local entry = TB.RECIPE_ITEMS and TB.RECIPE_ITEMS[recipeID]
            if entry and entry[1] then favorItems[entry[1]] = true end
        end
    end
    return favorItems[itemID] == true
end

local function VendorUnit(itemID)
    -- patterns sold for currency (marks, reputation tokens; every seller price 0) have no gold vendor price
    if IsFavorItem(itemID) or (TB.CURRENCY_ITEMS and TB.CURRENCY_ITEMS[itemID]) then return nil end
    -- vendor tools (Blacksmith Hammer, Mining Pick, ...) are missing from BUY_PRICES (W2, Data/Tools.lua)
    local tool = TB.TOOL_VENDOR and tonumber(TB.TOOL_VENDOR[itemID])
    if tool then return tool end
    local entry = TB.BUY_PRICES and TB.BUY_PRICES[itemID]
    if entry and ((TB.ITEM_SOURCES and TB.ITEM_SOURCES[itemID]) or 0) % 2 == 1 then
        local sold = TB.REAGENT_SOURCES and TB.REAGENT_SOURCES[itemID]
        local limited = (type(sold) == "table" and type(sold.v) == "table" and #sold.v < 2)
            or (TB.VENDOR_LIMITED and TB.VENDOR_LIMITED[itemID] == true) or false
        return entry[1] / math.max(1, entry[2] or 1), limited
    end
end
A.VendorUnit = VendorUnit -- the guide prices its material tiles with the same vendor rule

----------------------------------------------------------------------
-- Plan: rows = shopping materials (and their craft rows); items = one purchase entry per item id, so a reagent needed
-- by two rows is counted, searched and bought once.
----------------------------------------------------------------------
local function Fingerprint(rows)
    local parts = {}
    for _, row in ipairs(rows or {}) do
        if tonumber(row.id) and Num(row.need) > 0 then parts[#parts + 1] = row.id .. ":" .. Num(row.need) end
    end
    table.sort(parts)
    return table.concat(parts, "|")
end

-- Cost of qty units. Commodities: cheapest tiers first. Items: the listing with the lowest cost per still-needed
-- unit, so one exact listing beats a big cheap stack. Returns units bought (may exceed qty for items), cost, listings.
-- shortcut: greedy, not an exact knapsack; Forever's item auctions are single items, upgrade if stacks show up.
local function Price(item, qty)
    local units, cost, picked = 0, 0, {}
    if qty <= 0 then return 0, 0, picked end
    if item.kind == "C" then
        for _, tier in ipairs(item.tiers or {}) do
            local take = math.min(tier.qty, qty - units)
            units, cost = units + take, cost + take * tier.unit
            if units >= qty then break end
        end
        return units, cost, picked
    end
    local left = {}
    for i, listing in ipairs(item.listings or {}) do left[i] = listing end
    while units < qty and #left > 0 do
        local best, bestValue
        for i, listing in ipairs(left) do
            local value = listing.buyout / math.min(listing.qty, qty - units)
            if not bestValue or value < bestValue then best, bestValue = i, value end
        end
        local listing = table.remove(left, best)
        picked[#picked + 1] = listing
        units, cost = units + listing.qty, cost + listing.buyout
    end
    return units, cost, picked
end

local function Build(rows)
    local p = { rows = {}, items = {}, spent = 0, fingerprint = Fingerprint(rows) }
    p.byItem = p.items -- read by the Shopping page
    local function Item(id)
        p.items[id] = p.items[id] or { id = id, maxNeed = 0, vendorUnit = VendorUnit(id) }
        return p.items[id]
    end
    for _, source in ipairs(rows or {}) do
        local id, need = tonumber(source.id), Num(source.need)
        if id and need > 0 and not source.bop then -- a bind-on-pickup tool cannot be bought
            local row = { id = id, need = need, source = source, item = Item(id) }
            p.rows[#p.rows + 1] = row
            local recipe, yield
            if source.essence then
                local swap = source.essence
                recipe, yield = { reagents = { { id = swap.id, count = swap.per } } }, swap.yield
                row.essence = swap
            elseif TB.Recipes and TB.Recipes.MakerOf then recipe, yield = TB.Recipes.MakerOf(id) end
            if recipe and type(recipe.reagents) == "table" and #recipe.reagents > 0 then
                row.mode, row.yield, row.craft = "BUY", math.max(1, tonumber(yield) or 1), {}
                for _, reagent in ipairs(recipe.reagents) do
                    local craftRow = { id = reagent.id, per = Num(reagent.count), parent = row, item = Item(reagent.id) }
                    row.craft[#row.craft + 1] = craftRow
                    p.rows[#p.rows + 1] = craftRow
                end
            end
        end
    end
    return p
end

-- The live shopping rows by item id: their toBuy already leaves out bags, mail and vendor buys still on the way.
local function LiveRows()
    if not (TB.Shopping and TB.Shopping.Rows and TB.db.view) then return {} end
    local ok, rows = pcall(TB.Shopping.Rows, TB.db.view.shoppingMode or "QUEUE")
    local byID = {}
    for _, row in ipairs(ok and rows or {}) do
        if tonumber(row.id) then byID[tonumber(row.id)] = row end
    end
    return byID
end

-- Per item what to buy and its cost, and the total of what is left. A material's own amount is the shopping list's
-- toBuy; craft-variant reagents use what the bags and mail hold beyond the list's own need of that item.
local function Recompute(p, live)
    live = live or LiveRows()
    local gross, direct, craft = {}, {}, {}
    for _, row in ipairs(p.rows) do
        if row.parent and row.parent.essence then
            -- Shopping already reserved both sizes and rounded whole conversions.
            local source = live[row.parent.id]
            local child = source and source.craft and source.craft[1]
            row.need = child and child.toBuy or 0
            row.skip = row.parent.mode ~= "CRAFT"
            if not row.skip then direct[row.id] = (direct[row.id] or 0) + row.need end
        elseif row.parent then
            -- reagents the bags already craft into the parent (Shopping tree's fromBags) are no spare stock
            local fromBags = Num((live[row.parent.id] or {}).fromBags)
            gross[row.id] = (gross[row.id] or 0) + math.ceil(fromBags / row.parent.yield) * row.per
            row.need = math.ceil(row.parent.missing / row.parent.yield) * row.per
            row.skip = row.parent.mode ~= "CRAFT"
            if not row.skip then craft[row.id] = (craft[row.id] or 0) + row.need end
        else
            local source = live[row.id] or { toBuy = 0 } -- off the list since the scan: nothing left to buy
            row.missing = source.toBuy and Num(source.toBuy)
                or math.max(0, row.need - TB.BagCount(row.id) - A.InMail(row.id))
            row.skip = row.mode == "CRAFT"
            gross[row.id] = (gross[row.id] or 0) + row.need
            if not row.skip then direct[row.id] = (direct[row.id] or 0) + row.missing end
        end
    end
    p.total = 0
    for id, item in pairs(p.items) do
        -- shortcut: vendor units on the way count only through toBuy, not as spare stock for craft reagents
        local spare = math.max(0, TB.BagCount(id) + A.InMail(id) - (gross[id] or 0))
        item.direct = direct[id] or 0
        item.missing = item.direct + math.max(0, (craft[id] or 0) - spare)
        item.planned, item.cost, item.picked = Price(item, item.missing)
        if item.state ~= "DONE" and item.missing > 0 then p.total = p.total + item.cost end
    end
    for _, row in ipairs(p.rows) do
        if not row.parent then row.hidden = row.missing <= 0 and row.item.missing <= 0 end
    end
    for _, row in ipairs(p.rows) do
        if row.parent then row.hidden = row.parent.hidden end
    end
end

local function Covered(item) return item.missing <= 0 or item.planned >= item.missing end

-- The cheaper variant that is fully available; buying when neither is complete.
local function AutoChoose(p)
    local live = LiveRows() -- one shopping-list build per run: the variants only change the plan's own modes
    for _, row in ipairs(p.rows) do
        local pick = row.craft and TB.char.prepChoice and TB.char.prepChoice[row.id]
        if pick then row.mode = pick == "craft" and "CRAFT" or "BUY" end -- the player's pick (wave 8: picks stay listed)
        if row.craft and not pick then
            row.mode = "BUY"
            Recompute(p, live)
            local buyOK, buyTotal = Covered(row.item), p.total
            row.mode = "CRAFT"
            Recompute(p, live)
            local craftOK, craftTotal = true, p.total
            for _, craftRow in ipairs(row.craft) do
                if not Covered(craftRow.item) then craftOK = false end
            end
            row.mode = (craftOK and (not buyOK or craftTotal < buyTotal)) and "CRAFT" or "BUY"
        end
    end
    Recompute(p, live)
end

local function ItemStatus(item)
    if item.state then return item.state end
    if item.missing <= 0 then return A.InMail(item.id) > 0 and "IN_MAIL" or "IN_BAGS" end -- covered items are never searched
    if not item.searched then return item.result or "WAITING" end
    if item.planned >= item.missing then return "PRICED" end
    return item.planned > 0 and "PARTIAL" or "NOT_FOUND"
end

-- Status key of one plan item (the Shopping page's AH column), or nil when the item is not in the plan.
function A.ItemStatus(itemID)
    local item = plan and plan.items[itemID]
    return item and ItemStatus(item)
end

-- Text and colour come from the same key (a CRAFT parent never shows its item's red).
function A.RowStatus(row)
    if row.craft and row.mode == "CRAFT" then return "CRAFT" end
    if row.parent and row.skip then return "SKIPPED" end
    return ItemStatus(row.item)
end

----------------------------------------------------------------------
-- Search: one request at a time; waits for the throttle and the per-minute budget, accepts UPDATED/ADDED/RECEIVED,
-- falls back to the client cache after 1 s, resends a dropped message, asks for more pages while they do not cover
-- the need, and gives up after a deadline that every answer extends.
----------------------------------------------------------------------
local function CanSend()
    local now = GetTime()
    for i = #sends, 1, -1 do
        if now - sends[i] > 60 then table.remove(sends, i) end
    end
    local ah = C_AuctionHouse
    return #sends < SENDS_PER_MINUTE and (not ah.IsThrottledMessageSystemReady or ah.IsThrottledMessageSystemReady())
end

local function Send(fn)
    sends[#sends + 1] = GetTime()
    return pcall(fn)
end

local function NextItem()
    scan.current = nil
    Changed()
end

local Set -- forward: the purchase states below

local function Finish()
    local single = scan.single
    scan = nil
    if single then -- a sold-out item's own search (Research): the plan's variants stay, the item is offered again
        plan.research = nil
        Recompute(plan)
        if single.state == "FAILED" then Set(single, nil) end
        single.error = string.format(single.planned > 0
            and L["%s sold out since the search. Searched again: click to buy at the current price."]
            or L["%s sold out since the search. None left on the Auction House."], TB.ItemName(single.id) or tostring(single.id))
        TB.Print(single.error)
    else
        AutoChoose(plan)
    end
    Changed()
end

-- Reads item's current results (kind "C" commodity, "I" item, nil = whichever the client has).
local function Read(item, kind)
    local ah, id = C_AuctionHouse, item.id
    item.key = item.key or ah.MakeItemKey(id)
    kind = kind or item.kind
    if not kind then
        if Num(ah.GetNumCommoditySearchResults(id)) > 0 or ah.HasFullCommoditySearchResults(id) then kind = "C"
        elseif Num(ah.GetNumItemSearchResults(item.key)) > 0 or ah.HasFullItemSearchResults(item.key) then kind = "I"
        else return end
    end
    -- UPDATED can come before any result: wait for more events, the cache check or the deadline
    if kind == "C" and Num(ah.GetNumCommoditySearchResults(id)) == 0 and not ah.HasFullCommoditySearchResults(id) then return end
    if kind == "I" and Num(ah.GetNumItemSearchResults(item.key)) == 0 and not ah.HasFullItemSearchResults(item.key) then return end
    item.kind = kind
    local available, full = 0, false
    if kind == "C" then
        item.tiers = {}
        for i = 1, Num(ah.GetNumCommoditySearchResults(id)) do
            local result = ah.GetCommoditySearchResultInfo(id, i)
            local qty = result and (Num(result.quantity) - Num(result.numOwnerItems)) or 0
            if qty > 0 then
                item.tiers[#item.tiers + 1] = { unit = Num(result.unitPrice), qty = qty }
                available = available + qty
            end
        end
        full = ah.HasFullCommoditySearchResults(id)
    else
        item.listings = {}
        for i = 1, Num(ah.GetNumItemSearchResults(item.key)) do
            local result = ah.GetItemSearchResultInfo(item.key, i)
            if result and Num(result.buyoutAmount) > 0 and not result.containsOwnerItem and not result.containsAccountItem then
                local qty = math.max(1, Num(result.quantity))
                item.listings[#item.listings + 1] = { auctionID = result.auctionID, qty = qty, buyout = Num(result.buyoutAmount) }
                available = available + qty
            end
        end
        full = ah.HasFullItemSearchResults(item.key)
    end
    scan.deadline = GetTime() + SEARCH_DEADLINE
    if not full and available < item.maxNeed and scan.pages < MAX_PAGES then
        scan.step, scan.pages = "MORE", scan.pages + 1
        return
    end
    item.searched = true
    local unit = item.kind == "C" and item.tiers[1] and item.tiers[1].unit
    for _, listing in ipairs(item.listings or {}) do
        if item.kind == "I" and (not unit or listing.buyout / listing.qty < unit) then unit = listing.buyout / listing.qty end
    end
    if unit then prices[id] = math.floor(unit + 0.5) Remember(id, unit) end
    NextItem()
end

local function Pump(gen)
    if not scan or scan.gen ~= gen then return end
    local ah = C_AuctionHouse
    if not scan.current then
        scan.index = scan.index + 1
        local item = scan.queue[scan.index]
        if not item then return Finish() end
        scan.current, scan.step, scan.pages, scan.resends = item, "SEND", 0, 0
        scan.deadline = GetTime() + SEARCH_DEADLINE
    end
    local item = scan.current
    if scan.step ~= "ANSWER" then
        if CanSend() then
            local ok
            if scan.step == "SEND" then
                ok = Send(function() ah.SendSearchQuery(ah.MakeItemKey(item.id), SORTS, false) end)
            elseif item.kind == "C" then
                ok = Send(function() ah.RequestMoreCommoditySearchResults(item.id) end)
            else
                ok = Send(function() ah.RequestMoreItemSearchResults(item.key) end)
            end
            if ok then scan.step, scan.sentAt = "ANSWER", GetTime() else item.result = "NO_ANSWER" NextItem() end
        end
    elseif GetTime() > scan.deadline then
        if item.kind then item.searched = true else item.result = "NO_ANSWER" end -- keep the pages that came
        NextItem()
    elseif GetTime() - scan.sentAt >= 1 then
        Read(item) -- events may not come (UPDATED only, or another UI's search); the client cache answers
    end
    C_Timer.After(0.1, function() Pump(gen) end)
end

----------------------------------------------------------------------
-- Purchases. One item in flight at a time (plan.active). A watchdog bumps nothing once the state moved on.
----------------------------------------------------------------------
Set = function(item, state)
    item.state = state
    item.token = (item.token or 0) + 1
end

local function Watch(item, seconds, fn)
    local token, started = item.token, GetTime()
    local function Check()
        if item.token ~= token then return end
        if GetTime() - started < seconds then C_Timer.After(seconds - (GetTime() - started), Check) return end
        TB.SafeCall(fn)
        Changed()
    end
    C_Timer.After(seconds, Check)
end

local function Fail(item, message)
    Set(item, "FAILED")
    item.error = message
    if plan and plan.active == item then plan.active = nil end
    Changed()
end

-- Sold since the search: only this item is searched again, by itself, instead of the whole plan
-- waiting for SEARCH AGAIN; plan.research holds every purchase until the answer is in (Finish clears it).
local function Research(item)
    local p = plan
    p.research = true
    C_Timer.After(0.1, function() -- after the cancel/error that ended the purchase
        if plan ~= p or scan or not A.IsOpen() then return end
        item.searched, item.result, item.tiers, item.listings = nil, nil, {}, {}
        generation = generation + 1
        scan = { gen = generation, queue = { item }, index = 0, single = item }
        Pump(generation)
        Changed()
    end)
end

local function Unconfirmed(item)
    Set(item, "UNCONFIRMED")
    item.error = L["No answer from the Auction House. Check your mailbox before buying it again."]
    if plan and plan.active == item then plan.active = nil end
end

-- A confirm or bid of item is still unanswered, or a commodity FAILED came within the reply window (it may have been
-- another UI's): a late reply still counts, and no second spend goes out meanwhile.
local function Pending(item)
    if not (item.pendingQty or item.failedQty or next(item.bids or {})) then return false end
    if GetTime() - (item.sentAt or 0) < BUY_DEADLINE then return true end
    item.failedQty = nil -- its reply window is over: a later SUCCEEDED belongs to another purchase
    return false
end

local function Busy(item)
    return item.state == "QUOTING" or item.state == "QUOTED" or item.state == "QUOTED_UP" or item.state == "BUYING"
end
A.ItemBusy = Busy

function A.Busy()
    if not plan then return false end
    for _, item in pairs(plan.items) do
        if item.state == "BUYING" then return true end
    end
    return false
end

-- The plan no longer fits: the shopping list changed, or a quote showed the listings are gone (plan.research).
function A.Stale()
    if not plan then return false end
    if plan.research then return true end
    if not (TB.Shopping and TB.Shopping.Rows) then return false end
    local ok, rows = pcall(TB.Shopping.Rows, TB.db.view and TB.db.view.shoppingMode or "QUEUE")
    return ok and Fingerprint(rows) ~= plan.fingerprint
end

-- Guards shared by every purchase click; returns the item or nil after telling the player why.
local function Ready(itemID)
    local item = plan and plan.items[itemID]
    if not item or scan then return nil end
    if not A.IsOpen() then TB.Print(L["Keep the Auction House open while buying."]) return nil end
    if plan.research then TB.Print(L["The listings changed. Search the Auction House again."]) return nil end
    if A.Stale() then TB.Print(L["The shopping list changed. Search the Auction House again."]) return nil end
    return item
end

-- Click: commodities ask for a live quote, items bid on the next planned listing.
function A.Buy(itemID)
    local item = Ready(itemID)
    if not item then return false end
    if plan.active and plan.active ~= item then return false end
    if item.state == "DONE" or item.state == "UNCONFIRMED" or Busy(item) or Pending(item) then return false end
    Recompute(plan)
    if item.missing <= 0 or item.planned <= 0 then return false end
    plan.active = item
    if item.kind == "C" then
        if GetMoney() < item.cost then TB.Print(L["You do not have enough money for this material."]) plan.active = nil return false end
        Set(item, "QUOTING")
        item.quoteQty, item.estimate, item.quote, item.error = math.min(item.planned, item.missing), item.cost, nil, nil
        if not pcall(C_AuctionHouse.StartCommoditiesPurchase, item.id, item.quoteQty) then
            Fail(item, L["The Auction House refused the price check."])
            return false
        end
        Watch(item, QUOTE_DEADLINE, function()
            if not (plan and plan.active == item) then return end -- only its own quote, never a newer one
            pcall(C_AuctionHouse.CancelCommoditiesPurchase)
            Fail(item, L["No price answer from the Auction House. Try again."])
        end)
    else
        local listing = item.picked[1]
        if not listing or GetMoney() < listing.buyout then
            TB.Print(L["You do not have enough money for this material."])
            plan.active = nil
            return false
        end
        Set(item, "BUYING")
        item.bids, item.sentAt, item.error = item.bids or {}, GetTime(), nil
        item.bids[listing.auctionID] = listing
        if not pcall(C_AuctionHouse.PlaceBid, listing.auctionID, listing.buyout) then
            item.bids[listing.auctionID] = nil
            Fail(item, L["The Auction House refused the purchase."])
            return false
        end
        Watch(item, BUY_DEADLINE, function() Unconfirmed(item) end)
    end
    Changed()
    return true
end

-- The material is marked BUYING before the confirm call goes out and is never offered again until it is answered.
local function Commit(item)
    if GetMoney() < (item.quote or 0) then TB.Print(L["You do not have enough money for the quoted price."]) return false end
    Set(item, "BUYING")
    item.pendingQty, item.sentAt = item.quoteQty, GetTime()
    if not pcall(C_AuctionHouse.ConfirmCommoditiesPurchase, item.id, item.quoteQty) then
        item.pendingQty = nil
        Fail(item, L["The Auction House refused the purchase."])
        return false
    end
    Watch(item, BUY_DEADLINE, function() Unconfirmed(item) end)
    Changed()
    return true
end

function A.Confirm(itemID)
    local item = Ready(itemID)
    return item ~= nil and item.state == "QUOTED" and plan.active == item and Commit(item)
end

-- A quote above the estimate (at most +5 %) needs this explicit approval.
function A.AcceptPrice(itemID)
    local item = Ready(itemID)
    return item ~= nil and item.state == "QUOTED_UP" and plan.active == item and Commit(item)
end

-- What the dialog's main button does next: "CONFIRM" | "ACCEPT" | "GET_PRICE" | "BID" | "WAIT" | nil, item.
function A.NextAction()
    if not plan or scan then return nil end
    local active = plan.active
    if active then
        if active.state == "QUOTED" then return "CONFIRM", active end
        if active.state == "QUOTED_UP" then return "ACCEPT", active end
        return "WAIT", active
    end
    for _, row in ipairs(plan.rows) do
        local item = row.item
        if not row.skip and not row.hidden and item.missing > 0 and item.planned > 0
            and (item.state == nil or item.state == "FAILED") then
            if Pending(item) then return "WAIT", item end -- a FAILED may be another UI's: its reply window first
            return item.kind == "C" and "GET_PRICE" or "BID", item
        end
    end
end

----------------------------------------------------------------------
-- Events while the AH is open
----------------------------------------------------------------------
local function Searching(id)
    return scan and scan.current and scan.step == "ANSWER" and (id == nil or scan.current.id == id)
end

local function QuoteEvent(item)
    return item and item.kind == "C" and (item.state == "QUOTING" or item.state == "QUOTED" or item.state == "QUOTED_UP")
end

local HANDLERS = {
    COMMODITY_SEARCH_RESULTS_UPDATED = function(_, itemID) if Searching(itemID) then Read(scan.current, "C") end end,
    COMMODITY_SEARCH_RESULTS_ADDED = function(_, itemID) if Searching(itemID) then Read(scan.current, "C") end end,
    -- no payload: only while our own query is outstanding and the client holds results for it
    COMMODITY_SEARCH_RESULTS_RECEIVED = function() if Searching() then Read(scan.current) end end,
    ITEM_SEARCH_RESULTS_UPDATED = function(_, key)
        if type(key) == "table" and Searching(key.itemID) then scan.current.key = key Read(scan.current, "I") end
    end,
    ITEM_SEARCH_RESULTS_ADDED = function(_, key)
        if type(key) == "table" and Searching(key.itemID) then scan.current.key = key Read(scan.current, "I") end
    end,
    AUCTION_HOUSE_THROTTLED_MESSAGE_DROPPED = function()
        if Searching() and scan.resends < MAX_RESENDS then
            scan.resends, scan.step = scan.resends + 1, scan.pages > 0 and "MORE" or "SEND"
        end
        local item = plan and plan.active
        if item and item.state == "QUOTING" then Fail(item, L["The Auction House dropped the price check. Try again."]) end
    end,
    COMMODITY_PRICE_UPDATED = function(_, _, total)
        local item = plan and plan.active
        if not QuoteEvent(item) then return end
        item.quote = Num(total)
        if item.quote <= item.estimate then Set(item, "QUOTED")
        elseif item.quote <= item.estimate * PRICE_TOLERANCE then Set(item, "QUOTED_UP")
        else
            pcall(C_AuctionHouse.CancelCommoditiesPurchase)
            Fail(item, L["The price rose by more than 5 %. Search again for current listings."])
            Research(item) -- the cheap listings are gone: the old estimate would fail the same way again
            return
        end
        local seconds = C_AuctionHouse.GetQuoteDurationRemaining and tonumber(C_AuctionHouse.GetQuoteDurationRemaining())
        Watch(item, seconds and seconds > 0 and seconds or 30, function()
            if not (plan and plan.active == item) then return end
            pcall(C_AuctionHouse.CancelCommoditiesPurchase)
            Fail(item, L["The price quote expired. Click again for a new one."])
        end)
        Changed()
    end,
    COMMODITY_PRICE_UNAVAILABLE = function()
        local item = plan and plan.active
        if QuoteEvent(item) then
            Fail(item, L["The quoted auctions are gone. Search again."])
            Research(item)
        end
    end,
    -- no payload: the active confirm first, then an unanswered one, then a FAILED still inside its reply window
    COMMODITY_PURCHASE_SUCCEEDED = function()
        if not plan then return end
        local target = plan.active and plan.active.pendingQty and plan.active
        for _, item in pairs(plan.items) do
            if not target and item.pendingQty then target = item end
        end
        for _, item in pairs(plan.items) do
            if not target and item.failedQty and Pending(item) then target = item end
        end
        if not target then return end
        AddMail(target.id, target.pendingQty or target.failedQty)
        plan.spent = plan.spent + (target.quote or 0)
        target.pendingQty, target.failedQty = nil, nil
        Set(target, "DONE")
        if plan.active == target then plan.active = nil end
        Recompute(plan)
        Changed()
    end,
    COMMODITY_PURCHASE_FAILED = function()
        local item = plan and plan.active
        if item and item.kind == "C" and item.state == "BUYING" then
            item.failedQty, item.pendingQty = item.pendingQty, nil
            Fail(item, L["The purchase failed. Prices may have changed; search again or retry."])
            C_Timer.After(BUY_DEADLINE, Changed) -- the retry shows once the reply window is over
        end
    end,
    AUCTION_HOUSE_PURCHASE_COMPLETED = function(_, auctionID)
        for _, item in pairs(plan and plan.items or {}) do
            local listing = (item.bids and item.bids[auctionID]) or (item.rejected and item.rejected[auctionID])
            if listing then
                if item.bids then item.bids[auctionID] = nil end
                if item.rejected then item.rejected[auctionID] = nil end
                AddMail(item.id, listing.qty)
                plan.spent = plan.spent + listing.buyout
                for i, other in ipairs(item.listings) do
                    if other == listing then table.remove(item.listings, i) break end
                end
                -- a late reply for a rejected listing must not end a bid still in flight (its state and watchdog)
                if not next(item.bids or {}) then
                    Set(item, nil)
                    if plan.active == item then plan.active = nil end
                    Recompute(plan)
                    if item.missing <= 0 then Set(item, "DONE") end
                else
                    Recompute(plan)
                end
                Changed()
                return
            end
        end
    end,
    -- carries no auction id: only a bid of ours in flight; the listing is not offered again, a late COMPLETED counts
    AUCTION_HOUSE_SHOW_ERROR = function()
        local item = plan and plan.active
        if not (item and item.kind == "I" and item.state == "BUYING") then return end
        item.rejected = item.rejected or {}
        for auctionID, listing in pairs(item.bids) do
            item.rejected[auctionID], item.bids[auctionID] = listing, nil
            for i, other in ipairs(item.listings) do
                if other == listing then table.remove(item.listings, i) break end
            end
        end
        Fail(item, L["The Auction House rejected that purchase. The next listing is offered."])
        Recompute(plan)
        if item.planned < item.missing then Research(item) end -- the listings left do not cover it: search it again
    end,
}

----------------------------------------------------------------------
-- Full scan (click only): C_AuctionHouse.ReplicateItems answers with REPLICATE_ITEM_LIST_UPDATE, also when another
-- addon asked; the list is read 1000 entries per frame and a closed AH or a newer list ends the read (token).
----------------------------------------------------------------------
local replicate = { token = 0 } -- waiting = GetTime() of our request; reading = true while chunks run

-- Market data: a full scan also keeps every catalogue item's cheapest tiers { p1, q1, ... } (at most
-- 16, cumulative 1500 units) and its listings, so the next scan within 2 h counts vanished LONG / VERY_LONG listings
-- as sold (expired ones are SHORT / MEDIUM by then; cancelled ones count too: an upper limit).
local MAX_TIERS, MAX_UNITS, SALE_GAP, SALES_DAYS = 16, 1500, 7200, 7
local Date = date or (os and os.date)

local catalogue -- reagent and product ids of the whole catalogue plus writ, crate and fishing items, built once
local function ScanWanted()
    local want = Wanted()
    if not catalogue then
        catalogue = {}
        for _, recipe in pairs(TB.CATALOG or {}) do
            if recipe.out then catalogue[recipe.out] = true end
            local re = recipe.re or {}
            for i = 1, #re, 2 do catalogue[re[i]] = true end
        end
        -- the MARKET tab prices these too: writs and their items, envelopes, crates and bundle
        -- items, fishing lures and rank books
        for _, writ in ipairs(TB.WRITS or {}) do
            if writ.id then catalogue[writ.id] = true end
            if writ.item then catalogue[writ.item] = true end
        end
        for _, id in pairs(TB.ENVELOPES or {}) do catalogue[id] = true end
        for _, crate in ipairs(TB.CRATES or {}) do
            if crate.id then catalogue[crate.id] = true end
            for _, bundle in ipairs(crate.bundles or {}) do
                local id = bundle.item or bundle[1]
                if id then catalogue[id] = true end
            end
        end
        local fishing = TB.FISHING or {}
        for _, lure in ipairs(fishing.lures or {}) do if lure.id then catalogue[lure.id] = true end end
        for _, rank in ipairs(fishing.ranks or {}) do if rank.book then catalogue[rank.book] = true end end
        -- wave 2: pattern items (pattern payback, route), tools (route tool cost) and every catch of the spot tables
        for _, entry in pairs(TB.RECIPE_ITEMS or {}) do
            for _, id in ipairs(entry) do if tonumber(id) and id > 0 then catalogue[id] = true end end
        end
        for _, cat in pairs(TB.TOOL_CATS or {}) do
            for _, id in ipairs(cat.items or {}) do catalogue[id] = true end
        end
        for id in pairs(TB.TOOL_VENDOR or {}) do catalogue[id] = true end
        for _, spot in ipairs(fishing.spots or {}) do
            for _, fish in ipairs(spot.fish or {}) do if fish[1] then catalogue[fish[1]] = true end end
        end
    end
    for id in pairs(catalogue) do want[id] = true end
    return want
end

local function Tiers(levels)
    local prices = {}
    for p in pairs(levels) do prices[#prices + 1] = p end
    table.sort(prices)
    local b, units = {}, 0
    for _, p in ipairs(prices) do
        if units >= MAX_UNITS or #b >= MAX_TIERS * 2 then break end
        b[#b + 1], b[#b + 2] = p, levels[p]
        units = units + levels[p]
    end
    return b
end

-- The previous scan's listings live only in this session (review 2026-11-25: in SavedVariables they were tens of
-- thousands of rows per realm, useful for 2 h only).
local lastListings
-- previous listings with >= 2 h left that are gone now were bought (or cancelled); hourly buckets, 7 days kept
local function CountSales(store, map, now)
    local prev = lastListings
    store.listings, store.salesHours = nil, nil -- older layouts kept both in SavedVariables
    if type(prev) == "table" and type(prev.map) == "table" then
        local gap = now - (tonumber(prev.at) or 0)
        if gap > 0 and gap <= SALE_GAP then
            store.sales = type(store.sales) == "table" and store.sales or {}
            local hour = Date and Date("!%Y-%m-%dT%H", now) or tostring(math.floor(now / 3600))
            for key, e in pairs(prev.map) do
                local gone = (e[4] or 0) >= 2 and e[5] - (map[key] and map[key][5] or 0) or 0
                if gone > 0 then
                    local item = store.sales[e[1]] or {}
                    store.sales[e[1]] = item
                    local bucket = item[hour] or { 0, 0 }
                    item[hour] = bucket
                    bucket[1], bucket[2] = bucket[1] + gone * e[2], bucket[2] + gone * e[2] * e[3]
                end
            end
            -- observed hours per bucket: they age out with the sales, so a week without scans means no history,
            -- not "nothing sold"
            store.seen = type(store.seen) == "table" and store.seen or {}
            store.seen[hour] = (tonumber(store.seen[hour]) or 0) + gap / 3600
        end
    end
    if Date then
        local cutoff = Date("!%Y-%m-%dT%H", now - SALES_DAYS * 86400)
        for id, item in pairs(type(store.sales) == "table" and store.sales or {}) do
            for hour in pairs(item) do if hour < cutoff then item[hour] = nil end end
            if not next(item) then store.sales[id] = nil end
        end
        for hour in pairs(type(store.seen) == "table" and store.seen or {}) do
            if hour < cutoff then store.seen[hour] = nil end
        end
    end
    lastListings = { at = now, map = map }
end

local function ReadReplicate()
    replicate.token, replicate.waiting = replicate.token + 1, nil
    local token, ah = replicate.token, C_AuctionHouse
    local total = Num(ah.GetNumReplicateItems and ah.GetNumReplicateItems())
    if total == 0 then replicate.reading = false Changed() return end -- an empty answer keeps the old prices
    local want, best, me = ScanWanted(), {}, UnitName and UnitName("player")
    local levels, map = {}, {} -- [id] = { [unit] = units }; [id|owner|count|buyout] = { id, count, unit, timeLeft, n }
    replicate.reading, replicate.done, replicate.total = true, 0, total
    local function Part(first)
        if token ~= replicate.token then return end
        local last = math.min(first + REPLICATE_CHUNK, total) - 1
        for i = first, last do -- 0-based
            local _, _, count, _, _, _, _, _, _, buyout, _, _, _, owner, _, _, id = ah.GetReplicateItemInfo(i)
            if not (Secret(count) or Secret(buyout) or Secret(id) or Secret(owner)) and id and want[id]
                and Num(buyout) > 0 and owner ~= me then
                local stack = math.max(1, Num(count))
                local unit = buyout / stack
                if not best[id] or unit < best[id] then best[id] = unit end
                local whole = math.floor(unit + 0.5)
                levels[id] = levels[id] or {}
                levels[id][whole] = (levels[id][whole] or 0) + stack
                if owner then
                    local tl = ah.GetReplicateItemTimeLeft and ah.GetReplicateItemTimeLeft(i)
                    if Secret(tl) then tl = nil end
                    local key = id .. "|" .. tostring(owner) .. "|" .. stack .. "|" .. buyout
                    local e = map[key]
                    if e then e[5] = e[5] + 1 else map[key] = { id, stack, whole, tonumber(tl), 1 } end
                end
            end
        end
        replicate.done = last + 1
        if last + 1 < total then C_Timer.After(0, function() Part(last + 1) end) return end
        local store, now = Store(), time()
        for id, unit in pairs(best) do Remember(id, unit, store) end
        for id, item in pairs(levels) do store.items[id].b, store.items[id].bt = Tiers(item), now end
        CountSales(store, map, now)
        store.scan, replicate.reading = now, false
        TB.Print(string.format(L["Full Auction House scan: %d listings read, %d prices kept."], total, (function()
            local n = 0 for _ in pairs(best) do n = n + 1 end return n end)()))
        Changed()
    end
    Changed()
    Part(0)
end

HANDLERS.REPLICATE_ITEM_LIST_UPDATE = function()
    if replicate.reading then return end
    if not replicate.waiting then Store().requested = time() end -- another addon's scan used the shared limit too
    ReadReplicate()
end

local function Attach()
    if attached then return end
    attached = true
    for event, fn in pairs(HANDLERS) do TB.On(event, fn) end
end

local function Detach()
    attached = false
    for event, fn in pairs(HANDLERS) do TB.Off(event, fn) end
end

function A.IsOpen()
    return open or (AuctionHouseFrame ~= nil and AuctionHouseFrame:IsShown()) or false
end

-- Our own unconfirmed quote (another UI may hold the client's one quote otherwise); Set bumps its watchdog token.
local function CancelQuote()
    local item = plan and plan.active
    if item and (item.state == "QUOTING" or item.state == "QUOTED" or item.state == "QUOTED_UP") then
        pcall(C_AuctionHouse.CancelCommoditiesPurchase)
        Set(item, nil)
        plan.active = nil
        return true
    end
end

-- Only our own unconfirmed quote (the plan panel hid, e.g. a tab switch): the running search goes on.
function A.CancelQuote()
    if CancelQuote() then Changed() end
end

-- Stops the search and our own unconfirmed quote. A confirm or bid already sent cannot be undone: it stays tracked.
function A.Cancel()
    scan = nil
    CancelQuote()
    Changed()
end

TB.On("AUCTION_HOUSE_SHOW", function()
    open = true
    Attach()
    Changed()
end)

-- Fail safe when a plan is dropped: an unanswered confirm or bid counts as bought, so no later scan buys it twice.
local function SettleUnanswered()
    for _, item in pairs(plan and plan.items or {}) do
        if item.pendingQty then AddMail(item.id, item.pendingQty) item.pendingQty = nil end
        for auctionID, listing in pairs(item.bids or {}) do
            AddMail(item.id, listing.qty)
            item.bids[auctionID] = nil
        end
    end
end

TB.On("AUCTION_HOUSE_CLOSED", function()
    open = false
    replicate.token, replicate.waiting, replicate.reading = replicate.token + 1, nil, false -- a read cannot outlive the visit
    A.Cancel()
    SettleUnanswered()
    plan = nil -- auction ids and quotes do not survive the visit
    Detach()
    if TB.AuctionDialog and TB.AuctionDialog.Hide then TB.AuctionDialog.Hide() end
    Changed()
end)

----------------------------------------------------------------------
-- Public API
----------------------------------------------------------------------
-- Click: searches every material of rows (TB.Shopping.Rows) and the reagents of its craft variant.
function A.Scan(rows)
    if not A.IsOpen() then TB.Print(L["Open the Auction House, then search again."]) return false end
    if scan then return false end
    if A.Busy() then TB.Print(L["Wait for the running purchase to finish."]) return false end
    CancelQuote() -- a quote must not outlive its plan
    Attach()
    SettleUnanswered()
    local p = Build(rows)
    -- search what either variant may buy: every material with something to buy, and its reagents if crafted
    for _, row in ipairs(p.rows) do
        if row.craft then row.mode = "CRAFT" end
    end
    Recompute(p)
    local queue, seen = {}, {}
    for _, row in ipairs(p.rows) do
        local item = row.item
        local want = item.missing + (row.craft and row.missing or 0)
        if row.essence then item.maxNeed = math.max(item.maxNeed, want) end
        if not seen[item.id] and want > 0 then
            seen[item.id] = true
            item.maxNeed = want
            queue[#queue + 1] = item
        end
    end
    for _, row in ipairs(p.rows) do
        if row.craft then row.mode = "BUY" end
    end
    if #queue == 0 then
        plan = nil -- the old plan no longer fits this list
        Changed()
        TB.Print(L["Every material of this list is already in your bags or mailbox."])
        return false
    end
    plan = p
    generation = generation + 1
    scan = { gen = generation, queue = queue, index = 0 }
    Pump(generation)
    Changed()
    return true
end

-- The current plan (recomputed against bags and mail once per frame: pages call it per row) or nil.
-- Extra fields: scanning, done, count, money, stale (research = the listings changed, not the list).
function A.Plan()
    if not plan then return nil end
    if plan.computedAt == GetTime() and plan.version == version then return plan end
    plan.computedAt, plan.version = GetTime(), version
    Recompute(plan)
    plan.scanning, plan.money, plan.stale = scan ~= nil, GetMoney(), A.Stale()
    plan.done = scan and scan.index - (scan.current and 1 or 0) or nil
    plan.count = scan and #scan.queue or nil
    return plan
end

-- The red × of a material row: it and its craft rows leave the plan (also how a failed material is skipped).
function A.Remove(itemID)
    if not plan or scan then return false end
    for _, row in ipairs(plan.rows) do
        if not row.parent and row.id == itemID then
            if Busy(row.item) or Pending(row.item) then return false end
            for _, craftRow in ipairs(row.craft or {}) do
                if Busy(craftRow.item) or Pending(craftRow.item) then return false end
            end
        end
    end
    for i = #plan.rows, 1, -1 do
        local row = plan.rows[i]
        if (not row.parent and row.id == itemID) or (row.parent and row.parent.id == itemID) then table.remove(plan.rows, i) end
    end
    local used = {}
    for _, row in ipairs(plan.rows) do used[row.id] = true end
    for id in pairs(plan.items) do
        if not used[id] then plan.items[id] = nil end
    end
    Recompute(plan)
    Changed()
    return true
end

-- A purchase for this item ran or runs (anything but untouched or failed outside its reply window).
local function Touched(item)
    return (item.state ~= nil and item.state ~= "FAILED") or Pending(item)
end

-- variant "BUY" (buy the material) or "CRAFT" (buy its reagents and craft it). Refused once a purchase for either
-- variant exists: switching then would pay for the same need twice.
function A.ChooseVariant(itemID, variant)
    if not plan or scan then return false end
    for _, row in ipairs(plan.rows) do
        if row.craft and row.id == itemID then
            if plan.active then return false end
            local touched = Touched(row.item)
            for _, craftRow in ipairs(row.craft) do touched = touched or Touched(craftRow.item) end
            if touched then
                TB.Print(L["A purchase for this material already ran; its variant stays as it is."])
                return false
            end
            row.mode = variant == "CRAFT" and "CRAFT" or "BUY"
            Recompute(plan)
            Changed()
            return true
        end
    end
    return false
end

-- AH unit price only: this session's search, else the newer of the remembered scan and the market data file
-- (TB.Market.ApiPrice) -> copper, "SESSION"|"SCAN"|"API", age (s), or nil.
function A.AHPrice(itemID)
    local id = tonumber(itemID) or 0
    if prices[id] then return prices[id], "SESSION", 0 end
    local entry = TB.db and Store().items[id]
    local api, at
    if TB.Market and TB.Market.ApiPrice then api, at = TB.Market.ApiPrice(id) end
    if entry and entry.p and not (api and at and at > (entry.t or 0)) then return entry.p, "SCAN", time() - (entry.t or 0) end
    if api then return api, "API", at and time() - at or nil end
end

-- The last full scan's cheapest tiers of an item -> { p1, q1, ... }, scan time, or nil.
function A.ScanBook(itemID)
    local entry = TB.db and Store().items[tonumber(itemID) or 0]
    if entry and entry.b then return entry.b, entry.bt end
end

-- Own sales estimate from successive full scans -> { d = units per day, a = average copper or nil, h = hours }, or
-- nil below 1 h of scan history or without counted sales (the hours are store-wide, not this item's).
function A.ScanSales(itemID)
    local store = TB.db and Store()
    local h = 0
    for _, hours in pairs(store and type(store.seen) == "table" and store.seen or {}) do h = h + (tonumber(hours) or 0) end
    h = math.min(SALES_DAYS * 24, h)
    if h < 1 then return nil end
    local units, copper = 0, 0
    for _, bucket in pairs(type(store.sales) == "table" and store.sales[tonumber(itemID) or 0] or {}) do
        units, copper = units + bucket[1], copper + bucket[2]
    end
    if units == 0 then return nil end
    return { d = units / h * 24, a = copper / units, h = h }
end

-- Trend from the own scan's sold prices (market file without trend points): average sold price of the last 6 h vs
-- before, at least 3 units each side, counted at half (source marketTrend fallback). -> perDay or nil.
function A.ScanSoldTrend(itemID)
    local store = TB.db and Store()
    local item = store and type(store.sales) == "table" and store.sales[tonumber(itemID) or 0]
    if not (item and Date) then return nil end
    local cutoff = Date("!%Y-%m-%dT%H", time() - 6 * 3600)
    local nu, nc, ou, oc = 0, 0, 0, 0
    for hour, bucket in pairs(item) do
        if hour >= cutoff then nu, nc = nu + bucket[1], nc + bucket[2] else ou, oc = ou + bucket[1], oc + bucket[2] end
    end
    if nu < 3 or ou < 3 or oc <= 0 then return nil end
    return math.max(-0.25, ((nc / nu) / (oc / ou) - 1) / 2)
end

-- Best known unit price: the cheaper of the AH (session, scan, market file) and a vendor (a merchant price seen in
-- TB.db.merchant, else the vendor table) - a vendor reagent listed dearer on the AH is bought at the vendor
-- (audit 2026-11-25). -> copper, "SESSION"|"SCAN"|"API"|"VENDOR", age in seconds (nil for the vendor table), or nil.
function A.UnitPrice(itemID)
    local p, source, age = A.AHPrice(itemID)
    local id = tonumber(itemID) or 0
    local vp, vage, limited
    local seen = TB.db and type(TB.db.merchant) == "table" and not IsFavorItem(id) and TB.db.merchant[id]
    local vendor, few = VendorUnit(id)
    if seen and seen.p then
        -- limited only when neither that merchant nor the database knows unlimited supply (Guide.BuysFromVendor)
        vp, vage, limited = seen.p, time() - (seen.t or 0), seen.limited ~= "u" and (not vendor or few == true)
    elseif vendor then
        vp, limited = math.floor(vendor + 0.5), few
    end
    -- unlimited vendor goods cost the vendor price even when the AH is a few copper cheaper; a limited vendor (seen
    -- with a stock count, or a single-NPC specialist) only when the AH has no price
    if vp and (not p or not limited) then return vp, "VENDOR", vage end
    if p then return p, source, age end
end

-- Click only (the 15-min limit is shared by every addon): asks for the full listing list.
function A.ScanAll()
    if not A.IsOpen() then TB.Print(L["Open the Auction House, then search again."]) return false end
    local state = A.ScanState()
    if not state.ready then return false end
    if not (C_AuctionHouse and C_AuctionHouse.ReplicateItems) then return false end
    Attach()
    Store().requested = time()
    replicate.waiting = GetTime()
    pcall(C_AuctionHouse.ReplicateItems)
    local token = replicate.token
    -- no answer (another addon's scan is younger than 15 min): read whatever the client holds
    C_Timer.After(REPLICATE_WAIT, function()
        if replicate.waiting and token == replicate.token and open then ReadReplicate() end
    end)
    Changed()
    return true
end

-- -> { ready, cooldownLeft (s), age (s since the last full scan, nil = never), waiting, reading, done, total }
function A.ScanState()
    local store = Store()
    local last = math.max(tonumber(store.requested) or 0, tonumber(store.scan) or 0)
    local left = math.max(0, last + REPLICATE_COOLDOWN - time())
    return { ready = left == 0 and not replicate.waiting and not replicate.reading, cooldownLeft = left,
        age = store.scan and time() - store.scan or nil, waiting = replicate.waiting ~= nil,
        reading = replicate.reading == true, done = replicate.done, total = replicate.total }
end

local function Reagents(recipe)
    if TB.Recipes and TB.Recipes.Reagents then return TB.Recipes.Reagents(recipe) or {} end
    return recipe.reagents or {}
end

-- Unit cost of itemID: the cheaper of buying (A.UnitPrice) and crafting it from its reagents (recursively, per call
-- memo, a recipe cycle counts as not craftable). -> copper, "buy"|"craft", or nil when neither is known.
function A.CraftCost(itemID, memo, visiting)
    memo, visiting = memo or {}, visiting or {}
    local id = tonumber(itemID) or 0
    if memo[id] then return memo[id][1], memo[id][2] end
    local buy, craft = A.UnitPrice(id), nil
    local recipe, yield
    if not visiting[id] and TB.Recipes and TB.Recipes.MakerOf then recipe, yield = TB.Recipes.MakerOf(id) end
    local reagents = recipe and Reagents(recipe) or {}
    if #reagents > 0 then
        visiting[id] = true
        local sum = 0
        for _, reagent in ipairs(reagents) do
            local cost = A.CraftCost(reagent.id, memo, visiting)
            if not cost then sum = nil break end
            sum = sum + cost * (reagent.count or 1)
        end
        visiting[id] = nil
        if sum then craft = sum / math.max(1, yield or 1) end
    end
    local cost, how = buy, buy and "buy" or nil
    if craft and (not buy or craft < buy) then cost, how = craft, "craft" end
    if cost then memo[id] = { cost, how } end
    return cost, how
end

local AH_CUT = 0.95
-- Bind on pickup per the client (bindType 1); false while the item is not cached (unpriced until it loads).
function A.IsBound(itemID)
    local id = tonumber(itemID)
    if not (id and C_Item and C_Item.GetItemInfo) then return false end
    local name, _, _, _, _, _, _, _, _, _, _, _, _, bind = C_Item.GetItemInfo(id)
    -- the request only registers the item, so its arrival repaints the rows (ITEMS_LOADED counts requested items)
    if not name and TB.ItemLink then TB.ItemLink(id) end
    return bind == 1
end
-- Return each known price per craft. Vendor proceeds are informational only.
-- Profit requires complete current costs and an AH price (including a last-seen market quote).
function A.Profit(recipe)
    if not recipe then return nil end
    local memo, known, missing, bound = {}, 0, nil, nil
    for _, reagent in ipairs(Reagents(recipe)) do
        local each = A.CraftCost(reagent.id, memo)
        -- Shroud of Stars alone retains the original own-farm valuation for Hexxed Cloth.
        if not each and recipe.id == 1277784 and reagent.id == 266143 and A.IsBound(reagent.id) then
            each = TB.Market and TB.Market.VendorSell and TB.Market.VendorSell(reagent.id) or 0
            bound = 1
        end
        if each then known = known + each * (reagent.count or 1)
        else missing = missing or {}; missing[#missing + 1] = reagent.id end -- no price at all (e.g. Demonic Rune)
    end
    local cost = not missing and known or nil
    local n, sell, from = math.max(1, recipe.n or 1), nil, nil
    local unit, src
    if recipe.out and not A.IsBound(recipe.out) then unit, src = A.AHPrice(recipe.out) end
    if unit then
        sell, from = unit * n * AH_CUT, "AH"
        -- PriceAge is 0 for a current price (0 is true in Lua): only an updater price carried over counts as LAST
        local M = TB.Market
        if src == "API" and M and M.PriceAge and (tonumber(M.PriceAge(recipe.out)) or 0) > 0 then from = "LAST" end
    elseif recipe.out and TB.Market and TB.Market.VendorSell then
        local vendor = TB.Market.VendorSell(recipe.out)
        if vendor > 0 then sell, from = vendor * n, "VENDOR" end
    end
    if not (cost or sell or known > 0) then return nil end
    local result = { cost = cost and math.floor(cost + 0.5), sell = sell and math.floor(sell + 0.5), from = from,
        costKnown = missing and math.floor(known + 0.5) or nil, missing = missing, bound = bound }
    if cost and (from == "AH" or from == "LAST") then
        result.profit = math.floor(sell - cost + 0.5)
        result.margin = cost > 0 and (sell - cost) / cost or nil
    end
    return result
end
