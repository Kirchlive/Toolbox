----------------------------------------------------------------------
-- Toolbox - Purchase plan panel (TB.PurchasePanel; TB.AuctionDialog stays as the old name)
-- One panel in the SHOPPING tab that detaches into its own window like the crafting queue
-- (TB.Detach). Modes: AH (the Auction House plan: vendor column, red × per material, craft variant rows, a row click
-- switches the variant), VENDOR (what BUY buys at the open merchant) and LIST (the shopping list with bag, vendor and
-- AH columns). One column table per mode drives header and rows; the main button always names what its next click
-- does, and nothing is bought without that click (TB.Auction, TB.Shopping.VendorBuy).
----------------------------------------------------------------------
local TB = Toolbox
local L = TB.L
local C = TB.COLORS

TB.AuctionDialog = {}
local D = TB.AuctionDialog
TB.PurchasePanel = D -- the same table: Panel/Ensure/SetHost/Docked/DockHint/Refresh/Mode/Window
local dialog

local ROW_HEIGHT, ROW_STEP, INDENT = 37, 41, 20
-- right = where the column's numbers (and its header) end inside a row; name = the name column's width
local COLUMNS = {
    AH = { name = 215, status = { 690, 809 },
        { key = "needed", title = L["NEEDED"], right = 285, width = 55 },
        { key = "found", title = L["FOUND"], right = 350, width = 55 },
        { key = "vendor", title = L["VENDOR"], right = 455, width = 95 },
        { key = "avg", title = L["Ø PRICE"], right = 560, width = 95 },
        { key = "cost", title = L["EST. COST"], right = 665, width = 95 } },
    VENDOR = { name = 380,
        { key = "units", title = L["UNITS"], right = 520, width = 70 },
        { key = "each", title = L["EACH"], right = 660, width = 130 },
        { key = "cost", title = L["COST"], right = 800, width = 130 } },
    LIST = { name = 200,
        { key = "need", title = L["NEEDED"], right = 270, width = 60 },
        { key = "bags", title = L["IN BAGS"], right = 335, width = 60 },
        { key = "missing", title = L["MISSING"], right = 405, width = 65 },
        { key = "supply", title = L["SUPPLY"], right = 545, width = 140 },
        { key = "vendor", title = L["VENDOR"], right = 680, width = 120 }, -- "VENDOR CLOSED" is 114 wide (unwrapped)
        { key = "ah", title = L["AH PRICE"], right = 800, width = 110 } },
}
-- the offsets above are for rows 851 wide; a wider panel spreads them, a narrower one down to the
-- docked SHOPPING tab's 751-px rows
local BASE_ROW_WIDTH, MIN_ROW_WIDTH = 851, 751

local function Spread(x) return math.floor(x * (dialog and dialog.spread or 1) + 0.5) end
-- a changed main button ignores clicks this long, so the second click of a double click never confirms what the first
-- one only asked for; a higher price waits longer
local ARM, ARM_ACCEPT = 0.5, 1

-- the info texts 2 px larger
local function Info(label)
    local extra = type(label.tbExtra) == "number" and label.tbExtra or 0
    if TB.UI.SetLabelExtra then TB.UI.SetLabelExtra(label, extra + 2) end
    return label
end

local function SetColor(label, key)
    local c = C[key] or C.muted
    label:SetTextColor(c[1], c[2], c[3], c[4] or 1)
end

local function ListMode() return TB.db.view.shoppingMode == "ROUTE" and "ROUTE" or "QUEUE" end
-- what BUY buys at the open merchant: the queue list's missing materials it sells (vendor buying is queue-list only)
local function VendorPlan()
    return TB.Shopping.IsMerchantOpen() and TB.Shopping.VendorPlan(TB.Shopping.Rows("QUEUE")) or nil
end

-- AH while a plan of this visit exists, VENDOR while a merchant sells missing queue materials, else LIST
function D.Mode()
    if TB.Auction.Plan() then return "AH" end
    local plan = VendorPlan()
    if plan and #plan.items > 0 then return "VENDOR", plan end
    return "LIST"
end

----------------------------------------------------------------------
-- LIST rows (moved from the SHOPPING page, 2026-11-25): vendor state, AH cell, intermediates, tooltip
----------------------------------------------------------------------
local VENDOR_TEXT = { AVAILABLE = L["AVAILABLE"], LIMITED = L["LIMITED STOCK"], SPECIAL = L["SPECIAL COST"],
    NOT_SOLD = L["NOT SOLD"], CLOSED = L["VENDOR CLOSED"] }
local VENDOR_COLOR = { AVAILABLE = "good", LIMITED = "warning", SPECIAL = "warning", NOT_SOLD = "muted", CLOSED = "muted" }
local STALE = 86400 -- a stored scan price older than a day is shown without the accent colour

local function Age(seconds)
    if seconds < 3600 then return string.format(L["%d min"], math.floor(seconds / 60)) end
    if seconds < 172800 then return string.format(L["%d h"], math.floor(seconds / 3600)) end
    return string.format(L["%d d"], math.floor(seconds / 86400))
end

-- AH column: lowest stored unit x amount to buy, else Auction's status for the item
local function AuctionCell(row)
    if (row.toBuy or 0) <= 0 then return "-", "muted" end
    if row.ahUnit then return TB.MoneyText(row.ahUnit * row.toBuy), (row.ahAge or 0) > STALE and "text" or "accent" end
    local status = TB.Auction.ItemStatus(row.id)
    if not status then return L["NOT SCANNED"], "muted" end
    return TB.Auction.STATUS[status][1], TB.Auction.STATUS[status][2]
end

-- SUPPLY (source model): units listed now, units off the AH per day (cancels count too, never "sold") and the price
-- trend as an arrow; nothing when the market data does not know the item
local function SupplyCell(id)
    local M = TB.Market
    if not M then return "-" end
    local listed = M.Listed and M.Listed(id) or 0
    local perDay = M.SoldPerDay and M.SoldPerDay(id)
    local trend = M.Trend and M.Trend(id)
    local main = listed > 0 and string.format(L["%d listed"], listed) or "-"
    local sub
    if perDay then sub = string.format(L["~%s/day off AH"], perDay >= 10 and tostring(math.floor(perDay + 0.5)) or string.format("%.1f", perDay)) end
    local change = trend and tonumber(trend.perDay)
    if change and math.abs(change) >= 0.03 then -- under 3 % a day is no trend (source rule)
        local arrow = string.format("%s%d%%", change > 0 and "▲" or "▼", math.floor(math.abs(change) * 100 + 0.5))
        sub = sub and (sub .. " " .. arrow) or arrow
    end
    return main, sub
end

local function Maker(id)
    local recipe = TB.Recipes.MakerOf(id)
    return recipe and recipe.learned ~= false and recipe or nil
end
local PREP_NEXT = { auto = "buy", buy = "craft", craft = "auto" }
local PREP_TEXT = { auto = L["cheaper of buy and craft"], buy = L["BUY"], craft = L["CRAFT"] }
local function CyclePrep(id)
    local choice = PREP_NEXT[TB.char.prepChoice[id] or "auto"]
    TB.char.prepChoice[id] = choice ~= "auto" and choice or nil
    TB.Send("SHOPPING_CHANGED")
end

-- bags column: live bag count, "+N" for units in this character's bank and on alts (hint only)
local function BagsText(id, have)
    local extra = TB.BankCount(id) + (TB.AltCount(id))
    return extra > 0 and string.format("%d +%d", have, extra) or tostring(have)
end

local function ListTooltip(row, data)
    local c, tip = TB.COLORS, TB.UI.ItemTooltip() -- no comparison tooltips (recipe items are listed too)
    tip:SetOwner(row, "ANCHOR_RIGHT")
    tip:SetHyperlink("item:" .. data.id)
    tip:AddLine(string.format(L["Required: %d"], data.need), c.warning[1], c.warning[2], c.warning[3])
    if (data.inMail or 0) > 0 then
        tip:AddLine(string.format(L["Bought, waiting in the mailbox: %d"], data.inMail), c.accent[1], c.accent[2], c.accent[3])
    end
    if #(data.recipes or {}) > 0 then
        tip:AddLine(L["Needed for: "] .. table.concat(data.recipes, ", "), c.accent[1], c.accent[2], c.accent[3], true)
    end
    if data.vendor and data.vendor.unit then
        tip:AddLine(string.format(L["Vendor price: %s each"], TB.MoneyText(data.vendor.unit)), c.good[1], c.good[2], c.good[3])
    end
    if data.vendor and (data.vendor.stack or 1) > 1 then
        tip:AddLine(string.format(L["Sold in bundles of %d"], data.vendor.stack), c.good[1], c.good[2], c.good[3])
    end
    if data.ahUnit then
        local text = data.ahAge and string.format(L["Auction House lowest unit: %s (%s ago)"], TB.MoneyText(data.ahUnit), Age(data.ahAge))
            or string.format(L["Auction House lowest unit: %s"], TB.MoneyText(data.ahUnit))
        tip:AddLine(text, c.text[1], c.text[2], c.text[3])
    end
    local bank = TB.BankCount(data.id)
    local _, altText = TB.AltCount(data.id)
    if bank > 0 then tip:AddLine(string.format(L["In your bank: %d"], bank), c.accent[1], c.accent[2], c.accent[3]) end
    if altText then tip:AddLine(L["On alts: "] .. altText, c.accent[1], c.accent[2], c.accent[3], true) end
    local source, unit
    if TB.Shopping.BestSource then source, unit = TB.Shopping.BestSource(data.id) end
    if source and unit then
        tip:AddLine(string.format(L["Best source: %s, %s each"], source == "VENDOR" and L["VENDOR"] or L["AUCTION HOUSE"],
            TB.MoneyText(unit)), c.good[1], c.good[2], c.good[3])
    end
    if data.essence then
        local swap = data.essence
        tip:AddLine(string.format("%d × %s → %d × %s", swap.per, TB.ItemName(swap.id), swap.yield, data.name),
            c.accent[1], c.accent[2], c.accent[3], true)
        tip:AddLine(string.format(L["Intermediate: %s"], PREP_TEXT[TB.char.prepChoice[data.id] or "auto"]))
    elseif Maker(data.id) then
        tip:AddLine(string.format(L["Intermediate: %s"], PREP_TEXT[TB.char.prepChoice[data.id] or "auto"]), c.text[1], c.text[2], c.text[3])
        tip:AddLine(L["Click: open the recipe  •  Right-click: buy / craft / cheaper"], c.muted[1], c.muted[2], c.muted[3], true)
    end
    tip:Show()
end

----------------------------------------------------------------------
-- Rows: one widget for every mode; a mode's column table decides which cells show
----------------------------------------------------------------------
local function CellOf(row, key)
    local cell = row.cells[key]
    if cell then return cell end
    local main = TB.UI.Label(row, 9, C.text, "RIGHT")
    local sub = Info(TB.UI.Label(row, 8, C.muted, "RIGHT"))
    main:SetWordWrap(false)
    sub:SetWordWrap(false)
    cell = { main = main, sub = sub }
    row.cells[key] = cell
    return cell
end

local function RowClick(self, button)
    local data = self.data
    if not data then return end
    if button == "LeftButton" and TB.InsertLink(data.id) then return end
    if self.mode == "AH" then
        -- a click picks the variant: the material = buy it, one of its craft rows = craft it from the bought reagents
        if data.parent then TB.Auction.ChooseVariant(data.parent.id, "CRAFT")
        elseif data.craft then TB.Auction.ChooseVariant(data.id, "BUY") end
        return
    end
    if self.mode == "LIST" and data.essence then
        if button == "RightButton" then CyclePrep(data.id) end
        return
    end
    local maker = self.mode == "LIST" and Maker(data.id)
    if not maker then return end
    if button == "RightButton" then CyclePrep(data.id) else TB.Window.ShowRecipe(maker.id) end
end

local function RemoveClick(button)
    local row = button:GetParent()
    local data = row.data
    if not data then return end
    if row.mode == "AH" then TB.Auction.Remove(data.id)
    else TB.Shopping.Dismiss(data.id, row.mode == "VENDOR" and "QUEUE" or ListMode()) end -- off this list
end

local function CreateRow(index)
    local row = CreateFrame("Frame", nil, dialog.scroll.content, "BackdropTemplate")
    row:SetHeight(ROW_HEIGHT)
    TB.UI.Backdrop(row, C.background, C.border) -- like the crafting queue rows
    row.icon = row:CreateTexture(nil, "ARTWORK")
    row.icon:SetSize(27, 27)
    row.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    row.name = TB.UI.Label(row, 9, C.text)
    row.name:SetPoint("LEFT", row.icon, "RIGHT", 7, 0)
    row.name:SetWordWrap(false)
    row.cells = {}
    row.remove = TB.UI.Button(row, "×", 20, 20, RemoveClick)
    row.remove:SetPoint("RIGHT", -6, 0)
    row.remove.textColor = C.danger -- the ✕ stays red
    if TB.UI.SetIcon then TB.UI.SetIcon(row.remove, TB.UI.CLOSE_ICON, 10) end
    row.status = Info(TB.UI.Label(row, 8, C.muted, "RIGHT"))
    row:EnableMouse(true)
    row:SetScript("OnMouseUp", RowClick)
    TB.UI.Hover(row, function(self)
        local data = self.data
        if not data then return end
        if self.mode == "LIST" then ListTooltip(self, data) return end
        local tip = TB.UI.ItemTooltip()
        tip:SetOwner(self, "ANCHOR_RIGHT")
        tip:SetItemByID(data.id)
        tip:Show()
    end, nil, function(self) return self.border end)
    dialog.rows[index] = row
    return row
end

-- Two-line cell: the value, and below it the average unit price when more than one unit is meant.
local function Cell(row, key, text, subText, color)
    local cell, column = CellOf(row, key), row.columns[key]
    local x = Spread(column.right) - column.width
    cell.main:SetWidth(column.width)
    cell.sub:SetWidth(column.width)
    cell.main:ClearAllPoints()
    cell.sub:ClearAllPoints()
    -- both lines are 15 high (measured 2026-12-12): 16 apart in the 37-high row, they no longer overlap
    cell.main:SetPoint("LEFT", x, subText and 8 or 0)
    cell.sub:SetPoint("LEFT", x, -8)
    cell.main:SetText(text)
    SetColor(cell.main, color or (key == "cost" and "warning" or "text"))
    cell.sub:SetText(subText or "")
    cell.sub:SetShown(subText ~= nil)
    cell.main:Show()
    row.used[key] = true
end

-- the mode's columns by key; cells of other modes hide
local function StartRow(row, mode, data, indent)
    row.mode, row.data, row.used, row.columns = mode, data, {}, {}
    for _, column in ipairs(COLUMNS[mode]) do row.columns[column.key] = column end
    row.icon:ClearAllPoints()
    row.icon:SetPoint("LEFT", 5 + (indent or 0), 0)
    row.icon:SetTexture(TB.ItemIcon(data.id))
    row.name:SetWidth(Spread(COLUMNS[mode].name) - (indent or 0))
    row:SetAlpha(1)
    row.status:Hide()
    row.border = C.border
end

local function EndRow(row)
    for key, cell in pairs(row.cells) do
        if not row.used[key] then cell.main:Hide() cell.sub:Hide() end
    end
    row:SetBackdropBorderColor(row.border[1], row.border[2], row.border[3], row.border[4] or 1)
end

-- What qty units of a searched item cost, cheapest first, for the variant the plan does not buy (item.cost covers only
-- the bought one). shortcut: Auction.lua's Price is file-local; this repeats its commodity walk and takes item
-- listings by unit price (Price's greedy per still-needed unit) - same result for Forever's single-item auctions.
local function Estimate(item, qty)
    local units, cost = 0, 0
    if qty <= 0 then return 0, 0 end
    if item.kind == "C" then
        for _, tier in ipairs(item.tiers or {}) do
            local take = math.min(tier.qty, qty - units)
            units, cost = units + take, cost + take * tier.unit
            if units >= qty then break end
        end
        return units, cost
    end
    local listings = {}
    for i, listing in ipairs(item.listings or {}) do listings[i] = listing end
    table.sort(listings, function(a, b) return a.buyout / a.qty < b.buyout / b.qty end)
    for _, listing in ipairs(listings) do
        if units >= qty then break end
        units, cost = units + listing.qty, cost + listing.buyout
    end
    return units, cost
end

local function PaintAHRow(row, data, plan)
    local item = data.item
    StartRow(row, "AH", data, data.parent and INDENT or 0)
    local status = COLUMNS.AH.status
    row.status:ClearAllPoints()
    row.status:SetPoint("LEFT", Spread(status[1]), 0)
    row.status:SetPoint("RIGHT", row.remove, "LEFT", -6, 0)
    row.status:Show()
    row.name:SetText(TB.ItemName(data.id))
    row.name:SetTextColor(C.text[1], C.text[2], C.text[3], 1)
    -- the variant not bought (the dearer one unless the player picked it) greys once the prices are in (player
    -- 2026-12-12); while the search runs every row shows in full colour
    row:SetAlpha(data.skip and not plan.scanning and 0.45 or 1)
    -- live rows show the item's net amount like FOUND and EST. COST; skipped rows keep their own figure and what that
    -- figure would cost from the same search, so both variants of a tree show complete data
    local needed = data.skip and (data.parent and data.need or data.missing) or item.missing
    local found, cost = item.planned or 0, item.cost or 0
    if data.skip then found, cost = Estimate(item, needed) end
    Cell(row, "needed", tostring(needed))
    Cell(row, "found", tostring(found))
    local count = math.max(needed, 1)
    if item.vendorUnit then
        Cell(row, "vendor", TB.MoneyText(math.ceil(item.vendorUnit * count)),
            count > 1 and ("Ø " .. TB.MoneyText(math.ceil(item.vendorUnit))) or nil)
    else
        Cell(row, "vendor", "-")
    end
    if cost > 0 and found > 0 then
        Cell(row, "avg", TB.MoneyText(math.floor(cost / found + 0.5)), nil, "warning")
        Cell(row, "cost", TB.MoneyText(cost))
    else
        Cell(row, "avg", "-")
        Cell(row, "cost", "-")
    end
    local text = TB.Auction.STATUS[TB.Auction.RowStatus(data)] or { "", "muted" }
    row.status:SetText(text[1])
    SetColor(row.status, text[2])
    row.remove:SetShown(not data.parent and not TB.Auction.ItemBusy(item))
    row.border = item.state == "DONE" and C.accent or C.border
    EndRow(row)
end

local function PaintVendorRow(row, item)
    StartRow(row, "VENDOR", item)
    row.name:SetText(TB.ItemName(item.id))
    row.name:SetTextColor(TB.QualityColor(TB.ItemQuality(item.id)))
    Cell(row, "units", "x" .. tostring(item.units))
    Cell(row, "each", string.format(L["%s each"], TB.MoneyText(item.cost / item.units)), nil, "muted")
    Cell(row, "cost", TB.MoneyText(item.cost))
    row.remove:Show()
    EndRow(row)
end

local function PaintListRow(row, data)
    -- intermediate and reagents in full colour with their prices, like every other material; only
    -- the AH plan greys the variant it does not buy
    StartRow(row, "LIST", data, data.parent and INDENT or 0)
    local name = data.name or TB.ItemName(data.id)
    local swap = data.parent and data.parent.essence
    if swap then name = string.format("%s (%d → %d)", name, swap.per, swap.yield) end
    row.name:SetText(name)
    row.name:SetTextColor(TB.QualityColor(TB.ItemQuality(data.id)))
    Cell(row, "need", tostring(data.need))
    Cell(row, "bags", BagsText(data.id, data.have or 0))
    if (data.missing or 0) <= 0 then
        Cell(row, "missing", L["READY"], nil, "good")
    elseif (data.toBuy or 0) <= 0 and (data.inMail or 0) > 0 then
        Cell(row, "missing", string.format(L["IN MAIL %d"], data.inMail), nil, "accent")
    elseif (data.toBuy or 0) <= 0 and (data.inBank or 0) > 0 then
        Cell(row, "missing", string.format(L["IN BANK %d"], data.inBank), nil, "accent")
    else
        Cell(row, "missing", tostring(data.toBuy or data.missing), nil, "warning")
    end
    local supply, supplySub = SupplyCell(data.id)
    Cell(row, "supply", supply, supplySub, "muted")
    local state = data.vendor and data.vendor.state
    Cell(row, "vendor", VENDOR_TEXT[state] or state or "-", nil, VENDOR_COLOR[state] or "muted")
    local text, color = AuctionCell(data)
    Cell(row, "ah", text, nil, color)
    row.remove:SetShown(not data.parent) -- every material can be taken off the list; a tree goes whole
    EndRow(row)
end

local function ScanButton()
    local s = TB.Auction.ScanState()
    local label
    if s.reading then label = string.format(L["READING %d%%"], (s.total or 0) > 0 and math.floor((s.done or 0) / s.total * 100) or 0)
    elseif s.waiting then label = L["SCAN SENT..."]
    elseif s.cooldownLeft > 0 then label = string.format(L["SCAN ALL %d:%02d"], math.floor(s.cooldownLeft / 60), s.cooldownLeft % 60)
    else label = L["SCAN ALL"] end
    dialog.scanAll.label:SetText(label)
    TB.UI.SetEnabled(dialog.scanAll, s.ready and TB.Auction.IsOpen(),
        L["The Auction House allows one full scan per 15 minutes for all addons together."])
    dialog.scanInfo:SetText(s.age and string.format(L["Full scan %s ago"], Age(s.age)) or L["No full scan yet"])
    if (s.cooldownLeft > 0 or s.waiting or s.reading) and not dialog.ticking then
        dialog.ticking = true
        C_Timer.After(1, function()
            dialog.ticking = false
            if dialog:IsShown() then ScanButton() end -- only the countdown changes; the plan repaints on AUCTION_CHANGED
        end)
    end
end

-- Main button and status line: what the next click does, never a guess.
local function Footer(plan)
    ScanButton()
    local action, item = TB.Auction.NextAction()
    local quote, listing = item and item.quote, item and item.picked and item.picked[1]
    if action ~= dialog.action or item ~= dialog.actionItem or quote ~= dialog.shownQuote or listing ~= dialog.shownListing
        or plan.stale ~= dialog.stale then
        dialog.armedAt = GetTime() + (action == "ACCEPT" and ARM_ACCEPT or ARM)
    end
    dialog.action, dialog.actionItem, dialog.stale, dialog.shownQuote, dialog.shownListing = action, item, plan.stale, quote, listing
    local money = plan.money or 0
    local name = item and TB.ItemName(item.id) or ""
    local text, label, enabled, reason
    if plan.scanning then
        text = string.format(L["Searching the Auction House: %d of %d materials."], plan.done or 0, plan.count or 0)
        label, enabled = string.format(L["SEARCHING %d/%d"], plan.done or 0, plan.count or 0), false
    elseif plan.stale then
        text = plan.research and L["The listings changed since the search. Search the Auction House again for current prices."]
            or L["The shopping list changed. Search the Auction House again for current quantities and prices."]
        label, enabled = L["SEARCH AGAIN"], not TB.Auction.Busy()
    elseif action == "GET_PRICE" then
        local qty = math.min(item.planned, item.missing)
        text = item.error or string.format(L["Click to ask for the live price of %s. Nothing is bought yet."], name)
        label = string.format(L["SCAN %d"], qty) -- worded like SCAN ALL: the click reads the live price
        enabled, reason = money >= item.cost, L["You do not have enough money for this material."]
    elseif action == "BID" then
        local listing = item.picked[1]
        text = item.error or string.format(L["One click buys one auction of %s."], name)
        label = string.format(L["BUY AUCTION FOR %s"], TB.MoneyText(listing.buyout))
        enabled, reason = money >= listing.buyout, L["You do not have enough money for this material."]
    elseif action == "CONFIRM" then
        text = string.format(L["Live price for %s: %s. Click to buy."], name, TB.MoneyText(item.quote))
        label = string.format(L["BUY %d FOR %s"], item.quoteQty, TB.MoneyText(item.quote))
        enabled, reason = money >= item.quote, L["You do not have enough money for the quoted price."]
    elseif action == "ACCEPT" then
        text = string.format(L["The price of %s rose by %s to %s. Approve the new price to buy."], name,
            TB.MoneyText(item.quote - item.estimate), TB.MoneyText(item.quote))
        label = string.format(L["ACCEPT NEW PRICE %s"], TB.MoneyText(item.quote))
        enabled, reason = money >= item.quote, L["You do not have enough money for the quoted price."]
    elseif action == "WAIT" then
        text = item.error or (item.state == "QUOTING" and string.format(L["Checking the live price of %s..."], name))
            or string.format(L["Buying %s..."], name)
        label, enabled = L["WAITING..."], false
    elseif plan.spent > 0 then
        text = string.format(L["Plan complete. Spent %s. Collect the materials from your mailbox."], TB.MoneyText(plan.spent))
        label, enabled = L["DONE"], true
    else
        text, label, enabled = L["Nothing left to buy in this plan."], L["DONE"], true
    end
    dialog.status:SetText(text)
    dialog.primary.label:SetText(label)
    TB.UI.SetEnabled(dialog.primary, enabled, reason)
    if plan.spent > 0 and not action and not plan.scanning then
        dialog.total:SetText(string.format(L["ACTUAL TOTAL  %s"], TB.MoneyText(plan.spent)))
        SetColor(dialog.total, "good")
    else
        dialog.total:SetText(string.format(L["ESTIMATED TOTAL  %s"], TB.MoneyText(plan.total)))
        SetColor(dialog.total, money >= plan.total and "warning" or "danger")
    end
    dialog.balance:SetText(string.format(L["AVAILABLE  %s"], TB.MoneyText(money)))
    local busy = TB.Auction.Busy()
    local why = L["A purchase is waiting for the Auction House's answer."]
    TB.UI.SetEnabled(dialog.cancel, not busy, why)
end

-- VENDOR footer: exactly what BUY buys, against the live gold
local function VendorFooter(plan)
    local left = GetMoney() - plan.total
    dialog.total:SetText(string.format(L["TOTAL  %s"], TB.MoneyText(plan.total)))
    SetColor(dialog.total, left >= 0 and "warning" or "danger")
    dialog.balance:SetText(left >= 0 and string.format(L["MONEY LEFT  %s"], TB.MoneyText(left)) or L["NOT ENOUGH GOLD"])
    dialog.status:SetText(L["Missing queue materials this merchant sells for gold. Nothing is bought until you click BUY."])
    dialog.primary.label:SetText(L["BUY"])
    TB.UI.SetEnabled(dialog.primary, #plan.items > 0 and left >= 0, L["Nothing to buy here, or not enough gold."])
    dialog.notice:SetText(L["Bundles are bought whole; the bags count every unit."])
end

-- LIST footer: the main button acts on whichever shop is open (a search at the AH), else says where to go
local function ListFooter(rows)
    local missing = 0
    for _, row in ipairs(rows) do if (row.toBuy or 0) > 0 then missing = missing + 1 end end
    dialog.total:SetText(missing > 0 and string.format(L["%d MATERIALS MISSING"], missing) or "")
    SetColor(dialog.total, "warning")
    dialog.balance:SetText(string.format(L["AVAILABLE  %s"], TB.MoneyText(GetMoney())))
    local reason
    if TB.Auction.IsOpen() then
        dialog.primary.label:SetText(L["SEARCH AUCTION HOUSE"])
        reason = L["Nothing is missing."]
        TB.UI.SetEnabled(dialog.primary, missing > 0, reason)
    else
        dialog.primary.label:SetText(L["BUY"])
        reason = TB.Shopping.IsMerchantOpen() and L["This merchant sells none of the missing materials for gold."]
            or L["Open a vendor or the Auction House first."]
        TB.UI.SetEnabled(dialog.primary, false, reason)
    end
    dialog.status:SetText(missing > 0 and reason ~= L["Nothing is missing."] and TB.Auction.IsOpen()
        and L["Searches the Auction House for the missing materials. Nothing is bought yet."] or "")
    dialog.notice:SetText(L["Click: open the recipe  •  Right-click: buy / craft / cheaper"])
end

local function Primary()
    local mode, vendor = D.Mode()
    if mode ~= dialog.mode then D.Refresh() return end -- the click does what the label showed, never another mode's action
    if mode == "VENDOR" then
        -- the click is the hardware event; re-check against the live gold before any gold moves
        if not (TB.Shopping.IsMerchantOpen() and vendor and #vendor.items > 0 and GetMoney() >= vendor.total) then return end
        TB.Shopping.VendorBuy(vendor)
        D.Refresh()
        return
    end
    if mode == "LIST" then
        if TB.Auction.IsOpen() then TB.Auction.Scan(TB.Shopping.Rows(ListMode())) D.Refresh() end
        return
    end
    local plan = TB.Auction.Plan()
    if not plan then return end
    local action, item = TB.Auction.NextAction()
    if GetTime() < (dialog.armedAt or 0) then return end
    -- the click does exactly what the label shows; anything that changed since the last paint repaints instead
    if plan.stale ~= dialog.stale or action ~= dialog.action or item ~= dialog.actionItem
        or (item and (item.quote ~= dialog.shownQuote or (item.picked and item.picked[1]) ~= dialog.shownListing)) then
        D.Refresh()
        return
    end
    if plan.stale then
        TB.Auction.Scan(TB.Shopping.Rows(ListMode()))
        return
    end
    if action == "GET_PRICE" or action == "BID" then TB.Auction.Buy(item.id)
    elseif action == "CONFIRM" then TB.Auction.Confirm(item.id)
    elseif action == "ACCEPT" then TB.Auction.AcceptPrice(item.id)
    elseif not action then D.Hide() end
end

-- AH CANCEL: stops the search and an unconfirmed quote (a confirm or bid already sent stays tracked)
local function CancelClick() TB.Auction.Cancel() end

local function Create()
    -- built on UIParent: the AH and merchants show it also with Toolbox closed; a host (the
    -- SHOPPING tab's slot or the detached window) holds it otherwise
    dialog = CreateFrame("Frame", "ToolboxAuctionDialog", UIParent, "BackdropTemplate")
    -- the crafting queue's look: panel grey with border as an inset, rows on the background grey
    TB.UI.Backdrop(dialog, C.panel, C.border)
    if TB.UI.SetKind then TB.UI.SetKind(dialog, "inset") end
    dialog:Hide()
    dialog:EnableMouse(true)
    -- a hidden plan may hold no open quote: hiding it cancels an unconfirmed quote, never the running search
    -- (docked in the tab it also hides on a tab switch, 2026-11-25)
    dialog:SetScript("OnHide", function() if TB.Auction.CancelQuote then TB.Auction.CancelQuote() end end)
    dialog.rows = {}

    -- dot handle top-left like the crafting queue: drag it to detach the plan into its own window
    if TB.UI.DotsHandle then
        dialog.handle = TB.UI.DotsHandle(dialog, L["Drag to detach or dock the purchase plan."])
        dialog.handle:SetPoint("TOPLEFT", 10, -11)
    end
    local title = TB.UI.Label(dialog, 10, C.muted) -- the CRAFTING QUEUE title size
    title:SetPoint("TOPLEFT", 30, -11)
    title:SetText(L["PURCHASE PLAN"])
    dialog.title = title
    dialog.scanAll = TB.UI.Button(dialog, L["SCAN ALL"], 140, 28, function() TB.Auction.ScanAll() end)
    dialog.scanAll:SetPoint("TOPRIGHT", -14, -8)
    TB.UI.SetFill(dialog.scanAll, C.panel)
    dialog.scanInfo = Info(TB.UI.Label(dialog, 8, C.muted, "RIGHT"))
    dialog.scanInfo:SetPoint("RIGHT", dialog.scanAll, "LEFT", -8, 0)
    dialog.scanInfo:SetWidth(160)
    dialog.scanInfo:SetWordWrap(false)

    -- no subtitle: the header follows the title like the crafting queue's list (D.Refresh moves
    -- it below SCAN ALL in AH mode)
    local header = CreateFrame("Frame", nil, dialog, "BackdropTemplate")
    dialog.header = header
    header:SetPoint("TOPLEFT", 14, -27)
    header:SetPoint("TOPRIGHT", -14, -27)
    header:SetHeight(27)
    TB.UI.Backdrop(header, C.background, C.border) -- an element on the panel, like the queue rows
    local material = Info(TB.UI.Label(header, 8, C.muted))
    material:SetPoint("LEFT", 9, 0)
    material:SetText(L["MATERIAL"])
    dialog.header, dialog.heads = header, {}

    dialog.scroll = TB.UI.ScrollArea(dialog)
    dialog.scroll:SetPoint("TOPLEFT", header, "BOTTOMLEFT", 0, -5)
    dialog.scroll:SetPoint("BOTTOMRIGHT", dialog, "BOTTOMRIGHT", -35, 116) -- bottom: footer (and the window's grip)
    dialog.scroll:HookScript("OnSizeChanged", function() TB.Defer("auctionDialog", D.Refresh) end) -- columns follow
    dialog.empty = TB.UI.Label(dialog, 11, C.muted, "CENTER")
    dialog.empty:SetPoint("CENTER", dialog.scroll, "CENTER", 0, 10)
    dialog.empty:SetWidth(430)
    dialog.empty:Hide()

    dialog.total = TB.UI.Label(dialog, 13, C.warning, "RIGHT")
    dialog.total:SetPoint("BOTTOMRIGHT", -18, 85)
    dialog.total:SetWidth(310)
    dialog.balance = Info(TB.UI.Label(dialog, 9, C.muted, "RIGHT"))
    dialog.balance:SetPoint("BOTTOMRIGHT", dialog.total, "TOPRIGHT", 0, 5)
    dialog.balance:SetWidth(310)
    dialog.status = Info(TB.UI.Label(dialog, 9, C.muted))
    dialog.status:SetPoint("BOTTOMLEFT", 17, 48)
    dialog.status:SetPoint("RIGHT", -220, 0)
    dialog.status:SetHeight(31)
    dialog.status:SetWordWrap(true)
    dialog.status:SetJustifyV("TOP")

    dialog.cancel = TB.UI.Button(dialog, L["CANCEL"], 96, 32, CancelClick)
    dialog.cancel:SetPoint("BOTTOMRIGHT", -17, 16)
    dialog.primary = TB.UI.Button(dialog, "", 260, 32, Primary)
    dialog.primary:SetPoint("BOTTOMRIGHT", -120, 16)
    TB.UI.SetFill(dialog.cancel, C.panel) -- the element grey
    TB.UI.SetFill(dialog.primary, C.panel)
    -- COPY (LIST mode, CANCEL's place): the list to paste elsewhere (source "Copy as text" / "Copy for Auctionator")
    dialog.copy = TB.UI.Button(dialog, L["COPY"], 96, 32, function() D.ShowCopy() end)
    dialog.copy:SetPoint("BOTTOMRIGHT", -17, 16)
    TB.UI.SetFill(dialog.copy, C.panel)
    dialog.copy:Hide()
    dialog.notice = Info(TB.UI.Label(dialog, 8, C.muted))
    dialog.notice:SetPoint("BOTTOMLEFT", 17, 17)
    dialog.notice:SetPoint("RIGHT", dialog.primary, "LEFT", -10, 0)
end

-- header labels of the mode at the current spread
local function LayoutColumns(mode)
    local width = dialog.scroll:GetWidth() or 0
    dialog.spread = width > 0 and math.max(MIN_ROW_WIDTH / BASE_ROW_WIDTH, width / BASE_ROW_WIDTH) or 1
    local heads = {}
    for _, column in ipairs(COLUMNS[mode]) do heads[#heads + 1] = { column.title, column.right } end
    if COLUMNS[mode].status then heads[#heads + 1] = { L["STATUS"], COLUMNS[mode].status[2] } end
    for i, head in ipairs(heads) do
        local label = dialog.heads[i]
        if not label then
            label = Info(TB.UI.Label(dialog.header, 8, C.muted, "RIGHT"))
            dialog.heads[i] = label
        end
        label:SetText(head[1])
        label:ClearAllPoints()
        label:SetPoint("RIGHT", dialog.header, "LEFT", Spread(head[2]), 0)
        label:Show()
    end
    for i = #heads + 1, #dialog.heads do dialog.heads[i]:Hide() end
end

local function EmptyText()
    if ListMode() == "ROUTE" then return L["No materials left on this route."] end
    if #TB.Queue.Entries() == 0 and (TB.Shopping.ListCount and TB.Shopping.ListCount() or 0) == 0 then
        return L["Your crafting queue is empty. Add a recipe on the CRAFT page."]
    end
    return L["Nothing left to buy."]
end

function D.Refresh(summaryRows)
    if not (dialog and dialog:IsVisible()) then return end
    local mode, vendor = D.Mode()
    dialog.mode = mode
    LayoutColumns(mode)
    local top = mode == "AH" and -40 or -27 -- SCAN ALL (28 high at -8) sits on the title line in AH mode
    dialog.header:SetPoint("TOPLEFT", 14, top)
    dialog.header:SetPoint("TOPRIGHT", -14, top)
    dialog.scanAll:SetShown(mode == "AH")
    dialog.cancel:SetShown(mode == "AH")
    dialog.copy:SetShown(mode == "LIST")
    local list
    if mode == "AH" then
        list = {}
        for _, data in ipairs(TB.Auction.Plan().rows) do if not data.hidden then list[#list + 1] = data end end
    elseif mode == "VENDOR" then
        list = vendor.items
    else -- the shopping tree: each intermediate's craft branch under it (Shopping.Rows row.craft)
        list = {}
        -- The Shopping page just collected these rows including covered materials.
        for _, data in ipairs(summaryRows or TB.Shopping.Rows(ListMode())) do
            if not data.covered then
                list[#list + 1] = data
                for _, child in ipairs(data.craft or {}) do list[#list + 1] = child end
            end
        end
    end
    local step = TB.Snap(dialog.scroll.content, ROW_STEP)
    for index, data in ipairs(list) do
        local row = dialog.rows[index] or CreateRow(index)
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", 0, -(index - 1) * step)
        row:SetPoint("TOPRIGHT", 0, -(index - 1) * step) -- follows a resize at once
        if mode == "AH" then PaintAHRow(row, data, TB.Auction.Plan())
        elseif mode == "VENDOR" then PaintVendorRow(row, data)
        else PaintListRow(row, data) end
        row:Show()
    end
    for i = #list + 1, #dialog.rows do dialog.rows[i]:Hide() dialog.rows[i].data = nil end
    dialog.scroll.content:SetHeight(math.max(1, #list * step - (step - ROW_HEIGHT))) -- width: UI.ScrollArea
    dialog.empty:SetText(mode == "LIST" and EmptyText() or "")
    dialog.empty:SetShown(#list == 0)
    if mode == "AH" then
        dialog.notice:SetText(L["Commodities: one click for the live price, one to buy. Auctions: one click each. A higher price needs your approval."])
        Footer(TB.Auction.Plan())
    else
        if mode == "VENDOR" then VendorFooter(vendor) else ListFooter(list) end
        dialog.action, dialog.actionItem = nil, nil
        local s = TB.Auction.ScanState()
        dialog.scanInfo:SetText(s.age and string.format(L["Full scan %s ago"], Age(s.age)) or L["No full scan yet"])
    end
    TB.UI.SnapTree(dialog) -- whole-pixel edges at the current scale, docked and detached
end

----------------------------------------------------------------------
-- Hosting: the SHOPPING tab's slot, the detached window, or nothing (hidden)
----------------------------------------------------------------------
local function Ensure()
    if dialog then return dialog end
    local w = TB.db.window
    if w.plan and not w.planWin then w.planWin = { w = w.plan.w, h = w.plan.h } end -- the old dialog's size, once
    w.plan = nil
    Create()
    D.Window()
    return dialog
end
D.Ensure = Ensure
function D.Panel() return dialog end

function D.SetHost(host)
    Ensure()
    dialog.host = host
    dialog:SetParent(host or UIParent)
    dialog:ClearAllPoints()
    if host then
        dialog:SetFrameStrata(host:GetFrameStrata())
        dialog:SetFrameLevel(host:GetFrameLevel() + 1)
        dialog:SetAllPoints(host)
        dialog:Show()
        TB.Defer("auctionDialog", D.Refresh)
    else
        dialog:Hide()
    end
end

local function Slot() return TB.ShoppingDock and TB.ShoppingDock.Slot and TB.ShoppingDock.Slot() or nil end

function D.Window()
    if D.window or not (TB.Detach and dialog) then return D.window end
    D.window = TB.Detach.New({
        name = "ToolboxPurchaseWindow", savedKey = "planWin", strata = "HIGH",
        defaults = { 900, 560, w = 900, h = 560 }, min = { 760, 420, w = 760, h = 420 },
        tip = L["Drag to detach or dock the purchase plan."],
        dockArea = function() return TB.ShoppingDock ~= nil and TB.ShoppingDock.OverDockArea() or false end,
        setDetached = function(shell)
            -- detached, SCAN ALL leaves room for the window's close X (it sat under the X and the drag bar)
            dialog.scanAll:SetPoint("TOPRIGHT", shell and -34 or -14, -8)
            D.SetHost(shell or Slot())
        end,
        barRight = function() return dialog.scanInfo end,
        docked = function() return dialog.host ~= nil and dialog.host == Slot() end,
        dockHint = function(on) if TB.ShoppingDock then TB.ShoppingDock.DockHint(on) end end,
        titleRegion = function() return dialog.title end,
    })
    D.window.Init(dialog, dialog.handle)
    return D.window
end

function D.Docked() return dialog ~= nil and dialog.host ~= nil and dialog.host == Slot() end
function D.DockHint(on) if TB.ShoppingDock then TB.ShoppingDock.DockHint(on) end end

-- AH / merchant: a plan already in view only repaints; else it detaches beside that window for
-- this visit (transient: the saved place stays) and docks back when the shop closes
local function AutoShow(beside)
    Ensure()
    if dialog:IsVisible() then dialog:Raise() D.Refresh() return end
    local window = D.Window()
    if window then
        window.Detach(nil, nil, { beside = beside, transient = true })
    else -- shortcut: without TB.Detach the panel shows alone on UIParent; drop once Detach always loads
        D.SetHost(nil)
        dialog:SetSize(900, 560)
        dialog:Show()
        TB.UI.DockBeside(dialog, beside)
    end
    D.Refresh()
end

function D.Show()
    if not TB.Auction.Plan() then return end
    AutoShow({ "aux_frame", "AuctionHouseFrame" })
end

-- The shop closed: a transient window docks back (into the tab when it exists), a docked or saved one stays.
function D.Hide()
    if not dialog then return end
    local window = D.window
    if window and (window.Transient() or window.IsDetached()) then window.Dock()
    elseif not window and not dialog.host then dialog:Hide() end
    TB.Defer("auctionDialog", D.Refresh)
end

local function Changed()
    if dialog and dialog:IsVisible() then TB.Defer("auctionDialog", D.Refresh) end
end
for _, message in ipairs({ "AUCTION_CHANGED", "SHOPPING_CHANGED", "QUEUE_CHANGED", "ITEMS_LOADED", "RECIPES_CHANGED" }) do
    TB.Listen(message, Changed)
end
TB.UI.OnRestyle(Changed) -- status/border colours are painted per row, not by UI.Restyle
TB.On("BAG_UPDATE_DELAYED", Changed)
TB.On("PLAYER_MONEY", Changed)

-- A saved detached plan comes back at login, also before the SHOPPING tab was ever built.
TB.Listen("LOGIN", function()
    local saved = TB.db.window and TB.db.window.planWin
    if saved and saved.detached then Ensure() end
end)

-- The Auction House opens: search the current shopping list and show the plan when something is
-- missing; nothing is bought without the player's click.
TB.On("AUCTION_HOUSE_SHOW", function()
    C_Timer.After(0.3, function()
        if not (TB.Auction.IsOpen() and TB.Shopping and TB.Shopping.Rows) then return end
        local rows = TB.Shopping.Rows(ListMode())
        local missing = false
        for _, row in ipairs(rows) do if (row.toBuy or 0) > 0 and not row.bop then missing = true break end end
        if missing and TB.Auction.Scan(rows) ~= false then D.Show() end
    end)
end)

-- A merchant opens: when it sells missing queue materials the plan shows by itself in VENDOR mode
-- (nothing is bought until BUY).
TB.On("MERCHANT_SHOW", function()
    C_Timer.After(0.3, function()
        local plan = VendorPlan()
        if plan and #plan.items > 0 then AutoShow({ "MerchantFrame" }) end
    end)
end)
TB.On("MERCHANT_CLOSED", function() D.Hide() end)
TB.On("MERCHANT_UPDATE", Changed)

-- COPY popup: the game has no clipboard API, so the text sits selected in an edit box for Ctrl+C. Text lines first
-- (vendor items marked), then the Auctionator shopping-list import string (AH items only).
local copyFrame
function D.ShowCopy()
    local text, auctionator = TB.Shopping.ExportText(ListMode())
    if not copyFrame then
        copyFrame = CreateFrame("Frame", "ToolboxCopyText", UIParent, "BackdropTemplate")
        TB.UI.Backdrop(copyFrame, C.panel, C.border)
        copyFrame:SetSize(560, 360)
        copyFrame:SetPoint("CENTER")
        copyFrame:SetFrameStrata("DIALOG")
        copyFrame:EnableMouse(true)
        if UISpecialFrames then table.insert(UISpecialFrames, "ToolboxCopyText") end -- Escape closes it
        local title = TB.UI.Label(copyFrame, 10, C.muted)
        title:SetPoint("TOPLEFT", 14, -11)
        title:SetText(L["COPY AS TEXT"])
        local hint = Info(TB.UI.Label(copyFrame, 8, C.muted))
        hint:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -4)
        hint:SetText(L["Ctrl+C copies the selected text. Auctionator: Shopping tab, Import, paste the last line."])
        local close = TB.UI.Button(copyFrame, "", 24, 24, function() copyFrame:Hide() end)
        if TB.UI.SetIcon then TB.UI.SetIcon(close, TB.UI.CLOSE_ICON, 12) end
        close:SetPoint("TOPRIGHT", -5, -5)
        local scroll = CreateFrame("ScrollFrame", nil, copyFrame, "UIPanelScrollFrameTemplate")
        scroll:SetPoint("TOPLEFT", 14, -48)
        scroll:SetPoint("BOTTOMRIGHT", -32, 14)
        local edit = CreateFrame("EditBox", nil, scroll)
        edit:SetMultiLine(true)
        edit:SetAutoFocus(false)
        edit:SetFontObject(ChatFontNormal)
        edit:SetWidth(500)
        edit:SetScript("OnEscapePressed", function() copyFrame:Hide() end)
        edit:SetScript("OnTextChanged", function(self, user) if user then self:SetText(copyFrame.text) self:HighlightText() end end)
        scroll:SetScrollChild(edit)
        copyFrame.edit = edit
    end
    local all = text ~= "" and text or L["Nothing left to buy."]
    if auctionator ~= "" then all = all .. "\n\n" .. auctionator end
    copyFrame.text = all -- read-only: typing restores it
    copyFrame.edit:SetText(all)
    copyFrame:Show()
    copyFrame.edit:SetFocus()
    copyFrame.edit:HighlightText()
end
