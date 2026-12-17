----------------------------------------------------------------------
-- Toolbox - Settings page
-- One row per TB.SETTINGS switch, the window scale and RESET POSITION.
----------------------------------------------------------------------
local TB = Toolbox
local L = TB.L
local C = TB.COLORS
local UI = TB.UI

local ROW_HEIGHT, ROW_STEP = 47, 55 -- one line: the 23-px box with 12 above/below (= the side inset), 8-px gaps

local function CreateRow(panel, setting)
    local row = CreateFrame("Button", nil, panel, "BackdropTemplate")
    UI.Backdrop(row, C.background, C.border)
    row.box = CreateFrame("Frame", nil, row, "BackdropTemplate")
    row.box:SetSize(23, 23)
    row.box:SetPoint("LEFT", 12, 0)
    UI.Backdrop(row.box, C.raised, C.border)
    row.check = row.box:CreateTexture(nil, "OVERLAY") -- the client font has no check-mark glyph
    row.check:SetTexture("Interface\\Buttons\\UI-CheckBox-Check")
    row.check:SetDesaturated(true)
    row.check:SetSize(23, 23)
    row.check:SetPoint("CENTER")
    row.title = UI.Label(row, 11, C.text) -- capitals centred on the box (Refresh, follows the scale)
    row.title:SetText(setting.label)
    row:SetScript("OnClick", function() TB.SetSetting(setting.key, not TB.GetSetting(setting.key)) end)
    row.key = setting.key
    return row
end

local function Build(page)
    UI.PageHeading(page, L["SETTINGS"], L["Profession key, launcher and window."])
    local panel = CreateFrame("Frame", nil, page, "BackdropTemplate")
    panel:SetPoint("TOPLEFT", page.tbContentTop, "TOPLEFT", 0, 0)
    panel:SetPoint("TOPRIGHT", page.tbContentTop, "TOPRIGHT", 0, 0)
    panel:SetHeight(12 + #TB.SETTINGS * ROW_STEP + 60) -- rows plus the scale row
    UI.Backdrop(panel, C.panel, C.border)
    if UI.SetKind then UI.SetKind(panel, "inset") end
    page.rows = {}
    for index, setting in ipairs(TB.SETTINGS) do page.rows[index] = CreateRow(panel, setting) end

    local scaleLabel = UI.Label(panel, 10, C.muted)
    scaleLabel:SetPoint("BOTTOMLEFT", 14, 27)
    scaleLabel:SetText(L["WINDOW SCALE"])
    local down = UI.Button(panel, "−", 34, 29, function() TB.Window.SetScale(TB.db.window.scale - 0.05) end)
    down:SetPoint("LEFT", scaleLabel, "RIGHT", 20, 0)
    page.scaleValue = UI.Label(panel, 11, C.text, "CENTER")
    page.scaleValue:SetPoint("LEFT", down, "RIGHT", 5, 0)
    page.scaleValue:SetSize(62, 29)
    local up = UI.Button(panel, "+", 34, 29, function() TB.Window.SetScale(TB.db.window.scale + 0.05) end)
    up:SetPoint("LEFT", page.scaleValue, "RIGHT", 5, 0)
    local reset = UI.Button(panel, L["RESET POSITION"], 140, 29, TB.Window.ResetPosition)
    reset:SetPoint("RIGHT", panel, "BOTTOMRIGHT", -13, 33)
end

local function Refresh(page)
    local height, step = TB.Snap(page, ROW_HEIGHT), TB.Snap(page, ROW_STEP)
    for index, row in ipairs(page.rows) do
        local on = TB.GetSetting(row.key) and true or false
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", 12, -12 - (index - 1) * step)
        row:SetPoint("RIGHT", -12, 0)
        row:SetHeight(height)
        row.title:ClearAllPoints()
        row.title:SetPoint("TOPLEFT", row.box, "TOPRIGHT", 12, -UI.CapCentre(row.title, row.box:GetHeight()))
        row.check:SetShown(on)
        row.check:SetVertexColor(C.good[1], C.good[2], C.good[3])
        local border = on and C.good or C.border
        row.box:SetBackdropBorderColor(border[1], border[2], border[3], 1)
    end
    page.scaleValue:SetText(math.floor(TB.db.window.scale * 100 + 0.5) .. "%")
end

TB.RegisterPage({ key = "SETTINGS", label = L["SETTINGS"], order = 90, retain = true, build = Build, refresh = Refresh })
TB.Listen("SETTINGS_CHANGED", function() TB.RefreshPage("SETTINGS") end)
