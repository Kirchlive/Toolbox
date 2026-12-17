----------------------------------------------------------------------
-- Toolbox - Shopping
-- The shopping list (QUEUE: what the queue still consumes and does not make itself, plus recipe items marked with
-- SHOPPING; ROUTE: the leveling route's materials) and buying it at the open merchant. One Buyable() rule drives both
-- the vendor column and the purchase; nothing is bought without the page's review click.
----------------------------------------------------------------------
local TB = Toolbox
local L = TB.L

TB.Shopping = {}
local S = TB.Shopping

local PENDING_TIMEOUT = 10 -- s: fallback; bought units count as on their way until the next bag update after the buy
local merchantOpen = false
local pending = {} -- [itemID] = { units, base = bag count before the buy, expires, at = GetTime() of the buy }

local TrimHidden -- forward (defined with the hidden marks)

local function Changed()
    TB.Defer("shopping", function()
        TrimHidden()
        TB.Send("SHOPPING_CHANGED")
    end)
end

-- Units bought but not in the bags yet (a second click before BAG_UPDATE_DELAYED must not buy them again).
local function Pending(id)
    local p = pending[id]
    if not p then return 0 end
    local arrived = TB.BagCount(id) - p.base
    if arrived >= p.units or GetTime() > p.expires then
        pending[id] = nil
        return 0
    end
    return p.units - math.max(0, arrived)
end

----------------------------------------------------------------------
-- Recipe items on the list: unlearned, taught by a tradeable item no trainer offers.
----------------------------------------------------------------------
function S.CanWant(recipe)
    if not recipe or recipe.learned ~= false then return nil end
    local item, bop = TB.Recipes.TeachingItem(recipe)
    if not item or bop then return nil end -- TeachingItem is nil for trainer recipes
    return item
end

function S.IsWanted(recipe)
    return recipe ~= nil and TB.char.wanted[recipe.id] ~= nil
end

function S.SetWanted(recipe, on)
    if not recipe then return false end
    if on then
        local item = S.CanWant(recipe)
        if not item then return false end
        TB.char.wanted[recipe.id] = item
        TB.db.view.shoppingMode = "QUEUE"
    else
        TB.char.wanted[recipe.id] = nil
    end
    Changed()
    return true
end

-- Learned patterns leave the list (outside the list builder, so a getter never deletes saved data).
local function DropLearned()
    local dropped = false
    for recipeID in pairs(TB.char.wanted) do
        local recipe = TB.Recipes.Find(recipeID)
        if recipe and recipe.learned ~= false then TB.char.wanted[recipeID] = nil dropped = true end
    end
    if dropped then Changed() end
end
TB.Listen("RECIPES_CHANGED", DropLearned)
TB.On("NEW_RECIPE_LEARNED", function(_, recipeID)
    if recipeID and TB.char.wanted[recipeID] then
        TB.char.wanted[recipeID] = nil
        Changed()
    end
end)

----------------------------------------------------------------------
-- Manual list (player: guide steps send their materials here): TB.char.shopping[itemID] = { by = { [label] = units },
-- count = sum, labels = sorted labels, base = bag count at the last write }. Each source (label) owns its amount: two
-- guide steps add up, the same step twice does not double. An entry is a purchase order of units
-- beyond the bags: callers add what is missing (bags already counted), so base + count is its need (2026-12-12: a
-- missing amount at or below the bag count read as covered and the next bag update deleted it). It leaves once the
-- bags cover it.
----------------------------------------------------------------------
-- count and labels follow `by`; an older entry { count, labels } becomes by[first label] = count
local function Normalize(entry)
    if type(entry.by) ~= "table" then
        entry.by = { [(entry.labels and entry.labels[1]) or ""] = tonumber(entry.count) or 0 }
    end
    local count, labels = 0, {}
    for label, units in pairs(entry.by) do
        count = count + units
        if label ~= "" then labels[#labels + 1] = label end
    end
    table.sort(labels)
    entry.count, entry.labels = count, labels
    return count
end

local function List()
    TB.char.shopping = TB.char.shopping or {}
    local list = TB.char.shopping
    for id, entry in pairs(list) do
        if type(entry) ~= "table" then list[id] = nil
        elseif type(entry.by) ~= "table" then Normalize(entry) end
    end
    return list
end

-- One writer for S.Add/S.Set: add (sum) or set this label's amount; every write shows the QUEUE list (like Q.Add).
local function Write(items, label, sum)
    local list, n = List(), 0
    label = label or ""
    for _, item in ipairs(items or {}) do
        local id, count = tonumber(item.id), math.floor(tonumber(item.count) or 0)
        if id and count > 0 then
            local entry = list[id] or { by = {} }
            list[id] = entry
            entry.by[label] = (sum and (entry.by[label] or 0) or 0) + count
            entry.base = TB.BagCount(id)
            Normalize(entry)
            n = n + 1
        end
    end
    if n > 0 then
        TB.db.view.shoppingMode = "QUEUE"
        Changed()
    end
    return n
end

-- items = { { id, count } } -> number of items added; the label's amount grows by count.
function S.Add(items, label) return Write(items, label, true) end

-- Guide buttons: this label holds exactly the needed amount, never a running sum.
function S.Set(items, label) return Write(items, label, false) end

-- A guide step that is queued (QUE STEP / CRAFT STEP): the queue owns that need now, its list amounts go.
function S.DropLabel(label)
    if not label then return 0 end
    local list, dropped = List(), 0
    for id, entry in pairs(list) do
        if entry.by[label] then
            entry.by[label] = nil
            dropped = dropped + 1
            if Normalize(entry) <= 0 then list[id] = nil end
        end
    end
    if dropped > 0 then Changed() end
    return dropped
end

function S.Remove(itemID)
    List()[itemID] = nil
    Changed()
end

local function Hidden(mode)
    TB.char.shoppingHidden = TB.char.shoppingHidden or {}
    local hidden = TB.char.shoppingHidden
    hidden[mode] = hidden[mode] or {}
    return hidden[mode]
end

local Collect -- forward: the rows' needs before hiding (S.Rows)

-- Keeps every mark at most the current need (outside S.Rows: a getter never writes saved data).
TrimHidden = function(onlyMode)
    for _, mode in ipairs(onlyMode and { onlyMode } or { "QUEUE", "ROUTE" }) do
        local hidden = TB.char.shoppingHidden and TB.char.shoppingHidden[mode]
        if hidden and next(hidden) then
            local _, byID = Collect(mode)
            for id, mark in pairs(hidden) do
                local need = byID[id] and byID[id].need or 0
                if need <= 0 then hidden[id] = nil
                elseif need < (tonumber(mark) or 0) then hidden[id] = need end
            end
        end
    end
end

-- The ✕ on a row: drop the manual part, unwant recipe items for it, hide what the queue/route still needs.
function S.Dismiss(itemID, mode)
    mode = mode == "ROUTE" and "ROUTE" or "QUEUE"
    List()[itemID] = nil
    if mode == "QUEUE" then
        for recipeID, item in pairs(TB.char.wanted or {}) do
            local recipe = TB.Recipes.Find(recipeID)
            item = tonumber(item) or (recipe and TB.Recipes.TeachingItem(recipe))
            if item == itemID then TB.char.wanted[recipeID] = nil end
        end
    end
    local _, byID = Collect(mode)
    local need = byID[itemID] and byID[itemID].need or 0
    Hidden(mode)[itemID] = need > 0 and need or nil
    Changed()
end

-- CLEAR LIST empties the manual list, nothing else.
function S.ClearList()
    wipe(List())
    Changed()
end

function S.CanClear()
    return next(List()) ~= nil
end

function S.ListCount()
    local n = 0
    for _ in pairs(List()) do n = n + 1 end
    return n
end

----------------------------------------------------------------------
-- Merchant
----------------------------------------------------------------------
-- info = C_MerchantFrame.GetItemInfo(index) -> state; LIMITED stock is bought too, capped at what is listed.
local function Buyable(info)
    if not info or not info.isPurchasable then return "NOT_SOLD" end
    if info.hasExtendedCost or info.currencyID then return "SPECIAL" end
    if (info.price or 0) <= 0 or info.numAvailable == 0 then return "NOT_SOLD" end
    return info.numAvailable < 0 and "AVAILABLE" or "LIMITED"
end
S.Buyable = Buyable

local function MerchantIndex()
    local byID = {}
    if not merchantOpen then return byID end
    for index = 1, GetMerchantNumItems() do
        local id = GetMerchantItemID(index)
        local info = id and C_MerchantFrame.GetItemInfo(index)
        if info and not byID[id] then
            info.index = index
            info.stackCount = math.max(1, tonumber(info.stackCount) or 1)
            byID[id] = info
        end
    end
    return byID
end

local function Remember(byID, wanted)
    local memory = TB.db.merchant
    for id in pairs(wanted) do
        local info = byID[id]
        local state = info and Buyable(info)
        if state == "AVAILABLE" or state == "LIMITED" then
            local old = memory[id]
            local limited = (state == "AVAILABLE" or (old and old.limited == "u")) and "u" or true
            memory[id] = { p = info.price / info.stackCount, limited = limited, t = time() }
        end
    end
end

-- -> "VENDOR"|"AH", copper per unit (nil when no price is known). The vendor wins only when it is not dearer and its
-- stock is not limited; a limited vendor is the last resort.
-- merchant: the index S.Rows already read (one merchant read per paint, not per row).
function S.BestSource(itemID, merchant)
    local vendor = (merchant or MerchantIndex())[itemID]
    local unit, limited
    local state = vendor and Buyable(vendor)
    if state == "AVAILABLE" or state == "LIMITED" then
        unit, limited = vendor.price / vendor.stackCount, state == "LIMITED"
    elseif TB.db.merchant[itemID] then
        unit, limited = TB.db.merchant[itemID].p, TB.db.merchant[itemID].limited ~= "u"
    end
    -- the guide's rule (Guide.BuysFromVendor), also for the open merchant and vendor tools (no single-NPC flag): the
    -- database knowing unlimited supply makes it vendor goods
    if limited and TB.Auction and TB.Auction.VendorUnit then
        local listed, single = TB.Auction.VendorUnit(itemID)
        if listed and single ~= true then limited = false end
    end
    local ah, source
    if TB.Auction and TB.Auction.UnitPrice then ah, source = TB.Auction.UnitPrice(itemID) end
    if source == "VENDOR" then ah = nil end -- a vendor-price fallback is not an AH offer
    -- unlimited vendor goods are bought at the vendor even when the AH is a few copper cheaper
    if unit and not limited then return "VENDOR", unit end
    if ah then return "AH", ah end
    if unit then return "VENDOR", unit end
    return nil
end

-- -> units in this character's bank snapshot, "5 on Name, ..." for alts (nil when none); missing stays bag-based.
function S.Elsewhere(itemID)
    local bank = TB.BankCount and TB.BankCount(itemID) or 0
    local alts
    if TB.AltCount then
        local total, text = TB.AltCount(itemID)
        if (tonumber(total) or 0) > 0 then alts = text end
    end
    return bank, alts
end

local function VendorColumn(info)
    if not merchantOpen then return { state = "CLOSED" } end
    local state = Buyable(info)
    return { state = state, unit = (state == "AVAILABLE" or state == "LIMITED") and info.price / info.stackCount or nil,
        stack = info and info.stackCount }
end

----------------------------------------------------------------------
-- Rows
----------------------------------------------------------------------
local function Row(rows, byID, id, need, source)
    local row = byID[id]
    if not row then
        row = { id = id, need = 0, recipes = {} }
        byID[id] = row
        rows[#rows + 1] = row
    end
    row.need = row.need + need
    if source then row.recipes[#row.recipes + 1] = source end
    return row
end

-- The needs of a mode before hiding and live counts -> rows, byID.
Collect = function(mode)
    local rows, byID = {}, {}
    if mode == "ROUTE" then
        local prof = TB.char.profession
        if prof and TB.Guide and TB.Guide.Materials then
            local skill = TB.Recipes.Skill(prof)
            for _, material in ipairs(TB.Guide.Materials(prof, skill, nil, nil, true) or {}) do
                if material.id and (material.count or 0) > 0 then Row(rows, byID, material.id, material.count) end
            end
        end
    else
        local need, made, _, from = TB.Queue.Expand(TB.char.queue, true) -- undecided intermediates stay listed
        for id, units in pairs(need) do
            local left = units - (made[id] or 0)
            if left > 0 then
                local row = Row(rows, byID, id, left)
                for source in pairs(from[id] or {}) do row.recipes[#row.recipes + 1] = source end
                table.sort(row.recipes)
            end
        end
        for recipeID, item in pairs(TB.char.wanted) do
            local recipe = TB.Recipes.Find(recipeID)
            -- older entries may hold true instead of the item id
            item = tonumber(item) or (recipe and TB.Recipes.TeachingItem(recipe))
            if item then Row(rows, byID, item, 1, recipe and recipe.name or tostring(recipeID)) end
        end
        -- Tools (rods, hammers) are not consumed: one unit per missing tool category, never one per craft.
        local seen = {}
        for _, entry in ipairs(TB.char.queue) do
            local recipe = TB.Recipes.Find(entry.id)
            if recipe and recipe.learned ~= false and TB.Recipes.MissingTools then
                for _, tool in ipairs(TB.Recipes.MissingTools(recipe) or {}) do
                    local id = tool.items and tool.items[1]
                    if id and not seen[tool.cat or id] then
                        seen[tool.cat or id] = true
                        local row = Row(rows, byID, id, 1, recipe.name)
                        row.tool = true
                        row.bop = TB.TOOL_BOP and TB.TOOL_BOP[id] or nil
                        row.note = row.bop and L["Craft it yourself (bind on pickup)"] or nil
                    end
                end
            end
        end
        for id, entry in pairs(List()) do
            -- bags used up since the order lower its base (BAG_UPDATE_DELAYED keeps it at the lowest count)
            local row = Row(rows, byID, id, entry.count + math.min(tonumber(entry.base) or 0, TB.BagCount(id)))
            row.manual = (row.manual or 0) + entry.count
            for _, label in ipairs(entry.labels or {}) do row.recipes[#row.recipes + 1] = label end
        end
    end
    return rows, byID
end

local essences = TB.ESSENCES

local function EssenceTree(row, byID, merchant, planMode, reserved)
    local swap = essences[row.id]
    local id = swap.id
    -- Reserve direct requirements first, including rows already covered and later hidden.
    local direct = byID[id] and byID[id].need or 0
    local free = TB.BagCount(id) - (reserved[id] or 0) - direct
    local mail = TB.Auction and TB.Auction.InMail and TB.Auction.InMail(id) or 0
    local bank = S.Elsewhere(id)
    local pendingUnits = Pending(id)
    local batches = math.min(math.floor(math.max(0, free) / swap.per), math.ceil(row.toBuy / swap.yield))
    row.fromBags = batches * swap.yield
    row.missing = math.max(0, row.missing - row.fromBags)
    row.toBuy = math.max(0, row.toBuy - row.fromBags)
    row.covered = row.missing == 0 and row.inMail == 0 and row.pending == 0
    local need = math.ceil(row.toBuy / swap.yield) * swap.per
    local used = batches * swap.per
    local child = { id = id, name = TB.ItemName(id), parent = row, per = swap.per, need = need,
        have = math.max(0, free - used), vendor = VendorColumn(merchant[id]) }
    child.missing = math.max(0, need - child.have)
    local function take(units)
        local spare = math.max(0, free + units) - math.max(0, free)
        free = free + units
        local n = math.min(child.toBuy, spare)
        child.toBuy = child.toBuy - n
        return n
    end
    child.toBuy = child.missing
    child.inMail = take(mail)
    child.pending = take(pendingUnits)
    child.inBank = take(bank)
    if TB.Auction and TB.Auction.AHPrice then
        local unit, _, age = TB.Auction.AHPrice(id)
        child.ahUnit, child.ahAge = unit, age
    end
    child.best, child.bestUnit = S.BestSource(id, merchant)
    row.essence, row.craft = swap, { child }
    local choice = TB.char.prepChoice and TB.char.prepChoice[row.id]
    local branch = choice and string.upper(choice) or planMode[row.id]
    if not branch then
        local cheaper = child.bestUnit and (not row.bestUnit or child.toBuy * child.bestUnit < row.toBuy * row.bestUnit)
        branch = (child.toBuy == 0 or cheaper) and "CRAFT" or "BUY"
    end
    row.branch = branch
end

local function Tree(row, merchant, planMode, reserved)
    local maker, yield
    if TB.Recipes.MakerOf then maker, yield = TB.Recipes.MakerOf(row.id) end
    if not (maker and type(maker.reagents) == "table" and #maker.reagents > 0) then return end
    yield = math.max(1, tonumber(yield) or 1)
    -- only as many bag crafts as the row misses (review 2026-12-04: uncapped, they reserved bag units for nothing)
    local crafts = math.min(TB.Recipes.Craftable and TB.Recipes.Craftable(maker) or 0, math.ceil(row.missing / yield))
    row.fromBags = crafts * yield
    row.missing = math.max(0, row.missing - row.fromBags)
    local how = TB.char.prepChoice and TB.char.prepChoice[row.id]
    if not how and planMode[row.id] then how = planMode[row.id] == "CRAFT" and "craft" or "buy" end
    if not how and TB.Auction and TB.Auction.CraftCost then how = select(2, TB.Auction.CraftCost(row.id)) end
    row.branch = how == "craft" and "CRAFT" or "BUY"
    -- the children cover what is still open after mail, vendor buys on the way and the bank
    local open = math.max(0, row.missing - row.inMail - row.pending)
    open = math.max(0, open - math.min(tonumber(row.bank) or 0, open))
    row.craft = {}
    for _, reagent in ipairs(maker.reagents) do
        local per = tonumber(reagent.count) or 0
        reserved[reagent.id] = (reserved[reagent.id] or 0) + crafts * per
        -- shortcut: a reagent shared by two trees counts its spare bag units in both (direct rows of it subtract every
        -- tree's bag crafts); split them between trees if that shows up
        local child = { id = reagent.id, parent = row, per = per, name = TB.ItemName(reagent.id),
            need = math.ceil(open / yield) * per, have = math.max(0, TB.BagCount(reagent.id) - crafts * per) }
        child.missing = math.max(0, child.need - child.have)
        child.toBuy = child.missing
        child.vendor = VendorColumn(merchant[child.id])
        if TB.Auction and TB.Auction.AHPrice then child.ahUnit, _, child.ahAge = TB.Auction.AHPrice(child.id) end
        child.best, child.bestUnit = S.BestSource(child.id, merchant)
        row.craft[#row.craft + 1] = child
    end
end

-- What a plan buys: a row, or the reagent rows of an intermediate whose craft branch is chosen.
-- One entry per item id: a direct row and a craft-branch child (or two trees) of the same item add up (review
-- 2026-12-04: the vendor bought too little, the export wrote two lines).
local function BuyUnits(rows)
    local list, byID = {}, {}
    for _, row in ipairs(rows or {}) do
        for _, unit in ipairs(row.craft and row.branch == "CRAFT" and row.craft or { row }) do
            local merged = byID[unit.id]
            if merged then
                merged.toBuy = (merged.toBuy or 0) + (unit.toBuy or 0)
            else
                merged = setmetatable({ toBuy = unit.toBuy }, { __index = unit })
                byID[unit.id] = merged
                list[#list + 1] = merged
            end
        end
    end
    return list
end
S.BuyUnits = BuyUnits

function S.Rows(mode, all)
    local rows, byID = Collect(mode)
    local hidden = Hidden(mode == "ROUTE" and "ROUTE" or "QUEUE")
    for i = #rows, 1, -1 do
        local mark = hidden[rows[i].id]
        if mark ~= nil and rows[i].need <= (tonumber(mark) or 0) then table.remove(rows, i) end
    end
    local merchant = MerchantIndex()
    local planMode, reserved = {}, {}
    local plan = TB.Auction and TB.Auction.Plan and TB.Auction.Plan()
    for _, p in ipairs(plan and plan.rows or {}) do
        if p.craft and not p.parent then planMode[p.id] = p.mode end
    end
    for _, row in ipairs(rows) do
        row.name = TB.ItemName(row.id)
        row.have = TB.BagCount(row.id)
        row.missing = math.max(0, row.need - row.have)
        row.inMail = TB.Auction and TB.Auction.InMail and TB.Auction.InMail(row.id) or 0
        row.pending = Pending(row.id)
        row.bank, row.alts = S.Elsewhere(row.id)
        if not essences[row.id] then Tree(row, merchant, planMode, reserved) end
    end
    for _, row in ipairs(rows) do
        -- bag units a tree crafts from are not this direct row's any more (review 2026-12-04: both counted them)
        if (reserved[row.id] or 0) > 0 then
            row.have = math.max(0, row.have - reserved[row.id])
            row.missing = math.max(0, row.need - row.have - (row.fromBags or 0))
        end
        row.inBank = math.min(tonumber(row.bank) or 0, math.max(0, row.missing - row.inMail - row.pending))
        -- BOP tools cannot be bought: the line stays (with its note) but no AH/vendor plan picks it up
        row.toBuy = row.bop and 0 or math.max(0, row.missing - row.inMail - row.pending - row.inBank)
        row.covered = row.missing == 0 and row.inMail == 0 and row.pending == 0
        row.vendor = VendorColumn(merchant[row.id])
        if TB.Auction and TB.Auction.AHPrice then
            local unit, _, age = TB.Auction.AHPrice(row.id)
            row.ahUnit, row.ahAge = unit, age -- age: stored scan prices can be days old
        end
        row.best, row.bestUnit = S.BestSource(row.id, merchant)
    end
    for _, row in ipairs(rows) do
        if essences[row.id] then EssenceTree(row, byID, merchant, planMode, reserved) end
    end
    if not all then
        for i = #rows, 1, -1 do if rows[i].covered then table.remove(rows, i) end end
    end
    table.sort(rows, function(a, b)
        local an, bn = tostring(a.name or ""), tostring(b.name or "")
        if an ~= bn then return an < bn end
        return a.id < b.id
    end)
    return rows
end

function S.ExportText(mode)
    local rows = {}
    for _, row in ipairs(BuyUnits(S.Rows(mode))) do
        if (row.toBuy or 0) > 0 then rows[#rows + 1] = row end
    end
    table.sort(rows, function(a, b) if a.toBuy ~= b.toBuy then return a.toBuy > b.toBuy end return a.id < b.id end)
    local lines, entries = {}, {}
    for _, row in ipairs(rows) do
        local name = row.name or tostring(row.id)
        local vendor = row.best == "VENDOR"
        lines[#lines + 1] = string.format("%dx %s%s", row.toBuy, name, vendor and (" " .. L["(vendor)"]) or "")
        if not vendor then entries[#entries + 1] = string.format('"%s";;;;;;;;;;;#;;%d', name, row.toBuy) end
    end
    return table.concat(lines, "\n"), #entries > 0 and ("Toolbox^" .. table.concat(entries, "^")) or ""
end

----------------------------------------------------------------------
-- Vendor buying: plan first (the page shows items, units, cost, total and money left), buy on the review click.
-- shortcut: partial bundles are rounded up to whole bundles; switch to unit buys once a live buy shows how the
-- client charges a partial bundle.
----------------------------------------------------------------------
function S.VendorPlan(rows)
    local plan = { items = {}, total = 0, money = GetMoney() }
    local merchant = MerchantIndex()
    -- the chosen craft branch's reagents too (wave 8: thread for a bolt you craft is bought at the vendor)
    for _, row in ipairs(BuyUnits(rows)) do
        local info = merchant[row.id]
        local state = info and Buyable(info)
        if (row.toBuy or 0) > 0 and (state == "AVAILABLE" or state == "LIMITED") then
            local bundles = math.ceil(row.toBuy / info.stackCount)
            if state == "LIMITED" then bundles = math.min(bundles, info.numAvailable) end
            bundles = math.min(bundles, math.floor((plan.money - plan.total) / info.price))
            if bundles > 0 then
                local cost = bundles * info.price
                plan.items[#plan.items + 1] = { id = row.id, index = info.index, units = bundles * info.stackCount,
                    cost = cost, pending = Pending(row.id) }
                plan.total = plan.total + cost
            end
        end
    end
    return plan
end

-- Click only. Re-finds each item by id (the merchant list may have changed), buys in max-stack chunks and records
-- the units as pending. -> ok, units, copper
function S.VendorBuy(plan)
    if not merchantOpen then
        TB.Print(L["Open a merchant first."])
        return false, 0, 0
    end
    local merchant = MerchantIndex()
    local units, spent = 0, 0
    for _, item in ipairs(plan and plan.items or {}) do
        local info = merchant[item.id]
        local outstanding = Pending(item.id)
        -- units bought since this plan was made (a second click on the same review) are not bought again
        local buy = info and item.units - math.max(0, outstanding - (item.pending or 0))
        local state = info and Buyable(info)
        if buy and buy > 0 and (state == "AVAILABLE" or state == "LIMITED") then
            local stack = info.stackCount
            local maxStack = tonumber(GetMerchantItemMaxStack(info.index)) or 0
            maxStack = maxStack >= stack and maxStack - maxStack % stack or buy -- whole bundles per call
            local sent = 0
            while sent < buy do
                local chunk = math.min(buy - sent, maxStack)
                BuyMerchantItem(info.index, chunk)
                sent = sent + chunk
            end
            pending[item.id] = { units = outstanding + sent, base = TB.BagCount(item.id),
                expires = GetTime() + PENDING_TIMEOUT, at = GetTime() }
            units = units + sent
            spent = spent + math.ceil(sent / info.stackCount) * info.price
        end
    end
    if units > 0 then
        TB.Print(string.format(L["Requested %d vendor items for %s."], units, TB.MoneyText(spent)))
    else
        TB.Print(L["This merchant sells none of the missing materials for gold."])
    end
    Changed()
    return units > 0, units, spent
end

-- The one merchant flag (ShoppingPage reads it; set by MERCHANT_SHOW before the page's own handler, TOC order).
function S.IsMerchantOpen()
    return merchantOpen
end

TB.On("MERCHANT_SHOW", function()
    merchantOpen = true
    local wanted = {}
    for _, row in ipairs(S.Rows("QUEUE")) do wanted[row.id] = true end
    Remember(MerchantIndex(), wanted)
    Changed()
end)
TB.On("MERCHANT_CLOSED", function() merchantOpen = false Changed() end)
TB.On("MERCHANT_UPDATE", Changed)

TB.On("BAG_UPDATE_DELAYED", function()
    local now, changed = GetTime(), false
    for id, p in pairs(pending) do
        -- only a fully arrived buy ends: BuyMerchantItem chunks land one bag update at a time, and a cleared rest
        -- re-offered BUY for units still on their way; the timeout stays the fallback
        if now > (p.at or 0) and (TB.BagCount(id) - p.base >= p.units or now > p.expires) then
            pending[id] = nil changed = true
        end
    end
    local list = TB.char.shopping
    if list and next(list) then
        local _, byID = Collect("QUEUE")
        for id, entry in pairs(List()) do
            local bags = TB.BagCount(id)
            if bags < (tonumber(entry.base) or 0) then entry.base = bags end
            local need = byID[id] and byID[id].need or entry.count
            if bags >= need then list[id] = nil changed = true end
        end
    end
    if changed then Changed() end
end)
-- the queue's need moves with crafts and edits: hide marks follow it down
TB.Listen("QUEUE_CHANGED", function() TrimHidden("QUEUE") end)
