----------------------------------------------------------------------
-- Toolbox - Config
-- Shared constants for look palette, font sizes, Blizzard's game colours.
----------------------------------------------------------------------
_G.Toolbox = _G.Toolbox or {}
local TB = Toolbox

TB.TITLE = "Toolbox"
TB.DB_VERSION = 1
TB.MAX_CRAFTS = 200 -- largest amount of one queue entry / craft click

-- Item-use conversions, never profession recipes. Keep them out of recursive maker lookup.
TB.ESSENCES = {}
for _, pair in ipairs({ {10938,10939}, {10998,11082}, {11134,11135}, {11174,11175}, {16202,16203} }) do
    TB.ESSENCES[pair[1]] = { id = pair[2], per = 1, yield = 3 }
    TB.ESSENCES[pair[2]] = { id = pair[1], per = 3, yield = 1 }
end

-- Dark dashboard palette (the player's look, carried over from Forever Profession Master 1.6.2).
TB.COLORS = {
    background = { 0.035, 0.043, 0.055, 0.98 },
    panel      = { 0.060, 0.071, 0.090, 0.98 },
    raised     = { 0.088, 0.102, 0.128, 1.00 },
    hover      = { 0.115, 0.132, 0.160, 1.00 },
    border     = { 0.145, 0.170, 0.205, 1.00 },
    accent     = { 0.18, 0.72, 0.86, 1.00 },
    text       = { 0.91, 0.94, 0.97, 1.00 },
    muted      = { 0.54, 0.60, 0.68, 1.00 },
    good       = { 0.23, 0.84, 0.48, 1.00 }, -- stripe: materials on hand
    warning    = { 0.96, 0.72, 0.20, 1.00 }, -- stripe: materials missing
    danger     = { 0.93, 0.27, 0.24, 1.00 }, -- stripe: unlearned / unavailable
    orange     = { 1.00, 0.58, 0.20, 1.00 }, -- Daily Sales 50-99: orange a tick towards yellow
    yellow     = { 0.98, 0.86, 0.26, 1.00 }, -- Daily Sales 100-499
    lime       = { 0.62, 0.86, 0.30, 1.00 }, -- Daily Sales 500-999, between yellow and good
}

-- Designs (title-bar dropdown): ApplyTheme copies a theme's colours INTO the TB.COLORS tables above, so every
-- `local C = TB.COLORS` and every kept colour reference follows; UI.Restyle repaints the built frames.
-- modern = the player's look (formerly "TurtlePlates Inverse", built on TurtlePlates' options window by the same
-- author): black window, rows and buttons, grey panels, black 1-px edges, Arial Narrow, accent = profession colour.
-- classic = WoW Forever's default UI: Blizzard's metal window, inset panels, red panel buttons,
-- tabs, dropdown, search box and minimal scrollbar (skin = "blizzard", drawn in UI/Widgets.lua) in FRIZQT with
-- Blizzard's font colours; every value below was read from the live client (2026-11-22, build 71037).
local function rgb(r, g, b, a) return { r / 255, g / 255, b / 255, a or 1 } end
TB.THEME_ORDER = { "modern", "classic" }
TB.THEME_DEFAULT = "modern"
TB.THEME_PICKER = false -- release: Modern only, the picker hidden until Classic is tuned
TB.THEMES = {}
do
    local modern = { label = "Modern", tabStyle = "underline", titleColor = "accent", font = "Fonts\\ARIALN.TTF" }
    modern.colors = {
        background = rgb(7, 7, 8, 0.95), panel = rgb(15, 15, 17, 0.95), raised = rgb(7, 7, 8), hover = rgb(24, 23, 25, 0.95),
        border = rgb(0, 0, 0), accent = rgb(133, 185, 60), text = rgb(229, 225, 228), muted = rgb(209, 198, 171, 0.70),
    }
    modern.accentFromProfession = true -- markers in the selected profession's colour (Window ProfessionAccent)
    modern.labelBump = 2 -- Arial Narrow body text reads ~2 px smaller than the default font (measured 2026-11-20)
    modern.titleFont, modern.titleSize = modern.font, "fit" -- body font, as large as the logo allows
    modern.titleShrink = 7 -- then 7 px smaller, baseline kept
    modern.shadow = false -- no dark band around the window (player, 2026-11-20)
    local PALER, DARKER = 0.15, 0.12
    local function tone(v) return (v + (1 - v) * PALER) * (1 - DARKER) end
    for _, key in ipairs({ "good", "warning", "danger" }) do
        local c = TB.COLORS[key]
        modern.colors[key] = { tone(c[1]), tone(c[2]), tone(c[3]), c[4] }
    end
    TB.THEMES.modern = modern
end
TB.THEMES.classic = {
    label = "Classic", skin = "blizzard", tabStyle = "blizzard", titleColor = "accent", shadow = false,
    -- font/titleFont nil: STANDARD_TEXT_FONT (FRIZQT__ on this client, the locale's font elsewhere)
    colors = {
        background = { 0, 0, 0, 0.45 },          -- flat rows/cards on the inset background
        panel = { 0, 0, 0, 0.25 },               -- category headers, summary rows
        raised = { 0, 0, 0, 0.60 },
        hover = { 1, 0.824, 0, 0.18 },           -- selection fill: NORMAL_FONT_COLOR, faint
        border = { 0.4, 0.4, 0.4, 1 },           -- DARKGRAY_COLOR
        accent = { 1, 0.824, 0, 1 },             -- NORMAL_FONT_COLOR (gold)
        text = { 1, 1, 1, 1 },                   -- HIGHLIGHT_FONT_COLOR
        muted = { 0.6, 0.6, 0.6, 1 },            -- LIGHTGRAY_FONT_COLOR
        good = { 0.098, 1, 0.098, 1 },           -- GREEN_FONT_COLOR
        warning = { 1, 0.502, 0.251, 1 },        -- ORANGE_FONT_COLOR
        danger = { 1, 0.125, 0.125, 1 },         -- RED_FONT_COLOR
    },
}

-- name: a TB.THEMES key (unknown, nil or a removed design -> modern); returns the applied name. Fonts resolve here,
-- not at file load: STANDARD_TEXT_FONT is the client's locale font and classic's font/titleFont stay nil on purpose.
function TB.ApplyTheme(name)
    if not TB.THEMES[name] then name = TB.THEME_DEFAULT end
    local theme = TB.THEMES[name]
    for key, c in pairs(theme.colors) do
        local target = TB.COLORS[key]
        target[1], target[2], target[3], target[4] = c[1], c[2], c[3], c[4] or 1
    end
    TB.THEME, TB.THEME_STYLE = name, theme
    TB.FONT = theme.font or STANDARD_TEXT_FONT
    TB.TITLE_FONT = theme.titleFont or STANDARD_TEXT_FONT
    return name
end

function TB.NextTheme()
    for i, name in ipairs(TB.THEME_ORDER) do
        if name == TB.THEME then return TB.THEME_ORDER[i % #TB.THEME_ORDER + 1] end
    end
    return TB.THEME_ORDER[1]
end

-- Readability: every label is FONT_BUMP px larger than its design size (player, 2026-11-07); titles use exact sizes.
TB.FONT_BUMP = 2
TB.FONT_SIZES = { windowTitle = 16, pageTitle = 19, dialogTitle = 16, tab = 13, dropdown = 13, search = 13 }

-- Game colours always come from Blizzard's constants (player rule "like Blizzard"); the numbers are the values
-- measured on this client (build 70938) and only used when a constant is missing.
local FALLBACK = {
    IMPOSSIBLE = { 1, 0.125, 0.125 },
    DIFFICULT = { 1, 0.502, 0.251 }, -- orange: guaranteed skill-up
    FAIR = { 1, 1, 0 },              -- yellow
    EASY = { 0.251, 0.753, 0.251 },  -- green
    TRIVIAL = { 0.502, 0.502, 0.502 },
    NORMAL = { 1, 0.82, 0 },         -- NORMAL_FONT_COLOR (gold)
}

-- name: IMPOSSIBLE | DIFFICULT | FAIR | EASY | TRIVIAL | NORMAL -> r, g, b
function TB.GameColor(name)
    local global = _G[(name == "NORMAL" and "NORMAL_FONT_COLOR") or (name .. "_DIFFICULTY_COLOR")]
    if type(global) == "table" and global.r then return global.r, global.g, global.b end
    local c = FALLBACK[name] or FALLBACK.NORMAL
    return c[1], c[2], c[3]
end

-- Skill-up band (1 orange, 2 yellow, 3 green, 4 gray) -> Blizzard colour name.
TB.BAND_COLOR = { "DIFFICULT", "FAIR", "EASY", "TRIVIAL" }

TB.ApplyTheme(TB.THEME_DEFAULT)

-- Made by Kirchlive  Beta push not for Share or Curseforge
