----------------------------------------------------------------------
-- Toolbox - Window
-- The one main window: header (logo, title, status pill, close), profession cards, the tab bar built from the
-- pages tools register (TB.RegisterPage), the page area, resize grip, scale and position. Pages are built on their
-- first show; a failed build stays refused until /reload. Showing the window opens the selected profession's
-- session (a show from the player's key or click is a hardware event; a show from the session's own auto-show finds
-- the session already open, so Session.Open does nothing), hiding it closes the session again.
----------------------------------------------------------------------
local TB = Toolbox
local L = TB.L
local C = TB.COLORS
local UI = TB.UI

local SIDEBAR_WIDTH, HEADER_HEIGHT, TAB_HEIGHT, PAGE_PAD = 234, 58, 43, 9 -- tab bar: 1 + 6 + 29 + 6 + 1
local CARD_INSET = 7 -- cards and caption: 6 empty px to the sidebar's 1-px lines
local MIN_WIDTH, MIN_HEIGHT = 1040, 750 -- 750: Favorites + twelve profession cards at the step 50 (57 + 29 + 8 + 13 * 50 = 744)
local LOGO = "Interface\\AddOns\\Toolbox\\Media\\Logo"

local Window = {}
TB.Window = Window

local pages, order = {}, {} -- pages[key] = { key, label, order, build, refresh, frame, failed, tab }
local frame, minContent = nil, 0

----------------------------------------------------------------------
-- Page registry
----------------------------------------------------------------------
local LayoutTabs, StyleTabs

function TB.RegisterPage(def)
    if type(def) ~= "table" or type(def.key) ~= "string" or pages[def.key] then return false end
    pages[def.key] = def
    order[#order + 1] = def
    table.sort(order, function(a, b) return (a.order or 50) < (b.order or 50) end)
    if frame then LayoutTabs() end
    return true
end

-- Only event-driven views opt in. Keep their existing frames until a model
-- notification, a layout change or closing the window invalidates them.
local function InvalidateViews()
    for _, def in ipairs(order) do def.current = false end
end

local function Render(def)
    def.pending = nil
    def.current = def.retain
    if def.refresh and not TB.SafeCall(def.refresh, def.frame, true) then def.current = false end
    UI.SnapTree(frame)
end

local function ShowPage(def)
    if def.failed then
        TB.Print(L["This page could not be built. Type /tb errors, then /reload."])
        return false
    end
    if not def.frame then
        local page = CreateFrame("Frame", nil, frame.pageHost)
        page:SetAllPoints()
        page:Hide()
        if def.build and not TB.SafeCall(def.build, page) then
            def.failed = true
            TB.Print(L["This page could not be built. Type /tb errors, then /reload."])
            return false
        end
        def.frame = page
    end
    for _, other in ipairs(order) do
        if other.frame then other.frame:SetShown(other == def) end
        UI.SetActive(other.tab, other == def)
    end
    StyleTabs()
    if not def.current then
        Render(def)
    elseif def.resume then
        TB.SafeCall(def.resume)
    end
    return true
end

-- Refreshes a page now-ish (once per frame) when it is visible; a hidden page refreshes on its next show.
function TB.RefreshPage(key)
    local def = pages[key]
    if not def then return end
    def.current = false
    if not (def.frame and def.refresh and def.frame:IsVisible()) then return end
    def.pending = true
    TB.Defer("page:" .. key, function()
        -- A switch away and back may already have consumed this refresh.
        if def.pending and def.frame:IsVisible() then Render(def) end
    end)
end

for _, message in ipairs({ "WINDOW_CLOSED", "PROFESSION_SELECTED", "SESSION_CHANGED", "RECIPES_CHANGED",
    "SETTINGS_CHANGED", "AUCTION_CHANGED", "QUEUE_CHANGED" }) do
    TB.Listen(message, InvalidateViews)
end
TB.On("SKILL_LINES_CHANGED", InvalidateViews)

-- The highlighted card: the Favorites category while it shows (TB.char.showFavorites), else the profession.
local function IsSelected(key)
    if TB.char.showFavorites then return key == TB.Recipes.FAVORITES end
    return key == TB.char.profession
end

-- A saved profession that no longer exists falls back to the first learned one (else the first card).
local function EnsureSelection(list)
    local key = TB.char.profession
    for _, p in ipairs(list) do if p.key == key then return end end
    TB.char.profession = list[1] and list[1].key or nil
end

----------------------------------------------------------------------
-- Profession cards
----------------------------------------------------------------------

local function CardTooltip(card)
    local p = card.profession
    local desc = TB.PROFESSION_BY_KEY[p.key].desc
    GameTooltip:SetOwner(card, "ANCHOR_RIGHT")
    GameTooltip:SetText(p.name, p.color[1], p.color[2], p.color[3])
    if desc then GameTooltip:AddLine(desc, 0.90, 0.92, 0.95, true) end
    GameTooltip:Show()
end

local function CreateCard(sidebar)
    local card = CreateFrame("Button", nil, sidebar, "BackdropTemplate")
    UI.Backdrop(card, C.background, C.border)
    card.accent = card:CreateTexture(nil, "ARTWORK")
    card.accent:SetPoint("TOPLEFT", 0, -1) -- over the border column like the recipe rows: meets the edges
    card.accent:SetPoint("BOTTOMLEFT", 0, 1)
    card.accent:SetWidth(5)
    card.edges = {}
    for i, point in ipairs({ "TOPLEFT", "BOTTOMLEFT" }) do
        local edge = card:CreateTexture(nil, "OVERLAY")
        edge:SetPoint(point, 0, 0)
        edge:SetSnapToPixelGrid(false)
        edge:SetTexelSnappingBias(0)
        edge:SetColorTexture(1, 1, 1, 1) -- tinted by the gradient at refresh
        card.edges[i] = edge
    end
    card.icon = card:CreateTexture(nil, "ARTWORK")
    card.icon:SetSize(UI.ICON, UI.ICON)
    card.icon:SetPoint("LEFT", 11, 0)
    card.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    -- recipe-row look: recipe font sizes as minimum, name/skill on the icon's top/bottom edges
    card.name = UI.Label(card, 10, C.text)
    card.skill = UI.Label(card, 9, C.muted)
    UI.MinFont(card.name, UI.MIN_PRIMARY)
    UI.MinFont(card.skill, UI.MIN_SECONDARY)
    UI.AlignToIcon(card.icon, card.name, card.skill, { card, "RIGHT", -8 })
    card:SetScript("OnClick", function(self) Window.SelectProfession(self.profession.key) end)
    -- the selected card keeps its profession-colour border after hover
    UI.Hover(card, CardTooltip, function(self) return self.profession.color end, function(self)
        return IsSelected(self.profession.key) and self.profession.color or C.border
    end)
    return card
end

local function RefreshCards()
    local sidebar, list = frame.sidebar, TB.Recipes.Professions()
    EnsureSelection(list)
    if TB.Recipes.FavoritesCard then table.insert(list, 1, TB.Recipes.FavoritesCard()) end -- on top
    -- recipe-row height and step; tighter steps when the room is short (player: all twelve stay visible)
    -- caption: capitals 12 px under the sidebar's top line, the first card 12 px under its baseline
    local caption = frame.caption
    local above, cap = UI.GlyphMetrics(UI.LabelSize(caption))
    caption:ClearAllPoints()
    caption:SetPoint("TOPLEFT", CARD_INSET, -(13 - above))
    local top = 13 + cap + 12
    local room = math.max(1, (sidebar:GetHeight() or 0) - top - 8)
    local step = math.min(UI.ROW_STEP, math.floor(room / math.max(1, #list)))
    local height, stepSnapped = TB.Snap(sidebar, math.min(UI.ROW_H, step - 4)), TB.Snap(sidebar, step)
    for index, p in ipairs(list) do
        local card = frame.cards[index] or CreateCard(sidebar)
        frame.cards[index] = card
        card.profession = p
        local selected = IsSelected(p.key)
        card:ClearAllPoints()
        card:SetPoint("TOPLEFT", CARD_INSET, -top - (index - 1) * stepSnapped)
        card:SetPoint("RIGHT", -CARD_INSET, 0)
        card:SetHeight(height)
        card.accent:SetColorTexture(p.color[1], p.color[2], p.color[3], 1)
        card.accent:SetAlpha(p.learned and 1 or 0.35)
        if p.atlas then card.icon:SetAtlas(p.atlas) else
            card.icon:SetTexture(p.icon)
            card.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
        end
        card.icon:SetDesaturated(not p.learned)
        card.icon:SetAlpha(p.learned and 1 or 0.6)
        card.name:SetText(p.name)
        local nameColor = p.learned and C.text or C.muted
        card.name:SetTextColor(nameColor[1], nameColor[2], nameColor[3], 1)
        -- learned: name on the icon top, skill on its bottom; unlearned: the name alone, centred (no "Not learned")
        if p.learned then
            card.skill:SetText(p.skillText or ((p.rank or 0) .. " / " .. (p.max or 0)))
            card.skill:SetTextColor(C.muted[1], C.muted[2], C.muted[3], 1) -- info colour
        else
            card.skill:SetText("")
        end
        card.skill:SetShown(p.learned and true or false)
        UI.AlignToIcon(card.icon, card.name, p.learned and card.skill or nil, { card, "RIGHT", -8 })
        -- unselected: profession colour fading out over the full card; selected: the full frame below instead
        local alpha = p.learned and 1 or 0.35
        for _, edge in ipairs(card.edges) do
            if CreateColor then
                edge:SetGradient("HORIZONTAL", CreateColor(p.color[1], p.color[2], p.color[3], alpha),
                    CreateColor(p.color[1], p.color[2], p.color[3], 0))
            end
            edge:SetHeight(TB.Snap(card, 0.01, 1))
            edge:SetWidth(SIDEBAR_WIDTH - 2 * CARD_INSET) -- fade over the full card
            edge:SetShown(not selected)
        end
        local bg, border = selected and C.hover or C.background, selected and p.color or C.border
        card:SetBackdropColor(bg[1], bg[2], bg[3], UI.IsClassic and UI.IsClassic() and (bg[4] or 1) or 1) -- classic: faint gold
        card:SetBackdropBorderColor(border[1], border[2], border[3], 1)
        card:Show()
    end
    for index = #list + 1, #frame.cards do frame.cards[index]:Hide() end
end

-- Theme flag accentFromProfession (platesInv): the accent takes the selected profession's colour, in place like
-- TB.ApplyTheme; any other theme gets its own accent back. Returns true when the colour changed.
local function ProfessionAccent()
    local style = TB.THEME_STYLE or {}
    -- the highlighted card's colour: Favorites' gold while it shows, like any profession
    local key = TB.char and (TB.char.showFavorites and TB.Recipes.FAVORITES or TB.char.profession)
    local p = style.accentFromProfession and key and TB.PROFESSION_BY_KEY[key]
    local c = (p and p.color) or (style.colors and style.colors.accent)
    local a = C.accent
    if not c or (a[1] == c[1] and a[2] == c[2] and a[3] == c[3]) then return false end
    a[1], a[2], a[3] = c[1], c[2], c[3]
    return true
end

local function RefreshChrome()
    if not (frame and frame:IsShown()) then return end
    if ProfessionAccent() then
        UI.RestyleAccent()
        TB.RefreshPage(TB.db.window.tab)
    end
    RefreshCards()
end

----------------------------------------------------------------------
-- Geometry: bounds follow the screen (max = UIParent size at the window scale) and the craft page's content width.
----------------------------------------------------------------------
local function MinWidth()
    return math.max(MIN_WIDTH, SIDEBAR_WIDTH + 2 + PAGE_PAD * 2 + minContent)
end

-- Pixel-exact UI: the window's effective scale is snapped so one UI unit is a whole number of
-- physical pixels (the player's scale 0.92 at 1440p gave 0.984 px per unit: ~900 of 935 edges sat between pixels). Then
-- every whole-unit offset and size in every page lands on whole pixels, without per-element snapping.
-- Snapping only near a whole number: rounding every scale made 0.75-1.20 identical at 1440p/UIParent 0.64
-- (all 1 px/unit), so WINDOW SCALE never changed the window. Other scales keep the chosen size with fractional pixels.
local SNAP_TOLERANCE = 0.025 -- px per unit; below the 0.05 setting step
function TB.PixelScale()
    local scale = TB.db.window.scale * TB.SCALE_BASE -- the setting's 100 % is the former 85 %
    local parent = UIParent and UIParent.GetEffectiveScale and UIParent:GetEffectiveScale()
    local height
    if GetPhysicalScreenSize then _, height = GetPhysicalScreenSize() end -- `a and f()` keeps only one value
    if not (parent and parent > 0 and height and height > 0) then return scale end
    local exact = scale * parent * height / 768
    local perUnit = math.floor(exact + 0.5) -- nearest whole pixels per unit
    if perUnit < 1 or math.abs(exact - perUnit) > SNAP_TOLERANCE then return scale end
    return perUnit * 768 / height / parent
end

local function ApplyBounds()
    local scale = frame:GetScale()
    local maxW = math.max(MinWidth(), math.floor((UIParent:GetWidth() or 1600) / scale))
    local maxH = math.max(MIN_HEIGHT, math.floor((UIParent:GetHeight() or 1000) / scale))
    frame:SetResizeBounds(MinWidth(), MIN_HEIGHT, maxW, maxH)
    return maxW, maxH
end

-- Saved as the top-left corner from the screen's bottom-left (pixel 0) in whole units: a CENTER anchor puts the edges of an
-- odd-sized window on half pixels.
local function SavePosition()
    local w = TB.db.window
    local left, top = frame:GetLeft(), frame:GetTop()
    if not (left and top) then return end
    w.point, w.relativePoint = "TOPLEFT", "BOTTOMLEFT"
    w.x, w.y = math.floor(left + 0.5), math.floor(top + 0.5)
end

local function SaveSize()
    TB.db.window.width = math.floor((frame:GetWidth() or 1120) + 0.5)
    TB.db.window.height = math.floor((frame:GetHeight() or 720) + 0.5)
end

local followers = setmetatable({}, { __mode = "k" }) -- a dropped window is not kept alive
local function ApplyFollowers()
    local scale = TB.PixelScale()
    for f, onScale in pairs(followers) do
        f:SetScale(scale)
        local minW, minH = f:GetResizeBounds()
        if minW then
            f:SetResizeBounds(minW, minH, math.max(minW, math.floor((UIParent:GetWidth() or 1600) / scale)),
                math.max(minH, math.floor((UIParent:GetHeight() or 1000) / scale)))
        end
        if onScale then TB.SafeCall(onScale, f) end
    end
end

function Window.FollowScale(f, onScale)
    followers[f] = onScale or false
    ApplyFollowers()
end

local function ApplyGeometry()
    InvalidateViews()
    local w = TB.db.window
    w.scale = TB.Clamp(w.scale, 0.75, 1.35)
    frame:SetScale(TB.PixelScale())
    local maxW, maxH = ApplyBounds()
    w.width = math.floor(TB.Clamp(w.width, MinWidth(), maxW) + 0.5)
    w.height = math.floor(TB.Clamp(w.height, MIN_HEIGHT, maxH) + 0.5)
    frame:SetSize(w.width, w.height)
    -- UI.MoveTo: a refused SetPoint keeps the old place instead of leaving the window anchorless
    UI.MoveTo(frame, w.point or "CENTER", UIParent, w.relativePoint or "CENTER", w.x or 0, w.y or 25)
    if w.point ~= "TOPLEFT" or w.relativePoint ~= "BOTTOMLEFT" then -- older saves: convert once to the corner anchor
        SavePosition()
        UI.MoveTo(frame, "TOPLEFT", UIParent, "BOTTOMLEFT", w.x or 0, w.y or 0)
    end
    UI.SnapRegion(frame) -- the window's corner and size on whole pixels at any scale; children follow in SnapTree
    local height
    if GetPhysicalScreenSize then _, height = GetPhysicalScreenSize() end -- `a and f()` keeps only the width
    if height and UI.SetPixelK((frame:GetEffectiveScale() or 0) * height / 768) and frame.tbBuilt then
        UI.Restyle() -- whole-pixel fonts and glyph metrics of the new scale: every label and alignment again
    end
end

----------------------------------------------------------------------
-- Construction
----------------------------------------------------------------------
local function CreateStartupButton(anchor)
    local button = UI.Button(frame.header, "", 30, 30)
    button:SetPoint("RIGHT", anchor, "LEFT", -8, 0)
    local icon = button:CreateTexture(nil, "ARTWORK")
    icon:SetSize(20, 20)
    icon:SetPoint("CENTER")
    icon:SetTexture(TB.PROFESSION_BY_KEY[TB.Recipes.FAVORITES].icon)
    icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    icon:SetDesaturated(TB.db.window.openFavorites == false)
    local function Tooltip()
        GameTooltip:SetOwner(button, "ANCHOR_BOTTOM")
        GameTooltip:SetText(TB.db.window.openFavorites ~= false and L["Open with Favorites"] or L["Open with last profession"])
        GameTooltip:AddLine(L["Click to switch."], 1, 1, 1)
        GameTooltip:Show()
    end
    button:HookScript("OnEnter", Tooltip)
    button:HookScript("OnLeave", function() GameTooltip:Hide() end)
    button:SetScript("OnClick", function()
        TB.db.window.openFavorites = TB.db.window.openFavorites == false
        icon:SetDesaturated(not TB.db.window.openFavorites)
        if button.hovered then Tooltip() end
    end)
    return button
end

-- SETTINGS is no tab: a smaller button in the header, 8 px left of the close button, as high as it
local HEADER_PAGES = { SETTINGS = true }
-- Resolve card-specific tabs, including a saved tab restored on another character.
local function ContextTab(key)
    if key == "GUILD" and TB.char.showFavorites then return "CRAFT" end
    if (key == "GUIDE" or key == "COOLDOWNS") and pages.GUIDE and pages.COOLDOWNS then
        return TB.char.showFavorites and "COOLDOWNS" or "GUIDE"
    end
    return key
end

LayoutTabs = function()
    local slot = 0
    for _, def in ipairs(order) do
        local inHeader = HEADER_PAGES[def.key]
        if not def.tab then
            local parent = inHeader and frame.header or frame.nav
            def.tab = UI.Button(parent, def.label or def.key, inHeader and 0 or 142, inHeader and 30 or 29,
                function() Window.SetTab(def.key) end)
            if not inHeader then def.tab.tbKind = "tab" end -- classic: PanelTabButtonTemplate art
            def.tab.inHeader = inHeader
            UI.ExactFont(def.tab.label, TB.FONT_SIZES.tab)
            if inHeader then def.tab:SetWidth(math.ceil(def.tab.label:GetStringWidth() or 60) + 24) end
        end
        local visible = ContextTab(def.key) == def.key
        def.tab:SetShown(visible)
        def.tab:ClearAllPoints()
        if inHeader then
            def.tab:SetPoint("RIGHT", frame.close, "LEFT", -8, 0)
            if def.key == "SETTINGS" and not frame.defaultUI then
                local button = UI.Button(frame.header, "DEFAULT UI", 0, 30, TB.Session.ShowDefaultUI)
                UI.ExactFont(button.label, TB.FONT_SIZES.tab)
                button:SetWidth(math.ceil(button.label:GetStringWidth() or 60) + 24)
                button:SetPoint("RIGHT", def.tab, "LEFT", -8, 0)
                frame.defaultUI = button
                if TB.Recipes.FAVORITES then frame.startupButton = CreateStartupButton(button) end
                frame.themeDropdown:ClearAllPoints()
                frame.themeDropdown:SetPoint("RIGHT", frame.startupButton or button, "LEFT", -8, 0)
            end
        elseif visible then
            slot = slot + 1
            def.tab:SetPoint("LEFT", PAGE_PAD + (slot - 1) * 148, 0) -- first tab on the elements' line (8 empty px), 6 between
        end
        UI.SetActive(def.tab, def.key == TB.db.window.tab)
    end
    StyleTabs()
end

local function SyncContextTabs()
    if not (pages.GUIDE and pages.COOLDOWNS) then return end
    local guide = pages.GUIDE.tab
    if guide and guide:IsShown() ~= (ContextTab("GUIDE") == "GUIDE") then LayoutTabs() end
    TB.db.window.tab = ContextTab(TB.db.window.tab)
end

-- Theme tab style "underline" (Turtle): the active tab is a panel-filled tab with a 2-px accent line instead of the
-- accent fill; runs after every Paint of a tab (SetActive, hover, Restyle). Style "fill" keeps Paint's look.
function Window.StyleTab(tab)
    if not tab.underline then
        tab.underline = tab:CreateTexture(nil, "OVERLAY")
        tab.underline:SetPoint("BOTTOMLEFT", 1, 1)
        tab.underline:SetPoint("BOTTOMRIGHT", -1, 1)
        tab.underline:SetHeight(2)
        tab:HookScript("OnEnter", function(t) Window.StyleTab(t) end) -- looked up per call: replaceable live
        tab:HookScript("OnLeave", function(t) Window.StyleTab(t) end)
    end
    local style = TB.THEME_STYLE ~= nil and TB.THEME_STYLE.tabStyle == "underline"
    local underline = style and tab.active == true
    tab.underline:SetColorTexture(C.accent[1], C.accent[2], C.accent[3], 1)
    tab.underline:SetShown(underline and not tab.inHeader) -- SETTINGS: only its 1-px accent border
    -- like the profession cards: selected = light grey fill + the accent line, hover = only the
    -- border in the accent, the fill stays the normal one
    if underline then
        tab:SetBackdropColor(C.hover[1], C.hover[2], C.hover[3], 1)
        local edge = tab.inHeader and C.accent or C.border -- SETTINGS: also the border in the accent
        tab:SetBackdropBorderColor(edge[1], edge[2], edge[3], edge[4] or 1)
        tab.label:SetTextColor(C.text[1], C.text[2], C.text[3], 1)
    elseif style and tab.hovered and tab.enabledState ~= false then
        tab:SetBackdropColor(C.raised[1], C.raised[2], C.raised[3], C.raised[4] or 1)
        tab:SetBackdropBorderColor(C.accent[1], C.accent[2], C.accent[3], 1)
    end
end

StyleTabs = function()
    for _, def in ipairs(order) do if def.tab then Window.StyleTab(def.tab) end end
end

-- Window chrome that UI.Restyle cannot know: title font/colour, design dropdown value, grip arrow, tab style.
local function PaintChrome()
    local style = TB.THEME_STYLE or {}
    local titleSize = TB.FONT_SIZES[style.titleSize or "windowTitle"]
    local fitSize
    if style.titleSize == "fit" and frame.logo then -- largest title that fits beside the logo (recipe-row rule)
        local _, subtitleCap = UI.GlyphMetrics(UI.LabelSize(frame.subtitle), 1) -- design metrics: same title at every scale
        fitSize = UI.FitSize(math.floor(frame.logo:GetHeight() + 0.5) - UI.LINE_GAP - subtitleCap,
            TB.FONT_SIZES.pageTitle)
        titleSize = fitSize - (style.titleShrink or 0)
    end
    frame.title:SetFont(TB.TITLE_FONT or STANDARD_TEXT_FONT, titleSize, "")
    frame.title.tbSize = titleSize -- the metrics UI.AlignToIcon reads
    if frame.logo then
        UI.AlignToIcon(frame.logo, frame.title, frame.subtitle)
        if fitSize and titleSize ~= fitSize then
            -- smaller than the fit: keep the fitted title's baseline, so the gap to the description stays
            local _, fitCap = UI.GlyphMetrics(fitSize)
            local _, cap = UI.GlyphMetrics(titleSize)
            frame.title:ClearAllPoints()
            frame.title:SetPoint("TOPLEFT", frame.logo, "TOPRIGHT", UI.TEXT_GAP, UI.CapOffset(frame.title) - (fitCap - cap))
        end
    end
    local tc = style.titleColor == "accent" and C.accent or C.text
    frame.title:SetTextColor(tc[1], tc[2], tc[3], 1)
    if UI.FitDropdown then UI.FitDropdown(frame.themeDropdown) end -- the design's font sets the width
    UI.UpdateDropdown(frame.themeDropdown, TB.THEME)
    frame.grip.tint(C.accent)
    StyleTabs()
    if frame.shadow then frame.shadow:SetShown(style.shadow ~= false) end
end

local function CreateHeader()
    local header = CreateFrame("Frame", nil, frame, "BackdropTemplate")
    -- chrome panels share their edges with the window and each other: every border line stays 1 px
    header:SetPoint("TOPLEFT", 0, 0)
    header:SetPoint("TOPRIGHT", 0, 0)
    header:SetHeight(HEADER_HEIGHT)
    header:EnableMouse(true)
    UI.Backdrop(header, C.panel, C.border)
    if UI.SetKind then UI.SetKind(header, "plain") end -- classic: on the window's own background
    -- an insecure window may move in combat; own drag (UI.DragMove), StartMoving left it without a rect
    UI.DragMove(header, frame, function()
        SavePosition()
        ApplyGeometry() -- back on whole pixels after the free drag
    end)

    local logo = header:CreateTexture(nil, "ARTWORK")
    logo:SetTexture(LOGO)
    logo:SetSize(44, 44) -- larger
    logo:SetTexCoord(5 / 256, 251 / 256, 13 / 256, 1) -- the art without the file's transparent margin (measured)
    logo:SetPoint("TOPLEFT", 7, -7) -- same margin left, top and bottom in the 58-px header (6 px inside the border)
    local title = UI.Label(header, 16, C.text)
    UI.ExactFont(title, TB.FONT_SIZES.windowTitle)
    title:SetText(L["ToolBox"] .. "  Beta V1.0.0") -- mixed case
    local subtitle = UI.Label(header, 10, C.muted)
    subtitle:SetText(L["RECIPES  •  CRAFTING QUEUE  •  SHOPPING  •  LEVELING GUIDES"])
    frame.logo, frame.title, frame.subtitle = logo, title, subtitle
    -- like the recipe rows: title caps on the logo top, description baseline on its bottom (PaintChrome re-aligns)
    UI.AlignToIcon(logo, title, subtitle)

    local close = UI.Button(header, "", 32, 30, Window.Hide) -- a thin ✕ in the profession colour
    close.textColor = C.accent
    if UI.SetIcon then UI.SetIcon(close, UI.CLOSE_ICON, 18) end
    frame.header, frame.close = header, close -- the SETTINGS button sits left of it (LayoutTabs)
    if UI.SetKind then UI.SetKind(close, "close") end -- classic: RedButton-Exit
    close:SetPoint("RIGHT", -12, 0)
    UI.ExactFont(close.label, 17)

    -- design picker: every theme listed (the current one too); its menu is DIALOG strata, above the MEDIUM window
    local labels = {}
    for _, key in ipairs(TB.THEME_ORDER) do labels[key] = TB.THEMES[key].label or key end
    local themeDropdown = UI.Dropdown(header, TB.THEME_ORDER, labels, Window.SetTheme)
    themeDropdown.showActive = true
    themeDropdown:SetHeight(30)
    themeDropdown:SetPoint("RIGHT", close, "LEFT", -10, 0)
    themeDropdown:SetShown(TB.THEME_PICKER == true) -- release: Modern only
    frame.themeDropdown = themeDropdown

end

local function CreateResizeGrip()
    -- the shared corner grip (UI.ResizeGrip); after the free resize: whole units, saved, pages repainted
    frame.grip = UI.ResizeGrip(frame, function()
        SaveSize()
        SavePosition()
        ApplyGeometry() -- whole-unit size and corner after the free resize
        RefreshChrome()
        TB.RefreshPage(TB.db.window.tab)
    end)
end

local function Create()
    frame = CreateFrame("Frame", "ToolboxFrame", UIParent, "BackdropTemplate")
    frame:Hide() -- created hidden: the first Show runs OnShow (loads the selection and the session)
    tinsert(UISpecialFrames, "ToolboxFrame") -- Escape closes it like Blizzard's windows
    frame:SetFrameStrata("MEDIUM") -- like Blizzard windows: the last clicked or opened one comes to front
    frame:SetToplevel(true)
    frame:SetClampedToScreen(true)
    frame:SetMovable(true)
    frame:SetResizable(true)
    frame:EnableMouse(true)
    UI.Backdrop(frame, C.background, C.border)
    if UI.SetKind then UI.SetKind(frame, "window") end -- classic: Blizzard's metal frame
    local shadow = frame:CreateTexture(nil, "BACKGROUND", nil, -8)
    shadow:SetPoint("TOPLEFT", -10, 10)
    shadow:SetPoint("BOTTOMRIGHT", 10, -10)
    shadow:SetColorTexture(0, 0, 0, 0.48)
    frame.shadow = shadow
    frame.cards = {}
    ApplyGeometry()
    CreateHeader()

    local sidebar = CreateFrame("Frame", nil, frame, "BackdropTemplate")
    sidebar:SetPoint("TOPLEFT", frame.header, "BOTTOMLEFT", 0, 1) -- shares the header's bottom line (1 px, UI.SnapRegion)
    sidebar:SetPoint("BOTTOMLEFT", 0, 0)
    sidebar:SetWidth(SIDEBAR_WIDTH)
    UI.Backdrop(sidebar, C.panel, C.border)
    if UI.SetKind then UI.SetKind(sidebar, "inset") end
    local caption = UI.Label(sidebar, 10, C.muted)
    UI.MinFont(caption, UI.MIN_SECONDARY)
    caption:SetPoint("TOPLEFT", CARD_INSET, -6) -- RefreshCards places it by its glyph metrics
    caption:SetText(L["PROFESSIONS"])
    frame.caption = caption
    sidebar:SetScript("OnSizeChanged", RefreshChrome)
    frame.sidebar = sidebar

    local nav = CreateFrame("Frame", nil, frame, "BackdropTemplate")
    nav:SetPoint("TOPLEFT", sidebar, "TOPRIGHT", -1, 0) -- shares the sidebar's right line and the header's bottom line
    nav:SetPoint("TOPRIGHT", frame.header, "BOTTOMRIGHT", 0, 1)
    nav:SetHeight(TAB_HEIGHT)
    UI.Backdrop(nav, C.panel, C.border)
    if UI.SetKind then UI.SetKind(nav, "plain") end
    frame.nav = nav

    local host = CreateFrame("Frame", nil, frame)
    host:SetPoint("TOPLEFT", nav, "BOTTOMLEFT", PAGE_PAD, -PAGE_PAD)
    host:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -PAGE_PAD, PAGE_PAD) -- 8 empty px to the window line on every side
    frame.pageHost = host

    CreateResizeGrip()
    LayoutTabs()
    PaintChrome()
    if UI.OnRestyle then UI.OnRestyle(PaintChrome) UI.OnRestyle(InvalidateViews) end

    frame:SetScript("OnShow", function()
        SyncContextTabs()
        RefreshChrome()
        local def = pages[TB.db.window.tab]
        if not (def and ShowPage(def)) then
            for _, other in ipairs(order) do
                if other.tab:IsShown() and not other.failed and ShowPage(other) then
                    TB.db.window.tab = other.key
                    break
                end
            end
        end
        -- a key/click show may open the session now (a timer would lack the hardware event); the auto-show of an
        -- open session is a no-op there. Without the gate an open would pop Blizzard's window: then only crafting does.
        local quiet = Window.quietShow
        Window.quietShow = nil
        if not quiet and TB.char.profession and TB.Session.Gated() then TB.Session.Open(TB.char.profession) end
    end)
    frame:SetScript("OnHide", function()
        TB.Send("WINDOW_CLOSED")
        TB.Session.Close()
    end)
    frame.tbBuilt = true -- later scale changes restyle (UI.SetPixelK in ApplyGeometry)
    return frame
end

----------------------------------------------------------------------
-- Public API
----------------------------------------------------------------------
function Window.Frame()
    if not frame and TB.loaded then Create() end
    return frame
end

function Window.IsShown()
    return frame ~= nil and frame:IsShown()
end

-- hardware event, so OpenTradeSkill/CastSpellByName would be blocked)
-- keep: the caller picked the list already (ShowProfession, ShowRecipe).
function Window.Show(quiet, keep)
    local f = Window.Frame()
    if f and not f:IsShown() then
        if not keep and TB.Recipes.FAVORITES then
            if TB.db.window.openFavorites ~= false then
                Window.SelectProfession(TB.Recipes.FAVORITES)
            else
                TB.char.showFavorites = nil
                Window.SelectProfession(TB.char.profession, true)
            end
        end
        Window.quietShow = quiet == true or nil
        f:Show()
        Window.quietShow = nil
    end
end

function Window.Hide()
    if frame and frame:IsShown() then frame:Hide() end
end

function Window.Toggle()
    if Window.IsShown() then return Window.Hide() end
    Window.SetTab("CRAFT")
    Window.Show()
end

function Window.Tab()
    return TB.db.window and TB.db.window.tab
end

-- While hidden only the saved tab changes; the next show builds and shows it.
function Window.SetTab(key)
    key = ContextTab(key)
    local def = pages[key]
    if not def then return false end
    TB.db.window.tab = key
    if not Window.IsShown() then return true end
    return ShowPage(def)
end

-- Card clicks open the profession's session in the same input; from the session's auto-show the session is already
-- open and Session.Open does nothing.
-- Every profession keeps its own list position and selection. Only Favorites starts on its defaults.
function Window.SelectProfession(key, keepView)
    if not TB.PROFESSION_BY_KEY[key] then return false end
    if key == TB.Recipes.FAVORITES then -- a list, not a profession: no session, every other page keeps the profession
        if not keepView and TB.Recipes.ResetView then TB.Recipes.ResetView(key) end
        TB.char.showFavorites = true
        TB.Send("PROFESSION_SELECTED", key)
        return true
    end
    TB.char.showFavorites = nil
    TB.char.profession = key
    TB.Send("PROFESSION_SELECTED", key)
    if Window.IsShown() and TB.Session.Gated() then TB.Session.Open(key) end
    return true
end

function Window.ShowProfession(key)
    Window.SelectProfession(key)
    Window.SetTab("CRAFT")
    Window.Show(nil, true)
end

local function Listed(recipe)
    local list = TB.Recipes.List(recipe.prof, TB.Recipes.View(recipe.prof), "")
    for _, item in ipairs(list and list.items or {}) do
        if item.recipe and item.recipe.id == recipe.id then return true end
    end
    return false
end

function Window.ShowRecipe(recipeID)
    local recipe = TB.Recipes and TB.Recipes.Find(recipeID)
    if not (recipe and TB.PROFESSION_BY_KEY[recipe.prof]) then return false end
    if TB.char.showFavorites or TB.char.profession ~= recipe.prof then Window.SelectProfession(recipe.prof) end
    if not Listed(recipe) then
        local view = TB.Recipes.View(recipe.prof)
        view.filter, view.show, view.slot = "ALL", "FILTER", "SLOTS"
        if recipe.categoryID then TB.db.collapsed[recipe.prof .. ":" .. recipe.categoryID] = nil end
    end
    Window.SetTab("CRAFT")
    Window.Show(nil, true)
    TB.Send("SHOW_RECIPE", recipe.id)
    C_Timer.After(0, function() TB.Send("SHOW_RECIPE", recipe.id) end)
    return true
end

-- w = the width the page area needs (the craft page's list + detail); the window minimum grows with it.
function Window.SetMinContentWidth(w)
    minContent = math.max(0, tonumber(w) or 0)
    if not frame then return end
    ApplyBounds()
    if frame:GetWidth() < MinWidth() then
        frame:SetWidth(MinWidth())
        SaveSize()
    end
end

function Window.SetScale(value)
    TB.db.window.scale = TB.Clamp(value, 0.75, 1.35)
    ApplyFollowers() -- also with the main window not built yet (the plan opens at the AH on its own)
    if not frame then return end
    ApplyGeometry()
    -- a new scale moves the pixel grid: the deferred page refresh re-snaps the visible rows
    RefreshChrome()
    TB.RefreshPage(TB.db.window.tab)
end

-- name: a key of TB.THEMES (unknown -> TB.ApplyTheme's fallback). Saved; a built window repaints at once (no
-- reload); hidden pages repaint on their next show (ShowPage refreshes).
function Window.SetTheme(name)
    local resolved = TB.ApplyTheme(name)
    TB.db.window.theme = resolved
    ProfessionAccent()
    if frame then
        UI.Restyle()
        RefreshChrome()
        LayoutTabs()
        TB.RefreshPage(TB.db.window.tab)
        UI.SnapTree(frame)
    end
    return resolved
end

function Window.ResetPosition()
    local w = TB.db.window
    w.point, w.relativePoint, w.x, w.y = "CENTER", "CENTER", 0, 25
    if frame then UI.MoveTo(frame, "CENTER", UIParent, "CENTER", 0, 25) end
    Window.SetScale(1)
end

TB.Listen("PROFESSION_SELECTED", function()
    local previous = Window.Tab()
    SyncContextTabs()
    if previous ~= Window.Tab() and Window.IsShown() then Window.SetTab(Window.Tab()) end
end)

for _, message in ipairs({ "SESSION_CHANGED", "RECIPES_CHANGED", "PROFESSION_SELECTED" }) do
    TB.Listen(message, function() TB.Defer("window:chrome", RefreshChrome) end)
end
TB.On("SKILL_LINES_CHANGED", function() TB.Defer("window:chrome", RefreshChrome) end)
-- a new UI scale or resolution moves the pixel grid and the screen bounds (F248)
for _, event in ipairs({ "UI_SCALE_CHANGED", "DISPLAY_SIZE_CHANGED" }) do
    TB.On(event, function() if frame then Window.SetScale(TB.db.window.scale) end end)
end

-- Blizzard shows panels (the world map from /mappin, key bindings) without raising them: the one opened last comes to
-- front, a click raises either window (toplevel). Raise is a widget call, it writes no Blizzard Lua fields.
hooksecurefunc("ShowUIPanel", function(panel)
    if frame and frame:IsShown() and panel and panel ~= frame then pcall(panel.Raise, panel) end
end)

-- Made by Kirchlive  Beta push not for Share or Curseforge
