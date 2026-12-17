----------------------------------------------------------------------
-- Toolbox - Craft page
-- Filter row, recipe list, detail panel and crafting queue panel. The page only renders: the list model comes from
-- TB.Recipes.List, the queue from TB.Queue, the session from TB.Session. Layout values are the player's decisions
-- (Docs/AUDIT-FPM.md feature inventory 4, 5, 7).
----------------------------------------------------------------------
local TB = Toolbox
local L = TB.L
local C = TB.COLORS

local ROW_H, ROW_STEP, HEADER_H, HEADER_STEP = 46, 50, 34, 38 -- headers taller
local NAME_LEFT, NAME_RIGHT, RIGHT_COL, ICON_SLOT = 50, 139, 47, 31 + 8 -- name from icon 10+31+9 to -139
local LIST_INSETS = 7 + 28 + 6 -- scroll area 7 left, 28 right
-- recipe list columns (player mock 2026-12-12): NAME | MATS COST | LEVEL under a header bar whose box borders drag the
-- widths (kept per profession, ListPrefs); LEVEL ends with the recipe-item slot, NAME takes the rest
local COL_HEADER_H, COL_GAP, COIN_GAP = 24, 8, 4 -- head 24 + 7 above + 4 below: near the 31-px dropdowns
local COL_DEFAULT, COL_MIN = { cost = 130, level = 140 }, { name = 120, cost = 100, level = 120 }
-- list width: 500 by default, set by dragging the gap to the detail column, kept when the window
-- width changes; at least the 340-px rows, and the detail column keeps DETAIL_MIN_WIDTH
local LIST_DEFAULT_WIDTH, LIST_MIN_WIDTH = 500, 340 + LIST_INSETS
local DETAIL_MIN_WIDTH, PANEL_GAP = 360, 8
local REAGENT_H, REAGENT_STEP = 34, 39
-- queue rows and icons like the detail view's reagent rows; it takes the height the detail leaves
local QUEUE_GAP, QUEUE_ROW_H, QUEUE_ROW_STEP = 9, REAGENT_H, REAGENT_STEP
-- queue height: 250 by default, set by dragging the gap above it, kept when the window height
-- changes; the detail view takes the rest but keeps one reagent row (112 above + 65 buttons + 34); the queue keeps
-- at least its title and button row
-- REAGENT_TOP / QUEUE_TOP: where the first reagent / queue row starts; set from the titles' glyph metrics (LayoutTitles)
local REAGENT_TOP, QUEUE_TOP = 112, 27
local QUEUE_DEFAULT_H, QUEUE_MIN_H, DETAIL_MIN_H = 250, QUEUE_TOP + 44, REAGENT_TOP + 65 + REAGENT_H
local DIM = 0.72 -- unlearned rows: icon, name and category only
local QUESTION = "Interface\\Icons\\INV_Misc_QuestionMark"

local V = TB.Recipes.VIEW -- dropdown keys per kind: filter, grouping, sort, show, slot
local LABELS = setmetatable({}, { __index = function(_, key) return TB.Recipes.ViewLabel(key) end })
local STATUS = { CRAFTING = L["CRAFTING %d/%d %s"], MISSING = L["MISSING MATERIALS: %s"], DONE = L["QUEUE DONE"],
    NEXT = L["NEXT: %s – CLICK CRAFT QUE"], OPENING = L["OPENING %s…"], COMBAT = L["QUEUE PAUSED (COMBAT)"],
    ONLY_UNLEARNED = L["ONLY UNLEARNED RECIPES QUEUED"], STOPPED = L["STOPPED: %s"] }
-- STOPPED by its reason (TB.Queue.Status third value: series end or a refused TB.Session.Open), inventory 7
local STOPPED = { BLOCKED = L["QUEUE BLOCKED – CLICK CRAFT QUE"], NOTHING_STARTED = L["NOTHING STARTED: %s"],
    INTERRUPTED = L["STOPPED: %s INTERRUPTED"], FAILED = L["STOPPED: %s INTERRUPTED"],
    nowindow = L["NO CRAFTING WINDOW: %s"], unlearned = L["NOT LEARNED: %s"],
    refused = L["PROFESSION DID NOT OPEN: %s"], passive = L["FOREVER PROFESSION MASTER IS STILL ENABLED"] }

-- Page state (session only): search, selection and amount are never saved.
local P = { search = "", amount = 1, rows = {}, headers = {}, reagents = {}, queueRows = {}, dirty = {}, info = {},
    guildRows = {} }
function P.ProfessionColor()
    local p = TB.char and TB.PROFESSION_BY_KEY and TB.PROFESSION_BY_KEY[P.Key()]
    return p and p.color or C.accent
end
local INFO_LINE_GAP, GUILD_ROW_H, GUILD_MAX = 4, 22, 5
local INFO_BLANK = 16 -- one empty info line (12-px text + the 4-px row gap) under the last material

local Snap = TB.Snap
local function SetColor(label, c) label:SetTextColor(c[1], c[2], c[3], c[4] or 1) end
-- The listed key: the Favorites category while it shows, else the selected profession.
function P.Key()
    if TB.char.showFavorites and TB.Recipes.FAVORITES then return TB.Recipes.FAVORITES end
    return TB.char.profession
end
local Key = P.Key
-- Favorites mixes professions: a recipe is judged by its own profession's skill there.
local function SkillOf(recipe, skill)
    local fav = TB.Recipes.FAVORITES
    if recipe and fav and Key() == fav then return (TB.Recipes.Skill(recipe.prof)) end
    return skill
end

-- Status colour of a row: green = materials on hand, yellow = missing, red = unlearned/unavailable.
local function StatusOf(recipe, craftable)
    if recipe.learned == false or recipe.disabled then return "danger" end
    return craftable > 0 and "good" or "warning"
end
-- Edge gradients precomputed once per status (no colour objects per row and refresh).
local GRADIENT = {}
local function Gradient(status)
    if not GRADIENT[status] and CreateColor then
        local c = C[status]
        GRADIENT[status] = { CreateColor(c[1], c[2], c[3], 1), CreateColor(c[1], c[2], c[3], 0) }
    end
    return GRADIENT[status]
end

-- One gate for the look and the click of every action button (audit UI1-3/UI2-2).
local function ActionState(recipe)
    local usable = recipe.learned ~= false and not recipe.disabled
    local hasReagents = #(recipe.reagents or {}) > 0
    local craftable = TB.Recipes.Craftable(recipe)
    local reason = (not usable and (recipe.disabled and L["Unavailable"] or L["Not learned"]))
        or (not hasReagents and L["No reagent data"]) or (craftable < 1 and L["No materials"]) or nil
    local free = craftable - (TB.Queue.Pending and TB.Queue.Pending(recipe.id) or 0)
    return { queue = hasReagents, craft = usable and hasReagents and free >= 1, craftable = craftable, usable = usable,
        reason = reason, craftReason = reason or (free < 1 and L["No materials"]) or nil }
end

local function EntryName(entry)
    local recipe = entry and TB.Recipes.Find(entry.id)
    return recipe and recipe.name or (entry and C_Spell and C_Spell.GetSpellName(entry.id)) or "?"
end

----------------------------------------------------------------------
-- Painting
----------------------------------------------------------------------
local PaintDetail, PaintList

-- The selected row also carries its profession colour as border, like the selected profession card (player
-- 2026-12-13); the recipe's own profession (Favorites mixes them). A hovered row keeps the hover border until it leaves.
local function SelectionColor(row)
    local p = row.recipe and TB.PROFESSION_BY_KEY and TB.PROFESSION_BY_KEY[row.recipe.prof]
    return p and p.color or P.ProfessionColor()
end
P.SelectionBorder = function(row) -- UI.Hover's leave colour: nil = the normal border
    if row.recipe and row.recipe.id == P.selectedID then return SelectionColor(row) end
end

local function PaintSelection()
    for _, row in ipairs(P.rows) do
        local selected = row.recipe and row.recipe.id == P.selectedID
        local bg = selected and C.hover or C.background
        row:SetBackdropColor(bg[1], bg[2], bg[3], bg[4] or 1)
        if not row:IsMouseOver() then
            local border = selected and SelectionColor(row) or C.border
            row:SetBackdropBorderColor(border[1], border[2], border[3], border[4] or 1)
        end
    end
end

local function SetAmount(value)
    P.amount = TB.Clamp(math.floor(tonumber(value) or 1), 1, TB.MAX_CRAFTS)
    if P.detail then
        P.detail.amount:SetText(tostring(P.amount))
        PaintDetail()
    end
end

local function ListWidth(page, wanted, gap)
    local width = math.min(wanted or LIST_DEFAULT_WIDTH, page - gap - DETAIL_MIN_WIDTH)
    return math.floor(math.max(LIST_MIN_WIDTH, width))
end

local function PaintFilterRow(list, unlearnedProfession)
    -- the values the list applied: an unlearned profession shows ALL, an unavailable slot SLOTS, an unknown saved
    -- value its default; the saved values stay untouched (UI2-3, UI2-36)
    TB.UI.UpdateDropdown(P.filter, list.filter)
    TB.UI.SetEnabled(P.filter, not unlearnedProfession and list.scanned ~= false, unlearnedProfession
        and L["Profession not learned: all recipes are shown."] or L["No recipe scan for this profession: all recipes are shown."])
    TB.UI.UpdateDropdown(P.grouping, list.grouping)
    TB.UI.UpdateDropdown(P.sort, list.sort)
    P.show.available = list.shows
    TB.UI.UpdateDropdown(P.show, list.show)
    P.slot.available = list.slots
    TB.UI.UpdateDropdown(P.slot, list.slot)
    -- arrow down = normal, up = reversed; the flipped glyph is shifted back to the same spot (player)
    local arrow = P.sort.arrow
    if arrow then
        arrow:ClearAllPoints()
        arrow:SetTexCoord(0, 1, list.reverse and 1 or 0, list.reverse and 0 or 1)
        arrow:SetPoint("RIGHT", -6, list.reverse and 2 or -2)
    end
    P.countValues = { list.shown or 0, list.learned or 0, list.unlearned or 0 }
    P.PaintCount()
end

-- Counter right of the filters: the long words when they fit the room up to the detail content,
-- else S / L / U; a dot between all three.
function P.PaintCount()
    local v = P.countValues
    if not (P.count and v) then return end
    P.count:SetText(string.format(L["%d SHOWN  •  %d LEARNED  •  %d UNLEARNED"], v[1], v[2], v[3]))
    local room = P.count:GetWidth() or 0
    if (P.count:GetUnboundedStringWidth() or 0) > room then
        P.count:SetText(string.format(L["%d S  •  %d L  •  %d U"], v[1], v[2], v[3]))
    end
end

-- Each list (a profession or Favorites) keeps its own list width and column widths, per account
-- in TB.db.window.lists[key] = { width, columns = { cost, level } }; a list without them starts from the widths
-- saved before (TB.db.window.listWidth / craftColumns).
function P.ListPrefs()
    local w = TB.db.window
    if type(w.lists) ~= "table" then w.lists = {} end
    local key = tostring(Key() or "?")
    local prefs = w.lists[key]
    if type(prefs) ~= "table" then
        local old = type(w.craftColumns) == "table" and w.craftColumns or nil
        prefs = { width = w.listWidth, columns = old and { cost = old.cost, level = old.level } or nil }
        w.lists[key] = prefs
    end
    return prefs
end

-- Column widths for a row width: the list's saved COST / LEVEL widths, shrunk (cost first) while NAME keeps its minimum.
function P.Columns(width)
    width = math.floor(width or 0)
    local saved = P.ListPrefs().columns or {}
    local cost = math.max(COL_MIN.cost, math.floor(tonumber(saved.cost) or COL_DEFAULT.cost))
    local level = math.max(COL_MIN.level, math.floor(tonumber(saved.level) or COL_DEFAULT.level))
    local over = COL_MIN.name + cost + level - width
    if over > 0 then
        local cut = math.min(over, cost - COL_MIN.cost)
        cost, over = cost - cut, over - cut
        if over > 0 then level = math.max(COL_MIN.level, level - over) end
    end
    return width - cost - level, cost, level
end

-- Widths of the widest gold ("99g"), silver and copper parts at the label's size (measured once per size).
local function CoinWidths(label)
    local size = TB.UI.LabelSize(label)
    if P.coinW and P.coinW.size == size then return P.coinW end
    local function width(text) label:SetText(text) return math.ceil(label:GetUnboundedStringWidth() or 0) end
    local _, gold, silver, copper = P.CoinParts(990000, false, true) -- the widest "99g", "00s", "00c"
    local _, one = P.CoinParts(90000, false, true) -- "9g": the common one-digit gold
    P.coinW = { size = size, g = width(gold), s = width(silver), c = width(copper), g1 = width(one) }
    label:SetText("")
    return P.coinW
end

-- Clear all three cells on recycled rows whenever a complete amount is unavailable.
local function PaintCoins(row, line, copper, signed, color, dx)
    local w = P.coinW
    local parts = copper and { select(2, P.CoinParts(copper, signed, true)) } or { "", "", "" }
    local edges = { dx - w.c - w.s - 2 * COIN_GAP, dx - w.c - COIN_GAP, dx }
    local anchor, point = line == 1 and row.value or row.right, line == 1 and "TOPRIGHT" or "BOTTOMRIGHT"
    local back = line == 2 and row.pointsShift or 0 -- row.right sits shifted left: the profit keeps the cost's edges
    for i, label in ipairs(row.money[line]) do
        label:SetText(parts[i])
        label:SetTextColor(color[1], color[2], color[3], color[4] or 1) -- C.muted keeps its 0.7 like every info text
        label:ClearAllPoints()
        label:SetPoint(point, anchor, point, Snap(row, edges[i] + back), 0)
    end
end

local SPACER = "|TInterface\\Common\\spacer:1:%.3f|t"
local function TightSlashes(label, text)
    if text == "" then return text end
    local size, scale = TB.UI.LabelSize(label), label:GetEffectiveScale()
    local gap = P.slashGap
    if not (gap and gap.size == size and gap.scale == scale) then
        local function width(t) label:SetText(t) return label:GetUnboundedStringWidth() or 0 end
        local space, ten, px = width("a a") - width("aa"), width(SPACER:format(10)), Snap(label, 0.01, 1)
        local function spacer(less) return ten > 0 and SPACER:format(math.max(0, (space - less * px) * 10 / ten)) or nil end
        gap = { size = size, scale = scale, spacer = spacer(1), narrow = spacer(2) }
        P.slashGap = gap
    end
    if not gap.spacer then return text end
    -- " / " then the next number's colour code and digits: the right-hand gap depends on that number's first digit
    text = text:gsub(" / (|r|c%x%x%x%x%x%x%x%x)(%d)", function(codes, digit)
        return gap.spacer .. "/" .. (digit == "1" and gap.narrow or gap.spacer) .. codes .. digit
    end)
    return (text:gsub(" / (%d?)", function(digit) -- uncoloured text
        return gap.spacer .. "/" .. (digit == "1" and gap.narrow or gap.spacer) .. digit
    end))
end

-- These ritual reagents require profession skill 300 (client item tooltips, 2026-12-15).
-- Keep their minimum separate from the unknown recipe learning rank.
local ritualReagent = {
    [1277779] = 266138, [1277780] = 266139, [1277781] = 266140,
    [1277782] = 266141, [1277783] = 266142,
}

-- Match the LEARN tooltip, including starter recipes taught by any profession trainer.
local function UnknownTrainerLocation(recipe)
    local R = TB.Recipes
    local details = R.SourceDetails and R.SourceDetails(recipe)
    if not details or details.known or (details.trainers and #details.trainers > 0) then return false end
    if R.UnknownText and R.UnknownText(details) ~= L["Location unknown"] then return false end
    if R.LearnTargets then
        local _, anyTrainer = R.LearnTargets(recipe)
        if anyTrainer then return false end
    end
    return true
end

local function PaintRecipeRow(row, recipe, skill, width)
    skill = SkillOf(recipe, skill)
    local craftable = TB.Recipes.Craftable(recipe)
    local status = StatusOf(recipe, craftable)
    local color = C[status]
    row.recipe, row.status = recipe, status
    row.accent:SetColorTexture(color[1], color[2], color[3], 1)
    local pixel, gradient = Snap(row, 0.01, 1), Gradient(status)
    for _, edge in ipairs(row.edges) do
        if gradient then edge:SetGradient("HORIZONTAL", gradient[1], gradient[2]) end
        edge:SetHeight(pixel) -- the current scale: rows can be built before the window scale settles
    end
    local learned = recipe.learned ~= false
    local usable = learned and not recipe.disabled
    local dim = learned and 1 or DIM
    row.icon:SetTexture(recipe.icon or QUESTION)
    row.icon:SetDesaturated(not learned)
    row.icon:SetAlpha(dim)
    row.favStar:ClearAllPoints()
    row.favStar:SetPoint("CENTER", row.icon, "TOPLEFT", 2 * pixel * 1.01, -3 * pixel * 1.01)
    row.favStar:SetShown(TB.Recipes.IsFavorite and TB.Recipes.IsFavorite(recipe.id) or false)
    row.name:SetAlpha(dim)
    row.tail:SetAlpha(dim)
    row.category:SetAlpha(dim)
    row.name:SetText(recipe.name or "?")
    if recipe.out then row.name:SetTextColor(TB.QualityColor(TB.ItemQuality(recipe.out))) else SetColor(row.name, C.text) end
    row.tail:SetText(usable and craftable > 0 and (" " .. TB.ColorText("[" .. craftable .. "]", 1, 1, 1)) or "")
    local tailW = usable and craftable > 0 and math.ceil(row.tail:GetUnboundedStringWidth() or 0) or 0
    row.tailW = tailW
    -- columns (player mock 2026-12-12): NAME | MATS COST / PROFIT | LEVEL / SKILL PLUS
    local rowW = width or row:GetWidth() or 0
    local _, costW, levelW = P.Columns(rowW)
    -- LEVEL: the required rank on top in its skill colour, the skill points below
    -- The six ritual crafts share a skill-300 reagent minimum. Only use it for the
    -- list preview when the recipe has no recorded rank.
    local ritual = ritualReagent[recipe.id] or recipe.id == 1277784 -- Shroud of Stars
    local required = TB.Recipes.RequiredRank(recipe) or (ritual and 300 or nil)
    row.value:SetText(required and ("(" .. required .. ")") or "")
    local r, g, b = TB.Recipes.RankColor(recipe, skill, required)
    -- gray (no skill points left) in the info colour instead; red below the rank stays
    local gray = r and TB.Recipes.Band and (tonumber(skill) or 0) >= required and (TB.Recipes.Band(recipe, skill) or 4) >= 4
    if r and not gray then row.value:SetTextColor(r, g, b, 1) else SetColor(row.value, C.muted) end -- full opacity
    -- the name and category end half a column gap before MATS COST
    row.nameRight = costW + levelW + COL_GAP / 2
    row.name:SetPoint("RIGHT", -(row.nameRight + tailW), 0)
    local room = math.max(0, rowW - NAME_LEFT - row.nameRight - tailW)
    row.tail:ClearAllPoints()
    row.tail:SetPoint("TOPLEFT", row.name, "TOPLEFT",
        Snap(row, math.min(math.ceil(row.name:GetUnboundedStringWidth() or 0), room)), 0)
    local focus = TB.Recipes.Focus(recipe)
    -- Station requirements include world objects such as Moonwells. Only the camp filter tests IsCamp.
    row.category:SetText(tostring(recipe.category or L["RECIPE"]) .. (focus and (" (" .. focus .. ")") or ""))
    SetColor(row.category, C.muted) -- info colour; the status shows on the bar and edges
    row.category:SetPoint("RIGHT", -row.nameRight, 0)
    -- LEVEL bottom: the skill points; no recipe source any more, only "Unavailable" warns
    if recipe.disabled then
        row.right:SetText(L["Unavailable"])
        SetColor(row.right, C.danger)
    else
        local text = usable and TB.Recipes.SkillPointsText(recipe, skill)
        if not usable then
            -- not learned / profession unknown: the skill-up range from the rank it is learned at (the skill when higher,
            -- the yellow threshold without either), as the GUIDE shows it (TB.CraftInfo.SkillText; DB refresh 2026-12-13)
            local from = math.max(tonumber(skill) or 0, required or 0)
            local levels = TB.SKILL_LEVELS and TB.SKILL_LEVELS[recipe.id]
            if from == 0 and levels then from = levels[1] end
            text = TB.CraftInfo.SkillText(recipe, from)
        end
        row.right:SetText(TightSlashes(row.right, text))
        row.right:SetTextColor(C.muted[1], C.muted[2], C.muted[3], 1) -- keep inline skill colors at full opacity
    end
    -- MATS COST on top in white, PROFIT below in the stripe colours, the coin group centred in its column
    local w = CoinWidths(row.money[1][1])
    local group = w.g + w.s + w.c + 2 * COIN_GAP
    local dx = -(levelW - RIGHT_COL + math.max(0, math.floor((costW - group) / 2)))
    local profit = TB.Auction and TB.Auction.Profit and TB.Auction.Profit(recipe)
    local cost = type(profit) == "table" and type(profit.cost) == "number" and profit.cost or nil
    local gain = type(profit) == "table" and profit.from ~= "VENDOR" and type(profit.profit) == "number" and profit.profit or nil
    -- SetAlpha and SetTextColor's alpha are one value on a FontString (the last call wins): dim first, then the colour,
    -- as for the category (else the info colour lost its 0.7, measured 2026-12-13)
    for _, line in ipairs(row.money) do for _, label in ipairs(line) do label:SetAlpha(dim) end end
    PaintCoins(row, 1, cost, false, C.muted, dx)
    PaintCoins(row, 2, gain, true, gain and gain < 0 and C.danger or C.good, dx)
    -- recipe item (pattern, plans, ...); TeachingItem gives none for trainer recipes
    local item = TB.Recipes.TeachingItem(recipe)
    row.teach.itemID = item
    row.teach:SetShown(item ~= nil)
    if item then
        row.teach.icon:SetTexture(TB.ItemIcon(item))
        row.teach.icon:SetDesaturated(not learned)
    end
    local shop = TB.Shopping and TB.Shopping.CanWant
    row.teach.coin:ClearAllPoints()
    row.teach.coin:SetPoint("CENTER", row.teach.icon, "TOPLEFT", pixel * 1.01, -pixel * 1.01)
    row.teach.coin:SetShown(item ~= nil and shop ~= nil and TB.Recipes.Origin(recipe) == "DROP" and shop(recipe) and true or false)
    -- Each row has exactly one source slot. Only active trainer recipes may offer training.
    local learnState
    row.learn.unknownTrainer = nil
    if not item then
        local origin = TB.Recipes.Origin(recipe)
        if origin == "TRAINER" and not recipe.disabled then
            row.learn.unknownTrainer = not learned and UnknownTrainerLocation(recipe)
            learnState = learned and "LEARNED" or row.learn.unknownTrainer and "NO_ID"
                or TB.Recipes.LearnColor and TB.Recipes.LearnColor(recipe, skill) or "YELLOW"
        else
            learnState = origin == "QUEST" and "QUEST" or "NO_ID"
        end
    end
    row.learn.state = learnState
    row.learn:SetShown(learnState ~= nil)
    row.learn.label:SetShown(learnState ~= "LEARNED")
    row.learn.check:SetShown(learnState == "LEARNED")
    if learnState == "LEARNED" then
        row.learn.grey = nil
        row.learn.check:SetPoint("CENTER", 0, -Snap(row.learn, 0.01, 1)) -- 1 px under the centre
        local h = C.hover
        row.learn:SetBackdropBorderColor(math.min(1, h[1] + 0.05), math.min(1, h[2] + 0.05), math.min(1, h[3] + 0.05), 1)
    elseif learnState then
        local source = learnState == "QUEST" and "QUEST" or learnState == "NO_ID" and "NO ID"
        row.learn.label:SetText(source or L["LEARN"])
        local c = (source or not (TB.Recipes.IsTrainerOpen and TB.Recipes.IsTrainerOpen())) and C.muted
            or learnState == "GREEN" and C.good or learnState == "RED" and C.danger or { TB.GameColor("NORMAL") }
        row.learn.grey = c == C.muted
        row.learn.label:SetTextColor(c[1], c[2], c[3])
        -- longer translations (deDE "LERNEN") shrink the font until the word fits the 33-px slot instead of "LERN..."
        local label = row.learn.label
        local font, size = label:GetFont()
        while font and size and size > 6 and (label:GetUnboundedStringWidth() or 0) > 31 do
            size = size - 1
            label:SetFont(font, size, "")
        end
        local h = C.hover -- border: the element grey a tick lighter
        row.learn:SetBackdropBorderColor(math.min(1, h[1] + 0.05), math.min(1, h[2] + 0.05), math.min(1, h[3] + 0.05), 1)
        local px = Snap(row.learn, 0.01, 1) -- the text one physical pixel right of centre
        if row.learn.labelOffset ~= px then
            row.learn.label:ClearAllPoints()
            row.learn.label:SetPoint("TOPLEFT", px, 0)
            row.learn.label:SetPoint("BOTTOMRIGHT", px, 0)
            row.learn.labelOffset = px
        end
    end
    row:Show()
end

local function ListContext()
    local key = Key()
    local rank, max = 0, 0
    if key and key == TB.Recipes.FAVORITES then return key, 0, false end -- skills per recipe (SkillOf); the filter applies
    if key then rank, max = TB.Recipes.Skill(key) end
    return key, rank or 0, (max or 0) == 0
end

local function SnapPaintedRow(row, recipe, width)
    local scale = row:GetEffectiveScale() or 1
    local key = table.concat({ tostring(recipe.id), recipe.learned == false and "0" or "1",
        tostring(row.teach.itemID or ""), tostring(row.learn.state or ""), tostring(scale), tostring(row.nameRight) }, "|")
    if TB.UI.SnapRegion then TB.UI.SnapRegion(row) end
    if row.craftSnapKey ~= key then
        if TB.UI.SnapTree then TB.UI.SnapTree(row) end
        row.craftSnapKey = key
    end
end

-- The scroll child moves the frames already on screen. Only recycle rows leaving the viewport.
-- Keep P.rows in display order for selection, keyboard navigation and tooltips.
local function PaintVisible(pageSnap)
    if not P.items then return end
    local top = P.scroll:GetVerticalScroll() or 0
    local height = P.scroll:GetHeight() or 0
    local bottom = top + (height > 0 and height or 1000) -- no layout yet: paint a screenful
    local rows, headers = 0, 0
    local keep, spare
    if P.scrolling and P.paintedItems == P.items then
        keep, spare = {}, {}
        for _, row in ipairs(P.rows) do
            local i = row.listIndex
            local y = i and P.tops[i]
            if y and y + P.rowH >= top and y <= bottom and row.recipe == P.items[i].recipe then
                keep[i] = row
            else
                spare[#spare + 1] = row
            end
        end
    end
    for i, item in ipairs(P.items) do
        local y = P.tops[i]
        if y > bottom then break end
        if y + P.rowH >= top then
            if item.kind == "header" then
                headers = headers + 1
                local header = P.headers[headers] or P.NewHeader()
                header:ClearAllPoints()
                header:SetPoint("TOPLEFT", 0, -y)
                header:SetPoint("TOPRIGHT", 0, -y) -- follows the list width live
                header:SetHeight(P.headerH)
                header.categoryID = item.id
                header.label:SetText(string.format("%s (%d)", tostring(item.name), item.count or 0))
                header.arrow:SetRotation(item.collapsed and (math.pi / 2) or 0)
                header.accent:SetColorTexture(C.accent[1], C.accent[2], C.accent[3], 1)
                header.arrow:SetVertexColor(C.accent[1], C.accent[2], C.accent[3])
                header:Show()
            else
                rows = rows + 1
                if keep and keep[i] then
                    P.rows[rows] = keep[i]
                else
                    local row
                    if spare then row = table.remove(spare) else row = P.rows[rows] end
                    row = row or P.NewRow()
                    P.rows[rows], row.listIndex = row, i
                    row:ClearAllPoints()
                    row:SetPoint("TOPLEFT", 0, -y)
                    row:SetPoint("TOPRIGHT", 0, -y) -- follows the list width live
                    row:SetHeight(P.rowH)
                    PaintRecipeRow(row, item.recipe, P.skill, P.width)
                    -- Render snaps the complete page once. Scrolling and
                    -- direct filter changes still snap their own recycled rows.
                    if pageSnap then row.craftSnapKey = nil
                    else SnapPaintedRow(row, item.recipe, P.width) end
                end
            end
        end
    end
    if spare then
        for i, row in ipairs(spare) do P.rows[rows + i] = row end
    end
    for i = rows + 1, #P.rows do
        local row = P.rows[i]
        row:Hide()
        row.recipe, row.listIndex = nil, nil
    end
    for i = headers + 1, #P.headers do P.headers[i]:Hide() end
    if P.LayoutColumns then P.LayoutColumns() end -- after the rows: COST follows their measured coin widths
    PaintSelection()
    P.paintedTop, P.paintedItems = top, P.items
end

-- The scroll child moves immediately. Waiting for the next timer exposes empty rows for one frame.
function P.PaintScrolled()
    if not P.items or P.scrolling or P.paintedItems ~= P.items then return end
    local top = P.scroll:GetVerticalScroll() or 0
    if P.paintedTop and math.abs(top - P.paintedTop) < 0.01 then return end
    P.scrolling = true
    TB.SafeCall(PaintVisible)
    P.scrolling = nil
end

local function QueuePaintVisible()
    TB.Defer("craft:paint-visible", PaintVisible)
end

-- The shown list's place (scroll offset, selection) into its profession's view, for the next time it shows.
-- A place not used yet (no paint since it was saved) is kept: the scroll offset may be stale by then.
function P.SavePlace()
    local view = P.scrollKey and P.listKey and P.scroll and TB.Recipes.View(P.listKey)
    if view and not view.place then
        view.place = { key = P.scrollKey, search = P.search, offset = P.scroll:GetVerticalScroll() or 0, selected = P.selectedID }
    end
end

-- A card or tab switch keeps ALL/UNLEARNED until the main window closes.
function P.ResetLearnedViews()
    P.SavePlace()
    for key, view in pairs(TB.char.views or {}) do
        if type(view) == "table" and view.filter ~= "LEARNED" and TB.Recipes.IsLearnedProfession(key) then
            view.filter = "LEARNED"
            if view.place then view.place.toLearned = true end
        end
    end
end
TB.Listen("WINDOW_CLOSED", P.ResetLearnedViews)
TB.Listen("LOGIN", P.ResetLearnedViews)

-- Measure distance in recipe rows of the same sort, skipping headers. Prefer the following row on ties.
function P.NearestLearned(key, view, list, selected)
    local candidates, first = {}
    for _, item in ipairs(list.items) do
        if item.recipe then
            local id = item.recipe.id
            if id == selected then return id end
            candidates[id], first = true, first or id
        end
    end
    if not first then return end
    local all = { filter = "ALL", sort = view.sort, grouping = view.grouping, reverse = view.reverse,
        show = view.show, slot = view.slot }
    local index, before, previous, target = 0
    for _, item in ipairs(TB.Recipes.List(key, all, P.search).items) do
        if item.recipe then
            index = index + 1
            local id = item.recipe.id
            if id == selected then
                target = index
            elseif candidates[id] then
                if target then
                    if before and target - before < index - target then return previous end
                    return id
                end
                before, previous = index, id
            end
        end
    end
    return target and previous or first
end

-- Keep the first visible recipe at the same distance from the viewport edge,
-- even when an extra category or newly visible recipes precede it.
local function FirstVisibleRecipe()
    local top = P.scroll:GetVerticalScroll() or 0
    local bottom = top + P.scroll:GetHeight()
    for i, item in ipairs(P.items or {}) do
        local y = P.tops[i]
        if y >= bottom then break end
        if item.recipe and y + P.rowH > top then return item.recipe.id, y - top end
    end
end

-- Recipe rows and group headers have different heights. Use the actual scaled layout for every stop.
function P.RowOffset(value, roundUp)
    local tops = P.tops
    if not tops or #tops == 0 or value <= 0 then return 0 end
    local lo, hi = 1, #tops
    while lo < hi do
        local mid = math.floor((lo + hi) / 2)
        if tops[mid] < value - 0.01 then lo = mid + 1 else hi = mid end
    end
    if not roundUp and lo > 1 and value - tops[lo - 1] < tops[lo] - value then return tops[lo - 1] end
    return tops[lo]
end

-- Extend the final page just enough to expose the last recipe with a complete row at the top.
function P.SizeList()
    if not P.listHeight then return end
    local height = P.scroll:GetHeight() or 0
    local content = P.listHeight
    if height > 0 and content > height then
        content = math.max(content, height + P.RowOffset(content - height, true))
    end
    P.scroll.content:SetHeight(content)
end

function PaintList(anchorID, anchorY, pageSnap)
    if not P.built then return end
    if P.fitList then P.fitList() end
    local key, skill, unlearnedProfession = ListContext()
    if P.searchBox and P.searchBox.placeholder then
        P.searchBox.placeholder:SetText(key == TB.Recipes.FAVORITES and L["Search all professions…"] or L["Search recipes or categories…"])
    end
    local v = TB.Recipes.View(key)
    if (not P.profession or P.profession == key) and type(v.place) == "table"
        and type(v.place.search) == "string" and v.place.search ~= P.search then
        P.search = v.place.search
        if P.searchBox then P.searchBox:SetText(P.search) end
    end
    local list = key and TB.Recipes.List(key, v, P.search)
        or { items = {}, names = {}, shown = 0, learned = 0, unlearned = 0, slots = { SLOTS = true }, filter = "ALL",
            slot = "SLOTS", show = "FILTER", sort = "SORT", grouping = "INDIVIDUAL", reverse = false }
    local saved = v.place
    if type(saved) == "table" and saved.toLearned and saved.selected and list.filter == "LEARNED" then
        -- A search for a single unlearned recipe, or an incompatible filter, can hide every candidate.
        if list.shown == 0 and list.learned > 0 then
            P.search = ""
            if P.searchBox then P.searchBox:SetText("") end
            v.show, v.slot = "FILTER", "SLOTS"
            list = TB.Recipes.List(key, v, P.search)
        end
        P.selectedID = P.NearestLearned(key, v, list, saved.selected)
        anchorID, anchorY = P.selectedID, math.max(0, (P.scroll:GetHeight() - ROW_H) / 2)
    end
    PaintFilterRow(list, unlearnedProfession)
    local scrollKey = table.concat({ tostring(key), tostring(P.search or ""), tostring(v.filter), tostring(v.grouping),
        tostring(v.sort), tostring(v.reverse), tostring(v.show), tostring(v.slot) }, "|")
    -- each profession's place (offset, selection) comes back with the same list: after a close, a tab or another
    -- profession
    local restore = type(saved) == "table" and saved.key == scrollKey and tonumber(saved.offset) or nil
    if type(saved) == "table" and saved.key == scrollKey and not P.selectedID then P.selectedID = saved.selected end
    v.place, P.listKey, P.profession = nil, key, key
    local content = P.scroll.content
    P.width, P.skill = math.max(340, P.scroll:GetWidth() or 370), skill
    local rowStep, headerStep = Snap(content, ROW_STEP), Snap(content, HEADER_STEP)
    P.rowH, P.headerH = Snap(content, ROW_H), Snap(content, HEADER_H)
    P.items, P.tops = list.items, {}
    local y, selected = 0, nil
    for i, item in ipairs(list.items) do
        P.tops[i] = y
        if item.kind == "header" then
            y = y + headerStep
        else
            if item.recipe.id == anchorID then restore = math.max(0, y - anchorY) end
            if item.recipe.id == P.selectedID then selected = item.recipe end
            y = y + rowStep
        end
    end
    local last = list.items[#list.items]
    P.listHeight = last and P.tops[#list.items] + (last.kind == "header" and P.headerH or P.rowH) or 1
    P.SizeList()
    -- a new search, profession or view starts at the top; rescans keep the offset
    if scrollKey ~= P.scrollKey then
        P.scrollKey = scrollKey
        P.scroll:SetVerticalScroll(0)
    end
    local function Restore()
        if restore and TB.UI.ScrollRange then
            local offset = P.listHeight > (P.scroll:GetHeight() or 0) and P.RowOffset(restore) or restore
            P.scroll:SetVerticalScroll(math.min(offset, TB.UI.ScrollRange(P.scroll)))
        end
    end
    Restore()
    local token = restore and {} or nil
    P.restoreToken = token
    if TB.UI.UpdateScrollbar then
        TB.UI.UpdateScrollbar(P.scroll)
        C_Timer.After(0, function() -- the range settles with the next layout
            TB.UI.UpdateScrollbar(P.scroll)
            if token and P.restoreToken == token then
                P.restoreToken = nil
                Restore()
                TB.UI.SnapScroll(P.scroll)
                P.PaintScrolled()
            end
        end)
    end
    -- the selection follows the stable id across rescans and is dropped once filters hide it
    P.selected = selected
    if not selected then P.selectedID = nil end
    TB.UI.SnapScroll(P.scroll)
    PaintVisible(pageSnap)
    PaintDetail()
end

local MAT_ICON = 26 -- reagent and queue row icons
function P.CentreOnIcon(row, h, countX)
    local UI = TB.UI
    local iconH = UI.Px(MAT_ICON) -- the snapped icon size
    local iconTop = UI.Px((h - iconH) / 2)
    -- the icon placed at that whole-pixel top, so icon, name and count share one value (a centred icon snapped
    -- differently: counts 1-2 px off at 110 %, 2026-11-24)
    row.icon:ClearAllPoints()
    row.icon:SetPoint("TOPLEFT", row, "TOPLEFT", 4, -iconTop)
    row.name:ClearAllPoints()
    row.name:SetPoint("TOPLEFT", row.icon, "TOPRIGHT", 8, -UI.CapCentre(row.name, iconH))
    row.count:ClearAllPoints()
    row.count:SetPoint("TOPRIGHT", row, "TOPRIGHT", countX, -(iconTop + UI.CapCentre(row.count, iconH)))
end

local function PaintReagentCount(row, reagent)
    local owned, needed = TB.BagCount(reagent.id), (reagent.count or 0) * P.amount
    local bank = TB.BankCount and TB.BankCount(reagent.id) or 0 -- bank is a hint only
    row.count:SetText(owned .. " / " .. needed .. ((type(bank) == "number" and bank > 0) and (" " .. string.format(L["(+%d bank)"], bank)) or ""))
    SetColor(row.count, owned >= needed and C.good or C.danger)
end

function P.PaintReagents(recipe)
    local d = P.detail
    local content = d.reagentScroll.content
    local h, step = Snap(content, REAGENT_H), Snap(content, REAGENT_STEP)
    local reagents = recipe and recipe.reagents or {}
    for index, reagent in ipairs(reagents) do
        local row = P.reagents[index] or P.NewReagent()
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", 0, -(index - 1) * step)
        row:SetPoint("TOPRIGHT", 0, -(index - 1) * step)
        row:SetHeight(h)
        row.itemID = reagent.id
        row.icon:SetTexture(TB.ItemIcon(reagent.id))
        row.name:SetText(TB.ItemName(reagent.id))
        row.name:SetTextColor(TB.QualityColor(TB.ItemQuality(reagent.id)))
        PaintReagentCount(row, reagent)
        P.CentreOnIcon(row, h, -8)
        row:Show()
    end
    for i = #reagents + 1, #P.reagents do P.reagents[i]:Hide() end
    local bottom = math.max(0, #reagents * step - (step - h))
    bottom = P.PaintInfo(recipe, content, #reagents > 0 and bottom + Snap(content, INFO_BLANK) or 0) or bottom
    content:SetSize(math.max(1, (d.reagentScroll:GetWidth() or 260) - 4), math.max(1, bottom))
end

local function Names(list, max)
    local shown = {}
    for i = 1, math.min(#list, max) do shown[i] = tostring(list[i]) end
    return table.concat(shown, ", ") .. (#list > max and (" +" .. (#list - max)) or "")
end

-- Daily Sales bands: 0-49 red, 50-99 orange, 100-499 yellow, 500-999 yellow-green, 1000+ green.
function P.SalesColor(units)
    if units >= 1000 then return C.good end
    if units >= 500 then return C.lime end
    if units >= 100 then return C.yellow end
    if units >= 50 then return C.orange end
    return C.danger
end

local COIN = "|TInterface\\MoneyFrame\\UI-%sIcon:0:0:2:0|t"
local LETTER = { Gold = "g", Silver = "s", Copper = "c" }
function P.CoinParts(copper, signed, letters)
    local function unit(kind) return letters and LETTER[kind] or COIN:format(kind) end
    local sign = signed and (copper < 0 and "-" or "+") or ""
    copper = math.floor(math.abs(copper))
    local gold, silver, coins = math.floor(copper / 10000), math.floor(copper % 10000 / 100), copper % 100
    local g = gold > 0 and gold .. unit("Gold") or ""
    local s = (gold > 0 or silver > 0) and string.format(gold > 0 and "%02d" or "%d", silver) .. unit("Silver") or ""
    local c = string.format((gold > 0 or silver > 0) and "%02d" or "%d", coins) .. unit("Copper")
    if g ~= "" then g = sign .. g elseif s ~= "" then s = sign .. s else c = sign .. c end
    return "", g, s, c
end

-- The recipe spell's cast time always in seconds, "60 sec" / "12.5 sec"; nil when unknown, secret
-- or instant.
function P.CraftDuration(recipe)
    local info = recipe and recipe.id and C_Spell and C_Spell.GetSpellInfo and C_Spell.GetSpellInfo(recipe.id)
    local ms = info and info.castTime
    if type(ms) ~= "number" or (issecretvalue and issecretvalue(ms)) or ms <= 0 then return nil end
    local tenths = math.floor(ms / 100 + 0.5)
    return string.format(L["%s sec"], tenths % 10 == 0 and tostring(tenths / 10) or string.format("%.1f", tenths / 10))
end

-- A source in an instance that is not open yet (R.ClosedLine): shown text with "(raid not open)"; the line itself stays the
-- pin key. shown: the part to display (default the line).
local function ClosedText(line, shown)
    shown = shown or line
    if TB.Recipes.ClosedLine and TB.Recipes.ClosedLine(line) then return string.format(L["%s (raid not open)"], shown) end
    return shown
end

function P.InfoLines(recipe, skill)
    local R, lines = TB.Recipes, {}
    -- every fact is "Label: value" in one aligned column: value = text, amount = right-aligned
    -- number, money = coin columns; groups (where from / what it earns / what it needs) are one empty line apart
    local function add(text, color, onClick, amount, money, amountColor, value)
        lines[#lines + 1] = { text = text, color = color or C.text, onClick = onClick, amount = amount, money = money,
            amountColor = amountColor, value = value }
    end
    local function gap() if #lines > 0 and lines[#lines].text ~= " " then add(" ") end end
    -- where it comes from: the closest of the recipe's own sources ("Nearest Trainer:" when a trainer teaches it),
    -- a click on the place opens its map pin; then what learning or buying it costs
    local source = R.NearestSource and R.NearestSource(recipe)
    -- starter recipes without trainer lines learn at any profession trainer (R.LearnTargets: points, professionTrainer)
    local targets, profTrainer
    if R.LearnTargets then targets, profTrainer = R.LearnTargets(recipe) else targets = R.PinTargets(recipe, "learn") end
    local trainer = profTrainer == true -- else "Nearest Trainer:" only when the nearest line is one of the recipe's trainers
    if not trainer and source and R.Origin and R.Origin(recipe) == "TRAINER" and R.TrainerLocations then
        for _, text in ipairs(R.TrainerLocations(recipe)) do if text == source then trainer = true break end end
    end
    if source then
        add(trainer and L["Nearest Trainer:"] or L["Nearest Source:"], C.text, function()
            if not TB.MapPins.Show(targets, recipe.name) then TB.Print(L["Location unknown"]) end
        end, nil, nil, C.muted, ClosedText(source, source:match("^(.*) %- [^%-]+$") or source)) -- the NPC only: the pin shows the zone
        local prof = TB.PROFESSION_BY_KEY and TB.PROFESSION_BY_KEY[recipe.prof]
        lines[#lines].hoverColor = prof and prof.color or nil
    end -- the duration and pattern prices follow without an empty line
    -- the cast time between the source and the pattern price, hidden when unknown or instant
    local duration = P.CraftDuration(recipe)
    if duration then add(L["Duration:"], C.text, nil, nil, nil, C.text, duration) end
    if recipe.learned == false then
        local fee = R.TrainerFee and R.TrainerFee(recipe)
        if fee then add(L["Trainer Price:"], C.text, nil, nil, fee) end
        local item, bop
        if R.TeachingItem then item, bop = R.TeachingItem(recipe) end
        if item and TB.Auction then -- a bind-on-pickup pattern only has its vendor price (P11)
            local unit, how
            if TB.Auction.UnitPrice then unit, how = TB.Auction.UnitPrice(item) end
            if how == "VENDOR" and type(unit) == "number" then add(L["Pattern Price:"], C.text, nil, nil, math.ceil(unit)) end
            local ah = not bop and TB.Auction.AHPrice and TB.Auction.AHPrice(item)
            if type(ah) == "number" and not (issecretvalue and issecretvalue(ah)) then add(L["Pattern Price AH:"], C.text, nil, nil, ah) end
        end
        local favor = R.IsFavor and R.IsFavor(recipe)
        if type(favor) == "number" then
            add(L["Merchant's Favor:"], C.warning, nil, tostring(favor))
            local per = TB.Favor and TB.Favor.BestPerFavor and TB.Favor.BestPerFavor()
            if per then add(L["Favor Value:"], C.muted, nil, nil, math.floor(favor * per + 0.5)) end
        elseif favor then add(L["Merchant's Favor:"], C.warning, nil, L["yes"]) end
    end
    -- what it earns: Cost / Sell / Profit in coin columns, then the units sold per day in a demand colour
    -- Vendor proceeds remain visible separately from AH profit.
    local function known(v) return type(v) == "number" and not (issecretvalue and issecretvalue(v)) end
    local profit = TB.Auction and TB.Auction.Profit and TB.Auction.Profit(recipe)
    if type(profit) == "table" and (known(profit.cost) or known(profit.sell)) then
        gap()
        if known(profit.cost) then add(L["Cost:"], C.text, nil, nil, profit.cost) end
        if known(profit.bound) and profit.bound > 0 then
            add(string.format(L["%d bound (own farm, vendor value)"], profit.bound), C.muted)
        end
        if known(profit.sell) then
            local label = L["Sell:"]
            if profit.from == "VENDOR" then label = L["Vendor:"]
            elseif profit.from == "LAST" then
                local age = TB.Market and TB.Market.PriceAge and TB.Market.PriceAge(recipe.out)
                label = string.format(L["Sell (seen %dd ago):"], math.max(1, math.floor((tonumber(age) or 0) / 86400 + 0.5)))
            end
            add(label, C.text, nil, nil, profit.sell)
        elseif recipe.out and TB.Auction.IsBound and TB.Auction.IsBound(recipe.out) then
            add(L["BoP, no sale value"], C.muted) -- bind on pickup without a vendor price: nothing to sell (P14)
        end
        if profit.from ~= "VENDOR" and known(profit.profit) then
            add(L["Profit:"], profit.profit < 0 and C.danger or C.good, nil, nil, profit.profit)
            lines[#lines].signed = true
        end
    end
    -- whole units in a demand colour, one empty line under the money; hidden while unknown
    local perDay = recipe.out and TB.Market and TB.Market.SoldPerDay and TB.Market.SoldPerDay(recipe.out)
    if type(perDay) == "number" and not (issecretvalue and issecretvalue(perDay)) then
        perDay = math.floor(perDay + 0.5)
        gap()
        add(L["Daily Sales:"], C.text, nil, tostring(perDay), nil, P.SalesColor(perDay))
    end
    -- what it needs and who else has it
    local missing = R.MissingTools and R.MissingTools(recipe) or {}
    local alts = R.AltsKnowing and R.AltsKnowing(recipe.id)
    if #missing > 0 or (type(alts) == "table" and #alts > 0) then gap() end
    for _, tool in ipairs(missing) do add(L["Missing Tool:"], C.text, nil, nil, nil, C.danger, tostring(tool.name or "?")) end
    if type(alts) == "table" and #alts > 0 then add(L["Known by Alts:"], C.text, nil, nil, nil, C.good, Names(alts, 4)) end
    return lines
end

local function GuildRow(index, content)
    local row = P.guildRows[index]
    if row then return row end
    row = CreateFrame("Frame", nil, content)
    row.label = TB.UI.Label(row, 10, C.text)
    row.button = TB.UI.Button(row, "", 70, GUILD_ROW_H)
    row.button:SetPoint("RIGHT", 0, 0)
    row.label:SetPoint("LEFT", 4, 0)
    row.label:SetPoint("RIGHT", row.button, "LEFT", -8, 0)
    row.label:SetWordWrap(false)
    row.button:SetScript("OnClick", function(button)
        local owner = button:GetParent()
        if owner.who then
            if TB.Guild and TB.Guild.Whisper then TB.Guild.Whisper(owner.who) end
        elseif P.selected and TB.Guild and TB.Guild.Link then
            TB.Guild.Link(P.selected) -- into the chat edit box; the player sends it
        end
    end)
    P.guildRows[index] = row
    return row
end

local View = {}
View.__index = View

function View:Paint(lines, width, top)
    local parent, info = self.parent, self.info
    top = top or 0
    local y = top
    for i, line in ipairs(lines) do
        local label = info[i]
        if not label then
            label = TB.UI.Label(parent, 10, C.text)
            label:SetJustifyH("LEFT")
            label:SetWordWrap(true)
            info[i] = label
        end
        label:ClearAllPoints()
        label:SetPoint("TOPLEFT", 4, -y)
        label:SetWidth(width)
        label:SetText(line.text)
        SetColor(label, line.color)
        label:Show()
        if line.value and not label.value then -- a text value (place, tool, names) in the value column, one line
            label.value = TB.UI.Label(parent, 10, C.text)
            label.value:SetJustifyH("LEFT")
            label.value:SetWordWrap(false)
        end
        if label.value then
            label.value:SetText(line.value or "")
            SetColor(label.value, line.amountColor or line.color)
            label.value:SetShown(line.value ~= nil)
        end
        label:SetWordWrap(line.value == nil and line.amount == nil and line.money == nil)
        if line.onClick and not label.hit then -- a click area over the clicked text only (the label spans the column)
            label.hit = CreateFrame("Button", nil, parent)
            label.hit:SetScript("OnEnter", function(self) SetColor(self.target, self.hoverColor or C.text) end)
            label.hit:SetScript("OnLeave", function(self) SetColor(self.target, self.color) end)
            label.hit:SetScript("OnClick", function(self) if self.onClick then self.onClick() end end)
        end
        if label.hit then
            local target = line.value and label.value or label
            label.hit.onClick, label.hit.target, label.hit.label = line.onClick, target, target
            label.hit.hoverColor = line.hoverColor
            label.hit.color = line.value and (line.amountColor or line.color) or line.color
            label.hit:ClearAllPoints()
            label.hit:SetPoint("TOPLEFT", target, "TOPLEFT", 0, 0)
            label.hit:SetPoint("BOTTOMLEFT", target, "BOTTOMLEFT", 0, 0)
            label.hit:SetShown(line.onClick ~= nil)
        end
        if line.amount and not label.amount then
            label.amount = TB.UI.Label(parent, 10, C.text)
            label.amount:SetJustifyH("RIGHT")
            label.amount:SetWordWrap(false)
        end
        if label.amount then
            label.amount:SetText(line.amount or "")
            SetColor(label.amount, line.amountColor or line.color)
            label.amount:SetShown(line.amount ~= nil)
        end
        if line.money and not label.coins then
            label.coins = {}
            for k = 1, 4 do
                label.coins[k] = TB.UI.Label(parent, 10, C.text)
                label.coins[k]:SetJustifyH("RIGHT")
                label.coins[k]:SetWordWrap(false)
            end
        end
        if label.coins then
            local parts = line.money and { P.CoinParts(line.money, line.signed) } -- only Profit carries a sign
            for k, coin in ipairs(label.coins) do
                coin:SetText(parts and parts[k] or "")
                SetColor(coin, line.color)
                coin:SetShown(parts ~= nil)
            end
        end
        y = y + Snap(parent, math.ceil(label:GetStringHeight() or 12)) + Snap(parent, INFO_LINE_GAP)
    end
    local COIN_GAP = 9
    local labelW, coinW = 0, { 0, 0, 0, 0 }
    if not self.measure then
        self.measure = TB.UI.Label(parent, 10, C.text)
        self.measure:Hide()
    end
    self.measure:SetText(L["Craft Duration:"])
    labelW = math.ceil(self.measure:GetUnboundedStringWidth() or 0)
    local function partW(coin) -- without a leading sign
        local text = coin:GetText() or ""
        if text == "" then return 0 end
        local body = text:gsub("^[%+%-]", "") -- a sign hangs left of its column
        if body ~= text then coin:SetText(body) end
        local w = math.ceil(coin:GetUnboundedStringWidth() or 0)
        if body ~= text then coin:SetText(text) end
        return w
    end
    for i, line in ipairs(lines) do
        if line.amount or line.money or line.value then labelW = math.max(labelW, math.ceil(info[i]:GetUnboundedStringWidth() or 0)) end
        if line.money then for k, coin in ipairs(info[i].coins) do coinW[k] = math.max(coinW[k], partW(coin)) end end
    end
    local valueX = Snap(parent, 4 + labelW + 8)
    local moneyW, valuesW = 0, 0
    for k = 1, 4 do if coinW[k] > 0 then moneyW = moneyW + coinW[k] + (moneyW > 0 and COIN_GAP or 0) end end
    for i, line in ipairs(lines) do
        if line.value then valuesW = math.max(valuesW, math.ceil(info[i].value:GetUnboundedStringWidth() or 0)) end
        if line.amount then valuesW = math.max(valuesW, math.ceil(info[i].amount:GetUnboundedStringWidth() or 0)) end
    end
    local edgeX = self.rightEdge and self.rightEdge()
    local right = edgeX and Snap(parent, math.max(edgeX, valueX + math.max(valuesW, moneyW))) or nil
    local visible = parent:GetWidth() or 0 -- the reagentScroll clips its child: no value may end past it
    if right and visible > valueX then right = math.min(right, Snap(parent, visible)) end
    for i, line in ipairs(lines) do
        local label, y = info[i], select(5, info[i]:GetPoint(1))
        if line.value then
            label.value:ClearAllPoints()
            if right then
                label.value:SetJustifyH("RIGHT")
                label.value:SetPoint("TOPRIGHT", parent, "TOPLEFT", right, y)
                label.value:SetWidth(math.max(1, right - valueX))
            else
                label.value:SetJustifyH("LEFT")
                label.value:SetPoint("TOPLEFT", parent, "TOPLEFT", valueX, y)
                label.value:SetWidth(math.max(1, width + 4 - valueX))
            end
        end
        if label.hit and line.onClick then
            local target = line.value and label.value or label
            if right and line.value then -- the click area over the right-aligned text
                label.hit:ClearAllPoints()
                label.hit:SetPoint("TOPRIGHT", target, "TOPRIGHT", 0, 0)
                label.hit:SetPoint("BOTTOMRIGHT", target, "BOTTOMRIGHT", 0, 0)
            end
            label.hit:SetWidth(math.max(1, math.min(target:GetWidth() or width, target:GetUnboundedStringWidth() or width)))
        end
        if line.amount then
            label.amount:ClearAllPoints()
            if right then
                label.amount:SetJustifyH("RIGHT")
                label.amount:SetPoint("TOPRIGHT", parent, "TOPLEFT", right, y)
            else
                label.amount:SetJustifyH("LEFT")
                label.amount:SetPoint("TOPLEFT", parent, "TOPLEFT", valueX, y)
            end
        end
        if line.money then -- whole pixels; parts[1] (the sign column) stays empty: the sign leads the first value
            local edge = right and right - moneyW or valueX
            for k, coin in ipairs(label.coins) do -- each part right-aligned at its column's edge: the icons line up
                edge = edge + coinW[k]
                coin:ClearAllPoints()
                -- the label as wide as its whole text: a sign hangs out left instead of cutting "+1g" to "+1..."
                coin:SetWidth(math.max(1, coinW[k], math.ceil(coin:GetUnboundedStringWidth() or 0)))
                coin:SetJustifyH("RIGHT")
                coin:SetPoint("TOPRIGHT", parent, "TOPLEFT", Snap(parent, edge), y)
                if coinW[k] > 0 then edge = edge + COIN_GAP end
            end
        end
    end
    for i = #lines + 1, #info do
        info[i]:Hide()
        if info[i].hit then info[i].hit:Hide() end
        if info[i].amount then info[i].amount:Hide() end
        if info[i].value then info[i].value:Hide() end
        for _, coin in ipairs(info[i].coins or {}) do coin:Hide() end
    end
    return y - top
end

function View:Hide()
    for _, label in ipairs(self.info) do
        label:Hide()
        if label.hit then label.hit:Hide() end
        if label.amount then label.amount:Hide() end
        if label.value then label.value:Hide() end
        for _, coin in ipairs(label.coins or {}) do coin:Hide() end
    end
end

TB.CraftInfo = {
    Lines = function(recipe) return P.InfoLines(recipe) end,
    NewView = function(parent) return setmetatable({ parent = parent, info = {} }, View) end,
    Paint = function(view, lines, width, top) return view:Paint(lines, width, top) end, -- -> used height
    -- the coloured skill-up thresholds of the recipe rows ("15/15/11" yellow/green/grey) at the recipe's own skill
    -- skill: another skill to count from (the GUIDE step's first level); then a future step or a recipe not learned
    -- yet still shows its thresholds
    SalesColor = function(units) return P.SalesColor(units) end, -- the Daily Sales demand colour (GUIDE)
    SkillText = function(recipe, skill)
        if not (recipe and TB.Recipes.SkillPointsText) then return "" end
        if skill then return TB.Recipes.SkillPointsText(setmetatable({ learned = true }, { __index = recipe }), skill) end
        return TB.Recipes.SkillPointsText(recipe, (TB.Recipes.Skill(recipe.prof)))
    end,
}

-- -> bottom of the last painted element, or nil when nothing is shown
function P.PaintInfo(recipe, content, top)
    local width = math.max(1, (P.detail.reagentScroll:GetWidth() or 260) - 12)
    local lines = recipe and P.InfoLines(recipe, SkillOf(recipe, select(2, ListContext()))) or {}
    if not P.infoView then
        P.infoView = TB.CraftInfo.NewView(content)
        P.infoView.rightEdge = function()
            local button, left = P.detail and P.detail.craftOne, content:GetLeft()
            local r = button and button:GetRight()
            if r and left then return r - left end
        end
    end
    P.info = P.infoView.info
    local y = top + P.infoView:Paint(lines, width, top)
    local painted = #lines > 0
    local knowers = recipe and TB.Guild and TB.Guild.Knowers and TB.Guild.Knowers(recipe.id) or {}
    local count = #knowers > 0 and math.min(#knowers, GUILD_MAX) + 1 or 0 -- a heading row with LINK, then the members
    local step = Snap(content, GUILD_ROW_H + INFO_LINE_GAP)
    for i = 1, count do
        local row = GuildRow(i, content)
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", 0, -y)
        row:SetPoint("TOPRIGHT", 0, -y)
        row:SetHeight(Snap(content, GUILD_ROW_H))
        local who = knowers[i - 1]
        row.who = who and who.name
        if who then
            row.label:SetText(who.online and who.zone and (who.name .. "  ·  " .. who.zone) or tostring(who.name))
            SetColor(row.label, who.online and C.good or C.muted)
            row.button.label:SetText(L["WHISPER"])
        else
            row.label:SetText(string.format(L["Guild crafters: %d"], #knowers))
            SetColor(row.label, C.accent)
            row.button.label:SetText(L["LINK"])
        end
        row:Show()
        y, painted = y + step, true
    end
    for i = count + 1, #P.guildRows do P.guildRows[i]:Hide() end
    return painted and (y - Snap(content, INFO_LINE_GAP)) or nil
end

-- Header on the icon like the recipe rows: name capitals on the icon top, the Requires baseline one
-- px above the icon bottom (its shadow), the category always in the middle - also without a Requires line - between
-- the name's baseline and the Requires capitals, one px lower for the name's descenders.
local function AlignDetailHeader(d)
    local UI = TB.UI
    if not (UI.GlyphMetrics and UI.LabelSize) then return end
    local k = UI.PixelK and UI.PixelK() or 1 -- counted in physical pixels, offsets back in units
    local iconPx = math.floor((d.icon:GetHeight() or 52) * k + 0.5)
    local nameAbove, nameCap = UI.GlyphMetrics(UI.LabelSize(d.name))
    d.name:ClearAllPoints()
    d.name:SetPoint("TOPLEFT", d.icon, "TOPRIGHT", 13, nameAbove)
    local _, bottomCap, below = UI.GlyphMetrics(UI.LabelSize(d.requires))
    d.requires:ClearAllPoints()
    d.requires:SetPoint("BOTTOMLEFT", d.icon, "BOTTOMRIGHT", 13, 1 / k - below)
    d.requires:SetPoint("RIGHT", -12, 0) -- spec + reputation can be long: ellipsis inside the panel
    local above, cap = UI.GlyphMetrics(UI.LabelSize(d.category))
    local free = (iconPx - 1) - math.floor((nameCap + bottomCap + cap) * k + 0.5) -- empty px between the cap bands
    local capsTop = math.floor(nameCap * k + 0.5) + math.floor(free / 2 + 0.5) -- 1 px higher
    d.category:ClearAllPoints()
    d.category:SetPoint("TOPLEFT", d.icon, "TOPRIGHT", 13, -(capsTop / k - above))
end

function TB.UI.RecipeRequirements(recipe, rank)
    local requires = {}
    if rank then requires[1] = TB.ProfessionName(recipe.prof) .. " (" .. rank .. ")" end
    local focus = TB.Recipes.Focus(recipe)
    if focus then requires[#requires + 1] = focus end
    local material = ritualReagent[recipe.id]
    if material then requires[#requires + 1] = TB.ItemName(material) .. " (300)" end
    local learn = recipe.learned == false and TB.Recipes.LearnRequirements and TB.Recipes.LearnRequirements(recipe)
    if learn then requires[#requires + 1] = learn end
    return #requires > 0 and (L["Requires:"] .. " " .. table.concat(requires, ", ")) or ""
end

function PaintDetail()
    local d, recipe = P.detail, P.selected
    if not d then return end
    if P.amountFor ~= P.selectedID then -- another recipe starts again at 1
        P.amountFor, P.amount = P.selectedID, 1
        d.amount:SetText("1")
    end
    for _, region in ipairs(d.selectionOnly) do region:SetShown(recipe ~= nil) end
    d.empty:SetShown(recipe == nil)
    d.shop:Hide()
    d.fav:Hide()
    d.name:SetPoint("RIGHT", -12, 0)
    P.PaintReagents(recipe)
    if not recipe then return end
    local _, skill = ListContext()
    skill = SkillOf(recipe, skill)
    d.icon:SetTexture(recipe.icon or QUESTION)
    local required = TB.Recipes.RequiredRank(recipe)
    local r, g, b = TB.Recipes.RankColor(recipe, skill)
    local name = recipe.name or "?"
    if required then name = name .. " " .. TB.ColorText("(" .. required .. ")", r, g, b) end -- one colour rule (UI2-38)
    d.name:SetText(name)
    if recipe.out then d.name:SetTextColor(TB.QualityColor(TB.ItemQuality(recipe.out))) else SetColor(d.name, C.text) end
    d.category:SetText(tostring(recipe.category or L["RECIPE"])) -- as written, like the lines around it
    d.requires:SetText(TB.UI.RecipeRequirements(recipe))
    d.requires:SetTextColor(TB.GameColor("NORMAL"))
    AlignDetailHeader(d)
    d.name:SetPoint("RIGHT", -12, 0)
    if TB.Shopping.CanWant(recipe) then
        TB.UI.SetActive(d.shop, TB.Shopping.IsWanted(recipe), C.good)
        d.shop:Show()
        d.name:SetPoint("RIGHT", d.shop, "LEFT", -8, 0)
    end
    if TB.Recipes.ToggleFavorite then
        d.fav:ClearAllPoints()
        if d.shop:IsShown() then d.fav:SetPoint("RIGHT", d.shop, "LEFT", -8, 0) else d.fav:SetPoint("TOPRIGHT", -32, -15) end
        local mark = P.ProfessionColor()
        d.fav.activeBorder, d.fav.hoverBorder = mark, mark
        local step = Snap(d.fav, 0.01, 1) * 1.01 -- whole pixels: a centred 20-px star in 26 px sits on half pixels
        if d.fav.tbIcon then
            d.fav.tbIcon:ClearAllPoints()
            d.fav.tbIcon:SetPoint("TOPLEFT", 3 * step, -3 * step)
            d.fav.tbIcon:SetSize(20 * step, 20 * step)
        end
        local favorite = TB.Recipes.IsFavorite and TB.Recipes.IsFavorite(recipe.id)
        d.fav.tbIcon:SetDesaturated(not favorite)
        TB.UI.SetActive(d.fav, favorite, C.text)
        d.fav:Show()
        d.name:SetPoint("RIGHT", d.fav, "LEFT", -8, 0)
    end

    local state = ActionState(recipe)
    local locked = not state.usable
    d.addQueue.label:SetText(L["ADD QUE"])
    d.craftOne.label:SetText(locked and (recipe.disabled and L["UNAVAILABLE"] or L["NOT LEARNED"]) or L["CRAFT"])
    TB.UI.SetEnabled(d.addQueue, state.queue, state.reason)
    TB.UI.SetEnabled(d.craftOne, state.craft, state.craftReason)
    if d.amount.SetEnabled then d.amount:SetEnabled(state.queue) end
    TB.UI.SetEnabled(d.minus, state.queue, state.reason)
    TB.UI.SetEnabled(d.plus, state.queue, state.reason)
    if P.FitActions then P.FitActions() end
end

-- Enchants wait for a target. Only confirmed successes advance their count.
local function TimedProgress()
    local progress = TB.Queue.Progress()
    if progress and progress.entry and progress.entry.prof ~= "ENCHANTING" then return progress end
end

local function PaintQueue(q)
    q = q or P.queue
    if not q or q.holding then return end
    local entries = TB.Queue.Entries()
    local content = q.scroll.content
    local h, step = Snap(content, QUEUE_ROW_H), Snap(content, QUEUE_ROW_STEP)
    local width = math.max(1, q.scroll:GetWidth() or 1)
    local running = TB.Queue.IsRunning()
    local progress = running and TimedProgress()
    for index, entry in ipairs(entries) do
        local row = q.rows[index] or P.NewQueueRow(q)
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", 0, -(index - 1) * step)
        row:SetPoint("TOPRIGHT", 0, -(index - 1) * step) -- follows the queue width live
        row:SetHeight(h)
        row.index, row.entry = index, entry
        local recipe = TB.Recipes.Find(entry.id)
        row.icon:SetTexture(recipe and recipe.icon or QUESTION)
        row.itemID = recipe and recipe.out or nil -- the hover tooltip (ReagentTooltip)
        row.name:SetText(EntryName(entry))
        -- rarity colour like the recipe list and the detail
        if recipe and recipe.out then row.name:SetTextColor(TB.QualityColor(TB.ItemQuality(recipe.out))) else SetColor(row.name, C.text) end
        row.count:SetText((entry.done or 0) .. " / " .. (entry.n or 0)) -- spaced like the materials count (player)
        local prof = TB.PROFESSION_BY_KEY and TB.PROFESSION_BY_KEY[entry.prof]
        local color = prof and prof.color or C.accent
        row.bar:SetColorTexture(color[1], color[2], color[3], 0.45)
        row.running = progress and progress.entry == entry or false
        P.CentreOnIcon(row, h, -35) -- left of the 24-px remove button 5 from the edge, 6 apart
        row.name:SetPoint("RIGHT", row.running and row.time or row.count, "LEFT", -6, 0) -- name ends before the time
        if not row.running then row.barFraction = nil row.bar:Hide() row.time:Hide() end
        row:Show()
    end
    for i = #entries + 1, #q.rows do q.rows[i]:Hide() end
    content:SetSize(TB.UI.Px(width), math.max(1, #entries * step)) -- whole pixels: the scroll child has no anchors to snap
    if q.embedded then
        q.scroll:EnableMouseWheel(#entries > q.visibleRows)
        if progress and q.activeEntry ~= progress.entry then
            for i, entry in ipairs(entries) do
                if entry == progress.entry then
                    q.scroll:SetVerticalScroll(math.min(i - 1, math.max(0, #entries - q.visibleRows)) * step)
                    break
                end
            end
        end
        q.activeEntry = progress and progress.entry or nil
    end
    local code, entry, reason = TB.Queue.Status()
    q.craft.label:SetText(running and L["STOP"] or L["CRAFT QUE"])
    -- a finished run keeps its DONE code: the button follows the entries themselves (UI1-12); a stopped series or the
    -- early-end window is still busy: a click there would send a second CraftRecipe into the client's repeat
    local busy = not running and TB.Queue.Busy and TB.Queue.Busy()
    TB.UI.SetEnabled(q.craft, running or (#entries > 0 and code ~= "ONLY_UNLEARNED" and not busy),
        busy and L["Crafting…"] or code == "ONLY_UNLEARNED" and STATUS.ONLY_UNLEARNED or L["The queue is empty."])
    TB.UI.SetEnabled(q.clear, #entries > 0, L["The queue is empty."])
    local text = code == "STOPPED" and STOPPED[reason] or STATUS[code]
    if code == "REQUIRES" then
        text = string.format(L["REQUIRES: %s"], tostring(reason)) -- reason = the crafting object's name
    elseif code == "CRAFTING" and entry then
        text = string.format(text, entry.done or 0, entry.n or 0, EntryName(entry))
    elseif text and text:find("%%s") then
        text = entry and string.format(text, EntryName(entry)) or "" -- no entry to name: say nothing
    end
    q.status:SetText(text or "") -- READY / EMPTY show nothing (player)
    q:SetScript("OnUpdate", progress and q.onUpdate or nil) -- the bar costs nothing while idle (UI1-37)
    if (q.embedded or P.detached) and TB.UI.SnapTree then TB.UI.SnapTree(q) end
end

----------------------------------------------------------------------
-- Building
----------------------------------------------------------------------
local function OpenSession(recipe)
    if recipe then TB.Session.Open(recipe.prof) end
end

local InsertLink, InsertRecipeLink = TB.InsertLink, TB.InsertRecipeLink

-- Up/Down step through the recipe list: nothing selected starts at the top recipe; the row comes
-- into view. -> true when the selection moved
function P.StepSelection(delta)
    local items, index = P.items or {}, nil
    for i, item in ipairs(items) do
        if item.kind ~= "header" and item.recipe.id == P.selectedID then index = i break end
    end
    local i, dir = index, index and delta or 1 -- nothing selected: from the top downwards
    repeat i = i and i + dir or 1 until not items[i] or items[i].kind ~= "header"
    local item = items[i]
    if not item or i == index then return false end
    P.selectedID, P.selected = item.recipe.id, item.recipe
    local height, top, y = P.scroll:GetHeight() or 0, P.scroll:GetVerticalScroll() or 0, P.tops[i]
    if y < top or y + P.rowH > top + height then -- just far enough that the row is fully shown
        local maxScroll = math.max(0, (P.scroll.content:GetHeight() or 0) - height)
        P.scroll:SetVerticalScroll(math.min(maxScroll, y < top and y or P.RowOffset(y + P.rowH - height, true)))
        TB.UI.SnapScroll(P.scroll)
        P.PaintScrolled()
    end
    PaintSelection()
    PaintDetail()
    P.ShowKeyTooltip()
    return true
end

local KEY_DELAY, KEY_RATE = 0.20, 0.05
function P.UpdateKeys()
    local page = P.page
    if not page or InCombatLockdown() then
        if P.keys then P.keys:Hide() end
        return
    end
    local keys = P.keys
    if not keys then
        keys = CreateFrame("Frame", nil, page)
        keys:SetSize(1, 1)
        keys:SetPoint("TOPLEFT")
        keys:EnableKeyboard(true)
        keys:SetPropagateKeyboardInput(true)
        local held, remaining
        local function Stop()
            held = nil
            keys:SetScript("OnUpdate", nil)
            if not InCombatLockdown() then keys:SetPropagateKeyboardInput(true) end
        end
        local function Free()
            return not InCombatLockdown() and page:IsVisible() and not GetCurrentKeyBoardFocus()
                and not IsShiftKeyDown() and not IsControlKeyDown() and not IsAltKeyDown()
        end
        local function Tick(_, elapsed)
            remaining = remaining - elapsed
            if remaining > 0 then return end
            remaining = KEY_RATE
            if not held or not Free() or (IsKeyDown and not IsKeyDown(held)) then return Stop() end
            P.StepSelection(held == "UP" and -1 or 1)
        end
        keys:SetScript("OnKeyDown", function(self, key)
            if (key ~= "UP" and key ~= "DOWN") or not Free() then
                if held then Stop() end
                return
            end
            self:SetPropagateKeyboardInput(false)
            if held == key then return end -- the system's own key repeat: our timer sets the pace
            held, remaining = key, KEY_DELAY
            P.StepSelection(key == "UP" and -1 or 1)
            self:SetScript("OnUpdate", Tick)
        end)
        keys:SetScript("OnKeyUp", function(_, key) if held == key then Stop() end end)
        keys:SetScript("OnHide", Stop)
        P.keys = keys
    end
    keys:SetPropagateKeyboardInput(true) -- never left swallowing keys after a combat (out of combat here)
    keys:Show()
end
TB.On("PLAYER_REGEN_DISABLED", function() if P.keys then P.keys:Hide() end end)
TB.On("PLAYER_REGEN_ENABLED", function() if P.UpdateKeys then P.UpdateKeys() end end)

local function SelectRow(row)
    local recipe = row.recipe
    if not recipe then return end
    if InsertRecipeLink(recipe) then return end
    P.selectedID, P.selected = recipe.id, recipe
    PaintSelection()
    PaintDetail()
    OpenSession(recipe)
end

-- Right-column hints set 2 px smaller go back to their font object on the next clear (tooltip lines are reused).
local shrunk = {} -- [font string] = { font object, anchors } to restore
local function RestoreShrunk()
    for region, saved in pairs(shrunk) do
        region:SetFontObject(saved.font)
        region:ClearAllPoints()
        for _, point in ipairs(saved.points) do region:SetPoint(unpack(point)) end
        shrunk[region] = nil
    end
end

local function SourceLine(tip, text, color, hint)
    if type(text) ~= "string" or not text:find("%S") then return nil end
    local name = tip:GetName()
    if hint then
        local m = C.muted
        tip:AddDoubleLine(text, hint, color[1], color[2], color[3], m[1], m[2], m[3])
    else
        tip:AddLine(text, color[1], color[2], color[3], false)
    end
    local line = tip:NumLines()
    local region = _G[name .. "TextLeft" .. line]
    local width = region and region:GetStringWidth() or 0
    local right = hint and _G[name .. "TextRight" .. line]
    if right then
        if not tip.tbHintRestore then tip:HookScript("OnTooltipCleared", RestoreShrunk); tip.tbHintRestore = true end
        if not shrunk[right] then
            local points = {}
            for i = 1, right:GetNumPoints() do points[i] = { right:GetPoint(i) } end
            shrunk[right] = { font = right:GetFontObject() or GameTooltipText, points = points }
        end
        local path, size, flags = region:GetFont()
        if path and size then right:SetFont(path, size - 2, flags or "") end
        width = width + 12 + (right:GetStringWidth() or 0) -- the tooltip's own right column keeps it right-aligned
    end
    if tip:GetWidth() < width + 30 then tip:SetWidth(width + 30) end
    return line
end

local function AddRecipeSources(tip, recipe, includeTrainers)
    local details = TB.Recipes.SourceDetails and TB.Recipes.SourceDetails(recipe)
    if not details then return nil end
    local firstLine
    tip:AddLine(" ")
    local texts = TB.Recipes.SourceLines(details, includeTrainers)
    -- the pin hint only when a click has somewhere to go (else it prints "Location unknown")
    -- LEARN pins like the detail's Nearest Trainer: starter recipes fall back to their profession's trainers
    local pins, anyTrainer
    if includeTrainers and TB.Recipes.LearnTargets then pins, anyTrainer = TB.Recipes.LearnTargets(recipe)
    else pins = TB.Recipes.PinTargets and TB.Recipes.PinTargets(recipe, includeTrainers and "learn" or "item") or {} end
    local hint = #pins > 0 and L["(click mappin)"] or nil
    firstLine = SourceLine(tip, string.format(L["Source: %s"], TB.Recipes.SourceLabel(details, not includeTrainers)), C.accent,
        #texts == 0 and hint or nil)
    for i, text in ipairs(texts) do
        local line = SourceLine(tip, ClosedText(text), C.muted, i == #texts and hint or nil)
        firstLine = firstLine or line
    end
    if includeTrainers and not anyTrainer and not details.known and not (details.trainers and #details.trainers > 0) then
        SourceLine(tip, TB.Recipes.UnknownText and TB.Recipes.UnknownText(details) or L["Location unknown"], C.muted)
    end
    return firstLine
end

local function FitRecipeSources(tip, firstLine)
    if not firstLine then return end
    local width = tip:GetWidth()
    for i = firstLine, tip:NumLines() do
        local region = _G[tip:GetName() .. "TextLeft" .. i]
        local right = _G[tip:GetName() .. "TextRight" .. i]
        local textWidth = region and region:GetStringWidth()
        local rightWidth = right and right:IsShown() and (right:GetText() or "") ~= "" and right:GetStringWidth() or 0
        if textWidth then width = math.max(width, textWidth + (rightWidth > 0 and rightWidth + 12 or 0) + 30) end
    end
    if tip:GetWidth() < width then tip:SetWidth(width) end
end

local PRICE_SOURCE = { SESSION = L["searched now"], SCAN = L["last scan"], API = L["market data"] }
function P.AddPriceLines(tip, itemID)
    if not itemID then return end
    local A, M = TB.Auction, TB.Market
    local ah, source, unit, unitSource
    if A and A.AHPrice then ah, source = A.AHPrice(itemID) end
    if A and A.UnitPrice then unit, unitSource = A.UnitPrice(itemID) end
    local perDay = M and M.SoldPerDay and M.SoldPerDay(itemID)
    local vendor = unitSource == "VENDOR" and unit or nil
    if not (ah or vendor or perDay) then return end
    local m, t = C.muted, C.text
    tip:AddLine(" ")
    if ah then
        tip:AddDoubleLine(L["Auction House"], TB.MoneyText(ah) .. (PRICE_SOURCE[source] and (" (" .. PRICE_SOURCE[source] .. ")") or ""),
            m[1], m[2], m[3], t[1], t[2], t[3])
    end
    if vendor then tip:AddDoubleLine(L["Vendor"], TB.MoneyText(vendor), m[1], m[2], m[3], t[1], t[2], t[3]) end
    if perDay then
        tip:AddDoubleLine(L["Sold per day"], string.format("%.1f", perDay), m[1], m[2], m[3], t[1], t[2], t[3])
    end
end

function P.PostMatsHint(tip)
    tip:AddLine(L["Alt+Click to Post Mats."], C.muted[1], C.muted[2], C.muted[3])
end

local function InLeftQuarter(row)
    local left = row:GetLeft()
    return left and GetCursorPosition() < (left + row:GetWidth() / 4) * row:GetEffectiveScale()
end

local function RowTooltip(row)
    local recipe = row.recipe
    if not recipe then return end
    row.tipLeft = (P.keyRow == row and not P.mouseTip) or InLeftQuarter(row)
    if row.tipLeft then
        GameTooltip:SetOwner(row, "ANCHOR_NONE")
        GameTooltip:ClearAllPoints()
        GameTooltip:SetPoint("BOTTOMRIGHT", row, "TOPLEFT")
    else
        GameTooltip:SetOwner(row, "ANCHOR_CURSOR")
    end
    local link = recipe.out and TB.ItemLink(recipe.out)
    P.tipOwner = { fn = RowTooltip, row = row }
    if link then GameTooltip:SetHyperlink(link)
    elseif not recipe.out and recipe.id and GameTooltip.SetSpellByID then GameTooltip:SetSpellByID(recipe.id) -- enchants
    else GameTooltip:SetText(recipe.name or "?", C.text[1], C.text[2], C.text[3]) end
    local learned = recipe.learned ~= false
    local c = learned and C.good or C.warning
    GameTooltip:AddLine(learned and L["LEARNED"] or L["UNLEARNED"], c[1], c[2], c[3])
    if TB.Guide and TB.Guide.Recommended(recipe) then
        GameTooltip:AddLine(L["RECOMMENDED NOW for your current profession skill"], C.accent[1], C.accent[2], C.accent[3], true)
    end
    P.PostMatsHint(GameTooltip)
    GameTooltip:Show()
end

-- Keep the keyboard selection as a fallback while mouse tooltips take priority.
local function StopKeyTooltip()
    local row = P.keyRow
    if not row then return end
    P.keyRow, P.mouseTip = nil, nil
    P.keyWatch:Hide()
    if GameTooltip:IsOwned(row) then GameTooltip:Hide() end
end

local function WatchKeyTooltip()
    local row = P.keyRow
    if not row or not row:IsVisible() or not row.recipe or row.recipe.id ~= P.selectedID then
        return StopKeyTooltip()
    end
    if not P.mouseTip then
        local x, y = GetCursorPosition()
        if x ~= P.keyX or y ~= P.keyY then
            -- The pointer may already be inside a row, with no new OnEnter.
            local hover = P.hoverRow
            if hover and hover:IsVisible() and hover:IsMouseOver() and GameTooltip:IsOwned(row) then
                P.mouseTip = true
                return RowTooltip(hover)
            end
        end
    end
    if not GameTooltip:IsShown() and not P.keyItemTip:IsShown() then
        if P.mouseTip and P.hoverRow and P.hoverRow:IsMouseOver() then return end
        P.mouseTip = nil
        P.keyX, P.keyY = GetCursorPosition()
        RowTooltip(row)
    end
end

function P.ShowKeyTooltip()
    StopKeyTooltip()
    for _, row in ipairs(P.rows) do
        if row:IsVisible() and row.recipe and row.recipe.id == P.selectedID then
            if not P.keyWatch then
                P.keyWatch = CreateFrame("Frame", nil, P.page)
                P.keyWatch:SetScript("OnUpdate", WatchKeyTooltip)
                P.keyWatch:SetScript("OnHide", StopKeyTooltip)
            end
            P.keyX, P.keyY = GetCursorPosition()
            P.keyRow = row
            P.keyWatch:Show()
            P.keyItemTip = TB.UI.ItemTooltip()
            P.keyItemTip:Hide()
            RowTooltip(row)
            return
        end
    end
end

-- Only the hovered row watches the boundary. Rebuild once per crossing.
local function CheckTooltipSide(row)
    if (not P.keyRow or P.mouseTip) and GameTooltip:IsOwned(row) and row.tipLeft ~= InLeftQuarter(row) then RowTooltip(row) end
end

-- The scan and catalogue both key recipes by crafting spell. The product and teaching item have separate IDs.
function TB.UI.RecipeSpellTooltip(tip, recipe)
    local id = tonumber(recipe.id)
    tip:ClearLines()
    if id and id > 0 and tip.SetSpellByID then tip:SetSpellByID(id) end
    if tip:NumLines() == 0 then tip:SetText(recipe.name or "?") end
    if not id or id <= 0 then return end
    -- Some tooltip addons have already appended the spell ID.
    for i = 1, tip:NumLines() do
        local line = _G[tip:GetName() .. "TextLeft" .. i]
        local text = line and line:GetText()
        if text then
            local plain = text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):lower()
            if tonumber(plain:match("spell[%s%-]*id%s*:?%s*(%d+)") or plain:match("zauber[%s%-]*id%s*:?%s*(%d+)")) == id then return end
        end
    end
    tip:AddLine(string.format(L["Spell ID: %d"], id), 1, 1, 1)
end

local function TeachTooltip(button)
    if not button.itemID then return end
    local tip = TB.UI.ItemTooltip() -- no equipment comparison next to recipe items
    tip:SetOwner(button, "ANCHOR_NONE")
    tip:ClearAllPoints()
    tip:SetPoint("BOTTOMLEFT", button, "TOPRIGHT")
    tip:SetHyperlink("item:" .. button.itemID)
    local row = button:GetParent()
    local recipe = row and row.recipe
    local item, bop
    if recipe then item, bop = TB.Recipes.TeachingItem(recipe) end
    if item then
        tip:AddLine(bop and L["Bind on Pickup"] or L["tradeable, check the Auction House"],
            C.muted[1], C.muted[2], C.muted[3], true)
    end
    P.AddPriceLines(tip, button.itemID)
    local firstSourceLine = AddRecipeSources(tip, recipe)
    tip:Show()
    FitRecipeSources(tip, firstSourceLine)
end

-- kind "item" = recipe-item icon, "learn" = LEARN: the lines its tooltip shows; repeated clicks step through them.
local function ShowRecipePin(row, kind)
    local recipe = row and row.recipe
    if not recipe then return false end
    local points = kind == "learn" and TB.Recipes.LearnTargets and TB.Recipes.LearnTargets(recipe)
        or TB.Recipes.PinTargets(recipe, kind)
    if #points == 0 then
        TB.Print(L["Location unknown"])
        return false
    end
    return TB.MapPins.Cycle(recipe.id .. ":" .. kind, points, recipe.name)
end

local function LearnOrPin(row)
    if TB.Recipes.LearnState(row.recipe) then return TB.Recipes.Learn(row.recipe) end
    return ShowRecipePin(row, "learn")
end

-- The Guide uses the same trainer and wanted-pattern actions as CRAFT.
function TB.UI.GuideRecipeAction(detail, recipe)
    local button = detail.recipeAction
    if button then button:Hide() button.recipe = nil end
    if not recipe or recipe.learned ~= false or recipe.disabled then return end
    local R, shop = TB.Recipes, TB.Shopping
    local item = shop.CanWant(recipe)
    if not item and (R.Origin(recipe) ~= "TRAINER" or UnknownTrainerLocation(recipe)) then return end
    if not button then
        button = TB.UI.Button(detail, "", 125, 31, function(self)
            local current = self.recipe and R.Find(self.recipe.id)
            if not current or current.learned ~= false or current.disabled then return end
            if self.item then
                if shop.CanWant(current) == self.item then shop.SetWanted(current, not shop.IsWanted(current)) end
            elseif R.Origin(current) == "TRAINER" and not InsertRecipeLink(current) then
                self.recipe = current
                LearnOrPin(self)
            end
        end)
        button:HookScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_TOP")
            if self.item then
                GameTooltip:SetItemByID(self.item)
            else
                local ready, reason = R.LearnState(self.recipe)
                GameTooltip:SetText(ready and L["Learn this recipe from the open trainer."] or reason)
                AddRecipeSources(GameTooltip, self.recipe, true)
            end
            GameTooltip:Show()
        end)
        detail.recipeAction = button
    end
    button.recipe, button.item = recipe, item
    button.label:SetText(item and L["SHOPPING RECIPE"] or L["LEARN"])
    button:SetWidth(math.max(125, math.ceil(button.label:GetStringWidth()) + 16))
    TB.UI.SetActive(button, item and shop.IsWanted(recipe) or not item and R.LearnState(recipe), C.good)
    button:Show()
    return button
end

-- Recipe text on the icon's edges (player mock 2026-11-20): name and value cap tops on the icon top, category and
-- origin baselines on the icon bottom; the fonts grow up to 2 px while LINE_GAP px stay between the two lines.
local ICON, ICON_TOP, LINE_GAP = 31, 7, 3
function P.AlignRow(row) -- table-routed: replaceable live (hotfn)
    local UI = TB.UI
    local extra = 2
    while extra > 0 do
        row.name.tbExtra, row.category.tbExtra = extra, extra
        local _, nameCap, nameBelow = UI.GlyphMetrics(UI.LabelSize(row.name))
        local _, categoryCap = UI.GlyphMetrics(UI.LabelSize(row.category))
        if nameCap + nameBelow + LINE_GAP + categoryCap <= ICON then break end
        extra = extra - 1
    end
    local labels = { row.name, row.tail, row.value, row.category, row.right }
    for _, line in ipairs(row.money or {}) do for _, label in ipairs(line) do labels[#labels + 1] = label end end
    for _, label in ipairs(labels) do UI.SetLabelExtra(label, extra) end
    local nameAbove = UI.GlyphMetrics(UI.LabelSize(row.name))
    local valueAbove = UI.GlyphMetrics(UI.LabelSize(row.value))
    local _, _, categoryBelow = UI.GlyphMetrics(UI.LabelSize(row.category))
    local _, _, rightBelow = UI.GlyphMetrics(UI.LabelSize(row.right))
    row.name:ClearAllPoints()
    row.name:SetPoint("TOPLEFT", row.icon, "TOPRIGHT", 9, nameAbove)
    row.name:SetPoint("RIGHT", -((row.nameRight or NAME_RIGHT) + (row.tailW or 0)), 0) -- room for the value and tail
    row.value:ClearAllPoints()
    row.value:SetPoint("TOPRIGHT", -RIGHT_COL, -UI.Px(ICON_TOP) + valueAbove) -- the icon's snapped edges
    row.right:ClearAllPoints()
    -- the skill points 3 px left of the rank's edge: "(235)" ends in a bracket, the digits sit flush
    row.pointsShift = 3 * TB.Snap(row, 0.01, 1)
    row.right:SetPoint("BOTTOMRIGHT", -(RIGHT_COL + row.pointsShift), UI.Px(ROW_H) - UI.Px(ICON_TOP) - UI.Px(ICON) - rightBelow)
    row.category:ClearAllPoints()
    row.category:SetPoint("BOTTOMLEFT", row.icon, "BOTTOMRIGHT", 9, -categoryBelow)
    row.category:SetPoint("RIGHT", -(row.nameRight or NAME_RIGHT), 0)
end

local function NewRow()
    local row = CreateFrame("Button", nil, P.scroll.content, "BackdropTemplate")
    TB.UI.Backdrop(row, C.background, C.border)
    row.accent = row:CreateTexture(nil, "ARTWORK")
    row.accent:SetPoint("TOPLEFT", 0, -1) -- over the left border column: meets the status edges
    row.accent:SetPoint("BOTTOMLEFT", 0, 1)
    row.accent:SetWidth(5)
    row.edges = {}
    for i, point in ipairs({ "TOPLEFT", "BOTTOMLEFT" }) do
        local edge = row:CreateTexture(nil, "OVERLAY")
        edge:SetPoint(point, 0, 0)
        edge:SetPoint((point:gsub("LEFT", "RIGHT")), 0, 0) -- fade over the full row at any width
        edge:SetSnapToPixelGrid(false)
        edge:SetTexelSnappingBias(0)
        edge:SetColorTexture(1, 1, 1, 1) -- tinted by the status gradient at paint time
        row.edges[i] = edge
    end
    row.icon = row:CreateTexture(nil, "ARTWORK")
    row.icon:SetSize(ICON, ICON)
    row.icon:SetPoint("TOPLEFT", 10, -ICON_TOP)
    row.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    row.favStar = row:CreateTexture(nil, "OVERLAY", nil, 2)
    row.favStar:SetAtlas("PetJournal-FavoritesIcon")
    row.favStar:SetSize(20, 20)
    row.favStar:Hide()
    row.name = TB.UI.Label(row, 10, C.text)
    row.name:SetWordWrap(false)
    row.tail = TB.UI.Label(row, 10, C.text) -- profit and craftable count right after the name (anchored at paint)
    row.tail:SetWordWrap(false)
    -- right column (player): the required value on the name line, origin / skill points on the category line,
    -- both left of the recipe-item slot in every row so they line up
    row.value = TB.UI.Label(row, 9, C.muted, "RIGHT")
    row.right = TB.UI.Label(row, 9, C.muted, "RIGHT")
    row.category = TB.UI.Label(row, 9, C.muted)
    row.category:SetWordWrap(false)
    -- MATS COST column: cost and profit, gold / silver / copper each its own right-aligned label (PaintCoins)
    row.money = {}
    for line = 1, 2 do
        row.money[line] = {}
        for part = 1, 3 do
            local label = TB.UI.Label(row, 9, C.text, "RIGHT")
            label:SetWordWrap(false)
            row.money[line][part] = label
        end
    end
    P.AlignRow(row)
    -- recipe item slot: hover area the full row height (player), icon 31 at -8, click = row click
    row.teach = CreateFrame("Button", nil, row)
    row.teach:SetPoint("TOPRIGHT", 0, 0)
    row.teach:SetPoint("BOTTOMRIGHT", 0, 0)
    row.teach:SetWidth(ICON_SLOT)
    -- hover areas without gaps: row, recipe-item slot and LEARN reach half the row gap up and
    -- down, so moving along the list never passes an empty strip (the tooltip no longer flashes in between)
    local half = (ROW_STEP - ROW_H) / 2
    row:SetHitRectInsets(0, 0, -half, -half)
    row.teach:SetHitRectInsets(0, 0, -half, -half)
    row.teach.icon = row.teach:CreateTexture(nil, "ARTWORK")
    row.teach.icon:SetSize(31, 31)
    row.teach.icon:SetPoint("RIGHT", -8, 0)
    row.teach.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    row.teach.coin = row.teach:CreateTexture(nil, "OVERLAY", nil, 2)
    row.teach.coin:SetTexture("Interface\\MoneyFrame\\UI-GoldIcon")
    row.teach.coin:SetSize(14, 14)
    row.teach.coin:Hide()
    row.teach:SetScript("OnEnter", TeachTooltip)
    row.teach:SetScript("OnLeave", function() TB.UI.ItemTooltip():Hide() end)
    row.teach:SetScript("OnClick", function(self)
        if IsAltKeyDown and IsAltKeyDown() and InsertRecipeLink(row.recipe) then return end
        if InsertLink(self.itemID) then return end
        return ShowRecipePin(row, "item")
    end)
    row.teach:Hide()
    -- Shared trainer, quest and missing-source button in the recipe-item slot.
    row.learn = CreateFrame("Button", nil, row, "BackdropTemplate")
    TB.UI.Backdrop(row.learn, C.background, C.hover) -- element grey border
    row.learn:SetSize(33, 33) -- 2 px larger than the item icon, same centre; pixel-snapped with the row (UI.SnapTree)
    row.learn:SetPoint("RIGHT", -7, 0)
    row.learn:SetHitRectInsets(0, -7, -((ROW_H - 33) / 2 + half), -((ROW_H - 33) / 2 + half)) -- the slot's full height
    row.learn.label = TB.UI.Label(row.learn, 5, C.good, "CENTER") -- 1 px smaller than the first look
    row.learn.label.tbNoFloor = true -- the one label below the minimum text size
    TB.UI.SetLabelExtra(row.learn.label, 0)
    row.learn.label:SetAllPoints()
    -- learned: Blizzard's check box tick in the same slot
    row.learn.check = row.learn:CreateTexture(nil, "OVERLAY")
    row.learn.check:SetTexture("Interface\\Buttons\\UI-CheckBox-Check")
    row.learn.check:SetDesaturated(true) -- green like the row markers, not the tick's gold
    row.learn.check:SetVertexColor(C.good[1], C.good[2], C.good[3])
    row.learn.check:SetSize(24, 24)
    row.learn.check:SetPoint("CENTER")
    row.learn.check:Hide()
    row.learn:SetScript("OnClick", function(self, button)
        if InsertRecipeLink(row.recipe) or self.state == "NO_ID" then return end
        if self.state == "QUEST" or self.state == "LEARNED" then return ShowRecipePin(row, "learn") end
        -- at a trainer that teaches it now the click learns; everywhere else it pins the trainers
        return LearnOrPin(row)
    end)
    row.learn:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        TB.UI.RecipeSpellTooltip(GameTooltip, row.recipe)
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine(self.unknownTrainer and "NO ID" or self.state == "NO_ID" and L["Unavailable"] or self.state == "QUEST" and L["Quest"]
            or self.state == "LEARNED" and L["You already know this recipe."] or self.state == "GREEN" and L["Learn this recipe from the open trainer."]
            or self.state == "RED" and L["Your skill is too low for this recipe."]
            or TB.Recipes.IsTrainerOpen() and L["Learnable, but not from this trainer."]
            or L["Learnable from a trainer."], 1, 1, 1, true)
        if self.state == "NO_ID" and not self.unknownTrainer then GameTooltip:Show() return end
        local firstSourceLine = AddRecipeSources(GameTooltip, row.recipe, true)
        GameTooltip:Show()
        FitRecipeSources(GameTooltip, firstSourceLine)
    end)
    row.learn:SetScript("OnLeave", function() GameTooltip:Hide() end)
    row.learn:Hide()
    row:SetScript("OnClick", SelectRow)
    TB.UI.Hover(row, function(self)
        if P.keyRow then
            local x, y = GetCursorPosition()
            if x == P.keyX and y == P.keyY and not P.mouseTip then return end
            P.mouseTip = true
        end
        RowTooltip(self)
    end, nil, P.SelectionBorder)
    row:HookScript("OnEnter", function(self)
        P.hoverRow = self
        self:SetScript("OnUpdate", CheckTooltipSide)
    end)
    local function stopWatching(self)
        if P.hoverRow == self then P.hoverRow = nil end
        self:SetScript("OnUpdate", nil)
    end
    row:HookScript("OnLeave", stopWatching)
    row:HookScript("OnHide", stopWatching)
    P.rows[#P.rows + 1] = row
    return row
end

local function NewHeader()
    local header = CreateFrame("Button", nil, P.scroll.content, "BackdropTemplate")
    TB.UI.Backdrop(header, C.panel, C.border) -- the normal element grey
    local accent = header:CreateTexture(nil, "ARTWORK")
    accent:SetPoint("TOPLEFT", 0, -1) -- over the border column like the recipe rows
    accent:SetPoint("BOTTOMLEFT", 0, 1)
    accent:SetWidth(5)
    header.accent = accent -- tinted in PaintVisible
    header.label = TB.UI.Label(header, 10, C.accent)
    TB.UI.MinFont(header.label, TB.UI.MIN_PRIMARY) -- the recipe name size
    header.label:SetPoint("LEFT", 14, 0)
    header.label:SetPoint("RIGHT", -24, 0)
    header.arrow = header:CreateTexture(nil, "OVERLAY") -- down = open, right = collapsed
    header.arrow:SetTexture("Interface\\Buttons\\Arrow-Down-Up")
    header.arrow:SetDesaturated(true)
    header.arrow:SetSize(10, 10)
    header.arrow:SetPoint("RIGHT", -8, -1)
    header:SetScript("OnClick", function(self)
        TB.Recipes.ToggleCollapsed(Key(), self.categoryID) -- sends RECIPES_CHANGED, which repaints
    end)
    TB.UI.Hover(header)
    P.headers[#P.headers + 1] = header
    return header
end

local ReagentTooltip
function ReagentTooltip(row)
    if not row.itemID then return end
    GameTooltip:SetOwner(row, "ANCHOR_NONE") -- player: the tooltip's bottom-right on the icon's top-left
    GameTooltip:ClearAllPoints()
    GameTooltip:SetPoint("BOTTOMRIGHT", row.icon, "TOPLEFT")
    GameTooltip:SetHyperlink("item:" .. row.itemID)
    P.tipOwner = { fn = ReagentTooltip, row = row }
    local R = TB.Recipes
    -- R.ReagentSources already starts with "Made with"; the maker line is only the fallback without it
    local maker = not R.ReagentSources and R.MakerOf and R.MakerOf(row.itemID)
    local sources = R.ReagentSources and R.ReagentSources(row.itemID) or {}
    if maker or #sources > 0 then GameTooltip:AddLine(" ") end
    if type(maker) == "table" then SourceLine(GameTooltip, string.format(L["Made with: %s"], tostring(maker.name or "?")), C.good) end
    for _, text in ipairs(sources) do SourceLine(GameTooltip, text, C.text) end
    local altTotal, altText = 0, nil
    if TB.AltCount then altTotal, altText = TB.AltCount(row.itemID) end
    if type(altTotal) == "number" and altTotal > 0 and altText then
        SourceLine(GameTooltip, string.format(L["On alts: %s"], altText), C.muted)
    end
    GameTooltip:Show()
end

local function NewReagent()
    local row = CreateFrame("Frame", nil, P.detail.reagentScroll.content, "BackdropTemplate")
    TB.UI.Backdrop(row, C.background, C.border)
    row.icon = row:CreateTexture(nil, "ARTWORK")
    row.icon:SetSize(MAT_ICON, MAT_ICON)
    row.icon:SetPoint("LEFT", 4, 0)
    row.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    row.name = TB.UI.Label(row, 10, C.text)
    row.count = TB.UI.Label(row, 10, C.muted, "RIGHT")
    TB.UI.SetLabelExtra(row.name, 2) -- 1 px above the text floor; placed by CentreOnIcon
    TB.UI.SetLabelExtra(row.count, 2)
    row:EnableMouse(true)
    TB.UI.Hover(row, ReagentTooltip)
    row:SetScript("OnMouseUp", function(self) InsertLink(self.itemID) end)
    P.reagents[#P.reagents + 1] = row
    return row
end

-- by entry identity: a stored index goes stale while the finish bar holds the repaint
local function RemoveQueueRow(button)
    local entry = button:GetParent().entry
    for index, other in ipairs(TB.Queue.Entries()) do
        if other == entry then return TB.Queue.Remove(index) end
    end
end

local function NewQueueRow(q)
    local row = CreateFrame("Frame", nil, q.scroll.content, "BackdropTemplate")
    TB.UI.Backdrop(row, C.background, C.border)
    row.bar = row:CreateTexture(nil, "BORDER") -- cast progress of the whole stack, behind the name
    row.bar:SetPoint("TOPLEFT", 1, -1)
    row.bar:SetPoint("BOTTOMLEFT", 1, 1)
    row.bar:Hide()
    row.icon = row:CreateTexture(nil, "ARTWORK")
    row.icon:SetSize(MAT_ICON, MAT_ICON) -- like the reagent rows
    row.icon:SetPoint("LEFT", 4, 0)
    row.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    -- square, 5 px to the row's top, bottom and right edge in the 34-px row, ✕ 12
    row.remove = TB.UI.Button(row, "", 24, 24, RemoveQueueRow)
    if TB.UI.SetIcon then TB.UI.SetIcon(row.remove, TB.UI.CLOSE_ICON, 12) end
    row.remove:SetPoint("RIGHT", -5, 0)
    row.count = TB.UI.Label(row, 10, C.muted, "RIGHT")
    row.name = TB.UI.Label(row, 10, C.text)
    TB.UI.SetLabelExtra(row.name, 2) -- 1 px above the text floor; placed by CentreOnIcon
    TB.UI.SetLabelExtra(row.count, 2)
    row.name:SetWordWrap(false)
    row.time = TB.UI.Label(row, 10, C.text, "CENTER") -- time left for the whole stack, centred
    row.time:SetPoint("CENTER")
    row.time:Hide()
    row:EnableMouse(true)
    -- the reagent rows' hover marking and their item tooltip for the crafted item
    TB.UI.Hover(row, ReagentTooltip)
    row:SetScript("OnMouseUp", function(self)
        local recipe = self.entry and TB.Recipes.Find(self.entry.id)
        if recipe then InsertRecipeLink(recipe) end
    end)
    q.rows[#q.rows + 1] = row
    return row
end
P.NewRow, P.NewHeader, P.NewReagent, P.NewQueueRow = NewRow, NewHeader, NewReagent, NewQueueRow

local function UpdateBar(panel, elapsed)
    panel.wait = (panel.wait or 0) - (elapsed or 0)
    local text = panel.wait <= 0
    if text then panel.wait = 0.1 end
    local progress = TimedProgress()
    for _, row in ipairs(panel.rows) do
        if row.finishing then -- runs on in time to the cast end after its last craft (P.FinishBar)
            local fin = row.finishing
            local span = fin.endAt - fin.t0
            local t = span > 0 and math.min(1, (GetTime() - fin.t0) / span) or 1
            row.bar:SetWidth(math.max(1, math.max(0, (row:GetWidth() or 0) - 2) * (fin.from + (1 - fin.from) * t)))
        elseif row:IsShown() and progress and row.entry == progress.entry then
            local full = math.max(0, (row:GetWidth() or 0) - 2)
            row.barFraction = math.min(1, math.max(0, progress.fraction or 0))
            row.barEndAt = progress.timeLeft and GetTime() + progress.timeLeft or nil -- the entry's cast end
            local width = full * row.barFraction
            row.bar:SetWidth(math.max(1, width))
            row.bar:SetShown(width >= 1)
            if text then
                row.time:SetText(progress.timeLeft and TB.FormatTime(progress.timeLeft) or "")
                row.time:SetShown(progress.timeLeft ~= nil)
            end
        else
            row.barFraction = nil
            row.bar:Hide()
            row.time:Hide()
        end
    end
end

-- The success of the last craft arrives a little before the cast bar's end and the finished entry leaves the queue
-- at once: its bar vanished at ~95 %; a jump to 100 % then ended ~5 % early. A row that was
-- nearly full and is no longer the running entry runs on in time to its cast end (barEndAt, the game's cast bar
-- end), holds 0.15 s, then the queue repaints. True while a finish is shown.
function P.FinishBar(q)
    q = q or P.queue
    if not q then return false end
    local progress = TB.Queue.Progress()
    for _, row in ipairs(q.rows) do
        if row:IsShown() and not row.finishing and (row.barFraction or 0) >= 0.8
            and not (progress and progress.entry == row.entry) then
            local now = GetTime()
            local endAt = math.max(now, row.barEndAt or now)
            if q.embedded then q.holding = true end
            row.finishing = { t0 = now, from = row.barFraction, endAt = endAt }
            row.bar:Show()
            row.time:Hide()
            C_Timer.After(endAt - now + 0.15, function()
                row.finishing, row.barFraction, row.barEndAt = nil, nil, nil
                if q.embedded then
                    q.holding = nil
                    if q:IsVisible() then PaintQueue(q) end
                    return
                end
                P.dirty.queue = true -- what Mark("queue") does (Mark is defined further down)
                if TB.RefreshPage then TB.RefreshPage("CRAFT") end
                if P.detached then PaintQueue() end
            end)
            return true
        end
    end
    return false
end

local function ClearSearch()
    P.search = ""
    if P.searchBox then
        P.searchBox:SetText("")
        P.searchBox:ClearFocus()
    end
end

local function Action(start)
    local recipe = P.selected
    if not recipe then return end
    local state = ActionState(recipe)
    if not state[start and "craft" or "queue"] then return end -- same gate as the look
    -- CRAFT crafts this recipe, at most what the materials allow; during its running series it extends it
    if start then TB.Queue.CraftNow(recipe, P.amount) else TB.Queue.Add(recipe, P.amount) end
    SetAmount(1) -- the box goes back to 1 after every ADD QUE / CRAFT
end

local function BuildFilterRow(page)
    local setPoint = PixelUtil and PixelUtil.SetPoint or function(region, ...) region:SetPoint(...) end
    local search = TB.UI.EditBox(page, L["Search recipes or categories…"], 250, 31) -- 250
    if TB.UI.SetFill then TB.UI.SetFill(search, C.panel) end -- the element grey like the dropdowns
    search:SetPoint("TOPLEFT", page.tbContentTop, "TOPLEFT", 0, 0)
    search:SetTextInsets(10, 26, 0, 0)
    -- only with text (player); square, 4 px to the box's top, bottom and right edge
    local clear = TB.UI.Button(search, "", 23, 23, function() ClearSearch() PaintList() end)
    if TB.UI.SetIcon then TB.UI.SetIcon(clear, TB.UI.CLOSE_ICON, 12) end
    clear:SetPoint("RIGHT", -4, 0)
    TB.UI.ExactFont(clear.label, TB.FONT_SIZES.search)
    clear:Hide()
    search:HookScript("OnTextChanged", function(edit, userInput)
        local text = edit:GetText() or ""
        clear:SetShown(text ~= "")
        if userInput then
            P.search = text
            P.searchToken = (P.searchToken or 0) + 1
            local token = P.searchToken
            C_Timer.After(0.15, function() -- one rebuild once typing pauses (UI1-17)
                if token == P.searchToken then TB.SafeCall(PaintList) end
            end)
        end
    end)
    P.searchBox = search
    local view = function() return TB.Recipes.View(Key()) end
    local function Set(field)
        return function(key)
            local v = view()
            local id, offset
            if field == "filter" then
                local widening = v.filter == "LEARNED" and key == "ALL"
                if P.selectedID and (widening or (v.filter == "ALL" and key == "LEARNED")) then
                    id, offset = P.selectedID, 0
                elseif widening then
                    id, offset = FirstVisibleRecipe()
                end
            end
            v[field] = key
            PaintList(id, offset)
        end
    end
    P.filter = TB.UI.Dropdown(page, V.filter, LABELS, Set("filter"))
    P.grouping = TB.UI.Dropdown(page, V.grouping, LABELS, Set("grouping"))
    -- player: choosing the active sort again or right-clicking the field reverses it
    P.sort = TB.UI.Dropdown(page, V.sort, LABELS, function(key)
        local v = view()
        if key == v.sort then v.reverse = not v.reverse else v.sort, v.reverse = key, false end
        PaintList()
    end)
    P.sort.showActive = true
    P.sort.onRightClick = function()
        view().reverse = not view().reverse
        PaintList()
    end
    P.show = TB.UI.Dropdown(page, V.show, LABELS, Set("show"))
    P.slot = TB.UI.Dropdown(page, V.slot, LABELS, Set("slot"))
    local row = { P.filter, P.grouping, P.sort, P.show, P.slot }
    local width = 0
    for i, dropdown in ipairs(row) do
        width = math.max(width, dropdown:GetWidth() or 0) -- one shared width (player), wide enough for every option
        setPoint(dropdown, "LEFT", i == 1 and search or row[i - 1], "RIGHT", 6, 0) -- player: every gap 6
    end
    for _, dropdown in ipairs(row) do TB.UI.SetDropdownWidth(dropdown, width) end
    P.count = TB.UI.Label(page, 9, C.muted, "RIGHT")
    P.count:SetPoint("LEFT", P.slot, "RIGHT", 10, 0)
    P.count:SetPoint("RIGHT", -3, 0) -- 3 px inside the detail panel's right edge (player's live pick 2026-11-24)
    P.count:SetWordWrap(false)
    P.count:SetText(string.format(L["%d S  •  %d L  •  %d U"], 999, 999, 999)) -- the short form the row must hold
    page:HookScript("OnSizeChanged", function() if P.PaintCount then P.PaintCount() end end)
    P.filterRowWidth = math.ceil(4 + (search:GetWidth() or 200) + #row * (width + 6) + 10 + (P.count:GetUnboundedStringWidth() or 0) + 3)
end

-- detail bottom offset = queue height: 315, less when the page below the detail's top (list panel top, `top` units
-- down) is too short for three reagent rows, never under 150
-- Queue height in the column the list panel spans (detail, gap, queue): the saved height (or 250) while the detail
-- keeps its minimum, never under the queue's own minimum. Whole units: no flicker.
local function QueueHeight(column, wanted, gap)
    local height = math.min(wanted or QUEUE_DEFAULT_H, column - gap - DETAIL_MIN_H)
    return math.floor(math.max(QUEUE_MIN_H, height))
end

-- Gap drag handle: hover tints the gap in the accent; while the left button is held,
-- apply(start, dx, dy) gets the value read at the press and the cursor offset (x right, y up) in this frame's units.
local function DragHandle(parent, read, apply)
    local handle = CreateFrame("Button", nil, parent)
    handle:SetFrameLevel((parent:GetFrameLevel() or 0) + 20)
    handle.tint = handle:CreateTexture(nil, "OVERLAY")
    handle.tint:SetAllPoints()
    handle.tint:Hide()
    handle:SetScript("OnEnter", function(self)
        self.tint:SetColorTexture(C.accent[1], C.accent[2], C.accent[3], 0.35)
        self.tint:Show()
    end)
    handle:SetScript("OnLeave", function(self) if not self.dragging then self.tint:Hide() end end)
    handle:SetScript("OnMouseDown", function(self, button)
        if button ~= "LeftButton" then return end
        local scale = self:GetEffectiveScale()
        local x, y = GetCursorPosition()
        self.dragging = true
        local start, startX, startY = read(), x / scale, y / scale
        self:SetScript("OnUpdate", function()
            local cx, cy = GetCursorPosition()
            apply(start, cx / scale - startX, cy / scale - startY)
        end)
    end)
    handle:SetScript("OnMouseUp", function(self)
        self.dragging = false
        self:SetScript("OnUpdate", nil)
        if not self:IsMouseOver() then self.tint:Hide() end
    end)
    return handle
end

-- The column header over the recipe list: a flat table head, not buttons - one white title per
-- column (NAME, PROFIT, SKILL), 1 px over the label floor, centred in its column; NAME 1/2 of an item
-- icon left, LEVEL 1/4 right, COST over the common one-digit-gold amounts (LayoutColumns); the recipe detail's
-- divider line (UI.Divider) upright at each column border over the head's height (their 8-px drag areas change the
-- widths); no line under the head.
local function BuildColumns(panel)
    local bar = CreateFrame("Frame", nil, panel)
    bar:SetPoint("TOPLEFT", 7, -7)
    bar:SetPoint("TOPRIGHT", -28, -7)
    bar:SetHeight(COL_HEADER_H)
    bar.boxes = {}
    local specs = { { L["NAME"], -ICON / 2 }, { L["PROFIT"], 0 }, { L["SKILL"], ICON / 4 } }
    for i, spec in ipairs(specs) do
        local box = CreateFrame("Frame", nil, bar) -- the column's span; only a layout container
        box.x = spec[2]
        box.title = TB.UI.Label(box, 12, C.text, "CENTER")
        box.title:SetWordWrap(false)
        box.title:SetText(spec[1])
        bar.boxes[i] = box
    end
    bar.seps = { TB.UI.Divider(bar), TB.UI.Divider(bar) }
    local function Read()
        local _, cost, level = P.Columns(bar:GetWidth())
        return { cost = cost, level = level }
    end
    local function Save(cost, level)
        local width = math.floor(bar:GetWidth() or 0)
        level = math.max(COL_MIN.level, math.min(level, width - COL_MIN.name - COL_MIN.cost))
        cost = math.max(COL_MIN.cost, math.min(cost, width - COL_MIN.name - level))
        P.ListPrefs().columns = { cost = math.floor(cost + 0.5), level = math.floor(level + 0.5) }
        PaintVisible()
    end
    bar.splits = { -- NAME | MATS COST: only MATS COST changes; MATS COST | LEVEL: the two trade width
        DragHandle(bar, Read, function(start, dx) Save(start.cost - dx, start.level) end),
        DragHandle(bar, Read, function(start, dx)
            local total = start.cost + start.level
            local level = math.max(COL_MIN.level, math.min(start.level - dx, total - COL_MIN.cost))
            Save(total - level, level)
        end),
    }
    bar:SetScript("OnSizeChanged", function() P.LayoutColumns() end)
    return bar
end

function P.LayoutColumns() -- table-routed: replaceable live (hotfn)
    local bar = P.columns
    local width = bar and bar:GetWidth() or 0
    if width <= 0 then return end
    local name, cost = P.Columns(width)
    local pixel, half = Snap(bar, 0.01, 1), COL_GAP / 2
    local edges = { { 10, name - half }, { name + half, name + cost - half }, { name + cost + half, width - 7 } }
    -- the coin group is laid out for "99g": half a digit right puts COST / PROFIT over the usual one-digit gold
    local w = P.coinW
    local costShift = w and w.g1 and (w.g - w.g1) / 2 or 0
    for i, box in ipairs(bar.boxes) do
        box:ClearAllPoints()
        box:SetPoint("TOPLEFT", Snap(bar, edges[i][1]), 0)
        box:SetPoint("BOTTOMRIGHT", bar, "TOPLEFT", Snap(bar, edges[i][2]), -COL_HEADER_H)
        local x = Snap(bar, box.x + (i == 2 and costShift or 0))
        box.title:SetPoint("CENTER", box, "CENTER", x, -pixel) -- 1 px under the centre
    end
    for i, split in ipairs(bar.splits) do
        local x = Snap(bar, i == 1 and name or name + cost)
        local sep = bar.seps[i]
        sep:ClearAllPoints()
        sep:SetPoint("TOPLEFT", x, 0)
        sep:SetPoint("BOTTOMLEFT", x, 0)
        sep:SetWidth(pixel)
        split:ClearAllPoints()
        split:SetPoint("TOPLEFT", x - Snap(bar, half), 0)
        split:SetPoint("BOTTOMLEFT", x - Snap(bar, half), 0)
        split:SetWidth(COL_GAP)
    end
end

local function BuildDetail(page)
    local d = CreateFrame("Frame", nil, page, "BackdropTemplate")
    d:SetPoint("TOPLEFT", P.listPanel, "TOPRIGHT", PANEL_GAP, 0)
    d:SetPoint("RIGHT", page, "RIGHT", 0, 0) -- height from FitDetail; the queue panel sits below (player mockup)
    TB.UI.Backdrop(d, C.panel, C.border)
    if TB.UI.SetKind then TB.UI.SetKind(d, "inset") end
    P.detail = d
    d.icon = d:CreateTexture(nil, "ARTWORK")
    d.icon:SetSize(52, 52)
    d.icon:SetPoint("TOPLEFT", 15, -15)
    d.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    d.name = TB.UI.Label(d, 15, C.text)
    d.name:SetPoint("TOPLEFT", d.icon, "TOPRIGHT", 13, -3)
    d.name:SetPoint("RIGHT", -12, 0)
    d.name:SetWordWrap(false) -- one line, never into the divider block (UI1-33)
    d.shop = TB.UI.Button(d, L["SHOPPING"], 96, 26, function()
        local recipe = P.selected
        if recipe then TB.Shopping.SetWanted(recipe, not TB.Shopping.IsWanted(recipe)) end
    end)
    d.shop:SetPoint("TOPRIGHT", -32, -15) -- on the reagent rows' right edge, left of the scrollbar
    d.shop:Hide()
    d.fav = TB.UI.Button(d, "", 26, 26, function()
        local recipe = P.selected
        if recipe and TB.Recipes.ToggleFavorite then TB.Recipes.ToggleFavorite(recipe.id) PaintDetail() end
    end)
    d.fav.tbIcon = d.fav:CreateTexture(nil, "OVERLAY", nil, 2)
    d.fav.tbIcon:SetTexture(TB.PROFESSION_BY_KEY[TB.Recipes.FAVORITES].icon)
    d.fav.tbIcon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    d.fav.tbIcon:SetBlendMode("ADD")
    d.fav.baseFill, d.fav.hoverBorderOnly, d.fav.textColor = C.raised, true, C.text -- off: the detail buttons' dark fill
    d.fav.activeFill, d.fav.activeText = C.hover, C.text
    d.fav:HookScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip:SetText(L["Favourite"], 1, 1, 1, 1, true)
        GameTooltip:Show()
    end)
    d.fav:Hide()

    d.category = TB.UI.Label(d, 9, C.muted)
    d.category:SetPoint("TOPLEFT", d.name, "BOTTOMLEFT", 0, -7)
    d.requires = TB.UI.Label(d, 10, C.muted)
    d.requires:SetPoint("TOPLEFT", d.category, "BOTTOMLEFT", 0, -7)
    d.requires:SetWordWrap(false)
    local divider = TB.UI.Divider(d)
    divider:SetPoint("TOPLEFT", 14, -82)
    divider:SetPoint("TOPRIGHT", -14, -82)
    local title = TB.UI.Label(d, 10, C.muted)
    title:SetPoint("TOPLEFT", 15, -98) -- LayoutTitles places it by its glyph metrics
    title:SetText(L["REAGENTS"])
    d.reagentsTitle = title
    d.reagentScroll = TB.UI.ScrollArea(d)
    d.reagentScroll.contentInset = 4
    d.reagentScroll.wheelStep = 3 * REAGENT_STEP -- three reagents per wheel notch
    if TB.UI.ScrollbarSpan then TB.UI.ScrollbarSpan(d.reagentScroll, d) end
    d.reagentScroll:SetPoint("TOPLEFT", 14, -112)
    d.reagentScroll:SetPoint("BOTTOMRIGHT", -28, 65) -- above the button row
    d.empty = TB.UI.Label(d, 11, C.muted, "CENTER")
    d.empty:SetPoint("CENTER", 0, 30)
    d.empty:SetWidth(290)
    d.empty:SetText(L["Select a recipe to see its reagents and crafting controls."])

    d.minus = TB.UI.Button(d, "−", 30, 30, function() SetAmount(P.amount - 1) end) -- back
    d.minus:SetPoint("BOTTOMLEFT", 14, 13)
    d.amount = TB.UI.EditBox(d, "", 46, 30)
    d.amount:SetPoint("LEFT", d.minus, "RIGHT", 5, 0)
    d.amount:SetJustifyH("CENTER")
    d.amount:SetMaxLetters(3)
    d.amount:SetNumeric(true)
    d.amount:SetText("1")
    d.amount:HookScript("OnEditFocusLost", function(edit) SetAmount(edit:GetNumber()) end) -- Enter drops the focus; empty/0 -> 1
    -- a click shows the most crafts the bags allow, all selected so typing replaces it; the
    -- release of the click places the cursor after the focus: select again a frame later
    d.amount:HookScript("OnEditFocusGained", function(edit)
        local max = P.selected and TB.Recipes.Craftable(P.selected) or 0
        if max >= 1 then SetAmount(max) end
        edit:HighlightText()
        C_Timer.After(0, function() if edit:HasFocus() then edit:HighlightText() end end)
    end)
    d.plus = TB.UI.Button(d, "+", 30, 30, function() SetAmount(P.amount + 1) end)
    d.plus:SetPoint("LEFT", d.amount, "RIGHT", 5, 0)
    d.addQueue = TB.UI.Button(d, "", 80, 30, function() Action(false) end)
    d.craftOne = TB.UI.Button(d, "", 80, 30, function() Action(true) end)
    d.addQueue.tip = L["Adds this many crafts to the crafting queue."]
    d.craftOne.tip = L["Queues this many and starts crafting."]
    local actions = { d.addQueue, d.craftOne }
    -- mouse down is its own hardware event before the click: the session opens there and is live in OnClick
    for _, button in ipairs({ d.minus, d.plus, d.addQueue, d.craftOne }) do
        button:HookScript("OnMouseDown", function()
            d.amount:ClearFocus() -- a typed amount applies (OnEditFocusLost) before this click acts
            OpenSession(P.selected)
        end)
    end
    for _, button in ipairs(actions) do
        button:HookScript("OnEnter", function(self) -- disabled buttons show their reason (UI.Button) instead
            if self.enabledState == false then return end
            GameTooltip:SetOwner(self, "ANCHOR_TOP")
            GameTooltip:SetText(self.tip, 1, 1, 1, 1, true)
            GameTooltip:Show()
        end)
    end
    for i, button in ipairs(actions) do
        button:SetPoint("LEFT", i == 1 and d.plus or actions[i - 1], "RIGHT", 8, 0) -- 8-px element gaps
        button.label:SetWordWrap(false)
    end
    -- sized to their text: label width + 12 on each side, set again whenever the label changes
    function P.FitActions()
        for _, button in ipairs(actions) do
            local w = math.ceil(button.label:GetStringWidth() or 0) + 24
            button:SetWidth(math.max(60, w))
            button.label:SetWidth(math.max(60, w) - 8)
        end
    end
    -- hover on the icon: the item tooltip, the spell for recipes without an item
    d.iconHit = CreateFrame("Button", nil, d)
    d.iconHit:SetAllPoints(d.icon)
    d.iconHit:SetScript("OnEnter", function(self)
        local recipe = P.selected
        if not recipe then return end
        local tip = TB.UI.ItemTooltip()
        tip:SetOwner(self, "ANCHOR_RIGHT")
        if recipe.out then tip:SetHyperlink("item:" .. recipe.out) elseif recipe.id then tip:SetSpellByID(recipe.id) end
        P.PostMatsHint(tip)
        tip:Show()
    end)
    d.iconHit:SetScript("OnLeave", function() TB.UI.ItemTooltip():Hide() end)
    d.iconHit:SetScript("OnClick", function()
        local recipe = P.selected
        if recipe and IsAltKeyDown and IsAltKeyDown() then return InsertRecipeLink(recipe) end
        if recipe and not InsertLink(recipe.out) then InsertRecipeLink(recipe) end
    end)
    d.selectionOnly = { d.icon, d.name, d.category, d.requires, d.reagentScroll, d.minus, d.amount, d.plus,
        d.addQueue, d.craftOne,
        d.iconHit }
end

local function UpdateCounts(q)
    if not q then return end
    for _, row in ipairs(q.rows) do
        local entry = row.entry
        if row:IsShown() and entry then row.count:SetText((entry.done or 0) .. " / " .. (entry.n or 0)) end
    end
    if q:IsVisible() then -- CRAFTING status names the count too
        local code, entry = TB.Queue.Status()
        if code == "CRAFTING" and entry then
            q.status:SetText(string.format(STATUS.CRAFTING, entry.done or 0, entry.n or 0, EntryName(entry)))
        end
    end
end

-- The CRAFT dock and GUIDE detail own separate frames over the same character queue.
local GUIDE_QUEUE_TOP = 31
local function BuildQueueControls(q, rows)
    q.rows = rows
    local title = TB.UI.Label(q, 10, C.muted) -- the REAGENTS size
    title:SetPoint("TOPLEFT", 14, -11) -- LayoutTitles places it by its glyph metrics
    title:SetText(L["CRAFTING QUEUE"])
    q.title = title
    q.scroll = TB.UI.ScrollArea(q)
    q.scroll.wheelStep = 3 * QUEUE_ROW_STEP -- three entries per wheel notch
    if TB.UI.ScrollbarSpan then TB.UI.ScrollbarSpan(q.scroll, q) end
    q.scroll:SetPoint("TOPLEFT", 14, q.embedded and -GUIDE_QUEUE_TOP or -27)
    q.scroll:SetPoint("BOTTOMRIGHT", -32, 44)
    q.craft = TB.UI.Button(q, L["CRAFT QUE"], 120, 30, function() -- the detail buttons' height
        if TB.Queue.IsRunning() then TB.Queue.Stop() else TB.Queue.Start() end
    end)
    q.craft:HookScript("OnMouseDown", function()
        if not TB.Queue.IsRunning() then TB.Queue.Prepare() end -- opens the next entry's session (UI1-M1)
    end)
    -- CLEAR asks once: a second click within 3 s wipes the queue (UI1-14)
    q.clear = TB.UI.Button(q, L["CLEAR"], 70, 30, function(button)
        if button.armed and GetTime() - button.armed < 3 then
            button.armed = nil
            button.label:SetText(L["CLEAR"])
            TB.Queue.Clear()
            return
        end
        button.armed = GetTime()
        button.label:SetText(L["CLEAR?"])
        C_Timer.After(3, function()
            if button.armed and GetTime() - button.armed >= 3 then
                button.armed = nil
                button.label:SetText(L["CLEAR"])
            end
        end)
    end)
    q.clear:SetPoint("BOTTOMLEFT", 12, 10) -- CLEAR first, CRAFT right of it
    q.craft:SetPoint("LEFT", q.clear, "RIGHT", 7, 0)
    q.status = TB.UI.Label(q, 9, C.muted)
    q.status:SetPoint("LEFT", q.craft, "RIGHT", 12, 0)
    q.status:SetPoint("RIGHT", -12, 0)
    q.status:SetWordWrap(false)
    q.onUpdate = UpdateBar
end

function TB.UI.NewGuideQueue(parent)
    local q = CreateFrame("Frame", nil, parent, "BackdropTemplate")
    q.embedded, q.visibleRows = true, 3
    TB.UI.Backdrop(q, C.panel, C.border)
    if TB.UI.SetKind then TB.UI.SetKind(q, "inset") end
    BuildQueueControls(q, {})
    q.title:SetPoint("TOPLEFT", 12, -12)
    q.scroll.wheelStep = QUEUE_ROW_STEP
    q.Paint = PaintQueue
    function q:FitHeight(available)
        local step = Snap(self, QUEUE_ROW_STEP)
        -- Match the scroll frame insets and reserve at least three rows when stacked.
        local body = math.max(3 * step, available - GUIDE_QUEUE_TOP - 44)
        local rows = math.floor(body / step + 0.001)
        if rows ~= self.visibleRows then self.activeEntry = nil end
        self.visibleRows = rows
        return GUIDE_QUEUE_TOP + body + 44
    end
    TB.Listen("QUEUE_CHANGED", function()
        if q:IsVisible() and not P.FinishBar(q) then PaintQueue(q) end
    end)
    TB.Listen("QUEUE_PROGRESS", function()
        if q:IsVisible() then UpdateCounts(q) end
    end)
    return q
end

local function BuildQueue(page)
    local q = CreateFrame("Frame", nil, page, "BackdropTemplate")
    TB.UI.Backdrop(q, C.panel, C.border)
    if TB.UI.SetKind then TB.UI.SetKind(q, "inset") end
    -- player mockup: under the detail panel, same width, a snapped 9 minus one pixel apart, down to the page bottom
    local gapOffset = Snap(P.detail, QUEUE_GAP) - Snap(P.detail, 0.01, 1)
    q:SetPoint("TOPLEFT", P.detail, "BOTTOMLEFT", 0, -gapOffset)
    q:SetPoint("BOTTOMRIGHT", page, "BOTTOMRIGHT", 0, 0)
    P.queue = q
    -- the split follows the list panel's height (detail top = list top, queue bottom = list bottom)
    local gap = 0
    local function FitDetail()
        local column = P.listPanel:GetHeight()
        if not (column and column > 0) then return end
        gap = Snap(P.detail, QUEUE_GAP) - Snap(P.detail, 0.01, 1)
        column = math.floor(column + 0.5)
        if P.detached then P.detail:SetHeight(column) return end -- the queue is its own window: the detail takes all
        P.detail:SetHeight(column - gap - QueueHeight(column, TB.db.window.queueHeight, gap))
    end
    P.fitDetail = FitDetail
    P.listPanel:HookScript("OnSizeChanged", FitDetail)
    FitDetail() -- a page built at its final size gets no OnSizeChanged
    -- drag handle in the gap: sets the queue height (down = lower queue); saved with the window
    local split = DragHandle(page, function() return q:GetHeight() end, function(start, _, dy)
        local column = math.floor(P.listPanel:GetHeight() + 0.5)
        TB.db.window.queueHeight = QueueHeight(column, math.floor(start + dy + 0.5), gap)
        FitDetail()
    end)
    split:SetPoint("TOPLEFT", P.detail, "BOTTOMLEFT", 0, 0)
    split:SetPoint("BOTTOMRIGHT", q, "TOPRIGHT", 0, 0)
    P.split = split
    -- docking indicator: while the detached queue window is dragged over the dock area, the gap
    -- where the height split sits when docked lights up in the accent (like the split's hover)
    -- own frame above the detail panel: a page texture lay behind the panel and looked too dark
    local hintFrame = CreateFrame("Frame", nil, page)
    hintFrame:SetFrameLevel((P.detail:GetFrameLevel() or 0) + 30)
    hintFrame:SetAllPoints(page)
    local hint = hintFrame:CreateTexture(nil, "OVERLAY")
    hint:Hide()
    function P.DockHint(on)
        if not (on and P.detached) then hint:Hide() return end
        local column = math.floor((P.listPanel:GetHeight() or 0) + 0.5)
        local top = column - gap - QueueHeight(column, TB.db.window.queueHeight, gap) -- the docked detail height
        hint:ClearAllPoints()
        hint:SetPoint("TOPLEFT", P.detail, "TOPLEFT", 0, -top)
        hint:SetPoint("TOPRIGHT", P.detail, "TOPRIGHT", 0, -top)
        hint:SetHeight(math.max(gap, 1))
        hint:SetColorTexture(C.accent[1], C.accent[2], C.accent[3], 0.35) -- like the split hover, now in front (player)
        hint:Show()
    end
    -- dot handle top-left: drag it to detach the queue into its own window (UI/QueueWindow.lua)
    if TB.UI.DotsHandle then
        q.handle = TB.UI.DotsHandle(q)
        q.handle:SetPoint("TOPLEFT", 10, -11) -- LayoutTitles puts its top 2 above the title's cap top
    end
    BuildQueueControls(q, P.queueRows)
    P.queueAnchors = { { "TOPLEFT", P.detail, "BOTTOMLEFT", 0, -gapOffset }, { "BOTTOMRIGHT", page, "BOTTOMRIGHT", 0, 0 } }
    if TB.QueueWindow then TB.QueueWindow.Init(q, q.handle) end
end

-- The queue panel as its own window: shell = the window frame (UI/QueueWindow.lua) or nil to dock
-- it back under the detail panel with its original anchors and split.
function P.SetDetached(shell)
    local q = P.queue
    if not q then return end
    q:ClearAllPoints()
    if shell then
        q:SetParent(shell)
        q:SetPoint("TOPLEFT", shell, "TOPLEFT", 0, 0)
        q:SetPoint("BOTTOMRIGHT", shell, "BOTTOMRIGHT", 0, 0)
        P.split:Hide()
    else
        q:SetParent(P.page)
        for _, a in ipairs(P.queueAnchors) do q:SetPoint(a[1], a[2], a[3], a[4], a[5]) end
        P.split:Show()
    end
    P.detached = shell ~= nil
    q:Show()
    if P.fitDetail then P.fitDetail() end
    PaintQueue()
end

TB.CraftQueue = {
    Panel = function() return P.queue end, -- nil until the CRAFT page is built
    SetDetached = function(shell) P.SetDetached(shell) end,
    Docked = function() return not P.detached end,
    DockHint = function(on) if P.DockHint then P.DockHint(on) end end,
}

local function Build(page)
    P.page = page
    P.heading = TB.UI.PageHeading(page, L["CRAFT RECIPES"],
        L["Choose and craft recipes here. Recipes stay cached when the profession closes."])
    P.headingSkill = TB.UI.Label(page, 10, C.muted) -- "rank / max" after the (2 px larger) profession name
    TB.UI.ExactFont(P.headingSkill, TB.FONT_SIZES.pageTitle)
    BuildFilterRow(page)
    local panel = CreateFrame("Frame", nil, page, "BackdropTemplate")
    panel:SetPoint("TOPLEFT", P.searchBox, "BOTTOMLEFT", 0, -6) -- 6 empty px under the filter row
    panel:SetPoint("BOTTOMLEFT", page, "BOTTOMLEFT", 0, 0)
    panel:SetWidth(LIST_MIN_WIDTH)
    TB.UI.Backdrop(panel, C.panel, C.border)
    if TB.UI.SetKind then TB.UI.SetKind(panel, "inset") end
    P.listPanel = panel
    P.columns = BuildColumns(panel)
    P.scroll = TB.UI.ScrollArea(panel)
    P.scroll.snapOffset = P.RowOffset
    P.scroll:HookScript("OnVerticalScroll", P.PaintScrolled)
    -- closing the window (or another tab) keeps the list's place and selection for the next show
    page:HookScript("OnHide", P.SavePlace)
    P.scroll:HookScript("OnSizeChanged", function(_, width) -- a taller window shows more rows
        P.SizeList()
        if width and width > 0 then P.width = math.max(340, math.floor(width + 0.5)) end
        QueuePaintVisible()
    end)
    P.scroll:SetPoint("TOPLEFT", 7, -(7 + COL_HEADER_H + 4)) -- under the column header, a row gap apart
    P.scroll:SetPoint("BOTTOMRIGHT", -28, 7)
    if TB.UI.ScrollbarSpan then TB.UI.ScrollbarSpan(P.scroll, panel) end
    BuildDetail(page)
    BuildQueue(page)
    -- section titles: 12 empty px above the capitals (divider / queue top line) and from the
    -- baseline to the first row; the panels' minimum heights follow the row tops
    local function LayoutTitles()
        local UI, d, q = TB.UI, P.detail, P.queue
        if not (UI.GlyphMetrics and UI.LabelSize) then return end
        local above, cap = UI.GlyphMetrics(UI.LabelSize(d.reagentsTitle))
        local caps = 82 + 1 + 12 -- the divider's 1-px line at 82
        d.reagentsTitle:ClearAllPoints()
        d.reagentsTitle:SetPoint("TOPLEFT", 15, -(caps - above))
        REAGENT_TOP = caps + cap + 12
        d.reagentScroll:SetPoint("TOPLEFT", 14, -REAGENT_TOP)
        above, cap = UI.GlyphMetrics(UI.LabelSize(q.title))
        caps = 1 + 12 -- the queue panel's top line
        if q.handle then -- 14-px dot grid from 2 above the cap top, 10 from the panel line (player's target v12)
            q.handle:ClearAllPoints()
            q.handle:SetPoint("TOPLEFT", 10, -(caps - 2))
        end
        q.title:ClearAllPoints()
        -- right of the dot handle when there is one (6 apart), else on the panel's text line
        -- 9 empty px from the dots to the ink: the box 7 right of the dots, the "C" brings ~2 px side bearing (measured)
        q.title:SetPoint("TOPLEFT", q.handle and (10 + q.handle:GetWidth() + 7) or 14, -(caps - above))
        QUEUE_TOP = caps + cap + 12
        q.scroll:SetPoint("TOPLEFT", 14, -QUEUE_TOP)
        QUEUE_MIN_H, DETAIL_MIN_H = QUEUE_TOP + 44, REAGENT_TOP + 65 + REAGENT_H
        if P.fitDetail then P.fitDetail() end
    end
    LayoutTitles()
    if TB.UI.OnRestyle then TB.UI.OnRestyle(LayoutTitles) end
    -- the list keeps its width; the detail/queue column takes what the window gives
    local function FitList()
        local width = page:GetWidth()
        if not (width and width > 0) then return end
        local list = ListWidth(math.floor(width + 0.5), P.ListPrefs().width, PANEL_GAP)
        if math.floor((panel:GetWidth() or 0) + 0.5) == list then return end
        panel:SetWidth(list)
    end
    page:HookScript("OnSizeChanged", FitList)
    P.fitList = FitList -- another profession brings its own list width (PaintList)
    FitList()
    TB.Window.SetMinContentWidth(math.max(LIST_MIN_WIDTH + PANEL_GAP + DETAIL_MIN_WIDTH, P.filterRowWidth or 0))
    P.listSplit = DragHandle(page, function() return panel:GetWidth() end, function(start, dx)
        P.ListPrefs().width = ListWidth(math.floor(page:GetWidth() + 0.5), math.floor(start + dx + 0.5), PANEL_GAP)
        FitList()
    end)
    P.listSplit:SetPoint("TOPLEFT", panel, "TOPRIGHT", 0, 0)
    P.listSplit:SetPoint("BOTTOMLEFT", panel, "BOTTOMRIGHT", 0, 0)
    P.listSplit:SetWidth(PANEL_GAP)
    page:HookScript("OnShow", P.UpdateKeys)
    P.UpdateKeys()
    P.built = true
end

-- Messages only mark parts dirty; the window refreshes the page once, and only while it is visible.
local function Mark(...)
    for i = 1, select("#", ...) do P.dirty[select(i, ...)] = true end
    if TB.RefreshPage then TB.RefreshPage("CRAFT") end
end

-- Heading: the selected profession in its colour, then current / max skill in the info grey,
-- like the guide heading; no profession selected: the page name.
local function PaintHeading()
    local heading, skill = P.heading, P.headingSkill
    local key = TB.char and Key()
    local p = key and TB.PROFESSION_BY_KEY and TB.PROFESSION_BY_KEY[key]
    if not p then
        TB.UI.ExactFont(heading, TB.FONT_SIZES.pageTitle)
        if TB.UI.LayoutHeading then TB.UI.LayoutHeading(heading) end
        heading:SetText(L["CRAFT RECIPES"])
        heading:SetTextColor(C.text[1], C.text[2], C.text[3], 1)
        skill:Hide()
        return
    end
    -- the name 2 px larger than the skill so it stands out; one label per size
    local nameSize, skillSize = TB.FONT_SIZES.pageTitle + 2, TB.FONT_SIZES.pageTitle
    TB.UI.ExactFont(heading, nameSize)
    if TB.UI.LayoutHeading then TB.UI.LayoutHeading(heading) end -- the larger name moves the capitals: keep 12 px under the tab bar
    heading:SetText((key ~= TB.Recipes.FAVORITES and TB.ProfessionName and TB.ProfessionName(key)) or p.name or key)
    heading:SetTextColor(p.color[1], p.color[2], p.color[3], 1)
    local rank, max = 0, 0
    if TB.Recipes.Skill then rank, max = TB.Recipes.Skill(key) end
    if not (max and max > 0) then
        skill:Hide()
        return
    end
    skill:SetText(rank .. " / " .. max)
    skill:SetTextColor(C.muted[1], C.muted[2], C.muted[3], 1)
    local _, _, nameBelow = TB.UI.GlyphMetrics(nameSize)
    local _, _, skillBelow = TB.UI.GlyphMetrics(skillSize)
    skill:ClearAllPoints() -- a space after the name, baselines level
    skill:SetPoint("BOTTOMLEFT", heading, "BOTTOMLEFT", math.ceil(heading:GetStringWidth() or 0) + 5, nameBelow - skillBelow)
    skill:Show()
end

local function Refresh(_, pageSnap)
    if not P.built then return end
    PaintHeading()
    local dirty, all = P.dirty, not P.painted or next(P.dirty) == nil
    P.dirty, P.painted = {}, true
    if all or dirty.list then PaintList(nil, nil, pageSnap) elseif dirty.detail then PaintDetail() end
    if all or dirty.queue then PaintQueue() end
end

-- On a clean tab return the existing scroll frame still holds the saved
-- position. Consume the snapshot so the next hide records the latest one.
local function ResumeList()
    if P.listKey then TB.Recipes.View(P.listKey).place = nil end
end
TB.RegisterPage({ key = "CRAFT", label = L["CRAFT"], order = 10, retain = true,
    build = Build, refresh = Refresh, resume = ResumeList })

TB.Listen("RECIPES_CHANGED", function() Mark("list", "queue") end) -- learned flags and names of queued entries
TB.Listen("GUIDE_RECOMMENDATION_READY", function(key)
    local tip = P.tipOwner
    local row = tip and tip.fn == RowTooltip and tip.row
    if row and row.recipe and row.recipe.prof == key and row:IsVisible()
        and GameTooltip:IsShown() and GameTooltip.IsOwned and GameTooltip:IsOwned(row) then RowTooltip(row) end
end)
TB.Listen("ITEMS_LOADED", function()
    Mark("list", "queue")
    local tip = P.tipOwner -- the first hover of an uncached item showed an empty tooltip: build it again
    if tip and GameTooltip:IsShown() and GameTooltip.IsOwned and GameTooltip:IsOwned(tip.row) then tip.fn(tip.row) end
end)
TB.Listen("QUEUE_CHANGED", function()
    if P.batchInventory and not TB.Queue.IsBatch() then
        P.batchInventory, P.dirty.list = nil, true -- FinishBar may schedule the final repaint
    end
    if P.FinishBar() then return end -- the finished bar is shown full first; the queue repaints right after
    Mark("queue", "detail") -- the detail CRAFT follows Busy
    if P.detached then PaintQueue() end -- the detached queue window shows the queue also with the CRAFT page hidden
end)
-- One craft of the running series finished: only its count changes (a full repaint per item stalled the bar).
TB.Listen("QUEUE_PROGRESS", function() UpdateCounts(P.queue) end)
TB.Listen("SHOPPING_CHANGED", function() Mark("detail") end)
TB.Listen("TRAINER_CHANGED", function() Mark("list") end)
TB.Listen("GUILD_CHANGED", function() Mark("detail") end)
TB.Listen("SHOW_RECIPE", function(recipeID)
    local recipe = P.built and TB.Recipes.Find(recipeID)
    if not recipe then return end
    P.restoreToken = nil -- the jump wins over the remembered place
    TB.Recipes.View(Key()).place = nil
    ClearSearch()
    P.selectedID = recipe.id
    PaintList()
    for i, item in ipairs(P.items or {}) do
        if item.kind ~= "header" and item.recipe.id == recipe.id then
            local height, top, y = P.scroll:GetHeight() or 0, P.scroll:GetVerticalScroll() or 0, P.tops[i]
            if y < top or y + P.rowH > top + height then
                local maxScroll = math.max(0, (P.scroll.content:GetHeight() or 0) - height)
                P.scroll:SetVerticalScroll(math.min(maxScroll, P.RowOffset(y - math.floor((height - P.rowH) / 2))))
                TB.UI.SnapScroll(P.scroll)
                P.PaintScrolled()
            end
            break
        end
    end
end) -- the rows' LEARN follows the trainer window
TB.On("PLAYER_LOGOUT", P.SavePlace)
TB.Listen("PROFESSION_SELECTED", function(key)
    if key ~= P.profession then
        P.SavePlace() -- the outgoing profession keeps its place for its next turn
        P.profession, P.selectedID, P.selected = key, nil, nil
        ClearSearch()
    end
    Mark("list")
end)
-- craftable [N], stripes, owned counts, CRAFT; the queue repaints via Queue.lua (QUEUE_CHANGED, never mid-series:
-- bags update after every cast and a full queue repaint per item stalled the bar)
TB.On("BAG_UPDATE_DELAYED", function()
    if not (TB.Queue.IsBatch and TB.Queue.IsBatch()) then return Mark("list", "detail") end
    P.batchInventory = true
    if not (P.page and P.page:IsVisible()) then
        Mark("list") -- invalidate the hidden page during a batch
        return
    end
    -- Refresh fixed-size values without sorting the catalogue or snapping the whole window.
    PaintHeading()
    if not P.selected then return end
    for i, reagent in ipairs(P.selected.reagents or {}) do
        local row = P.reagents[i]
        if row and row.itemID == reagent.id then PaintReagentCount(row, reagent) end
    end
    local state = ActionState(P.selected)
    TB.UI.SetEnabled(P.detail.craftOne, state.craft, state.craftReason)
end)

-- a theme switch changes the body font and its metrics: realign every built recipe row
local function RealignRows() for _, row in ipairs(P.rows) do P.AlignRow(row) end end
if TB.UI.OnRestyle then TB.UI.OnRestyle(RealignRows) end

-- Made by Kirchlive  Beta push not for Share or Curseforge
