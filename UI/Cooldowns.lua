----------------------------------------------------------------------
-- Favorites cooldown page and independent ready notification.
----------------------------------------------------------------------
local TB = Toolbox
local CD, UI, C, L = TB.Cooldowns, TB.UI, TB.COLORS, TB.L
local page, popup
local STEP = 54

local function Label(parent, size, color, justify)
    local text = UI.Label(parent, size, color, justify)
    text:SetWordWrap(false)
    return text
end

local function Name(id)
    return C_Spell.GetSpellName(id) or string.format(L["Recipe %d"], id)
end

local function Profession(id)
    if id == 19566 then return TB.PROFESSION_BY_KEY.LEATHERWORKING end
    local entry = TB.CATALOG[id]
    return entry and TB.PROFESSION_BY_LINE[entry.line]
end

local function TimeLeft(left)
    if left <= 0 then return L["READY"] end
    local days, hours = math.floor(left / 86400), math.floor(left / 3600) % 24
    local clock = string.format("%02d:%02d:%02d", hours, math.floor(left / 60) % 60, left % 60)
    return days > 0 and string.format(L["%dd %s"], days, clock) or clock
end

local function UpdateTime(row, now)
    local left = row.data.entry.ends - now
    local color = left > 0 and C.text or C.good
    row.remaining:SetText(TimeLeft(left))
    row.remaining:SetTextColor(color[1], color[2], color[3])
    if row.at then row.at:SetText(left > 0 and date("%d.%m.  %H:%M", row.data.entry.ends) or "") end
end

local function Tooltip(row)
    local d = row.data
    GameTooltip:SetOwner(row, "ANCHOR_RIGHT")
    GameTooltip:SetText(Name(d.entry.id))
    GameTooltip:AddLine(d.owner .. "  ·  " .. d.realm, 1, 1, 1)
    if #d.entry.ids > 1 then
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine(L["Shared cooldown"])
        for _, id in ipairs(d.entry.ids) do GameTooltip:AddLine(Name(id), 1, 1, 1) end
    end
    if row.compact then GameTooltip:AddLine(L["Click to open CD Tracker."])
    elseif d.mine and TB.CATALOG[d.entry.id] then GameTooltip:AddLine(L["Click to open this recipe."]) end
    GameTooltip:Show()
end

local function Dismiss()
    for _, data in ipairs(popup.pending) do data.entry.dismissed = true end
    popup:Hide()
end

local function Click(row)
    if InCombatLockdown() then return end
    if row.compact then
        Dismiss()
        TB.Window.SelectProfession(TB.Recipes.FAVORITES, true)
        TB.Window.SetTab("COOLDOWNS")
        TB.Window.Show(true, true)
    elseif row.data.mine and TB.CATALOG[row.data.entry.id] then
        TB.Window.SetTab("CRAFT")
        TB.Window.ShowRecipe(row.data.entry.id)
    end
end

local function NewRow(parent, index, compact)
    local row = CreateFrame("Button", nil, parent, "BackdropTemplate")
    row.compact = compact
    row:SetPoint("TOPLEFT", 0, -(index - 1) * STEP)
    row:SetPoint("TOPRIGHT", 0, -(index - 1) * STEP)
    row:SetHeight(STEP - 4)
    UI.Backdrop(row, C.background, C.border)
    row.stripe = row:CreateTexture(nil, "ARTWORK")
    row.stripe:SetPoint("TOPLEFT", 1, -1)
    row.stripe:SetPoint("BOTTOMLEFT", 1, 1)
    row.stripe:SetWidth(4)
    row.icon = row:CreateTexture(nil, "ARTWORK")
    row.icon:SetSize(34, 34)
    row.icon:SetPoint("LEFT", 13, 0)
    row.icon:SetTexCoord(.07, .93, .07, .93)
    row.name = Label(row, 12, C.text)
    row.sub = Label(row, 10, C.muted)
    row.remaining = Label(row, 12, C.good, "RIGHT")
    row.remaining:SetPoint("RIGHT", -13, 0)
    row.remaining:SetWidth(compact and 76 or 125)
    local edge = row.remaining
    if not compact then
        row.at = Label(row, 11, C.muted, "RIGHT")
        row.at:SetPoint("RIGHT", -157, 0)
        row.at:SetWidth(126)
        row.owner = Label(row, 11, C.text)
        row.owner:SetPoint("RIGHT", -310, 0)
        row.owner:SetWidth(158)
        edge = row.owner
    end
    for _, text in ipairs({row.name, row.sub}) do
        text:SetPoint("LEFT", 57, text == row.name and 10 or -10)
        text:SetPoint("RIGHT", edge, "LEFT", -10, text == row.name and 10 or -10)
    end
    UI.Hover(row, Tooltip)
    row:SetScript("OnClick", Click)
    return row
end

local function Fill(panel, list, compact)
    local now = GetServerTime()
    local scroll = panel.scroll
    for index, data in ipairs(list) do
        local row = panel.rows[index] or NewRow(scroll.content, index, compact)
        panel.rows[index], row.data = row, data
        local entry = data.entry
        local prof = Profession(entry.id)
        local color = prof and prof.color or C.accent
        row.stripe:SetColorTexture(color[1], color[2], color[3], 1)
        local cat = TB.CATALOG[entry.id]
        local item = entry.id == 19566 and 15846 or cat and cat.out
        row.icon:SetTexture((item and C_Item.GetItemIconByID(item)) or C_Spell.GetSpellTexture(entry.id) or 134400)
        row.name:SetText(Name(entry.id) .. (#entry.ids > 1 and ("  +" .. (#entry.ids - 1)) or ""))
        local source = prof and TB.ProfessionName(prof.key) or L["Legacy"]
        row.sub:SetText(compact and (data.owner .. "  ·  " .. source) or source)
        if row.owner then row.owner:SetText(data.owner) end
        UpdateTime(row, now)
        row:Show()
    end
    for i = #list + 1, #panel.rows do panel.rows[i]:Hide() end
    scroll.content:SetHeight(math.max(1, #list * STEP - 4))
    UI.UpdateScrollbar(scroll)
end

local function Refresh()
    if not page or not page:IsVisible() then return end
    local list = CD.Rows()
    page.alerts.label:SetText(TB.db.cooldownAlerts and L["ALERTS ON"] or L["ALERTS OFF"])
    UI.SetActive(page.alerts, TB.db.cooldownAlerts)
    page.empty:SetShown(#list == 0)
    Fill(page, list, false)
end

local function Build(frame)
    page = frame
    page.rows = {}
    local title, body, top = UI.PageHeading(page, L["CD Tracker"], L["Profession cooldowns across your characters. Click your recipe to open it."])
    body:SetPoint("RIGHT", -140, 0)
    page.alerts = UI.Button(page, "", 130, 29, function()
        TB.db.cooldownAlerts = not TB.db.cooldownAlerts
        TB.Send("COOLDOWNS_CHANGED")
    end)
    page.alerts:SetPoint("TOPRIGHT", 0, -4)
    local panel = CreateFrame("Frame", nil, page, "BackdropTemplate")
    panel:SetPoint("TOPLEFT", top, "BOTTOMLEFT")
    panel:SetPoint("BOTTOMRIGHT")
    UI.Backdrop(panel, C.panel, C.border)
    local scroll = UI.ScrollArea(panel)
    page.scroll = scroll
    scroll:SetPoint("TOPLEFT", 7, -34)
    scroll:SetPoint("BOTTOMRIGHT", -28, 7)
    scroll.wheelStep = STEP * 3
    local function Heading(text, x, width, align)
        local h = Label(panel, 10, C.muted, align)
        h:SetPoint("TOPRIGHT", scroll, "TOPRIGHT", x, 24)
        h:SetWidth(width)
        h:SetText(text)
    end
    local recipe = Label(panel, 10, C.muted)
    recipe:SetPoint("TOPLEFT", scroll, "TOPLEFT", 13, 24)
    recipe:SetText(L["RECIPE"])
    Heading(L["CHARACTER"], -310, 158, "LEFT")
    Heading(L["READY AT"], -157, 126, "RIGHT")
    Heading(L["REMAINING"], -13, 125, "RIGHT")
    page.empty = Label(panel, 12, C.muted, "CENTER")
    page.empty:SetPoint("CENTER")
    page.empty:SetText(L["No cooldowns tracked yet. Open a learned profession to update this character."])
    local elapsed = 0
    page:SetScript("OnUpdate", function(_, dt)
        elapsed = elapsed + dt
        if elapsed < 1 then return end
        elapsed = 0
        local now = GetServerTime()
        for _, row in ipairs(page.rows) do if row:IsShown() then UpdateTime(row, now) end end
    end)
end

local function BuildPopup()
    local f = CreateFrame("Frame", "ToolboxCooldownAlert", UIParent, "BackdropTemplate")
    f:Hide()
    f.rows = {}
    f:SetWidth(410)
    local pos = TB.db.window.cooldownAlert
    if pos then f:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", pos.x, pos.y)
    else f:SetPoint("TOPRIGHT", UIParent, "TOPRIGHT", -40, -185) end
    f:SetFrameStrata("DIALOG")
    f:SetClampedToScreen(true)
    f:SetToplevel(true)
    f:EnableMouse(true)
    UI.Backdrop(f, C.panel, C.border)
    TB.Window.FollowScale(f)
    local bar = CreateFrame("Frame", nil, f)
    bar:SetPoint("TOPLEFT")
    bar:SetPoint("TOPRIGHT", -34, 0)
    bar:SetHeight(36)
    UI.DragMove(bar, f, function(frame)
        TB.db.window.cooldownAlert = { x = frame:GetLeft(), y = frame:GetTop() }
    end)
    local title = Label(bar, 13, C.good)
    title:SetPoint("LEFT", 12, 0)
    title:SetText(L["COOLDOWN READY"])
    f.close = UI.Button(f, "", 24, 24, Dismiss)
    UI.SetIcon(f.close, UI.CLOSE_ICON, 12)
    f.close:SetPoint("TOPRIGHT", -6, -6)
    f.scroll = UI.ScrollArea(f)
    f.scroll:SetPoint("TOPLEFT", 8, -36)
    f.scroll.wheelStep = STEP
    return f
end

local function Alerts()
    if not TB.loaded or TB.passive then return end
    local list = {}
    if TB.db.cooldownAlerts and not InCombatLockdown() then
        local now = GetServerTime()
        for _, data in ipairs(CD.Rows()) do
            if data.entry.ends <= now and not data.entry.dismissed then list[#list + 1] = data end
        end
    end
    if #list == 0 then
        if popup then popup:Hide() end
        return
    end
    popup = popup or BuildPopup()
    popup.pending = list
    popup:SetHeight(40 + math.min(4, #list) * STEP)
    popup.scroll:SetPoint("BOTTOMRIGHT", #list > 4 and -28 or -8, 8)
    popup:Show()
    Fill(popup, list, true)
    UI.SnapTree(popup)
end

TB.RegisterPage({key = "COOLDOWNS", label = L["CD TRACKER"], order = 41, build = Build, refresh = Refresh})
TB.Listen("COOLDOWNS_CHANGED", function() Refresh() Alerts() end)
TB.On("PLAYER_REGEN_ENABLED", Alerts)
TB.On("PLAYER_REGEN_DISABLED", function() if popup then popup:Hide() end end)
