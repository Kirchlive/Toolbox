----------------------------------------------------------------------
-- Toolbox - the enchanter's side panel. Trade state and all actions belong to
-- EnchantTrade. The simulation paints the same view as a real trade.
----------------------------------------------------------------------
local TB = Toolbox
local UI, C, L = TB.UI, TB.COLORS, TB.L
local Panel = {}
TB.EnchantPanel = Panel

local PROF = TB.PROFESSION_BY_KEY.ENCHANTING
local MATCH_X, BAGS_X = 361, 450
local ROW = 52

local function Label(parent, text, x, y, color, size, justify)
    local f = UI.Label(parent, size or 11, color or C.muted, justify)
    f:SetPoint("TOPLEFT", x, -y)
    f:SetWordWrap(false)
    f:SetText(text)
    return f
end

local function Icon(parent, size, x)
    local icon = parent:CreateTexture(nil, "ARTWORK")
    icon:SetSize(size, size)
    icon:SetPoint("LEFT", x, 0)
    icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    return icon
end

local function ItemTip(self)
    if not self.link then return end
    local tip = UI.ItemTooltip()
    tip:SetOwner(self, "ANCHOR_RIGHT")
    tip:SetHyperlink(self.link)
    tip:Show()
end

local function RecipeTip(self)
    local data = self.data
    if not data then return end
    local tip = UI.ItemTooltip()
    tip:SetOwner(self, "ANCHOR_RIGHT")
    tip:SetSpellByID(data.recipe.id)
    tip:AddLine(" ")
    tip:AddDoubleLine(L["Required"], (Panel.view.previous and L["RECEIVED"] or L["Offered"]) .. "  /  " .. L["In bags"])
    for _, m in ipairs(data.reagents) do
        local c = m.bags >= m.count and C.good or C.warning
        tip:AddDoubleLine(m.count .. " × " .. TB.ItemName(m.id), m.offered .. "  /  " .. m.bags,
            1, 1, 1, c[1], c[2], c[3])
        if m.convertID then
            tip:AddLine(L["Convert %d × %s"]:format(m.convertCount, TB.ItemName(m.convertID)), 1, 0.8, 0)
        end
    end
    local price = TB.Auction.Profit(data.recipe)
    if price and price.cost then tip:AddDoubleLine(L["Materials Price:"], TB.MoneyText(price.cost)) end
    if data.missingTool then tip:AddLine(data.missingTool, C.warning[1], C.warning[2], C.warning[3], true) end
    tip:Show()
end

local function NewRow(parent)
    local row = CreateFrame("Frame", nil, parent, "BackdropTemplate")
    row:SetHeight(ROW - 4)
    UI.Backdrop(row, C.background, C.border)
    row:EnableMouse(true)
    UI.Hover(row, RecipeTip)
    row.stripe = row:CreateTexture(nil, "ARTWORK")
    row.stripe:SetPoint("TOPLEFT", 1, -1)
    row.stripe:SetPoint("BOTTOMLEFT", 1, 1)
    row.stripe:SetWidth(4)
    row.icon = Icon(row, 34, 12)
    row.name = UI.Label(row, 12, C.text)
    row.mats = UI.Label(row, 11, C.muted)
    row.name:SetWordWrap(false)
    row.mats:SetWordWrap(false)
    row.match = UI.Label(row, 11, C.muted, "CENTER")
    row.match:SetPoint("CENTER", row, "LEFT", MATCH_X, 0)
    row.match:SetWidth(90)
    UI.AlignToIcon(row.icon, row.name, row.mats, { row.match, "LEFT", -5 })
    row.bags = UI.Label(row, 11, C.muted, "CENTER")
    row.bags:SetPoint("CENTER", row, "LEFT", BAGS_X, 0)
    row.action = UI.Button(row, L["ENCHANT"], 104, 30, function()
        if row.data then TB.EnchantTrade.Act(row.data.recipe.id, Panel.view) end
    end)
    row.action:SetPoint("RIGHT", -8, 0)
    return row
end

local function PaintRow(row, data, view)
    row.data = data
    local recipe = data.recipe
    local known = recipe.learned == true and not recipe.disabled
    row.icon:SetTexture(recipe.icon or PROF.icon)
    row.icon:SetDesaturated(not known)
    row.name:SetText(recipe.name or "?")
    -- Readiness also requires a known recipe and tools. BAGS shows only the
    -- actual reagent stock, regardless of skill, tools or equivalent essences.
    local mats, stocked = {}, true
    for _, m in ipairs(data.reagents) do
        if m.bags < m.count then stocked = false end
        mats[#mats + 1] = ("|T%s:15:15|t %d"):format(TB.ItemIcon(m.id), m.count)
    end
    row.mats:SetText(table.concat(mats, "   "))
    local exact, covered, partial = data.match == "exact", data.match == "covered", data.match == "partial"
    local tint = exact and C.good or covered and PROF.color or partial and C.warning or C.muted
    row.stripe:SetColorTexture(tint[1], tint[2], tint[3], 1)
    row.match:SetText(exact and L["EXACT"] or covered and L["COVERED"] or partial and L["PARTIAL"] or "—")
    row.match:SetTextColor(unpack(tint))
    row.bags:SetText(stocked and L["READY"] or data.convert and L["CONVERT"] or L["MISSING"])
    row.bags:SetTextColor(unpack(stocked and C.good or C.warning))
    row.action.label:SetText(not known and L["NOT LEARNED"] or view.live and L["ENCHANT"] or L["OPEN"])
    UI.SetEnabled(row.action, known and view.link and data.ready and not view.blocked and not view.pending,
        not known and L["NOT LEARNED"] or not view.link and L["Waiting for equipment"]
            or data.missingTool or not stocked and L["Enchanting uses materials from your bags."] or view.status)
    row:Show()
end

local function Build()
    local f = CreateFrame("Frame", "ToolboxEnchantPanel", UIParent, "BackdropTemplate")
    Panel.frame = f
    f:Hide()
    f:SetSize(650, 524)
    f:SetFrameStrata("HIGH")
    f:SetToplevel(true)
    f:SetClampedToScreen(true)
    f:EnableMouse(true)
    UI.Backdrop(f, C.panel, C.border)
    TB.Window.FollowScale(f)
    local bar = CreateFrame("Frame", nil, f)
    bar:SetPoint("TOPLEFT")
    bar:SetPoint("TOPRIGHT", -34, 0)
    bar:SetHeight(36)
    UI.DragMove(bar, f)
    Icon(bar, 22, 12):SetTexture(PROF.icon)
    Label(bar, L["TRADE ENCHANTING"], 42, 8, PROF.color, 14)
    f.search = UI.EditBox(f, L["Search enchants…"], 205, 26)
    f.search:SetPoint("TOPLEFT", 276, -5)
    f.search:HookScript("OnTextChanged", function()
        if not Panel.view then return end
        f.scroll:SetVerticalScroll(0)
        Panel.Show(Panel.view, f.anchor)
    end)
    f.mode = UI.Label(bar, 11, C.warning, "RIGHT")
    f.mode:SetPoint("RIGHT", -6, 0)
    f.close = UI.Button(f, "", 24, 24, function() TB.EnchantTrade.Close() end)
    UI.SetIcon(f.close, UI.CLOSE_ICON, 12)
    f.close:SetPoint("TOPRIGHT", -6, -6)

    local gear = CreateFrame("Frame", nil, f, "BackdropTemplate")
    f.gear = gear
    gear:SetPoint("TOPLEFT", 12, -38)
    gear:SetPoint("TOPRIGHT", -12, -38)
    gear:SetHeight(48)
    UI.Backdrop(gear, C.background, C.border)
    gear:EnableMouse(true)
    UI.Hover(gear, ItemTip)
    gear.icon = Icon(gear, 34, 8)
    gear.item = UI.Label(gear, 12, C.text)
    gear.item:SetWordWrap(false)
    gear.slot = UI.Label(gear, 11, C.muted)
    UI.AlignToIcon(gear.icon, gear.item, gear.slot, { gear, "RIGHT", -8 })

    f.materials = Label(f, "", 16, 100)
    f.noMats = Label(f, L["NO MATERIALS"], 126, 100)
    f.offers, f.rows = {}, {}
    local head = CreateFrame("Frame", nil, f, "BackdropTemplate")
    head:SetPoint("TOPLEFT", 12, -130)
    head:SetPoint("TOPRIGHT", -12, -130)
    head:SetHeight(28)
    UI.Backdrop(head, C.background, C.border)
    f.count = UI.Label(head, 11, C.text)
    f.count:SetPoint("LEFT", 10, 0)
    local match = UI.Label(head, 11, C.muted)
    match:SetPoint("CENTER", head, "LEFT", MATCH_X, 0)
    match:SetText(L["MATCH"])
    local bags = UI.Label(head, 11, C.muted)
    bags:SetPoint("CENTER", head, "LEFT", BAGS_X, 0)
    bags:SetText(L["BAGS"])

    f.scroll = UI.ScrollArea(f)
    f.scroll:SetPoint("TOPLEFT", head, "BOTTOMLEFT", 0, -4)
    f.scroll:SetPoint("BOTTOMRIGHT", -32, 54)
    f.scroll.wheelStep = ROW * 2
    f.empty = UI.Label(f, 12, C.muted, "CENTER")
    f.empty:SetPoint("CENTER", f.scroll)
    f.empty:SetText(L["No compatible enchantments"])
    f.open = UI.Button(f, L["OPEN ENCHANTING"], 172, 30, function() TB.EnchantTrade.Open() end)
    f.open:SetPoint("BOTTOMRIGHT", -12, 12)
    f.status = UI.Label(f, 11, C.text)
    f.status:SetPoint("BOTTOMLEFT", 16, 6)
    f.status:SetHeight(42)
    f.status:SetWordWrap(true)
    return f
end

local function Offer(parent, index)
    local cell = CreateFrame("Frame", nil, parent, "BackdropTemplate")
    cell:SetPoint("TOPLEFT", 126 + (index - 1) * 84, -92)
    cell:SetSize(80, 32)
    UI.Backdrop(cell, C.background, C.border)
    cell:EnableMouse(true)
    UI.Hover(cell, ItemTip)
    cell.icon = Icon(cell, 24, 4)
    cell.qty = UI.Label(cell, 11, C.text)
    cell.qty:SetPoint("LEFT", 35, 0)
    return cell
end

function Panel.Show(view, anchor)
    local f = Panel.frame or Build()
    if not f:IsShown() or f.anchor ~= anchor then
        UI.MoveTo(f, "BOTTOMLEFT", anchor, "BOTTOMRIGHT", 0, 0)
        f.anchor = anchor
        f:Show()
    end
    if not Panel.view or Panel.view.link ~= view.link then f.scroll:SetVerticalScroll(0) end
    Panel.view = view
    f.mode:SetText(view.simulated and L["SIMULATION"] or "")
    local gear = f.gear
    gear.link = view.link
    local id = view.link and view.link:match("item:(%d+)")
    gear.icon:SetTexture(id and TB.ItemIcon(id) or "Interface\\Icons\\INV_Misc_QuestionMark")
    gear.item:SetText(view.link or L["Waiting for equipment"])
    gear.slot:SetText(L["Non-traded item"] .. (view.loc and _G[view.loc] and "  •  " .. _G[view.loc] or ""))
    f.materials:SetText(view.previous and L["RECEIVED"] or view.own and L["OWN STOCK"] or L["OFFERED"])
    local ids = {}
    for item, amount in pairs(view.offered) do if amount > 0 then ids[#ids + 1] = item end end
    table.sort(ids)
    f.noMats:SetShown(#ids == 0 and not view.own)
    for i, item in ipairs(ids) do
        local cell = f.offers[i] or Offer(f, i)
        f.offers[i] = cell
        cell.link = "item:" .. item
        cell.icon:SetTexture(TB.ItemIcon(item))
        cell.qty:SetText(view.offered[item])
        cell:Show()
    end
    for i = #ids + 1, #f.offers do f.offers[i]:Hide() end

    local rows, query = {}, TB.Upper(TB.Trim(f.search:GetText()))
    for _, data in ipairs(view.rows) do
        if query == "" or TB.Upper(data.recipe.name):find(query, 1, true) then rows[#rows + 1] = data end
    end
    local count = #rows
    f.count:SetText(L["ENCHANTMENTS"] .. "  (" .. count .. ")")
    f.empty:SetShown(count == 0)
    local content = f.scroll.content
    local step = TB.Snap(content, ROW)
    for i, data in ipairs(rows) do
        local row = f.rows[i] or NewRow(content)
        f.rows[i] = row
        row:SetPoint("TOPLEFT", 0, -(i - 1) * step)
        row:SetPoint("TOPRIGHT", 0, -(i - 1) * step)
        PaintRow(row, data, view)
    end
    for i = count + 1, #f.rows do f.rows[i]:Hide() f.rows[i].data = nil end
    content:SetHeight(math.max(1, count * step - 4))
    f.open:SetShown(not view.live)
    UI.SetEnabled(f.open, not view.pending and not view.blocked, view.status)
    f.status:SetWidth(view.live and 618 or 436)
    f.status:SetText(view.pending and L["Pending: %s"]:format(view.pending)
        or view.status or L["Enchanting uses materials from your bags."])
    UI.SnapTree(f)
end

function Panel.Hide()
    local f = Panel.frame
    if not f then return end
    f:Hide()
    f:ClearAllPoints()
    f.anchor, Panel.view = nil, nil
    f.search:SetText("")
end
