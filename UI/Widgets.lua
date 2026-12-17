----------------------------------------------------------------------
-- Toolbox - Widgets
-- The widget factory every page uses (TB.UI): backdrops, labels, buttons with an active/enabled state, dropdowns,
-- edit boxes, pixel-snapped scroll areas and the comparison-free item tooltip. The look is the dark dashboard
-- palette of TB.COLORS.
----------------------------------------------------------------------
local TB = Toolbox
local C = TB.COLORS

local UI = {}
TB.UI = UI

-- Design switch: every widget built here keeps its colour table references (TB.ApplyTheme changes those tables in
-- place) and a repaint function; UI.Restyle runs them all, then the pages' UI.OnRestyle callbacks.
local painters = setmetatable({}, { __mode = "k" }) -- [widget] = function(widget)
local restyleCallbacks = {}

local function Font() return TB.FONT or STANDARD_TEXT_FONT end

-- Physical pixels per UI unit of the window (UI.SetPixelK from the window geometry; 1.2 at 100 % on 1440p/UIParent
-- 0.64). The client keeps font sizes in whole units and renders them at round(size * k) px (measured 2026-11-23:
-- 15 units at 1.32 -> 20-px string height), so UI.GlyphMetrics looks up that pixel size.
local K = 1
function UI.PixelK() return K end
-- units on whole pixels at the current scale (where SnapRegion puts a region placed at `units`)
function UI.Px(units) return math.floor(units * K + 0.5) / K end
-- the label's own pixels per unit (windows on UIParent such as the purchase dialogs have another k than the Toolbox
-- window); the global K when the client gives no usable value
function UI.LabelK(label)
    local height
    if GetPhysicalScreenSize then _, height = GetPhysicalScreenSize() end
    local scale = label and label.GetEffectiveScale and label:GetEffectiveScale()
    if not (height and scale) or (issecretvalue and issecretvalue(scale)) or scale <= 0 then return K end
    return scale * height / 768
end
function UI.SetPixelK(k)
    if not (k and k > 0) or math.abs(k - K) < 0.0001 then return false end
    K = k
    return true
end

-- Label size: an exact size (UI.ExactFont) as given; otherwise design size + TB.FONT_BUMP + the theme's labelBump
-- (narrow body fonts such as Arial Narrow need a few px more to read like the default font).
-- Floor for every label: at least the recipe list's info line (design 9 + its row extra 2);
-- label.tbNoFloor opts out (only the LEARN button, which must fit its 33-px slot).
UI.MIN_TEXT_DESIGN = 11
function UI.LabelSize(label) -- table-routed: replaceable live (hotfn)
    local bump = TB.FONT_BUMP + ((TB.THEME_STYLE and TB.THEME_STYLE.labelBump) or 0)
    local size = label.tbExact and label.tbSize or label.tbDesign + bump + (label.tbExtra or 0)
    if label.tbNoFloor then return size end
    return math.max(size, UI.MIN_TEXT_DESIGN + bump)
end

-- extra px on one label's size (layouts that have room, e.g. recipe rows); survives UI.Restyle
function UI.SetLabelExtra(label, extra)
    label.tbExtra = extra
    label:SetFont(Font(), UI.LabelSize(label), "")
end

-- Glyph box metrics of the current body font, measured on this client (2026-11-20, 1 px per unit, "HHH" ink rows;
-- 9-40 px gaps filled 2026-11-23 with "H" probes at the pixel size): px empty above the capitals, cap height, px below
-- the baseline, keyed by rendered pixel size. Other sizes/fonts: estimated.
local GLYPHS = {
    ["Fonts\\ARIALN.TTF"] = {
        [9] = { 1, 6, 2 }, [10] = { 1, 7, 2 }, [11] = { 1, 8, 2 }, [12] = { 2, 8, 2 }, [13] = { 2, 9, 2 },
        [14] = { 1, 10, 3 }, [15] = { 1, 11, 3 }, [16] = { 1, 12, 3 }, [17] = { 2, 12, 3 }, [18] = { 2, 13, 3 },
        [19] = { 1, 14, 4 }, [20] = { 2, 14, 4 }, [21] = { 2, 15, 4 }, [22] = { 2, 16, 4 }, [23] = { 2, 17, 4 },
        [24] = { 3, 17, 4 }, [25] = { 2, 18, 5 }, [26] = { 2, 19, 5 }, [27] = { 3, 19, 5 }, [28] = { 3, 20, 5 },
        [29] = { 3, 21, 5 }, [30] = { 2, 22, 6 }, [31] = { 3, 22, 6 }, [32] = { 3, 23, 6 }, [33] = { 3, 24, 6 },
        [34] = { 4, 24, 6 }, [35] = { 4, 25, 6 }, [36] = { 4, 26, 6 }, [37] = { 3, 27, 7 }, [38] = { 4, 27, 7 },
        [39] = { 4, 28, 7 }, [40] = { 4, 29, 7 } },
    ["Fonts\\FRIZQT__.TTF"] = {
        [9] = { 1, 6, 2 }, [10] = { 1, 7, 2 }, [11] = { 1, 8, 2 }, [12] = { 3, 8, 1 }, [13] = { 2, 9, 2 },
        [14] = { 1, 10, 3 }, [15] = { 2, 10, 3 }, [16] = { 2, 11, 3 }, [17] = { 2, 12, 3 }, [18] = { 1, 13, 4 },
        [19] = { 2, 13, 4 }, [20] = { 2, 14, 4 }, [21] = { 2, 15, 4 }, [22] = { 2, 15, 5 }, [23] = { 2, 16, 5 },
        [24] = { 2, 17, 5 }, [25] = { 3, 17, 5 }, [26] = { 3, 18, 5 }, [27] = { 2, 19, 6 }, [28] = { 2, 20, 6 },
        [29] = { 3, 20, 6 }, [30] = { 3, 21, 6 }, [31] = { 3, 22, 6 }, [32] = { 3, 22, 7 }, [33] = { 3, 23, 7 },
        [34] = { 3, 24, 7 }, [35] = { 4, 24, 7 }, [36] = { 5, 25, 6 }, [37] = { 3, 26, 8 }, [38] = { 4, 26, 8 },
        [39] = { 4, 27, 8 }, [40] = { 4, 28, 8 } },
}
-- Largest measured size of the body font whose caps + descent stay within `room`. Design rule at 1 px per unit (scale-free: the title keeps its units at every scale); candidates are the sizes measured
-- on 2026-11-20, so the gap sizes filled later do not change the player-approved title (ARIALN 34 - 7 = 27).
local FIT_SIZES = { 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 27, 28, 30, 32, 34, 36 }
function UI.FitSize(room, fallback)
    local best
    for _, size in ipairs(FIT_SIZES) do
        local m = GLYPHS[Font()] and GLYPHS[Font()][size]
        if m and m[2] + m[3] <= room and (not best or size > best) then best = size end
    end
    return best or fallback
end

-- size in units -> metrics in units at the current scale (looked up at the rendered whole-pixel size); k overrides it
-- (1 = the design metrics, for scale-free choices such as the title fit)
function UI.GlyphMetrics(size, k)
    local K = k or K
    local px = math.max(1, math.floor(size * K + 0.5))
    local m = GLYPHS[Font()] and GLYPHS[Font()][px]
    if m then return m[1] / K, m[2] / K, m[3] / K end
    local above, below = math.floor(px * 0.12 + 0.5), math.floor(px * 0.18 + 0.5)
    return above / K, (px - above - below) / K, below / K
end

----------------------------------------------------------------------
-- Recipe-row metrics every list follows: icon 31, element 46 high (list step 50), text 9 px right
-- of the icon, 3 px between two lines; fonts at least the recipe sizes (design-equivalent: name 12, category 11).
----------------------------------------------------------------------
UI.ICON, UI.ROW_H, UI.ROW_STEP, UI.TEXT_GAP, UI.LINE_GAP = 31, 46, 50, 9, 3
UI.MIN_PRIMARY, UI.MIN_SECONDARY = 12, 11

-- Raises a non-exact label to at least minDesign (design size + extra); a larger extra stays. Exact sizes untouched.
function UI.MinFont(label, minDesign)
    if label.tbExact or not label.tbDesign then return end
    local need = (minDesign or UI.MIN_SECONDARY) - label.tbDesign
    if need > (label.tbExtra or 0) then UI.SetLabelExtra(label, need) end
end

-- px of empty box above the capitals / below the baseline at the label's current size
function UI.CapOffset(label) return (UI.GlyphMetrics(UI.LabelSize(label), UI.LabelK(label))) end
function UI.BaselineOffset(label)
    local _, _, below = UI.GlyphMetrics(UI.LabelSize(label), UI.LabelK(label))
    return below
end
-- box offset (units, down from the top of `height`) that centres the label's capitals on it, counted in pixels
function UI.CapCentre(label, height)
    local k = UI.LabelK(label)
    local _, cap = UI.GlyphMetrics(UI.LabelSize(label), k)
    return math.floor((height * k - cap * k) / 2 + 0.5) / k - UI.CapOffset(label)
end

-- Text on an icon's edges: `top` with its cap top on the icon top, `bottom` (optional) with its baseline on the
-- icon bottom, both UI.TEXT_GAP right of the icon; a single line gets its capitals centred on the icon.
-- right = optional { region, relativePoint, x } for the labels' right edge. Re-applied after every UI.Restyle
-- (font changes move the metrics), so callers align once.
local alignments = setmetatable({}, { __mode = "k" }) -- [top label] = { icon, bottom, right }
local headings = setmetatable({}, { __mode = "k" }) -- [page title] = { body, anchor } (UI.PageHeading)
function UI.ApplyAlign(top, spec)
    local icon, bottom, right = spec[1], spec[2], spec[3]
    top:ClearAllPoints()
    if bottom then
        top:SetPoint("TOPLEFT", icon, "TOPRIGHT", UI.TEXT_GAP, UI.CapOffset(top))
        bottom:ClearAllPoints()
        bottom:SetPoint("BOTTOMLEFT", icon, "BOTTOMRIGHT", UI.TEXT_GAP, -UI.BaselineOffset(bottom))
        if right then bottom:SetPoint("RIGHT", right[1], right[2], right[3], 0) end
    else
        -- box top so the capitals sit centred on the icon: icon centre - cap/2 - above (box = string height: a fixed
        -- height in units centred the text half a pixel off at fractional scales)
        top:SetPoint("TOPLEFT", icon, "TOPRIGHT", UI.TEXT_GAP, -UI.CapCentre(top, icon:GetHeight()))
    end
    if right then top:SetPoint("RIGHT", right[1], right[2], right[3], 0) end
end
-- Purchase windows beside the shop: the frame's bottom-left corner on the bottom-right corner of the
-- first shown window of `names` (global frame names: auxForever's aux_frame, AuctionHouseFrame, MerchantFrame).
-- True when docked; the player can still drag the frame afterwards.
-- Window drag without StartMoving: the client's StartMoving left these windows with no anchor and
-- no valid rect for the whole drag (nothing drawn but scroll rows, measured with a drag watcher) and the release could
-- not read a position. The target follows the cursor by its own TOPLEFT anchor each frame; the drag ends when the left
-- button is up (also when the release lands on another frame); onStop(target) saves/snaps.
function UI.DragMove(grip, target, onStop)
    grip:EnableMouse(true)
    grip:SetScript("OnMouseDown", function(self, button)
        if button ~= "LeftButton" then return end
        local left, top = target:GetLeft(), target:GetTop()
        if not (left and top) then return end
        local k = target:GetEffectiveScale()
        local x, y = GetCursorPosition()
        local offX, offY = x / k - left, top - y / k
        local height
        if GetPhysicalScreenSize then _, height = GetPhysicalScreenSize() end
        local px = k * (height or 768) / 768 -- physical pixels per unit of the target
        local lastX, lastY
        self:SetScript("OnUpdate", function(s)
            if not IsMouseButtonDown("LeftButton") then
                s:SetScript("OnUpdate", nil)
                if onStop then onStop(target) end
                return
            end
            -- whole physical pixels: the window moves as one rigid picture (fractional steps made its many texts flick
            -- 1 px against their boxes, text is drawn at the floor of its box) and nothing jumps on release
            local cx, cy = GetCursorPosition()
            local nx = math.floor((cx / k - offX) * px + 0.5) / px
            local ny = math.floor((cy / k + offY) * px + 0.5) / px
            if nx == lastX and ny == lastY then return end
            lastX, lastY = nx, ny
            UI.MoveTo(target, "TOPLEFT", UIParent, "BOTTOMLEFT", nx, ny)
        end)
    end)
end

-- Moves a frame to one anchor without ever leaving it anchorless: a frame whose only point already is
-- `point` gets it replaced in place, else its points are cleared first and put back when the client refuses the new
-- one (SetPoint "would result in anchor family connection" while a frame of another family hangs on it). -> moved
function UI.MoveTo(frame, point, relativeTo, relativePoint, x, y)
    if frame:GetNumPoints() == 1 and (frame:GetPoint(1)) == point then
        return (pcall(frame.SetPoint, frame, point, relativeTo, relativePoint, x, y))
    end
    local saved = {}
    for i = 1, frame:GetNumPoints() do saved[i] = { frame:GetPoint(i) } end
    frame:ClearAllPoints()
    if pcall(frame.SetPoint, frame, point, relativeTo, relativePoint, x, y) then return true end
    for _, p in ipairs(saved) do pcall(frame.SetPoint, frame, unpack(p)) end
    return false
end

function UI.DockBeside(frame, names)
    for _, name in ipairs(names) do
        local target = _G[name]
        if target and target.IsShown and target:IsShown() then
            frame:ClearAllPoints()
            frame:SetPoint("BOTTOMLEFT", target, "BOTTOMRIGHT", 0, 0)
            return true
        end
    end
    return false
end

function UI.AlignToIcon(icon, top, bottom, right)
    alignments[top] = { icon, bottom, right }
    UI.ApplyAlign(top, alignments[top])
end

local function Classic() return TB.THEME_STYLE ~= nil and TB.THEME_STYLE.skin == "blizzard" end
UI.IsClassic = Classic
local WINDOW_BG, INSET_BG = 374155, 374154 -- ButtonFrameTemplate.Bg / InsetFrameTemplate.Bg (file ids)

local function ShowFrameArt(frame, on)
    local kind = frame.tbKind
    if on and not frame.tbArt and (kind == "window" or kind == "inset") then
        local art = CreateFrame("Frame", nil, frame)
        -- the metal title bar sits above the window's content like Blizzard's frames (measured: 23 units clear the
        -- header's title, logo and buttons, 2026-11-22)
        local top = kind == "window" and 23 or 0
        art:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, top)
        art:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, 0)
        art:EnableMouse(false)
        local bg = (kind == "window" and frame or art):CreateTexture(nil, "BACKGROUND", nil, -8)
        bg:SetTexture(kind == "window" and WINDOW_BG or INSET_BG, "REPEAT", "REPEAT")
        bg:SetHorizTile(true)
        bg:SetVertTile(true)
        bg:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, top)
        bg:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, 0)
        art.bg = bg
        if NineSliceUtil and NineSliceUtil.ApplyLayoutByName then
            NineSliceUtil.ApplyLayoutByName(art, kind == "window" and "ButtonFrameTemplateNoPortrait" or "InsetFrameTemplate")
        end
        frame.tbArt = art
    end
    local art = frame.tbArt
    if not art then return end
    -- the metal window edge lies over the content's outer lines; an inset's art stays under its rows
    art:SetFrameLevel(frame:GetFrameLevel() + (kind == "window" and 60 or 0))
    art:SetShown(on)
    art.bg:SetShown(on)
end

local function PaintBackdrop(frame)
    local classic = Classic() and frame.tbKind ~= nil
    ShowFrameArt(frame, classic)
    if classic then -- window/inset art, or "plain": the window's background shows through
        frame:SetBackdropColor(0, 0, 0, 0)
        frame:SetBackdropBorderColor(0, 0, 0, 0)
        return
    end
    local bg, border = frame.tbBg, frame.tbBorder
    frame:SetBackdropColor(bg[1], bg[2], bg[3], bg[4] or 1)
    frame:SetBackdropBorderColor(border[1], border[2], border[3], border[4] or 1)
end

-- kind: "window" | "inset" | "plain" (frames with UI.Backdrop); "tab" | "dropdown" | "menuitem" | "close" for
-- UI.Button (nil = a red panel button). Repaints at once.
function UI.SetKind(frame, kind)
    frame.tbKind = kind
    local paint = painters[frame]
    if paint then paint(frame) end
end

-- three-slice art on a button (left, middle, right textures), created once
local function Slices(button)
    if button.tbSlices then return button.tbSlices end
    local t = {}
    for i, point in ipairs({ "LEFT", "CENTER", "RIGHT" }) do
        t[i] = button:CreateTexture(nil, "BACKGROUND")
    end
    t[1]:SetPoint("TOPLEFT")
    t[1]:SetPoint("BOTTOMLEFT")
    t[3]:SetPoint("TOPRIGHT")
    t[3]:SetPoint("BOTTOMRIGHT")
    t[2]:SetPoint("TOPLEFT", t[1], "TOPRIGHT")
    t[2]:SetPoint("BOTTOMRIGHT", t[3], "BOTTOMLEFT")
    t.highlight = button:CreateTexture(nil, "ARTWORK")
    t.highlight:SetAllPoints()
    button.tbSlices = t
    return t
end

local function HideSlices(button)
    local t = button.tbSlices
    if not t then return end
    for i = 1, 3 do t[i]:Hide() end
    t.highlight:Hide()
    if t.single then t.single:Hide() end
end

local PANEL_BUTTON = { Up = "Interface\\Buttons\\UI-Panel-Button-Up", Down = "Interface\\Buttons\\UI-Panel-Button-Down",
    Disabled = "Interface\\Buttons\\UI-Panel-Button-Disabled" }
local PANEL_COORDS = { { 0, 0.09375, 0, 0.6875 }, { 0.09375, 0.53125, 0, 0.6875 }, { 0.53125, 0.625, 0, 0.6875 } }

-- the classic look of one button; returns the label colour
local function PaintClassicButton(button)
    local kind, enabled, hovered = button.tbKind, button.enabledState, button.hovered and button.enabledState
    local t = Slices(button)
    local h = button:GetHeight() or 26
    button:SetBackdropColor(0, 0, 0, 0)
    button:SetBackdropBorderColor(0, 0, 0, 0)
    for i = 1, 3 do t[i]:Show() t[i]:SetTexCoord(0, 1, 0, 1) end
    t.highlight:Hide()
    if t.single then t.single:Hide() end
    if kind == "tab" then -- PanelTabButtonTemplate: uiframe-tab-* / uiframe-activetab-*, sized to our height
        local prefix = button.active and "activetab" or "tab"
        local ah = button.active and 42 or 36
        t[1]:SetAtlas("uiframe-" .. prefix .. "-left")
        t[2]:SetAtlas("_uiframe-" .. prefix .. "-center")
        t[3]:SetAtlas("uiframe-" .. prefix .. "-right")
        t[1]:SetWidth(math.floor(35 * h / ah + 0.5))
        t[3]:SetWidth(math.floor(37 * h / ah + 0.5))
        local c = (button.active or hovered) and HIGHLIGHT_FONT_COLOR or NORMAL_FONT_COLOR
        return c and { c.r, c.g, c.b } or C.text
    elseif kind == "dropdown" or kind == "close" then -- one atlas over the whole button
        for i = 1, 3 do t[i]:Hide() end
        if not t.single then t.single = button:CreateTexture(nil, "BACKGROUND") t.single:SetAllPoints() end
        t.single:Show()
        if kind == "close" then
            t.single:SetAtlas(not enabled and "RedButton-Exit-Disabled" or button.tbDown and "RedButton-exit-pressed" or "RedButton-Exit")
            if hovered then t.highlight:SetAtlas("RedButton-Highlight") t.highlight:SetBlendMode("ADD") t.highlight:Show() end
            return { 0, 0, 0, 0 } -- the art carries the x
        end
        t.single:SetAtlas("common-dropdown-textholder")
        if t.single.SetTextureSliceMargins then t.single:SetTextureSliceMargins(16, 16, 16, 16) end
        return hovered and HIGHLIGHT_FONT_COLOR and { 1, 1, 1 } or C.text
    elseif kind == "menuitem" then -- Blizzard menus: entries on the menu's dark ground, gold on hover
        for i = 1, 3 do t[i]:Hide() end
        local bg = TOOLTIP_DEFAULT_BACKGROUND_COLOR
        button:SetBackdropColor(bg and bg.r or 0.09, bg and bg.g or 0.09, bg and bg.b or 0.188, 0.95)
        button:SetBackdropBorderColor(C.border[1], C.border[2], C.border[3], 1)
        return hovered and C.accent or C.text
    end
    -- UIPanelButtonTemplate: red 3-slice, Down while pressed or active, Disabled when disabled; gold, white on hover
    local file = not enabled and PANEL_BUTTON.Disabled or (button.tbDown or button.active) and PANEL_BUTTON.Down
        or PANEL_BUTTON.Up
    local edge = math.floor(12 * h / 22 + 0.5)
    for i = 1, 3 do
        t[i]:SetTexture(file)
        t[i]:SetTexCoord(unpack(PANEL_COORDS[i]))
    end
    t[1]:SetWidth(edge)
    t[3]:SetWidth(edge)
    if hovered then
        t.highlight:SetTexture("Interface\\Buttons\\UI-Panel-Button-Highlight")
        t.highlight:SetTexCoord(0, 0.625, 0, 0.6875)
        t.highlight:SetBlendMode("ADD")
        t.highlight:Show()
    end
    if not enabled then return { 0.502, 0.502, 0.502 } end -- DISABLED_FONT_COLOR
    if hovered or button.active then return { 1, 1, 1 } end
    return { 1, 0.824, 0 } -- NORMAL_FONT_COLOR
end

function UI.Backdrop(frame, bg, border)
    frame:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8x8", edgeFile = "Interface\\Buttons\\WHITE8x8", edgeSize = 1 })
    frame.tbBg, frame.tbBorder = bg or C.panel, border or C.border
    if not painters[frame] then painters[frame] = PaintBackdrop end -- a button keeps its Paint
    PaintBackdrop(frame)
end

local function PaintLabel(label)
    label:SetFont(Font(), UI.LabelSize(label), "")
    local color = label.tbColor
    label:SetTextColor(color[1], color[2], color[3], color[4] or 1)
end

-- size = design size; every label is TB.FONT_BUMP px larger (titles: UI.ExactFont).
function UI.Label(parent, size, color, justify)
    local label = parent:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    label.tbDesign, label.tbColor = size or 11, color or C.text
    label:SetFont(Font(), UI.LabelSize(label), "")
    label:SetTextColor(label.tbColor[1], label.tbColor[2], label.tbColor[3], label.tbColor[4] or 1)
    label:SetJustifyH(justify or "LEFT")
    label:SetJustifyV("MIDDLE")
    painters[label] = PaintLabel
    return label
end

-- Button labels centred by their capitals, not the glyph box: the box has more room below the
-- baseline than above the caps at some sizes (ARIALN 15: 1 above, 3 below), so the label goes half the difference down.
local function CenterButtonLabel(label)
    if not label.tbButtonLabel then return end
    local above, _, below = UI.GlyphMetrics(UI.LabelSize(label), UI.LabelK(label))
    label:ClearAllPoints()
    label:SetPoint("CENTER", 0, -(below - above) / 2)
end

function UI.ExactFont(label, size)
    label.tbExact, label.tbSize = true, size
    label:SetFont(Font(), UI.LabelSize(label), "")
    CenterButtonLabel(label)
end

-- fn() runs after every UI.Restyle (pages repaint their own build-time tints there).
function UI.OnRestyle(fn)
    restyleCallbacks[#restyleCallbacks + 1] = fn
end

function UI.Restyle()
    for widget, paint in pairs(painters) do TB.SafeCall(paint, widget) end
    for top, spec in pairs(alignments) do TB.SafeCall(UI.ApplyAlign, top, spec) end
    for title, spec in pairs(headings) do TB.SafeCall(UI.ApplyHeading, title, spec) end -- (was a local defined below: nil here)
    for _, fn in ipairs(restyleCallbacks) do TB.SafeCall(fn) end
end

----------------------------------------------------------------------
-- Buttons: one state (enabled, active + colour, hovered) drives the look, so hover never erases the active look
-- and a dimmed button really is disabled.
----------------------------------------------------------------------
local function Paint(button)
    if Classic() and button.tbKind ~= false then
        local text = PaintClassicButton(button)
        button.label:SetTextColor(text[1], text[2], text[3], text[4] or 1)
        if button.tbIcon then button.tbIcon:SetVertexColor(text[1], text[2], text[3], text[4] or 1) end
        button:SetAlpha(1)
        return
    end
    HideSlices(button)
    local color = button.activeColor or C.accent
    local base = button.baseFill or C.raised -- dropdown fields: the element grey
    local bg, border, text = base, C.border, button.textColor or C.text -- e.g. the close X in the accent
    if button.active then
        bg = button.activeFill or { color[1] * 0.28, color[2] * 0.28, color[3] * 0.28, 1 }
        border, text = button.activeBorder or color, button.activeText or color
    elseif button.hovered and button.enabledState then
        bg, border = button.hoverBorderOnly and base or C.hover, button.hoverBorder or C.accent -- dropdowns: border only
    end
    button:SetBackdropColor(bg[1], bg[2], bg[3], bg[4] or 1)
    button:SetBackdropBorderColor(border[1], border[2], border[3], border[4] or 1)
    button.label:SetTextColor(text[1], text[2], text[3], text[4] or 1)
    if button.tbIcon then button.tbIcon:SetVertexColor(text[1], text[2], text[3], text[4] or 1) end
    button:SetAlpha(button.enabledState and 1 or 0.45)
end

-- A profession changes only the accent. Preserve fonts, alignment and
-- per-row colours, including on hidden pages and detached panels.
function UI.RestyleAccent()
    for widget, paint in pairs(painters) do
        if paint == PaintLabel then
            if widget.tbColor == C.accent then widget:SetTextColor(unpack(C.accent)) end
        elseif paint == PaintBackdrop then
            if widget.tbBg == C.accent or widget.tbBorder == C.accent then PaintBackdrop(widget) end
        elseif widget.label and widget.label.tbButtonLabel then
            if widget.active or widget.hovered or widget.textColor == C.accent then Paint(widget) end
        else
            TB.SafeCall(paint, widget)
        end
    end
    for _, fn in ipairs(restyleCallbacks) do TB.SafeCall(fn) end
end

function UI.Button(parent, text, width, height, onClick)
    local button = CreateFrame("Button", nil, parent, "BackdropTemplate")
    button:SetSize(width or 100, height or 28)
    UI.Backdrop(button, C.raised, C.border)
    button.label = UI.Label(button, 10, C.text, "CENTER")
    -- one painter for button and label: Paint owns the label colour (active/hover), so no separate label repaint
    painters[button.label] = nil
    painters[button] = function(b)
        b.label:SetFont(Font(), UI.LabelSize(b.label), "")
        CenterButtonLabel(b.label)
        Paint(b)
    end
    button.label.tbButtonLabel = true
    CenterButtonLabel(button.label)
    button.label:SetText(text or "")
    -- larger fonts must never clip a fixed-width button's label
    button:SetWidth(math.max(width or 100, math.ceil(button.label:GetStringWidth()) + 16))
    button.enabledState = true
    button:SetScript("OnEnter", function(self)
        self.hovered = true
        Paint(self)
        if not self.enabledState and self.reason then
            GameTooltip:SetOwner(self, "ANCHOR_TOP")
            GameTooltip:SetText(self.reason, 1, 1, 1, 1, true)
            GameTooltip:Show()
        end
    end)
    button:SetScript("OnLeave", function(self)
        self.hovered = nil
        Paint(self)
        GameTooltip:Hide()
    end)
    -- classic panel buttons show their Down art while pressed
    button:HookScript("OnMouseDown", function(self) self.tbDown = true if Classic() then Paint(self) end end)
    button:HookScript("OnMouseUp", function(self) self.tbDown = nil if Classic() then Paint(self) end end)
    if onClick then button:SetScript("OnClick", onClick) end
    Paint(button) -- the design's button look from the start, also for buttons that are never toggled
    return button
end

function UI.SetActive(button, active, color)
    if not button then return end
    button.active, button.activeColor = active and true or nil, color
    Paint(button)
end

-- Disabled = no click at all (Button:Disable), dimmed; the reason shows as the hover tooltip.
function UI.SetEnabled(button, enabled, reason)
    if not button then return end
    button.enabledState, button.reason = enabled and true or false, (not enabled) and reason or nil
    button:SetEnabled(button.enabledState)
    Paint(button)
end

----------------------------------------------------------------------
-- Dropdown (player look 2026-11-07/08): label inset 12, centred left of a 10 px accent arrow; the menu is
-- free-standing option boxes, field -> menu gap snap(2), options snap(2) - 1 px apart; it lists the inactive keys
-- (dropdown.showActive: also the active one), filtered by dropdown.available. One menu open at a time; a click
-- elsewhere closes it. Escape closes the whole window (UISpecialFrames) and with it the menu (accepted, F168).
----------------------------------------------------------------------
local PAD, ARROW = 6, 10
local openMenu

-- MouseIsOver does not exist on this client; menu and button are own frames, never anchored to secrets.
local function CloseOnOutsideClick()
    if openMenu and not (openMenu:IsMouseOver() or openMenu.owner:IsMouseOver()) then openMenu:Hide() end
end

-- width for the widest option in the current font (a design switch changes the font: FRIZQT is wider than ARIALN)
function UI.FitDropdown(dropdown)
    local widest = 0
    for _, option in pairs(dropdown.menu.options) do
        widest = math.max(widest, math.ceil(option.label:GetUnboundedStringWidth() or 0))
    end
    local arrow = dropdown.arrow and dropdown.arrow:GetWidth() or ARROW
    UI.SetDropdownWidth(dropdown, PAD + PAD + widest + PAD + arrow + PAD)
end

function UI.SetDropdownWidth(dropdown, width)
    dropdown:SetWidth(width)
    dropdown.menu:SetWidth(width)
    for _, option in pairs(dropdown.menu.options) do option:SetWidth(width) end
end

function UI.Dropdown(parent, keys, labels, onSelect)
    labels = labels or {}
    local button = UI.Button(parent, "", 50, 31)
    button.hoverBorderOnly = true
    button.tbKind = "dropdown"
    button.baseFill = C.panel
    Paint(button) -- UI.Button painted before the grey base fill existed
    UI.ExactFont(button.label, TB.FONT_SIZES.dropdown)
    local arrow = button:CreateTexture(nil, "OVERLAY")
    -- modern: Blizzard's small arrow in the accent; classic: the dropdown's own arrow button (common-dropdown-a-*)
    painters[arrow] = function(a)
        a:SetSize(Classic() and 22 or ARROW, Classic() and 22 or ARROW)
        if Classic() then
            a:SetAtlas(button.menu and button.menu:IsShown() and "common-dropdown-a-button-open"
                or button.hovered and "common-dropdown-a-button-hover" or "common-dropdown-a-button")
            a:SetDesaturated(false)
            a:SetVertexColor(1, 1, 1)
        else
            a:SetTexture("Interface\\Buttons\\Arrow-Down-Up")
            a:SetTexCoord(0, 1, 0, 1)
            a:SetDesaturated(true)
            a:SetVertexColor(C.accent[1], C.accent[2], C.accent[3])
        end
    end
    painters[arrow](arrow)
    arrow:SetSize(ARROW, ARROW)
    arrow:SetPoint("RIGHT", -PAD, -2)
    button.label.tbButtonLabel = nil -- own anchors beside the arrow; no capital centring on Restyle
    button.label:ClearAllPoints()
    button.label:SetPoint("LEFT", PAD + PAD, -1) -- 1 px lower than the box centre
    button.label:SetPoint("RIGHT", arrow, "LEFT", -PAD, 1)
    button.label:SetJustifyH("CENTER")

    local menu = CreateFrame("Frame", nil, button)
    menu:SetFrameStrata("DIALOG")
    menu:SetClampedToScreen(true)
    menu:SetPoint("TOPLEFT", button, "BOTTOMLEFT", 0, -2)
    menu:Hide()
    menu.owner, menu.order, menu.options = button, keys, {}
    -- the window's dark ground behind the options: nothing shows through the 1-px gaps
    menu.ground = menu:CreateTexture(nil, "BACKGROUND")
    menu.ground:SetAllPoints()
    painters[menu] = function(m) local b = C.background m.ground:SetColorTexture(b[1], b[2], b[3], 0.6) end -- player pick: options stay opaque
    painters[menu](menu)
    menu:SetScript("OnShow", function(self)
        if openMenu and openMenu ~= self then openMenu:Hide() end
        openMenu = self
        TB.On("GLOBAL_MOUSE_DOWN", CloseOnOutsideClick)
    end)
    menu:SetScript("OnHide", function(self)
        self:Hide() -- an ancestor hid it: closed, so it does not reappear on the next page show
        if openMenu == self then openMenu = nil end
        TB.Off("GLOBAL_MOUSE_DOWN", CloseOnOutsideClick)
    end)
    local widest = 0
    for _, key in ipairs(keys) do
        local option = UI.Button(menu, labels[key] or key, 50, 31, function()
            menu:Hide()
            onSelect(key)
        end)
        UI.ExactFont(option.label, TB.FONT_SIZES.dropdown)
        widest = math.max(widest, math.ceil(option.label:GetStringWidth()))
        menu.options[key] = option
        option.hoverBorderOnly = true
        option.tbKind = "menuitem"
    end
    button.labels, button.menu, button.arrow = labels, menu, arrow
    UI.SetDropdownWidth(button, PAD + PAD + widest + PAD + ARROW + PAD)
    button:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    button:SetScript("OnClick", function(_, mouseButton)
        if mouseButton == "RightButton" and button.onRightClick then
            menu:Hide()
            button.onRightClick()
            return
        end
        menu:SetShown(not menu:IsShown())
    end)
    return button
end

function UI.UpdateDropdown(dropdown, value)
    if not dropdown then return end
    dropdown.value = value
    dropdown.label:SetText(dropdown.labels[value] or value)
    local step = TB.Snap(dropdown, 31)
    local gap = TB.Snap(dropdown, 2)
    local optionGap = math.max(0, gap - TB.Snap(dropdown, 1, 1)) -- options one pixel closer (player)
    local menu = dropdown.menu
    menu:ClearAllPoints()
    menu:SetPoint("TOPLEFT", dropdown, "BOTTOMLEFT", 0, -gap)
    local y = 0
    for _, key in ipairs(menu.order) do
        local option = menu.options[key]
        local listed = (key ~= value or dropdown.showActive) and (not dropdown.available or dropdown.available[key])
        option:SetShown(listed and true or false)
        if listed then
            option:ClearAllPoints()
            option:SetPoint("TOPLEFT", 0, -y)
            option:SetHeight(step)
            y = y + step + optionGap
        end
    end
    menu:SetHeight(math.max(0, y - optionGap))
end

----------------------------------------------------------------------
-- Edit box: placeholder while empty and unfocused; Enter and Escape drop the focus. Callers add their own
-- OnTextChanged with HookScript (the placeholder logic lives in the script set here).
----------------------------------------------------------------------
local function UpdatePlaceholder(edit)
    edit.placeholder:SetShown(not edit:HasFocus() and (edit:GetText() or "") == "")
end

UI.CLOSE_ICON = "uitools-icon-close"
function UI.SetIcon(button, atlas, size)
    button.label:SetText("")
    if not button.tbIcon then
        button.tbIcon = button:CreateTexture(nil, "OVERLAY")
        button.tbIcon:SetPoint("CENTER")
    end
    button.tbIcon:SetAtlas(atlas)
    button.tbIcon:SetSize(size, size)
    Paint(button)
end

-- Window order for the purchase windows: a click on another window (the Auction House - also
-- auxForever's -, a merchant, Toolbox) sends the frame behind it (LOW), a click on the frame brings it to the front
-- (MEDIUM); clicks into the world change nothing. Works with addons whose windows do not raise themselves.
local orderedFrames = {}
local function OrderOnClick()
    local foci = GetMouseFoci and GetMouseFoci() or { GetMouseFocus and GetMouseFocus() }
    local focus = foci and foci[1]
    for frame in pairs(orderedFrames) do
        if frame:IsShown() then
            if frame:IsMouseOver() then
                frame:SetFrameStrata("MEDIUM")
                frame:Raise()
            elseif focus and focus ~= WorldFrame then
                frame:SetFrameStrata("LOW")
            end
        end
    end
end
function UI.ClickOrder(frame)
    if not next(orderedFrames) and TB.On then TB.On("GLOBAL_MOUSE_DOWN", OrderOnClick) end
    orderedFrames[frame] = true
    frame:HookScript("OnShow", function(self) self:SetFrameStrata("MEDIUM") self:Raise() end)
end

-- Drag handle of the crafting queue: 2x2-px dots in a 4x3 grid at the resize grip's pitch, info
-- grey, the text colour on hover. The caller sets the drag scripts (TB.Detach); tip = the tooltip (default: the queue's).
function UI.DotsHandle(parent, tip)
    local handle = CreateFrame("Button", nil, parent)
    handle:SetSize(14, 14) -- 4x4 dots of 2 px at pitch 4 = 14 px (player's target image v12, 2026-11-24)
    handle:RegisterForDrag("LeftButton")
    handle.dots = {}
    for col = 0, 3 do
        for row = 0, 3 do
            local dot = handle:CreateTexture(nil, "ARTWORK")
            dot:SetSize(2, 2)
            dot:SetPoint("TOPLEFT", col * 4, -(row * 4))
            handle.dots[#handle.dots + 1] = dot
        end
    end
    local function Tint(color)
        for _, dot in ipairs(handle.dots) do dot:SetColorTexture(color[1], color[2], color[3], 1) end
    end
    handle.tint = Tint
    -- the profession's accent, text colour on hover; repainted with every accent change (Restyle)
    painters[handle] = function(h) h.tint(h.hovered and C.text or C.accent) end
    painters[handle](handle)
    handle:SetScript("OnEnter", function(self)
        self.hovered = true
        Tint(C.text)
        GameTooltip:SetOwner(self, "ANCHOR_TOPLEFT")
        GameTooltip:SetText(tip or TB.L["Drag to detach / dock the crafting queue"], C.text[1], C.text[2], C.text[3])
        GameTooltip:Show()
    end)
    handle:SetScript("OnLeave", function(self)
        self.hovered = nil
        Tint(C.accent)
        GameTooltip:Hide()
    end)
    return handle
end

function UI.ResizeGrip(frame, onStop, color)
    color = color or C.accent -- a palette table: follows design switches (main window: accent, plan: info grey)
    local grip = CreateFrame("Button", nil, frame)
    grip:SetSize(38, 38) -- covers the 9-dot outer rows (2 + 8 * 4 + 2)
    grip:SetPoint("BOTTOMRIGHT", 0, 0)
    grip:SetFrameLevel(frame:GetFrameLevel() + 20)
    local DOTS, PITCH, INSET = 9, 4, 2 -- inset 2: centred between the window line and the panels
    grip.dots = {}
    local function Dot(x, y, alpha)
        local dot = grip:CreateTexture(nil, "ARTWORK")
        dot:SetSize(2, 2)
        dot:SetPoint("BOTTOMRIGHT", -x, y)
        dot.alpha = alpha
        grip.dots[#grip.dots + 1] = dot
    end
    -- two rows along each edge: the outer row on the edge inset, the inner one a pitch further in. Measured from the
    -- player's pixel target: outer 9 dots fading ~12 % per dot (1 ... 0.03), inner 5 dots 1 - i/6
    for i = 0, DOTS - 1 do
        for row = 0, 1 do
            local alpha = row == 0 and 1 - 0.122 * i or 1 - i / 6
            local inner = INSET + row * PITCH
            if alpha > 0.02 then -- the 9th outer dot (~3 %) is in the target
                if i >= row then Dot(INSET + i * PITCH, inner, alpha) end      -- bottom rows
                if i > row then Dot(inner, INSET + i * PITCH, alpha) end       -- right columns
            end
        end
    end
    local function Tint(color)
        for _, dot in ipairs(grip.dots) do dot:SetColorTexture(color[1], color[2], color[3], dot.alpha) end
    end
    Tint(color)
    grip.tint = Tint
    grip:SetScript("OnMouseDown", function(self, button)
        if button ~= "LeftButton" then return end
        -- pin the top-left corner first: a centred frame (the purchase plan) would grow to both sides
        local left, top = frame:GetLeft(), frame:GetTop()
        if left and top then
            frame:ClearAllPoints()
            frame:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", left, top)
        end
        local scale = frame:GetEffectiveScale()
        local x, y = GetCursorPosition()
        local startX, startY, startW, startH = x / scale, y / scale, frame:GetWidth(), frame:GetHeight()
        local minW, minH, maxW, maxH = frame:GetResizeBounds()
        self.sizing = true
        self:SetScript("OnUpdate", function()
            local cx, cy = GetCursorPosition()
            local w = TB.Clamp(startW + cx / scale - startX, minW, maxW)
            local h = TB.Clamp(startH + startY - cy / scale, minH, maxH)
            frame:SetSize(math.floor(w + 0.5), math.floor(h + 0.5))
        end)
    end)
    grip:SetScript("OnMouseUp", function(self)
        if not self.sizing then return end
        self.sizing = nil
        self:SetScript("OnUpdate", nil)
        if onStop then onStop(frame) end
    end)
    grip:SetScript("OnEnter", function(self)
        Tint(C.text)
        GameTooltip:SetOwner(self, "ANCHOR_TOPLEFT")
        GameTooltip:SetText(TB.L["Resize window"], C.accent[1], C.accent[2], C.accent[3])
        GameTooltip:AddLine(TB.L["Drag this corner to change the width and height."], 0.72, 0.76, 0.82)
        GameTooltip:Show()
    end)
    grip:SetScript("OnLeave", function()
        Tint(color)
        GameTooltip:Hide()
    end)
    return grip
end

-- a widget's own fill (e.g. the element grey), painted at once and kept over Restyle; buttons take it as base fill
function UI.SetFill(frame, color)
    frame.tbBg = color
    frame.baseFill = color
    local paint = painters[frame]
    if paint then paint(frame) end
end

function UI.EditBox(parent, placeholder, width, height)
    local edit = CreateFrame("EditBox", nil, parent, "BackdropTemplate")
    edit:SetSize(width, height)
    edit:SetAutoFocus(false)
    edit:SetTextInsets(10, 10, 0, 0)
    UI.Backdrop(edit, C.background, C.border)
    painters[edit] = function(e)
        PaintBackdrop(e)
        -- classic: SearchBoxTemplate's border (common-search-border-*), scaled to our height
        local classic = Classic()
        if classic and not e.tbSearch then
            local t = {}
            for i, atlas in ipairs({ "common-search-border-left", "common-search-border-middle", "common-search-border-right" }) do
                t[i] = e:CreateTexture(nil, "BACKGROUND")
                t[i]:SetAtlas(atlas)
            end
            t[1]:SetPoint("TOPLEFT") t[1]:SetPoint("BOTTOMLEFT")
            t[3]:SetPoint("TOPRIGHT") t[3]:SetPoint("BOTTOMRIGHT")
            t[2]:SetPoint("TOPLEFT", t[1], "TOPRIGHT") t[2]:SetPoint("BOTTOMRIGHT", t[3], "BOTTOMLEFT")
            e.tbSearch = t
        end
        if e.tbSearch then
            local w = math.floor(16 * (e:GetHeight() or 31) / 40 + 0.5)
            e.tbSearch[1]:SetWidth(w)
            e.tbSearch[3]:SetWidth(w)
            for i = 1, 3 do e.tbSearch[i]:SetShown(classic) end
        end
        if classic then
            e:SetBackdropColor(0, 0, 0, 0)
            e:SetBackdropBorderColor(0, 0, 0, 0)
        end
        e:SetFont(Font(), 11 + TB.FONT_BUMP + ((TB.THEME_STYLE and TB.THEME_STYLE.labelBump) or 0), "")
        e:SetTextColor(C.text[1], C.text[2], C.text[3], 1)
    end
    painters[edit](edit)
    edit.placeholder = UI.Label(edit, 10, C.muted)
    local function PlacePlaceholder(e)
        local above, _, below = UI.GlyphMetrics(UI.LabelSize(e.placeholder), UI.LabelK(e.placeholder))
        e.placeholder:ClearAllPoints()
        e.placeholder:SetPoint("LEFT", 10, -(below - above) / 2)
    end
    PlacePlaceholder(edit)
    painters[edit.placeholder] = function(label) PaintLabel(label) PlacePlaceholder(edit) end
    edit.placeholder:SetText(placeholder or "")
    edit:SetScript("OnEscapePressed", edit.ClearFocus)
    edit:SetScript("OnEnterPressed", edit.ClearFocus)
    edit:SetScript("OnEditFocusGained", UpdatePlaceholder)
    edit:SetScript("OnEditFocusLost", UpdatePlaceholder)
    edit:SetScript("OnTextChanged", UpdatePlaceholder)
    return edit
end

----------------------------------------------------------------------
-- Scroll area. Player: a scroll offset between two screen pixels put 1-px row edges on half pixels;
-- after every scroll, show and list refresh the content top lands on a whole physical pixel.
----------------------------------------------------------------------
function UI.SnapScroll(scroll)
    local top, child = scroll:GetTop(), scroll:GetScrollChild()
    if not (top and child and PixelUtil and PixelUtil.GetNearestPixelSize) then return end
    local offset = scroll:GetVerticalScroll() or 0
    local scale = child:GetEffectiveScale()
    local snapped = PixelUtil.GetNearestPixelSize(top + offset, scale) - top
    -- at offset 0 only scrolling a fraction down can fix a top between two pixels: move one pixel further; a float
    -- remainder (|snapped| < 0.01) is on the pixel already (it scrolled the first row's top line away, 2026-11-20)
    if snapped < 0 and snapped > -0.01 then snapped = 0 end
    if snapped < 0 then snapped = snapped + PixelUtil.GetNearestPixelSize(1, scale, 1) end
    -- never past the end: UpdateScrollbar clamps it back on the same OnVerticalScroll and the two recursed until a
    -- C stack overflow; inside the first Auction House layout pass that froze the client
    if snapped > UI.ScrollRange(scroll) then return end
    if math.abs(snapped - offset) > 0.001 then scroll:SetVerticalScroll(snapped) end
end

-- Pixel-exact UI, global pass: every visible frame and region below root whose left/top edge sits
-- between physical pixels moves by the remainder (all its anchors by the same delta, so anchored sizes stay), and a
-- single-anchored element with a fractional size is rounded. Covers centred odd sizes (29-high buttons in even bars,
-- centred text of odd width) and computed widths (row edges at 3/4 width) without touching each layout. Two rounds:
-- an element anchored to a sibling moved later in the same round settles in the second.
local function Points(r)
    local points = {}
    for i = 1, r:GetNumPoints() do points[i] = { r:GetPoint(i) } end
    return points
end

local function SamePoints(a, b, tol)
    if not (a and b) or #a ~= #b then return false end
    tol = tol or 0.0001
    for i = 1, #a do
        for j = 1, 3 do if a[i][j] ~= b[i][j] then return false end end
        -- offsets read back as 32-bit floats: compare with a tolerance far below a pixel, or every pass re-anchors
        for j = 4, 5 do if math.abs((a[i][j] or 0) - (b[i][j] or 0)) > tol then return false end end
    end
    return true
end

local function SetPoints(r, points, dx, dy)
    r:ClearAllPoints()
    for _, p in ipairs(points) do r:SetPoint(p[1], p[2], p[3], (p[4] or 0) + dx, (p[5] or 0) + dy) end
end

-- Every side an anchor pins (point name LEFT/RIGHT/TOP/BOTTOM) lands on a whole pixel by moving that anchor; a side the
-- size decides follows from a whole-pixel size (at least 1 px). Player 2026-11-23: at any WINDOW SCALE (1.2 px per unit
-- at 100 %) every 1-unit border stays exactly one physical pixel. Free sizes are rounded except on FontStrings
-- (position only: their size follows the text).
-- Idempotent: the layout's own anchors and sizes are kept as the base (r.tbSnapBase, tbSnapBaseW/H) and every pass
-- starts from them, so repeated passes (resizes, refreshes, a new scale) never let it drift.
local function Sides(points)
    local s = {}
    for _, p in ipairs(points) do
        local n = p[1]
        s.l = s.l or n:find("LEFT") ~= nil
        s.r = s.r or n:find("RIGHT") ~= nil
        s.t = s.t or n:find("TOP") ~= nil
        s.b = s.b or n:find("BOTTOM") ~= nil
    end
    return s
end

-- the layout's size unless the layout set a new one since our last pass
local function BaseSize(r, key, current)
    if r["tbSnap" .. key] and math.abs(current - r["tbSnap" .. key]) < 0.001 then return r["tbSnapBase" .. key] end
    return current
end

local function SnapSize(r, key, current, k)
    local base = BaseSize(r, key, current)
    if not (base and base > 0) then return false end
    -- whole pixels; a size of at most 1 unit is a border line: exactly 1 px at every scale (1.62 px/unit would give 2)
    local size = (base <= 1.0001 and 1 or math.max(1, math.floor(base * k + 0.5))) / k
    r["tbSnapBase" .. key], r["tbSnap" .. key] = base, size
    if math.abs(size - current) * k <= 0.004 then return false end -- float readback noise (0.004 px, see SnapRegion)
    if key == "W" then r:SetWidth(size) else r:SetHeight(size) end
    return true
end

function UI.SnapRegion(r)
    if r.IsForbidden and r:IsForbidden() then return false end
    if not GetPhysicalScreenSize or (r:GetNumPoints() or 0) == 0 then return false end
    local before = Points(r)
    local cl, cr, ct, cb = r:GetLeft(), r:GetRight(), r:GetTop(), r:GetBottom() -- where it is drawn now
    local points, restored = before, r.tbSnapApplied and SamePoints(before, r.tbSnapApplied)
    if restored then points = r.tbSnapBase end -- ours from the last pass: start again from the layout's anchors
    local _, height = GetPhysicalScreenSize()
    local k = height and (r:GetEffectiveScale() or 0) * height / 768 -- physical pixels per unit of this region
    if not (k and k > 0) then return false end
    -- fast path: an unchanged region whose pinned edges and free sizes already sit on whole pixels is left alone, so
    -- the window-wide SnapTree after every refresh stays cheap
    if restored and cl and cr and ct and cb then
        local s0, text = Sides(points), r.GetObjectType and r:GetObjectType() == "FontString"
        local bias = text and 0.01 / k or 0
        local function on(v) local px = (v - bias) * k return math.abs(px - math.floor(px + 0.5)) <= 0.004 end
        local function whole(v) local px = v * k return px <= 1.0001 or math.abs(px - math.floor(px + 0.5)) <= 0.004 end
        local h = (s0.l and s0.r) and (on(cl) and on(cr)) or (s0.r and on(cr)) or (not s0.r and on(cl))
        local v = (s0.t and s0.b) and (on(ct) and on(cb)) or (s0.b and on(cb)) or (not s0.b and on(ct))
        local sizes = text or (((s0.l and s0.r) or whole(cr - cl)) and ((s0.t and s0.b) or whole(ct - cb)))
        if h and v and sizes then return false end
    end
    local placed, onePx = {}, false
    for i, p in ipairs(points) do
        local n, x, y = p[1], p[4] or 0, p[5] or 0
        if (x == 1 or x == -1) and (n:find("LEFT") or n:find("RIGHT")) then x = x / k; onePx = true end
        if (y == 1 or y == -1) and (n:find("TOP") or n:find("BOTTOM")) then y = y / k; onePx = true end
        placed[i] = { n, p[2], p[3], x, y }
    end
    -- measure at the placed anchors on every pass: rebuilding the base as "current - last delta"
    -- carried ~1e-4 float noise into each pass, so half-pixel edges alternated and ~100 texts re-anchored per pass; a
    -- fresh measurement depends only on the layout's anchors and where their targets are, so passes are idempotent
    local prev = { 0, 0, 0, 0 }
    local temporary = not SamePoints(placed, before)
    if temporary then SetPoints(r, placed, 0, 0) end
    local s = Sides(points)
    -- never a FontString: a fixed size cuts later text (an empty label got 1 px and hid "Requires:", 2026-11-23)
    local sized = not (r.GetObjectType and r:GetObjectType() == "FontString")
    local changed = false
    if sized and not (s.l and s.r) then changed = SnapSize(r, "W", r:GetWidth() or 0, k) or changed end
    if sized and not (s.t and s.b) then changed = SnapSize(r, "H", r:GetHeight() or 0, k) or changed end
    local l, right, t, b = r:GetLeft(), r:GetRight(), r:GetTop(), r:GetBottom()
    if not (l and right and t and b) then return changed end
    l, right, t, b = l - prev[1], right - prev[2], t - prev[3], b - prev[4]
    -- Idempotent: the base is rebuilt with ~1e-4 float noise, so a base edge on a half pixel
    -- rounded left and right on alternate passes (offset -0.49 <-> +0.51, a 1-px flicker on every window-wide
    -- SnapTree). The pixel the edge is drawn on now stays while it is a valid rounding of the base.
    local bias = sized and 0 or 0.01 / k
    local function delta(v, cur)
        local px, q = v * k, cur and math.floor((cur - bias) * k + 0.5)
        if q and math.abs(px - q) <= 0.52 then return q / k - v end
        return math.floor(px + 0.5) / k - v
    end
    local dl, dr, dt, db = delta(l, cl), delta(right, cr), delta(t, ct), delta(b, cb)
    if not (s.l and s.r) then if s.r and not s.l then dl = dr else dr = dl end end
    if not (s.t and s.b) then if s.b and not s.t then dt = db else db = dt end end
    if not sized then
        -- text is drawn at the floor of its box position: a float rest just below a pixel (328.00015 px from the top)
        -- puts the glyphs one row lower, so text boxes sit 0.01 px up/right of the pixel line (measured 2026-11-23)
        dl, dr, dt, db = dl + bias, dr + bias, dt + bias, db + bias
    end
    local final = {}
    for i, p in ipairs(placed) do
        local n = p[1]
        final[i] = { n, p[2], p[3], p[4] + (n:find("RIGHT") and dr or dl), p[5] + (n:find("BOTTOM") and db or dt) }
    end
    -- one tolerance of 0.004 px for both decisions below (far below a pixel and below the 0.01-px text bias): the
    -- client reads offsets back with ~0.001 px noise, and a 0.0001 test alternated between the two paths (re-anchor /
    -- drop the base) on every other pass, measured 2026-11-25
    local tol = 0.004 / k
    if not SamePoints(final, before, tol) then
        SetPoints(r, final, 0, 0)
        changed = true
    elseif temporary then
        SetPoints(r, final, 0, 0) -- undo the temporary placement
    end
    if SamePoints(final, points, tol) then
        r.tbSnapBase, r.tbSnapApplied, r.tbSnapDelta, r.tbSnapPlaced = nil, nil, nil, nil
    else
        r.tbSnapBase, r.tbSnapApplied, r.tbSnapDelta, r.tbSnapPlaced = points, Points(r), { dl, dr, dt, db }, placed
    end
    return changed
end

local SNAP_DEPTH = 12 -- frame nesting SnapTree walks
function UI.SnapTree(root)
    if not (root and root:IsVisible() and GetPhysicalScreenSize) then return end
    local _, height = GetPhysicalScreenSize()
    local function Snap(r)
        if not r.GetRect or not height then return UI.SnapRegion(r) end
        if r.IsForbidden and r:IsForbidden() then return false end
        -- A settled rectangle includes parent movement, scrolling and text
        -- metrics. Check the pixel scale too, even if the UI units match.
        local x, y, w, h = r:GetRect()
        if not x then return false end
        local k = r:GetEffectiveScale() * height
        local last = r.tbSettled
        if last and last[1] == x and last[2] == y and last[3] == w and last[4] == h and last[5] == k then
            return false
        end
        local moved = UI.SnapRegion(r)
        -- If a later sibling moves our anchor, the next pass sees a
        -- different rectangle. Otherwise the new position already fits.
        if moved then x, y, w, h = r:GetRect() end
        last = last or {}
        last[1], last[2], last[3], last[4], last[5] = x, y, w, h, k
        r.tbSettled = last
        return moved
    end
    for _ = 1, 2 do
        local moved = 0
        local function walk(frame, depth)
            if depth > SNAP_DEPTH or not frame:IsVisible() then return end
            if Snap(frame) then moved = moved + 1 end
            for _, region in ipairs({ frame:GetRegions() }) do
                if region:IsVisible() and Snap(region) then moved = moved + 1 end
            end
            for _, child in ipairs({ frame:GetChildren() }) do walk(child, depth + 1) end
        end
        for _, child in ipairs({ root:GetChildren() }) do walk(child, 1) end -- the window itself is placed by ApplyGeometry
        for _, region in ipairs({ root:GetRegions() }) do if region:IsVisible() and Snap(region) then moved = moved + 1 end end
        if moved == 0 then return end
    end
end

-- Own scrollbar: flat track in the gutter right of the view, no arrows; the thumb shows the visible
-- share, accent while hovered or dragged; wheel, thumb drag and track clicks (a page) scroll. Repainted on Restyle.
local SCROLLBAR_WIDTH, SCROLLBAR_GAP, MIN_THUMB, PAGE_KEEP = 11, 8, 50, 50 -- odd width: a centred 1-px line
local WHEEL_STEP = 3 * 50 -- three elements per notch; lists with other rows set scroll.wheelStep
local function PaintScrollbar(bar)
    local track, thumb = bar, bar.thumb
    -- no visible track: only the thumb shows; the invisible track still pages on click
    track:SetBackdropColor(C.background[1], C.background[2], C.background[3], 0)
    track:SetBackdropBorderColor(0, 0, 0, 0)
    local over = thumb.dragging or thumb:IsMouseOver()
    if Classic() then -- MinimalScrollBar: !minimal-scrollbar-track-middle and the small thumb (top/middle/bottom)
        track.line:SetAtlas("!minimal-scrollbar-track-middle", false)
        track.line:SetWidth(8)
        if not thumb.tbSlices then
            local t = {}
            for i = 1, 3 do t[i] = thumb:CreateTexture(nil, "ARTWORK") end
            t[1]:SetPoint("TOPLEFT") t[1]:SetPoint("TOPRIGHT") t[1]:SetHeight(8)
            t[3]:SetPoint("BOTTOMLEFT") t[3]:SetPoint("BOTTOMRIGHT") t[3]:SetHeight(8)
            t[2]:SetPoint("TOPLEFT", t[1], "BOTTOMLEFT") t[2]:SetPoint("BOTTOMRIGHT", t[3], "TOPRIGHT")
            thumb.tbSlices = t
        end
        local suffix = over and "-over" or ""
        thumb.tbSlices[1]:SetAtlas("minimal-scrollbar-small-thumb-top" .. suffix)
        thumb.tbSlices[2]:SetAtlas("minimal-scrollbar-small-thumb-middle" .. suffix)
        thumb.tbSlices[3]:SetAtlas("minimal-scrollbar-small-thumb-bottom" .. suffix)
        for i = 1, 3 do thumb.tbSlices[i]:Show() end
        thumb:SetBackdropColor(0, 0, 0, 0)
        thumb:SetBackdropBorderColor(0, 0, 0, 0)
        return
    end
    if thumb.tbSlices then for i = 1, 3 do thumb.tbSlices[i]:Hide() end end
    track.line:SetWidth(1)
    track.line:SetColorTexture(C.border[1], C.border[2], C.border[3], 1) -- the visible track
    local fill = over and C.accent or C.hover
    thumb:SetBackdropColor(fill[1], fill[2], fill[3], 1)
    thumb:SetBackdropBorderColor(C.border[1], C.border[2], C.border[3], C.border[4] or 1)
end

-- the range from the current heights: GetVerticalScrollRange lags one size step behind a resize (measured 2026-11-22)
local function ScrollRange(scroll)
    local child = scroll:GetScrollChild()
    return math.max(0, ((child and child:GetHeight()) or 0) - (scroll:GetHeight() or 0))
end
UI.ScrollRange = ScrollRange

local function UpdateScrollbar(scroll)
    local bar = scroll.tbBar
    if not bar then return end
    local range = ScrollRange(scroll)
    -- a grown view or a shorter list: never keep an offset past the end
    local offsetNow = scroll:GetVerticalScroll() or 0
    if offsetNow > range then scroll:SetVerticalScroll(math.max(0, math.floor(range))) end
    local trackH = math.floor((bar:GetHeight() or 0) + 0.5)
    local viewH = scroll:GetHeight() or 0
    -- only when the content really scrolls: line and thumb together
    local needed = range > 0.5 and viewH > 0
    bar:SetShown(needed)
    if not needed or trackH <= MIN_THUMB then bar.thumb:Hide() return end
    local thumbH = math.max(MIN_THUMB, math.floor(trackH * viewH / (viewH + range) + 0.5))
    local offset = math.floor((trackH - thumbH) * math.min(1, (scroll:GetVerticalScroll() or 0) / range) + 0.5)
    bar.thumb:SetHeight(thumbH)
    bar.thumb:ClearAllPoints()
    if Classic() then -- MinimalScrollBar's thumb art is 8 wide: centred on the track
        bar.thumb:SetPoint("TOP", 0, -offset)
        bar.thumb:SetWidth(8)
    else
        bar.thumb:SetPoint("TOPLEFT", 0, -offset)
        bar.thumb:SetPoint("TOPRIGHT", 0, -offset)
    end
    bar.thumb:Show()
end
UI.UpdateScrollbar = UpdateScrollbar

local function ScrollTo(scroll, value)
    local range = ScrollRange(scroll)
    local target = scroll.snapOffset and scroll.snapOffset(value) or math.floor(value + 0.5)
    scroll:SetVerticalScroll(math.max(0, math.min(range, target)))
end

local function CreateScrollbar(scroll)
    local bar = CreateFrame("Button", nil, scroll:GetParent(), "BackdropTemplate")
    bar:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8x8", edgeFile = "Interface\\Buttons\\WHITE8x8", edgeSize = 1 })
    bar:SetPoint("TOPLEFT", scroll, "TOPRIGHT", SCROLLBAR_GAP, 0)
    bar:SetPoint("BOTTOMLEFT", scroll, "BOTTOMRIGHT", SCROLLBAR_GAP, 0)
    bar:SetWidth(SCROLLBAR_WIDTH)
    bar.line = bar:CreateTexture(nil, "ARTWORK")
    bar.line:SetPoint("TOP", 0, 0)
    bar.line:SetPoint("BOTTOM", 0, 0)
    bar.line:SetWidth(1)
    bar.line:SetSnapToPixelGrid(false)
    bar.line:SetTexelSnappingBias(0)
    local thumb = CreateFrame("Button", nil, bar, "BackdropTemplate")
    thumb:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8x8", edgeFile = "Interface\\Buttons\\WHITE8x8", edgeSize = 1 })
    bar.thumb = thumb
    thumb:SetScript("OnEnter", function() PaintScrollbar(bar) end)
    thumb:SetScript("OnLeave", function() PaintScrollbar(bar) end)
    thumb:SetScript("OnMouseDown", function(self, button)
        if button ~= "LeftButton" then return end
        local scale = self:GetEffectiveScale()
        local _, y = GetCursorPosition()
        local startY, startScroll = y / scale, scroll:GetVerticalScroll() or 0
        self.dragging = true
        PaintScrollbar(bar)
        self:SetScript("OnUpdate", function()
            local free = (bar:GetHeight() or 0) - (self:GetHeight() or 0)
            if free <= 0 then return end
            local _, cy = GetCursorPosition()
            ScrollTo(scroll, startScroll + (startY - cy / scale) * ScrollRange(scroll) / free)
        end)
    end)
    thumb:SetScript("OnMouseUp", function(self)
        self.dragging = false
        self:SetScript("OnUpdate", nil)
        PaintScrollbar(bar)
    end)
    -- a click on the track pages towards the click
    bar:SetScript("OnClick", function(self)
        local _, y = GetCursorPosition()
        y = y / self:GetEffectiveScale()
        local page = (scroll:GetHeight() or 0) - PAGE_KEEP
        local current = scroll:GetVerticalScroll() or 0
        ScrollTo(scroll, current + ((thumb:IsShown() and y > (thumb:GetTop() or 0)) and -page or page))
    end)
    painters[bar] = function(b) PaintScrollbar(b) UpdateScrollbar(scroll) end
    PaintScrollbar(bar)
    return bar
end

-- The bar over the whole element: 8 empty px to the frame's 1-px top, right and bottom lines.
function UI.ScrollbarSpan(scroll, frame)
    local bar = scroll.tbBar
    bar:ClearAllPoints()
    bar:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -9, -9)
    bar:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -9, 9)
end

function UI.ScrollArea(parent)
    local scroll = CreateFrame("ScrollFrame", nil, parent)
    local child = CreateFrame("Frame", nil, scroll)
    child:SetSize(1, 1)
    scroll:SetScrollChild(child)
    scroll.content = child
    scroll.tbBar = CreateScrollbar(scroll)
    scroll:EnableMouseWheel(true)
    scroll:SetScript("OnMouseWheel", function(self, delta)
        ScrollTo(self, (self:GetVerticalScroll() or 0) - delta * (self.wheelStep or WHEEL_STEP))
    end)
    scroll:HookScript("OnVerticalScroll", UpdateScrollbar)
    scroll:HookScript("OnScrollRangeChanged", UpdateScrollbar)
    scroll:HookScript("OnSizeChanged", UpdateScrollbar)
    scroll.tbBar:HookScript("OnSizeChanged", function() UpdateScrollbar(scroll) end)
    scroll:HookScript("OnVerticalScroll", UI.SnapScroll)
    scroll:HookScript("OnShow", UI.SnapScroll)
    -- the child is as wide as the view (minus scroll.contentInset): rows anchored to both its sides follow every
    -- drag and window resize at once, without a repaint
    scroll:HookScript("OnSizeChanged", function(self, width)
        if width and width > 0 then child:SetWidth(math.max(1, math.floor(width - (self.contentInset or 0) + 0.5))) end
    end)
    return scroll
end

----------------------------------------------------------------------
-- Tooltips. Only the global GameTooltip shows item comparisons; an own tooltip from the same template shows none
-- and needs no taint-prone writes to GameTooltip.
----------------------------------------------------------------------
-- Toolbox look on tooltips: flat fill + 1-physical-px edges from the palette, drawn as own
-- textures (text stays above) with Blizzard's NineSlice faded out. Nothing of Blizzard's tooltip code is called.
local TOOLBOX_ROOTS = { ToolboxFrame = true, ToolboxAuctionDialog = true, ToolboxMinimapButton = true }
local function OwnedByToolbox(tip)
    local f = tip.GetOwner and tip:GetOwner()
    while f do
        local name = f.GetName and f:GetName()
        if name and TOOLBOX_ROOTS[name] then return true end
        f = f.GetParent and f:GetParent()
    end
    return false
end

local EDGES = { { "TOPLEFT", "TOPRIGHT", true }, { "BOTTOMLEFT", "BOTTOMRIGHT", true },
    { "TOPLEFT", "BOTTOMLEFT", false }, { "TOPRIGHT", "BOTTOMRIGHT", false } }
function UI.SkinTooltip(tip, on)
    if on and not tip.tbSkin then
        local skin = { fill = tip:CreateTexture(nil, "BACKGROUND", nil, 7) } -- above the NineSlice pieces
        skin.fill:SetAllPoints()
        for i, spec in ipairs(EDGES) do
            local edge = tip:CreateTexture(nil, "BORDER", nil, 7)
            edge:SetPoint(spec[1])
            edge:SetPoint(spec[2])
            skin[i] = edge
        end
        tip.tbSkin = skin
        -- Blizzard sets the NineSlice alpha back after showing (live 2026-11-21): keep it hidden while skinned
        if tip.NineSlice and hooksecurefunc then
            hooksecurefunc(tip.NineSlice, "SetAlpha", function(nineSlice, alpha)
                if tip.tbSkinned and alpha ~= 0 and not tip.tbAlphaLock then
                    tip.tbAlphaLock = true
                    nineSlice:SetAlpha(0)
                    tip.tbAlphaLock = nil
                end
            end)
        end
    end
    local skin = tip.tbSkin
    if not skin then return end
    if on then
        local bg, border = C.background, C.border
        local px = PixelUtil and PixelUtil.GetNearestPixelSize(1, tip:GetEffectiveScale(), 1) or 1
        skin.fill:SetColorTexture(bg[1], bg[2], bg[3], bg[4] or 1)
        for i, spec in ipairs(EDGES) do
            local edge = skin[i]
            edge:SetColorTexture(border[1], border[2], border[3], border[4] or 1)
            if spec[3] then edge:SetHeight(px) else edge:SetWidth(px) end
        end
    end
    skin.fill:SetShown(on)
    for i = 1, #EDGES do skin[i]:SetShown(on) end
    tip.tbSkinned = on
    if tip.NineSlice then tip.NineSlice:SetAlpha(on and 0 or 1) end
end
UI.TooltipOwnedByToolbox = OwnedByToolbox

-- the shared tooltip wears the skin only while a Toolbox frame owns it; other addons keep Blizzard's look
if GameTooltip and GameTooltip.HookScript then
    GameTooltip:HookScript("OnShow", function(self) UI.SkinTooltip(self, OwnedByToolbox(self) and not Classic()) end)
    GameTooltip:HookScript("OnHide", function(self) if self.tbSkinned then UI.SkinTooltip(self, false) end end)
end

local itemTooltip
function UI.ItemTooltip()
    if not itemTooltip then
        itemTooltip = CreateFrame("GameTooltip", "ToolboxItemTooltip", UIParent, "GameTooltipTemplate")
        itemTooltip:HookScript("OnShow", function(self) UI.SkinTooltip(self, not Classic()) end) -- classic: Blizzard's
        -- a hidden tooltip keeps its anchor on the hovered button: let go, it must not tie its family to our windows
        itemTooltip:HookScript("OnHide", function(self) self:ClearAllPoints() end)
    end
    itemTooltip:SetScale(GameTooltip:GetScale())
    return itemTooltip
end

-- Row hover: border in enterColor (accent) plus tooltipFn(frame); on leave the border from leaveColorFn(frame)
-- (or the plain border) and both tooltips hidden.
function UI.Hover(frame, tooltipFn, enterColor, leaveColorFn)
    local function Leave(self)
        if self.tbHoverWatch then self.tbHoverWatch:Cancel() self.tbHoverWatch = nil end
        local c = leaveColorFn and leaveColorFn(self) or C.border
        self:SetBackdropBorderColor(c[1], c[2], c[3], c[4] or 1)
        GameTooltip:Hide()
        if itemTooltip then itemTooltip:Hide() end
    end
    frame:SetScript("OnEnter", function(self)
        if self.tbHoverWatch then self.tbHoverWatch:Cancel() self.tbHoverWatch = nil end
        -- enterColor: a colour, or function(self) -> colour (per element, e.g. each profession card its own)
        local c = (type(enterColor) == "function" and enterColor(self)) or (type(enterColor) == "table" and enterColor)
            or C.accent
        self:SetBackdropBorderColor(c[1], c[2], c[3], c[4] or 1)
        if tooltipFn then tooltipFn(self) end
    end)
    frame:SetScript("OnLeave", function(self)
        if self:IsMouseOver() and C_Timer and C_Timer.NewTicker then
            -- only the border stays: the row's tooltip goes, the button shows its own (no stacked tooltips)
            GameTooltip:Hide()
            if itemTooltip then itemTooltip:Hide() end
            if not self.tbHoverWatch then
                self.tbHoverWatch = C_Timer.NewTicker(0.05, function()
                    if not self:IsMouseOver() or not self:IsVisible() then Leave(self) end
                end)
            end
            return
        end
        Leave(self)
    end)
end

-- A one-pixel line in the border colour; the caller anchors it.
function UI.Divider(parent)
    local line = parent:CreateTexture(nil, "ARTWORK")
    painters[line] = function(l) l:SetColorTexture(C.border[1], C.border[2], C.border[3], 1) end
    painters[line](line)
    line:SetHeight(TB.Snap(parent, 1, 1))
    return line
end

-- Page title (19, exact) and a muted one-line description below it.
-- Page heading: flush with the page's elements, 12 empty px from the tab bar line to the title's
-- capitals (the page host starts 9 empty px below that line, measured) and from the body text's lowest ink to page.tbContentTop, the
-- anchor the page's first element hangs from. Re-laid out on Restyle; call UI.LayoutHeading after a title font change.
function UI.ApplyHeading(title, spec)
    local body, anchor = spec[1], spec[2]
    local k = UI.LabelK(title)
    -- box heights as rendered: round(size * k) px (a height in units moved the centred text half a pixel)
    local titleSize, bodySize = math.floor(UI.LabelSize(title) * k + 0.5) / k, math.floor(UI.LabelSize(body) * k + 0.5) / k
    local titleAbove = UI.GlyphMetrics(UI.LabelSize(title), k)
    local bodyAbove, bodyCap, bodyBelow = UI.GlyphMetrics(UI.LabelSize(body), k)
    local y = 3 - titleAbove
    title:ClearAllPoints()
    title:SetPoint("TOPLEFT", 2, -y) -- ink 12 empty px right of the sidebar line; the body follows
    title:SetHeight(titleSize)
    body:ClearAllPoints()
    body:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -5)
    body:SetPoint("RIGHT", 0, 0)
    body:SetHeight(bodySize)
    local top = y + titleSize + 5 + bodyAbove + bodyCap + bodyBelow + 12
    anchor:ClearAllPoints()
    anchor:SetPoint("TOPLEFT", 0, -top)
    anchor:SetPoint("TOPRIGHT", 0, -top)
end
function UI.LayoutHeading(title)
    if headings[title] then UI.ApplyHeading(title, headings[title]) end
end
UI.HEADING_LAYOUT = UI.ApplyHeading -- tests

function UI.PageHeading(page, titleText, bodyText)
    local title = UI.Label(page, 19, C.text)
    UI.ExactFont(title, TB.FONT_SIZES.pageTitle)
    title:SetText(titleText)
    local body = UI.Label(page, 10, C.muted)
    body:SetText(bodyText or "")
    local anchor = CreateFrame("Frame", nil, page)
    anchor:SetHeight(1)
    page.tbContentTop = anchor
    headings[title] = { body, anchor }
    UI.ApplyHeading(title, headings[title])
    return title, body, anchor
end
