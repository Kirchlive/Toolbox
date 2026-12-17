----------------------------------------------------------------------
-- Toolbox - Recipes
-- Professions of the character, the recipe scan of the live session and its per-character cache, catalogue lists
-- for unlearned professions (Toolbox's own generated data: TB.CATALOG, TB.CATEGORIES, TB.ITEM_SOURCES), the recipe
-- rules (skill-up bands, required rank, origin, focus, slot, makers) and the list model the CRAFT page renders.
----------------------------------------------------------------------
local TB = Toolbox
local L = TB.L
local R = {}
TB.Recipes = R

local floor, min, max = math.floor, math.min, math.max

----------------------------------------------------------------------
-- View keys (saved in TB.db.view) and their labels
----------------------------------------------------------------------
local SLOT_ORDER = { "SLOTS", "HEAD", "NECK", "SHOULDER", "BACK", "CHEST", "SHIRT", "TABARD", "WRIST", "HANDS",
    "WAIST", "LEGS", "FEET", "FINGER", "TRINKET", "WEAPON", "OFF HAND", "RANGED", "BAG", "CREATED" }
R.VIEW = {
    filter = { "LEARNED", "UNLEARNED", "ALL" },
    grouping = { "GROUPED", "INDIVIDUAL" },
    sort = { "SORT", "NAME", "LVL", "ITEMLVL", "QUALITY", "PROFIT" }, -- SORT = difficulty
    show = { "FILTER", "SKILLUP", "HAVEMATS", "CAMPFIRE", "TRAINER", "DROP", "VENDOR", "VENDOR_BOP", "BOP", "QUEST",
        "REPUTATION", "ALTS" }, -- favourites: the FAVORITES category above the professions
    slot = SLOT_ORDER,
}
-- The list's view per profession: filter, grouping, sort, reverse, show and slot plus the list's
-- place (offset, selection), saved per character. A profession without its own entry starts on its defaults
-- (R.ResetView); all professions keep their view across switches.
local LIST_KEYS = { "filter", "grouping", "sort", "reverse", "show", "slot" }
function R.View(key)
    if type(TB.char.views) ~= "table" then TB.char.views, TB.char.craftView = {}, nil end -- the single place before
    local view = TB.char.views[key or "?"]
    if type(view) ~= "table" then view = R.ResetView(key) end
    return view
end

local LABEL = {
    LEARNED = L["LEARNED"], UNLEARNED = L["UNLEARNED"], ALL = L["ALL"], GROUPED = L["GROUPED"],
    INDIVIDUAL = L["SINGLE"], SORT = L["SORT"], NAME = L["NAME"], LVL = L["LVL"],
    ITEMLVL = L["ITEM LVL"], QUALITY = L["QUALITY"], FILTER = L["FILTER"], SKILLUP = L["SKILL UP"],
    HAVEMATS = L["HAVE MATS"], CAMPFIRE = L["CAMPFIRE"], TRAINER = L["TRAINER"], DROP = L["DROP"], VENDOR = L["VENDOR"],
    VENDOR_BOP = L["VENDOR BOP"], BOP = L["BOP"], QUEST = L["QUEST"], REPUTATION = L["REPUTATION"], SLOTS = L["SLOTS"], HEAD = L["HEAD"],
    NECK = L["NECK"], SHOULDER = L["SHOULDER"], BACK = L["BACK"], CHEST = L["CHEST"], SHIRT = L["SHIRT"],
    TABARD = L["TABARD"], WRIST = L["WRIST"], HANDS = L["HANDS"], WAIST = L["WAIST"], LEGS = L["LEGS"],
    FEET = L["FEET"], FINGER = L["FINGER"], TRINKET = L["TRINKET"], WEAPON = L["WEAPON"], ["OFF HAND"] = L["OFF HAND"],
    RANGED = L["RANGED"], BAG = L["BAG"], CREATED = L["CREATED"],
    PROFIT = L["PROFIT"], ALTS = L["ALTS"],
}
function R.ViewLabel(key) return LABEL[key] or tostring(key) end

-- Saved view value of `kind`, or its default when unknown.
local function ViewValue(view, kind)
    local value = view and view[kind]
    if kind == "reverse" then return value == true end
    for _, key in ipairs(R.VIEW[kind] or {}) do
        if key == value then return value end
    end
    return TB.DEFAULTS.view[kind]
end

local ORIGIN_LABEL = { TRAINER = L["Trainer"], UNAVAILABLE = L["Unavailable"], QUEST = L["Quest"],
    VENDOR_BOP = L["Vendor BoP"], BOP = L["BoP"], VENDOR = L["Vendor"], DROP = L["Drop"], REPUTATION = L["Reputation"] }
function R.OriginLabel(key) return ORIGIN_LABEL[key] or tostring(key or "") end

----------------------------------------------------------------------
-- Professions
----------------------------------------------------------------------
local function KnownProfessions()
    local known = {}
    if type(GetProfessions) ~= "function" then return known end
    for _, index in pairs({ GetProfessions() }) do -- empty primary slots leave holes: pairs, not ipairs
        local name, _, rank, maxRank, _, _, line = GetProfessionInfo(index)
        local profession = TB.PROFESSION_BY_LINE and TB.PROFESSION_BY_LINE[line]
        if profession then known[profession.key] = { name = name, rank = rank or 0, max = maxRank or 0 } end
    end
    return known
end

function R.Professions()
    local known, learned, unlearned = KnownProfessions(), {}, {}
    for _, p in ipairs(TB.PROFESSIONS or {}) do
        local k = known[p.key]
        local entry = { key = p.key, line = p.line, icon = p.icon, color = p.color, window = p.window,
            name = k and k.name or (TB.ProfessionName and TB.ProfessionName(p.key)) or p.name,
            learned = k ~= nil, rank = k and k.rank or 0, max = k and k.max or 0 }
        table.insert(k and learned or unlearned, entry)
    end
    for _, entry in ipairs(unlearned) do learned[#learned + 1] = entry end
    return learned
end

function R.Skill(key)
    local k = KnownProfessions()[key]
    if not k then return 0, 0 end
    return k.rank, k.max
end

function R.IsLearnedProfession(key) return KnownProfessions()[key] ~= nil end

-- Every filter and sort on its default: a learned profession on LEARNED, every other list (an
-- unlearned profession, Favorites) on ALL. -> the new view
function R.ResetView(key)
    if type(TB.char.views) ~= "table" then TB.char.views, TB.char.craftView = {}, nil end
    local view = {}
    for _, field in ipairs(LIST_KEYS) do view[field] = TB.DEFAULTS.view[field] end
    if not R.IsLearnedProfession(key) then view.filter = "ALL" end
    TB.char.views[key or "?"] = view
    return view
end

-- Favorites: a category above the professions listing the starred recipes of every profession.
-- Its key lives in PROFESSION_BY_KEY (heading, colour, card tooltip) but never in TB.PROFESSIONS, and it is never
-- TB.char.profession: TB.char.showFavorites switches the CRAFT list to it, every other page keeps the profession.
local FAV = "FAVORITES"
-- A scanned recipe list (the profession window was open once) or Favorites: only then are learned rows known and the
-- saved LEARNED/UNLEARNED filter means something; a catalogue stand-in shows every recipe as not learned.
function R.Scanned(key)
    local cache = TB.char.recipes and TB.char.recipes[key]
    return key == FAV or (R.IsLearnedProfession(key) and cache ~= nil and type(cache.list) == "table")
end
R.FAVORITES = FAV
-- icon 5926319: the golden eight-point star the player picked in the macro icon list
local FAVORITES = { key = FAV, name = L["Favorites"], icon = 5926319, color = { 1.00, 0.82, 0.00 },
    desc = L["The starred recipes of every profession. The star in a recipe's detail adds or removes one."] }
if TB.PROFESSION_BY_KEY then TB.PROFESSION_BY_KEY[FAV] = FAVORITES end
-- The sidebar card: always learned-looking, the favourite count where a profession shows its skill.
function R.FavoritesCard()
    local n = 0
    for _ in pairs(TB.char and TB.char.favorites or {}) do n = n + 1 end
    return { key = FAV, name = FAVORITES.name, icon = FAVORITES.icon, color = FAVORITES.color, learned = true,
        rank = n, max = 0, skillText = string.format(L["%d recipes"], n) }
end

----------------------------------------------------------------------
-- Categories (the client answers GetCategoryInfo only for professions opened this session: keep every answer)
----------------------------------------------------------------------
local function CategoryNode(id)
    if not id then return nil end
    local tree = TB.db.categoryTree
    if tree and not tree[id] and C_TradeSkillUI and C_TradeSkillUI.GetCategoryInfo then
        local ok, info = pcall(C_TradeSkillUI.GetCategoryInfo, id)
        if ok and type(info) == "table" and info.name and info.name ~= "" then
            tree[id] = { name = info.name, parent = info.parentCategoryID, order = tonumber(info.uiOrder) }
        end
    end
    return tree and tree[id]
end

-- { name, parent, order } of a category: the client's answer (local names) first, else the generated English one.
local function CategoryInfo(id)
    return id and (CategoryNode(id) or (TB.CATEGORIES and TB.CATEGORIES[id])) or nil
end

-- Season of Discovery (player: hidden): the catalogue's sod flag, or Blizzard's SoD category (no parent, uiOrder 9999).
local function IsSeasonal(recipe, seasonal)
    local entry = TB.CATALOG and TB.CATALOG[recipe.id]
    if entry and entry.sod then return true end
    local id = recipe.categoryID
    if not id then return false end
    -- Unopened professions can return no category. Retry on the next list, once per category.
    if seasonal[id] == nil then
        local node = CategoryInfo(id)
        seasonal[id] = node ~= nil and (node.parent == nil or node.parent == 0) and node.order == 9999
    end
    return seasonal[id]
end

----------------------------------------------------------------------
-- Recipe lists: per-character cache (written by the scan) and catalogue lists of unlearned professions
----------------------------------------------------------------------
local byID, makers -- indexes over every known list, rebuilt after a change
local EMPTY_KEEP = 1 -- s an index built without the profession list is reused (one rebuild per second, not per row)
local emptyIndex -- { byID, makers, at } built while GetProfessions answered nothing
local function Invalidate() byID, makers, emptyIndex = nil, nil, nil end

-- Stable order: numeric category id, then name, then spell id (never Blizzard's late-loading category names).
local function Compare(a, b)
    local ca, cb = a.categoryID or 0, b.categoryID or 0
    if ca ~= cb then return ca < cb end
    if a.name ~= b.name then return tostring(a.name) < tostring(b.name) end
    return a.id < b.id
end

local catalogLists = {}
local function CatalogList(key)
    if catalogLists[key] then return catalogLists[key] end
    local profession = TB.PROFESSION_BY_KEY and TB.PROFESSION_BY_KEY[key]
    local faction = ({ Alliance = 1, Horde = 2 })[UnitFactionGroup and UnitFactionGroup("player") or ""]
    local list = {}
    for spell, entry in pairs(profession and TB.CATALOG or {}) do
        -- fa: 1 Alliance-only, 2 Horde-only (hidden for the other side)
        if entry.line == profession.line and not entry.sod and not (faction and entry.fa and entry.fa ~= faction) then
            local node = CategoryInfo(entry.cat)
            local recipe = { id = spell, prof = key, learned = false, out = entry.out, n = max(1, entry.n or 1),
                categoryID = entry.cat, category = node and node.name or L["Recipes"], reagents = {},
                name = C_Spell.GetSpellName(spell) or string.format(L["Recipe %d"], spell),
                icon = entry.out and C_Item.GetItemIconByID(entry.out) or C_Spell.GetSpellTexture(spell) }
            recipe.reagents = R.Reagents(spell)
            list[#list + 1] = recipe
        end
    end
    table.sort(list, Compare)
    catalogLists[key] = list
    Invalidate()
    return list
end

local FavoriteList -- below R.Get: the favourites of every profession's list
function R.Get(key)
    if key == FAV then return FavoriteList() end
    local cache = key and TB.char.recipes and TB.char.recipes[key]
    if cache and type(cache.list) == "table" and R.IsLearnedProfession(key) then return cache.list end
    -- also a learned profession without a scan cache yet (Herbalism/Skinning camp recipes): its catalogue stands in
    if key and TB.PROFESSION_BY_KEY and TB.PROFESSION_BY_KEY[key] then
        return CatalogList(key)
    end
    return {}
end

function FavoriteList()
    local list = {}
    -- only the favourites themselves: walking every profession's list cost a hitch on the first open
    for id in pairs(TB.char.favorites or {}) do
        local recipe = R.Find(id)
        if recipe then list[#list + 1] = recipe end
    end
    table.sort(list, Compare)
    return list
end

function R.IsCached(key)
    local cache = key and TB.char.recipes and TB.char.recipes[key]
    return cache ~= nil and not (TB.Session and TB.Session.IsLive(key))
end

local function Indexes()
    if byID then return byID, makers end
    if emptyIndex and GetTime() - emptyIndex.at < EMPTY_KEEP then return emptyIndex[1], emptyIndex[2] end
    byID, makers = {}, {}
    local known, learned = KnownProfessions(), {}
    for key, cache in pairs(TB.char.recipes or {}) do
        -- an abandoned profession's cache is ignored, as in R.Get (its catalogue list stands in)
        for _, recipe in ipairs(known[key] and type(cache.list) == "table" and cache.list or {}) do
            byID[recipe.id] = byID[recipe.id] or recipe
            if recipe.learned ~= false then learned[recipe.id] = recipe end
        end
    end
    for _, list in pairs(catalogLists) do
        for _, recipe in ipairs(list) do byID[recipe.id] = byID[recipe.id] or recipe end
    end
    for id, recipe in pairs(learned) do -- the catalogue's output (any profession), the scan's where it has none
        local entry = TB.CATALOG and TB.CATALOG[id]
        local out = entry and entry.out or recipe.out
        if out and (not makers[out] or id < makers[out].id) then makers[out] = recipe end
    end
    -- the client may answer GetProfessions with nothing for a moment (login, skill-line updates): an index built then
    -- has no makers and would stay so until the next invalidate - kept EMPTY_KEEP s only, then built again (2026-12-04,
    -- profits vanishing from the recipe list; review: a character without professions rebuilt it per painted row)
    if not next(known) and next(TB.char.recipes or {}) then
        emptyIndex = { byID, makers, at = GetTime() }
        local idx, mk = byID, makers
        byID, makers = nil, nil
        return idx, mk
    end
    emptyIndex = nil
    return byID, makers
end

function R.Find(recipeID)
    local id = tonumber(recipeID) or 0
    local recipe = (Indexes())[id]
    if recipe then return recipe end
    -- a recipe of a profession whose list was not built yet (unlearned, or learned without a scan cache)
    local entry = TB.CATALOG and TB.CATALOG[id]
    local profession = entry and TB.PROFESSION_BY_LINE and TB.PROFESSION_BY_LINE[entry.line]
    if profession and not catalogLists[profession.key] then
        R.Get(profession.key)
        return (Indexes())[id]
    end
end

-- A learned recipe (any profession, own caches) that makes itemID, and how many one craft makes.
function R.MakerOf(itemID)
    local recipe = select(2, Indexes())[tonumber(itemID) or 0]
    if not recipe then return nil end
    local entry = TB.CATALOG and TB.CATALOG[recipe.id]
    return recipe, entry and entry.n or recipe.n or 1
end

----------------------------------------------------------------------
-- Scan of the live session
----------------------------------------------------------------------
local function OutputItem(id, schematic)
    if schematic and tonumber(schematic.outputItemID) then return tonumber(schematic.outputItemID) end
    local linkOf = C_TradeSkillUI.GetRecipeItemLink or C_TradeSkillUI.GetRecipeLink
    local ok, link = false, nil
    if linkOf then ok, link = pcall(linkOf, id) end
    return ok and type(link) == "string" and tonumber(link:match("item:(%d+)")) or nil
end

local function Scan(key)
    local api = C_TradeSkillUI
    if not (api and api.GetAllRecipeIDs and api.IsTradeSkillReady and api.IsTradeSkillReady()) then return false end
    if TB.Session and TB.Session.Live() ~= key then return false end
    local ids = api.GetAllRecipeIDs()
    if type(ids) ~= "table" or #ids == 0 then return false end -- never replace a cache with an empty list
    local list = {}
    for _, id in ipairs(ids) do
        local info = api.GetRecipeInfo(id)
        if info and info.name then
            local category = info.categoryID ~= 0 and info.categoryID or nil
            local node = CategoryNode(category) or (TB.CATEGORIES and TB.CATEGORIES[category])
            local entry = TB.CATALOG and TB.CATALOG[id]
            local schematic = api.GetRecipeSchematic and api.GetRecipeSchematic(id, false)
            local recipe = { id = id, prof = key, name = info.name, icon = info.icon, learned = info.learned == true,
                disabled = info.disabled == true or nil, categoryID = category,
                category = node and node.name or L["Recipes"],
                out = OutputItem(id, schematic) or (entry and entry.out),
                n = max(1, schematic and tonumber(schematic.quantityMin) or (entry and entry.n) or 1),
                reagents = {}, difficulty = tonumber(info.relativeDifficulty) }
            if node and node.parent then CategoryNode(node.parent) end
            for _, slot in ipairs(schematic and schematic.reagentSlotSchematics or {}) do
                local reagent = slot.reagents and slot.reagents[1]
                local item = reagent and tonumber(reagent.itemID)
                if item and (tonumber(slot.quantityRequired) or 0) > 0 then -- currency slots carry no item
                    recipe.reagents[#recipe.reagents + 1] = { id = item, count = tonumber(slot.quantityRequired) }
                end
            end
            list[#list + 1] = recipe
        end
    end
    table.sort(list, Compare)
    TB.char.recipes[key] = { time = time(), list = list }
    R.RecordScan(key, list)
    Invalidate()
    TB.Send("RECIPES_CHANGED", key)
    return true
end

local lastScan, pending, waiting = -10, nil, false
local function Request(key)
    pending = key
    local wait = 1 - (GetTime() - lastScan)
    -- The client stops casting briefly between items, even while the repeat continues.
    if TB.Session.IsCasting() or (TB.Queue and TB.Queue.IsBatch and TB.Queue.IsBatch()) then wait = 1 end
    if wait > 0 then
        if not waiting then
            waiting = true
            C_Timer.After(wait, function()
                waiting = false
                if pending then Request(pending) end
            end)
        end
        return
    end
    pending, lastScan = nil, GetTime()
    Scan(key)
end
TB.Listen("SESSION_DATA", Request)

----------------------------------------------------------------------
-- Counts and skill rules
----------------------------------------------------------------------
local counts = {} -- [itemID] = bag count, cleared on every bag change
local function Count(id)
    local n = counts[id]
    if not n then
        n = TB.BagCount(id)
        counts[id] = n
    end
    return n
end
TB.On("BAG_UPDATE_DELAYED", function() wipe(counts) end)

function R.Craftable(recipe)
    if not recipe or recipe.learned == false or recipe.disabled then return 0 end
    local n
    for _, reagent in ipairs(recipe.reagents or {}) do
        if reagent.count > 0 then
            local possible = floor(Count(reagent.id) / reagent.count)
            n = n and min(n, possible) or possible
        end
    end
    return min(n or 0, TB.MAX_CRAFTS)
end

-- yellow, green, gray (green = floor of the midpoint), or nil without data.
local function Thresholds(recipe)
    local levels = TB.SKILL_LEVELS and TB.SKILL_LEVELS[recipe and recipe.id or 0]
    if levels then return levels[1], floor((levels[1] + levels[2]) / 2), levels[2] end
end

-- 1 orange, 2 yellow, 3 green, 4 gray; from the thresholds, else the scanned difficulty (0-3); nil without data.
function R.Band(recipe, skill)
    local yellow, green, gray = Thresholds(recipe)
    skill = tonumber(skill)
    if yellow and skill then
        return skill < yellow and 1 or skill < green and 2 or skill < gray and 3 or 4
    end
    if recipe and type(recipe.difficulty) == "number" then return min(4, recipe.difficulty + 1) end
end

-- Rule B (2026-12-13, 61/61 trainer readings): a rank a trainer showed > learned with the profession (1) > Forever's
-- trainer list (Data/TrainerFees.lua) > the teaching item's rank (SKILL_LEVELS[3], else ITEM_RANKS) > the estimate
-- (Forever yellow - Classic gap, Data/TrainerRanks.lua) > OneForAll's rank (RECIPE_RANKS, recipes without any other).
function R.RequiredRank(recipe)
    if not recipe then return nil end
    local id = recipe.id
    local levels = TB.SKILL_LEVELS and TB.SKILL_LEVELS[id]
    local item = levels and levels[3]
    local seen = recipe.name and TB.db.trainerRanks and TB.db.trainerRanks[string.lower(recipe.name)]
    local estimate = TB.TRAINER_RANKS and TB.TRAINER_RANKS[id]
    local learn = item ~= 1 and TB.TRAINER_LEARN and TB.TRAINER_LEARN[id] or nil
    -- the trainer list copies the yellow level for some recipes; with a lower estimate that copy is not the rank
    if learn and levels and learn == levels[1] and estimate and estimate < learn then learn = nil end
    return seen or (item == 1 and 1) or learn or item or (TB.ITEM_RANKS and TB.ITEM_RANKS[id]) or estimate
        or (TB.RECIPE_RANKS and TB.RECIPE_RANKS[id])
end

-- Learned and the rank reached: the one predicate for skill points, the SKILL UP filter and the SORT band.
function R.CanSkillUp(recipe, skill)
    if not recipe or recipe.learned == false then return false end
    local required = R.RequiredRank(recipe)
    if required and (tonumber(skill) or 0) < required then return false end
    local band = R.Band(recipe, skill)
    return band ~= nil and band < 4
end

-- Colour of the required value against the skill: red below it, then the band colour, gray without points.
-- Returns nil when no required value is known (the page shows no value then and must not colour it).
function R.RankColor(recipe, skill, displayRank)
    local required = displayRank or R.RequiredRank(recipe)
    if not required then return nil end
    skill = tonumber(skill) or 0
    if skill < required then return TB.GameColor("IMPOSSIBLE") end
    return TB.GameColor(TB.BAND_COLOR[R.Band(recipe, skill) or 4])
end

-- Skill points still to gain per band, green/yellow/orange left to right (player); "" when gray, unlearned or
-- the rank is not reached.
function R.SkillPointsText(recipe, skill)
    local yellow, green, gray = Thresholds(recipe)
    skill = tonumber(skill)
    if not yellow or not skill or not R.CanSkillUp(recipe, skill) then return "" end
    local orange = max(0, yellow - skill)
    local mid = max(0, green - max(skill, yellow))
    local low = max(0, gray - max(skill, green))
    if orange + mid + low == 0 then return "" end
    local m = TB.COLORS.muted
    local slash = TB.ColorText(" / ", m[1], m[2], m[3]) -- spaced "30 / 20 / 0"
    return TB.ColorText(low, TB.GameColor("EASY")) .. slash .. TB.ColorText(mid, TB.GameColor("FAIR")) .. slash
        .. TB.ColorText(orange, TB.GameColor("DIFFICULT"))
end

----------------------------------------------------------------------
-- Origin, teaching item, focus, slot
----------------------------------------------------------------------
local originCache = {}
local function ClearOrigins() wipe(originCache) end

local function Has(flags, bit) return floor(flags / bit) % 2 == 1 end

local function Withheld(spell)
    local levels = TB.SKILL_LEVELS and TB.SKILL_LEVELS[spell]
    return TB.WITHHELD_TEACHERS and TB.WITHHELD_TEACHERS[spell] and not (TB.RECIPE_TRAINERS and TB.RECIPE_TRAINERS[spell])
        and not (levels and levels[3] == 1) and true or false
end

local function ItemOrigin(recipe, entry)
    if Withheld(recipe.id) then return "UNAVAILABLE" end
    local flags = TB.ITEM_SOURCES and TB.ITEM_SOURCES[entry[1]] or 0
    local catalog = TB.CATALOG and TB.CATALOG[recipe.id]
    if catalog and catalog.rep then return "REPUTATION" end
    if Has(flags, 2) then return "QUEST" end
    if entry[2] == 1 then return Has(flags, 1) and "VENDOR_BOP" or "BOP" end
    if Has(flags, 1) then return "VENDOR" end
    return "DROP"
end

function R.Origin(recipe)
    if not recipe then return nil end
    local spell = recipe.id
    if originCache[spell] then return originCache[spell] end
    local entry = TB.RECIPE_ITEMS and TB.RECIPE_ITEMS[spell]
    local ranks = TB.db.trainerRanks
    local special = not entry and TB.RECIPE_ORIGINS and TB.RECIPE_ORIGINS[spell]
    local unavailable = Withheld(spell)
    local origin
    if ranks and recipe.name and ranks[string.lower(recipe.name)] then
        origin = "TRAINER"
    elseif special then
        origin = special
    elseif TB.TRAINER_LEARN and TB.TRAINER_LEARN[spell] then
        origin = "TRAINER"
    elseif not entry then
        origin = unavailable and "UNAVAILABLE" or "TRAINER"
    else
        origin = ItemOrigin(recipe, entry)
    end
    originCache[spell] = origin
    return origin
end

-- The item that teaches the recipe and whether it binds on pickup; trainer-seen recipes return nil so LEARN stays visible.
function R.TeachingItem(recipe)
    local entry = recipe and TB.RECIPE_ITEMS and TB.RECIPE_ITEMS[recipe.id]
    if not entry or R.Origin(recipe) == "TRAINER" then return nil end
    return entry[1], entry[2] == 1
end

local EMPTY_SOURCE = {}
local FACTION_CODE = { Alliance = "A", Horde = "H" }
function R.TrainerLocations(recipe, faction)
    local source = recipe and TB.RECIPE_TRAINERS and TB.RECIPE_TRAINERS[recipe.id]
    if not source then return EMPTY_SOURCE end
    faction = faction or (UnitFactionGroup and UnitFactionGroup("player")) == "Alliance" and "A" or "H"
    local known, unknown = source[faction] or EMPTY_SOURCE, source.U or EMPTY_SOURCE
    if #unknown == 0 then return known end
    local result = {}
    for _, text in ipairs(known) do result[#result + 1] = text end
    for _, text in ipairs(unknown) do result[#result + 1] = text .. " - " .. L["Faction unknown"] end
    return result
end

function R.TargetPoints(recipe, text, faction)
    if not recipe or type(text) ~= "string" then return nil end
    local trainers = TB.RECIPE_TRAINER_TARGETS and TB.RECIPE_TRAINER_TARGETS[recipe.id]
    local points = trainers and trainers[text]
    if points then return points end
    local entry = TB.RECIPE_ITEMS and TB.RECIPE_ITEMS[recipe.id]
    local item = entry and entry[1]
    local bySide = item and TB.RECIPE_FACTION_TARGETS and TB.RECIPE_FACTION_TARGETS[item]
    if bySide then
        faction = faction or ({ Alliance = "A", Horde = "H" })[UnitFactionGroup and UnitFactionGroup("player") or ""]
        local side = bySide[faction]
        if side and side[text] then return side[text] end
    end
    local sources = item and TB.RECIPE_SOURCE_TARGETS and TB.RECIPE_SOURCE_TARGETS[item]
    return sources and sources[text] or nil
end

-- Merge both loot catalogues. A named boss supersedes the generic label only in its own instance.
local function DropLines(item, source)
    local loot = TB.RECIPE_LOOT and TB.RECIPE_LOOT[item]
    if not loot and not source.i then return source.d or EMPTY_SOURCE end
    local result, seen, named = {}, {}, {}
    local groups = { loot or EMPTY_SOURCE, source.i or EMPTY_SOURCE, source.d or EMPTY_SOURCE }
    for i = 1, 2 do
        for _, text in ipairs(groups[i]) do
            local boss, zone = text:match("^(.-) %- (.+)$")
            if zone and boss ~= "Boss Loot" and boss ~= "Trash Loot" then named[zone] = true end
        end
    end
    for _, lines in ipairs(groups) do
        for _, text in ipairs(lines) do
            local generic = text:match("^Boss Loot %- (.+)$")
            if not seen[text] and not named[generic] then
                seen[text] = true
                result[#result + 1] = text
            end
        end
    end
    return result
end

function R.SourceDetails(recipe, faction)
    if not recipe then return nil end
    local origin = R.Origin(recipe)
    local entry = TB.RECIPE_ITEMS and TB.RECIPE_ITEMS[recipe.id]
    if not entry then return { origin = origin, kind = origin, known = false,
        vendors = EMPTY_SOURCE, quests = EMPTY_SOURCE, drops = EMPTY_SOURCE,
        trainers = R.TrainerLocations(recipe, faction) } end
    local item, bop = entry[1], entry[2] == 1
    local sourceOrigin = ItemOrigin(recipe, entry)
    local source = TB.RECIPE_SOURCES and TB.RECIPE_SOURCES[item] or EMPTY_SOURCE
    faction = faction or (UnitFactionGroup and UnitFactionGroup("player")) == "Alliance" and "A" or "H"
    local vendors = source.v and source.v[faction] or EMPTY_SOURCE
    local quests = source.q and source.q[faction] or EMPTY_SOURCE
    local drops = DropLines(item, source)
    local other = faction == "A" and "H" or "A" -- vendor/quest lines only the other side has (label, never shown)
    local otherSide = #(source.v and source.v[other] or EMPTY_SOURCE) + #(source.q and source.q[other] or EMPTY_SOURCE) > 0
    local kind = sourceOrigin
    if #vendors > 0 then kind = bop and "VENDOR_BOP" or "VENDOR"
    elseif #quests > 0 then kind = "QUEST"
    elseif #drops > 0 then kind = "DROP" end
    return { item = item, origin = origin, sourceOrigin = sourceOrigin, kind = kind,
        known = #vendors + #quests + #drops > 0, vendors = vendors, quests = quests, drops = drops,
        listed = TB.TRAINER_LEARN ~= nil and TB.TRAINER_LEARN[recipe.id] ~= nil,
        otherFaction = otherSide and other or nil,
        trainers = R.TrainerLocations(recipe, faction) }
end

-- The source lines a recipe-item tooltip (or with trainers the LEARN tooltip) lists, in its order; pins use the same.
function R.SourceLines(details, includeTrainers)
    local result = {}
    if not details then return result end
    local groups = { details.vendors, details.quests, details.drops }
    if includeTrainers then groups[#groups + 1] = details.trainers end
    for _, lines in ipairs(groups) do
        for _, text in ipairs(lines or EMPTY_SOURCE) do
            if type(text) == "string" and (text == "World Drop" or text:find(" - ", 1, true)) then
                result[#result + 1] = text
            end
        end
    end
    return result
end

-- Map targets of exactly the shown lines for the player's faction: { m, x, y, label }; kind "learn" adds trainers.
-- Points of one line on one map closer than 1 map percent are one stop.
function R.PinTargets(recipe, kind, faction)
    local result = {}
    if not recipe then return result end
    local suffix = " - " .. L["Faction unknown"]
    for _, text in ipairs(R.SourceLines(R.SourceDetails(recipe, faction), kind == "learn")) do
        local lookup = text:sub(-#suffix) == suffix and text:sub(1, -#suffix - 1) or text
        for _, point in ipairs(R.TargetPoints(recipe, lookup, faction) or EMPTY_SOURCE) do
            local near = false
            for _, done in ipairs(result) do
                if done.label == text and done.m == point.m and (done.x - point.x) ^ 2 + (done.y - point.y) ^ 2 < 1 then
                    near = true
                    break
                end
            end
            if not near then result[#result + 1] = { m = point.m, x = point.x, y = point.y, label = text } end
        end
    end
    return result
end

-- "Made with <profession>" when a catalogue recipe makes the teaching item: catalogue data only (not R.MakerOf, which
-- reads the character's learned recipes), lowest spell id wins as in Indexes(); nil otherwise
local catalogMakers
local function MakerText(item)
    if not catalogMakers then
        catalogMakers = {}
        local lowest = {}
        for spell, entry in pairs(TB.CATALOG or EMPTY_SOURCE) do
            if entry.out and not entry.sod and (not lowest[entry.out] or spell < lowest[entry.out]) then
                lowest[entry.out], catalogMakers[entry.out] = spell, entry.line
            end
        end
    end
    local profession = item and catalogMakers[item] and TB.PROFESSION_BY_LINE and TB.PROFESSION_BY_LINE[catalogMakers[item]]
    return profession and string.format(L["Made with %s"], TB.ProfessionName and TB.ProfessionName(profession.key) or profession.key) or nil
end

-- 'Made with X', 'Location unknown', or 'Alliance only'/'Horde only' when just the other faction's vendors/quests teach it
function R.UnknownText(details)
    local made = details and MakerText(details.item)
    if made then return made end
    local other = details and details.otherFaction
    return other == "A" and L["Alliance only"] or other == "H" and L["Horde only"] or L["Location unknown"]
end

-- A source line ("Name - Zone") in an instance that is not open on Forever yet (TB.CLOSED_INSTANCES).
function R.ClosedLine(text)
    local zone = type(text) == "string" and text:match("^.+ %- (.+)$")
    return zone ~= nil and TB.CLOSED_INSTANCES ~= nil and TB.CLOSED_INSTANCES[zone] == true
end

-- itemOnly: the caller lists no trainer lines (recipe-icon tooltip), so trainers do not hide 'Location unknown'
function R.SourceLabel(details, itemOnly)
    if not details then return "" end
    local origin = details.sourceOrigin or details.origin
    local trainers = not itemOnly and #(details.trainers or EMPTY_SOURCE) or 0
    -- a trainer recipe whose item has no known source is taught by its trainers (mixed recipes keep the item label)
    local label = R.OriginLabel(details.listed and not details.known and trainers > 0 and "TRAINER" or details.kind)
    if origin == "REPUTATION" and details.kind ~= origin then
        return R.OriginLabel(origin) .. "  ·  " .. label
    end
    if not details.known and trainers == 0 and origin ~= "TRAINER" and origin ~= "UNAVAILABLE" then
        return label .. "  ·  " .. R.UnknownText(details)
    end
    return label
end

-- A new spell can reach the client before the next generated catalogue. Cache successful lookups
-- per recipe object so rescans retry missing entries without storing client state in SavedVariables.
local clientFocus = setmetatable({}, { __mode = "k" })
function R.Focus(recipe)
    if not (recipe and recipe.id) then return end
    local focus = TB.RECIPE_FOCUS and TB.RECIPE_FOCUS[recipe.id]
    if focus then return focus end
    if clientFocus[recipe] ~= nil then return clientFocus[recipe] or nil end
    local query = C_TradeSkillUI and C_TradeSkillUI.GetRecipeRequirements
    if not query then return end
    local ok, requirements = pcall(query, recipe.id)
    if not ok or type(requirements) ~= "table" then return end
    for _, req in ipairs(requirements) do
        if req.type == 0 then -- nearby object, independent of whether the player is already there
            if type(req.name) ~= "string" or req.name == "" then return end
            clientFocus[recipe] = req.name
            return req.name
        end
    end
    clientFocus[recipe] = false
end

-- What learning the recipe needs besides skill: the specialization and the reputation standing of its teaching item
-- ("Armorsmith, Argent Dawn (Revered)"), or nil. A recipe without a teaching item takes its trainer's spec (RECIPE_SPECS).
function R.LearnRequirements(recipe)
    local entry = recipe and TB.CATALOG and TB.CATALOG[recipe.id]
    if not entry then return nil end
    local parts = {}
    local spec = entry.sp or (not (TB.RECIPE_ITEMS and TB.RECIPE_ITEMS[recipe.id]) and TB.RECIPE_SPECS and TB.RECIPE_SPECS[recipe.id])
    local specName
    if spec then
        if C_Spell and C_Spell.GetSpellName then specName = C_Spell.GetSpellName(spec)
        elseif GetSpellInfo then specName = (GetSpellInfo(spec)) end
    end
    if specName then parts[#parts + 1] = specName end
    -- Vendor-side standings are reported separately from client item restrictions.
    local rep, rs = entry.rep, entry.rs
    if not rep and entry.vendorStanding then
        local side = UnitFactionGroup and UnitFactionGroup("player")
        rep = side == "Alliance" and 2586 or side == "Horde" and 2587 or nil
        rs = entry.vendorStanding
    end
    if rep then
        local faction
        local data = C_Reputation and C_Reputation.GetFactionDataByID and C_Reputation.GetFactionDataByID(rep)
        if data then faction = data.name elseif GetFactionInfoByID then faction = (GetFactionInfoByID(rep)) end
        local standing = rs and _G["FACTION_STANDING_LABEL" .. (rs + 1)] -- standings are 0-based
        if faction then
            local text = standing and (faction .. " (" .. standing .. ")") or faction
            parts[#parts + 1] = entry.rep and text or (L["Vendor"] .. " " .. text .. " ?")
        end
    end
    return #parts > 0 and table.concat(parts, ", ") or nil
end
function R.IsCamp(name) return name ~= nil and TB.CAMP_OBJECTS ~= nil and TB.CAMP_OBJECTS[name] == true end

local SLOT_OF = {
    INVTYPE_HEAD = "HEAD", INVTYPE_NECK = "NECK", INVTYPE_SHOULDER = "SHOULDER", INVTYPE_CLOAK = "BACK",
    INVTYPE_CHEST = "CHEST", INVTYPE_ROBE = "CHEST", INVTYPE_BODY = "SHIRT", INVTYPE_TABARD = "TABARD",
    INVTYPE_WRIST = "WRIST", INVTYPE_HAND = "HANDS", INVTYPE_WAIST = "WAIST", INVTYPE_LEGS = "LEGS",
    INVTYPE_FEET = "FEET", INVTYPE_FINGER = "FINGER", INVTYPE_TRINKET = "TRINKET",
    INVTYPE_WEAPON = "WEAPON", INVTYPE_2HWEAPON = "WEAPON", INVTYPE_WEAPONMAINHAND = "WEAPON",
    INVTYPE_WEAPONOFFHAND = "OFF HAND", INVTYPE_SHIELD = "OFF HAND", INVTYPE_HOLDABLE = "OFF HAND",
    INVTYPE_RANGED = "RANGED", INVTYPE_RANGEDRIGHT = "RANGED", INVTYPE_THROWN = "RANGED", INVTYPE_AMMO = "RANGED",
    INVTYPE_BAG = "BAG", INVTYPE_QUIVER = "BAG",
}
local outputSlots = {}
function R.Slot(recipe)
    local id = recipe and recipe.out
    if not id then return "CREATED" end
    if outputSlots[id] then return outputSlots[id] end
    local equip = select(4, C_Item.GetItemInfoInstant(id))
    if equip == nil then return "CREATED" end
    outputSlots[id] = SLOT_OF[equip] or "CREATED"
    return outputSlots[id]
end

----------------------------------------------------------------------
-- List model of the CRAFT page
----------------------------------------------------------------------
local function Sorter(key, skillOf)
    local function chain(...)
        local keys = { ... }
        for i, f in ipairs(keys) do -- each key once per recipe and call, not once per comparison
            local cache = {}
            keys[i] = function(r)
                local v = cache[r]
                if v == nil then v = f(r) cache[r] = v end
                return v
            end
        end
        return function(a, b)
            for _, f in ipairs(keys) do
                local va, vb = f(a), f(b)
                if va ~= vb then return va > vb end
            end
            if a.name ~= b.name then return tostring(a.name) < tostring(b.name) end
            return a.id < b.id
        end
    end
    local difficulty = function(r)
        local skill = skillOf(r)
        return 4 - (R.CanSkillUp(r, skill) and R.Band(r, skill) or 4)
    end
    -- the shown (125) value leads; the yellow threshold stands in where no rank is known (player, 2026-11-16)
    local required = function(r)
        local levels = TB.SKILL_LEVELS and TB.SKILL_LEVELS[r.id]
        return R.RequiredRank(r) or (levels and levels[1]) or 0
    end
    if key == "NAME" then return chain() end
    if key == "PROFIT" then
        return chain(function(r)
            local p = TB.Auction and TB.Auction.Profit and TB.Auction.Profit(r)
            return p and tonumber(p.profit) or -math.huge
        end, difficulty)
    end
    if key == "LVL" or key == "ITEMLVL" or key == "QUALITY" then
        -- All three sort keys come from one client call. Retry missing items on the next sort.
        local qualities, levels, requiredLevels = {}, {}, {}
        local function value(field, id)
            if not id then return 0 end
            if not field[id] then
                local _, _, q, ilvl, lvl = C_Item.GetItemInfo(id)
                qualities[id], levels[id], requiredLevels[id] = tonumber(q) or 0, tonumber(ilvl) or 0, tonumber(lvl) or 0
            end
            return field[id]
        end
        local function level(r) return value(requiredLevels, r.out) end
        local function itemLevel(r) return value(levels, r.out) end
        local function quality(r) return value(qualities, r.out) end
        if key == "LVL" then return chain(level, itemLevel, difficulty) end
        if key == "ITEMLVL" then return chain(itemLevel, level, difficulty) end
        return chain(quality, level, itemLevel, difficulty)
    end
    return chain(required, difficulty)
end

-- Order catalogue projections like the default Craft list, using scanned
-- difficulty and learned state where a character has the recipe.
function R.SortDefault(rows)
    local known, recipes = KnownProfessions(), Indexes()
    local compare = Sorter("SORT", function(r) return known[r.prof] and known[r.prof].rank or 0 end)
    table.sort(rows, function(a,b) return compare(recipes[a.id] or a, recipes[b.id] or b) end)
end

-- Search also finds recipes by a material's name (OneForAll idea); uncached names join once ITEMS_LOADED repaints.
local itemPlaceholder = L["Item %d"]
local materialNames = {}
local function SearchMatch(recipe, search, materials)
    if string.lower(tostring(recipe.name)):find(search, 1, true)
        or string.lower(tostring(recipe.category)):find(search, 1, true) then return true end
    for _, reagent in ipairs(recipe.reagents or {}) do
        local id = reagent.id
        if materials[id] == nil then
            local name = materialNames[id]
            if not name then
                local value = TB.ItemName(id)
                if value ~= string.format(itemPlaceholder, id) then
                    name = string.lower(value)
                    materialNames[id] = name
                end
            end
            materials[id] = name ~= nil and name:find(search, 1, true) ~= nil
        end
        if materials[id] then return true end
    end
    return false
end

-- Keep the empty Favorites view cheap. During a search use the same scans and catalogue fallbacks as the cards.
local function SearchProfessions(search, materials)
    local matches, seen = {}, {}
    for _, profession in ipairs(R.Professions()) do
        for _, recipe in ipairs(R.Get(profession.key)) do
            if not seen[recipe.id] and SearchMatch(recipe, search, materials) then
                seen[recipe.id] = true
                matches[#matches + 1] = recipe
            end
        end
    end
    return matches
end

local function CollapseKey(key, id) return tostring(key) .. ":" .. tostring(id) end

-- Favorites groups by profession in sidebar order. Individual professions use Blizzard's category hierarchy.
local function Grouped(key, recipes, compare, ignoreCollapsed, withHeaders)
    local groups, groupList = {}, {}
    if key == FAV then
        for order, profession in ipairs(R.Professions()) do
            groups[profession.key] = { id = profession.key, name = profession.name, order = order, recipes = {} }
        end
    end
    for _, recipe in ipairs(recipes) do
        local id = key == FAV and recipe.prof or recipe.categoryID or tostring(recipe.category or L["Recipes"])
        local group = groups[id]
        if not group then
            local node = type(id) == "number" and CategoryInfo(id)
            group = { id = id, name = node and node.name or tostring(recipe.category or L["Recipes"]),
                order = node and node.order, parent = node and node.parent, recipes = {} }
            groups[id] = group
        end
        if #group.recipes == 0 then groupList[#groupList + 1] = group end
        group.recipes[#group.recipes + 1] = recipe
    end
    local function before(a, b)
        if (a.order or 99999) ~= (b.order or 99999) then return (a.order or 99999) < (b.order or 99999) end
        local na, nb = tonumber(a.id), tonumber(b.id)
        if na and nb and na ~= nb then return na < nb end
        if (na ~= nil) ~= (nb ~= nil) then return na ~= nil end
        return tostring(a.name) < tostring(b.name)
    end
    local tops, topList = {}, {}
    for _, group in ipairs(groupList) do
        local parentNode = group.parent and CategoryInfo(group.parent)
        local topKey = parentNode and group.parent or group
        local top = tops[topKey]
        if not top then
            top = parentNode and { id = group.parent, name = parentNode.name, order = parentNode.order, children = {} }
                or { leaf = group, id = group.id, name = group.name, order = group.order }
            tops[topKey] = top
            topList[#topList + 1] = top
        end
        if top.children then top.children[#top.children + 1] = group end
    end
    table.sort(topList, before)
    local items, collapsed = {}, TB.db.collapsed or {}
    local function add(group)
        local isCollapsed = not ignoreCollapsed and collapsed[CollapseKey(key, group.id)] == true
        if withHeaders then
            items[#items + 1] = { kind = "header", id = group.id, name = group.name, count = #group.recipes,
                collapsed = isCollapsed }
        end
        if isCollapsed then return end
        table.sort(group.recipes, compare)
        for _, recipe in ipairs(group.recipes) do items[#items + 1] = { kind = "recipe", recipe = recipe } end
    end
    for _, top in ipairs(topList) do
        if top.children then
            table.sort(top.children, before)
            for _, group in ipairs(top.children) do add(group) end
        else
            add(top.leaf)
        end
    end
    return items
end

-- Everything the CRAFT page lists for profession `key`. view = TB.db.view (unknown values fall back to the
-- defaults; an unlearned profession always shows ALL without writing the saved filter).
function R.List(key, view, search)
    local known = KnownProfessions()
    local skill = known[key] and known[key].rank or 0
    -- the saved filter only for a scanned list; a catalogue stand-in has no learned rows (LEARNED would be empty)
    local scanned = R.Scanned(key)
    local filter = scanned and ViewValue(view, "filter") or "ALL"
    -- Favorites mixes professions: every recipe is judged by its own profession's skill
    local skillOf = key == FAV and function(r) return known[r.prof] and known[r.prof].rank or 0 end or function() return skill end
    local show, grouping, sortKey = ViewValue(view, "show"), ViewValue(view, "grouping"), ViewValue(view, "sort")
    local reverse = ViewValue(view, "reverse")
    search = string.lower(TB.Trim and TB.Trim(search or "") or tostring(search or ""))
    -- the SLOT and SHOW menus list only what this profession's recipes have: their slots, the
    -- origins and Campfire; the state filters (skill-up, have mats, alts) always
    local base, slots, learnedCount, unlearnedCount, names = {}, { SLOTS = true }, 0, 0, {}
    local shows = { FILTER = true, SKILLUP = true, HAVEMATS = true, ALTS = true }
    local faction = ({ Alliance = 1, Horde = 2 })[UnitFactionGroup and UnitFactionGroup("player") or ""]
    local global = key == FAV and search ~= ""
    local materials, seasonal = {}, {}
    local candidates = global and SearchProfessions(search, materials) or R.Get(key)
    for _, recipe in ipairs(candidates) do
        local fa = TB.CATALOG and TB.CATALOG[recipe.id] and TB.CATALOG[recipe.id].fa
        -- the scan lists the other faction's unlearned recipes too: hidden as in CatalogList (a learned one stays)
        if not IsSeasonal(recipe, seasonal) and not (recipe.learned == false and faction and fa and fa ~= faction) then
            base[#base + 1] = recipe
            slots[R.Slot(recipe)] = true
            shows[R.Origin(recipe) or "TRAINER"] = true
            if R.IsCamp(R.Focus(recipe)) then shows.CAMPFIRE = true end
            if recipe.learned == false then unlearnedCount = unlearnedCount + 1 else learnedCount = learnedCount + 1 end
            names[#names + 1] = tostring(recipe.name) -- the page measures each in its font (list width fit)
        end
    end
    local slot = ViewValue(view, "slot")
    -- A global query may have no matches for a selected filter. Keep it active and available to clear.
    if global then slots[slot], shows[show] = true, true end
    if not slots[slot] then slot = "SLOTS" end -- effective only, never written
    if not shows[show] then show = "FILTER" end -- likewise
    local recipes = {}
    for _, recipe in ipairs(base) do
        local learned = recipe.learned ~= false
        local ok = (filter == "ALL" or (filter == "LEARNED") == learned)
            and (global or search == "" or SearchMatch(recipe, search, materials))
            and (slot == "SLOTS" or R.Slot(recipe) == slot)
        if ok and show ~= "FILTER" then
            if show == "SKILLUP" then ok = R.CanSkillUp(recipe, skillOf(recipe))
            elseif show == "HAVEMATS" then ok = R.Craftable(recipe) > 0
            elseif show == "CAMPFIRE" then ok = R.IsCamp(R.Focus(recipe))
            elseif show == "ALTS" then ok = recipe.learned == false and #R.AltsKnowing(recipe.id) > 0
            else ok = R.Origin(recipe) == show end
        end
        if ok then recipes[#recipes + 1] = recipe end
    end
    local forward = Sorter(sortKey, skillOf)
    local compare = reverse and function(a, b) return forward(b, a) end or forward
    local items
    if grouping == "GROUPED" then
        -- a search or filter hit inside a collapsed category must stay visible
        items = Grouped(key, recipes, compare, search ~= "" or show ~= "FILTER" or slot ~= "SLOTS", true)
    else
        table.sort(recipes, compare)
        items = {}
        for i, recipe in ipairs(recipes) do items[i] = { kind = "recipe", recipe = recipe } end
    end
    return { items = items, shown = #recipes, learned = learnedCount, unlearned = unlearnedCount, slots = slots, shows = shows,
        names = names, filter = filter, slot = slot, show = show, sort = sortKey, grouping = grouping, reverse = reverse,
        scanned = scanned }
end

function R.ToggleCollapsed(key, categoryID)
    local k = CollapseKey(key, categoryID)
    TB.db.collapsed[k] = not TB.db.collapsed[k] or nil
    TB.Send("RECIPES_CHANGED", key) -- the one repaint path of the list
end

----------------------------------------------------------------------
-- Trainer ranks: the trainer window tells the rank of trainer recipes (GetTrainerServiceSkillReq). Read-only:
-- only the services the window lists with the player's own filters (Already Known on shows learned recipes too);
-- the trainer filters are never changed (a Train click must never hit a shifted row).
----------------------------------------------------------------------
local function CaptureTrainerRanks()
    if type(GetNumTrainerServices) ~= "function" or type(GetTrainerServiceSkillReq) ~= "function" then return end
    -- a class trainer's spells share names with recipes (Corruption): their fees are not recipe fees
    if type(IsTradeskillTrainer) == "function" and not IsTradeskillTrainer() then return end
    local found = false
    for index = 1, GetNumTrainerServices() or 0 do
        local name = GetTrainerServiceInfo(index)
        local _, rank = GetTrainerServiceSkillReq(index)
        rank = tonumber(rank)
        local cost = name and type(GetTrainerServiceCost) == "function" and tonumber(GetTrainerServiceCost(index))
        if cost and cost > 0 then TB.db.trainerFees[string.lower(name)] = cost end
        if name and rank and rank > 0 and TB.db.trainerRanks[string.lower(name)] ~= rank then
            TB.db.trainerRanks[string.lower(name)] = rank
            found = true
        end
    end
    if found then
        ClearOrigins()
        TB.Send("RECIPES_CHANGED", TB.char.profession)
    end
end
local trainerOpen = false
local function OnTrainer() TB.Defer("trainerRanks", CaptureTrainerRanks) end -- the list fills a moment later
TB.On("TRAINER_SHOW", function() trainerOpen = true; OnTrainer(); TB.Send("TRAINER_CHANGED") end)
TB.On("TRAINER_UPDATE", function() OnTrainer(); TB.Send("TRAINER_CHANGED") end)
TB.On("TRAINER_CLOSED", function() trainerOpen = false; TB.Send("TRAINER_CHANGED") end)

----------------------------------------------------------------------
-- LEARN button: buys a recipe from the open trainer window. The service is found by name in the list
-- the trainer shows with the player's own filters (never changed) and bought right after the lookup, so the index is
-- the row the player sees; only "available" services whose cost the player can pay.
----------------------------------------------------------------------
local function TrainerService(name)
    if not trainerOpen or type(GetNumTrainerServices) ~= "function" or type(GetTrainerServiceInfo) ~= "function" then return nil end
    local want = string.lower(name or "")
    if want == "" then return nil end
    for index = 1, GetNumTrainerServices() or 0 do
        local serviceName, serviceType = GetTrainerServiceInfo(index)
        if serviceName and string.lower(serviceName) == want then return index, serviceType end
    end
end

-- recipe (or nil) and its name -> canLearn, reason, index
function R.LearnState(recipe, name)
    name = recipe and recipe.name or name
    if recipe and recipe.learned ~= false then return false, L["You already know this recipe."] end
    if not trainerOpen then return false, L["Open the trainer window to learn this recipe."] end
    local index, serviceType = TrainerService(name)
    if not index then return false, L["This trainer does not teach this recipe."] end
    if serviceType == "used" then return false, L["You already know this recipe."] end
    if serviceType ~= "available" then return false, L["You cannot learn this recipe yet."] end
    local cost = type(GetTrainerServiceCost) == "function" and GetTrainerServiceCost(index) or 0
    if (tonumber(cost) or 0) > (GetMoney and GetMoney() or 0) then return false, L["Not enough money."] end
    return true, nil, index
end

function R.Learn(recipe, name)
    local ok, reason, index = R.LearnState(recipe, name)
    if ok and type(BuyTrainerService) == "function" then BuyTrainerService(index) end
    return ok, reason
end

function R.IsTrainerOpen() return trainerOpen end

-- Row LEARN colour: "RED" skill too low (always), "GREEN" the open trainer sells it now, "YELLOW"
-- learnable by skill but not here (other trainer, no trainer window, or not affordable).
function R.LearnColor(recipe, skill)
    local required = R.RequiredRank(recipe)
    if not required and TB.GUIDES then
        -- the leveling guides carry "learn at" for their recipes (Bolt of Runecloth: trainer at 210)
        for _, guide in pairs(TB.GUIDES) do
            for _, step in ipairs(guide.steps or {}) do
                if step.spell == recipe.id and step.learnAt then required = step.learnAt break end
            end
            if required then break end
        end
    end
    if not required then
        -- shortcut: no learn rank known (the client tables carry none for trainer recipes: SkillLineAbility
        -- MinSkillLineRank is 1; ranks come from items, trainers seen, or the guides). 88 known trainer ranks lie a median
        -- 20 below yellow (0-25 mostly), the rule FPM and the guide routes use. Upgrade when a rank table exists.
        local levels = TB.SKILL_LEVELS and TB.SKILL_LEVELS[recipe.id]
        required = levels and levels[1] and levels[1] - 20
    end
    if required and (tonumber(skill) or 0) < required then return "RED" end
    if R.LearnState(recipe) then return "GREEN" end
    return "YELLOW"
end

TB.On("SKILL_LINES_CHANGED", Invalidate) -- a learned or abandoned profession changes the makers

local function CatalogReagents(spell)
    local list, re = {}, TB.CATALOG and TB.CATALOG[spell] and TB.CATALOG[spell].re or {}
    for i = 1, #re - 1, 2 do list[#list + 1] = { id = re[i], count = re[i + 1] } end
    return list
end

local function SameReagents(a, b)
    if #a ~= #b then return false end
    local want = {}
    for _, r in ipairs(a) do want[r.id] = r.count end
    for _, r in ipairs(b) do if want[r.id] ~= r.count then return false end end
    return true
end

-- Reagents of a recipe (object) or spell id: a scanned recipe carries its live list; the catalogue's list is
-- replaced by a live-read correction (TB.db.reagentFix) when Forever changed the recipe.
function R.Reagents(recipe)
    if type(recipe) == "table" and recipe.reagents and #recipe.reagents > 0 then return recipe.reagents end
    local spell = type(recipe) == "table" and recipe.id or tonumber(recipe)
    local fix = spell and TB.db and TB.db.reagentFix and TB.db.reagentFix[spell]
    return fix or CatalogReagents(spell)
end

-- After a live scan: corrections against the catalogue and this character's known recipes for the alt snapshot.
function R.RecordScan(key, list)
    local fixes, known = TB.db.reagentFix, {}
    for _, recipe in ipairs(list) do
        local entry = TB.CATALOG and TB.CATALOG[recipe.id]
        if entry and entry.re and #recipe.reagents > 0 then
            fixes[recipe.id] = not SameReagents(recipe.reagents, CatalogReagents(recipe.id)) and recipe.reagents or nil
        end
        if recipe.learned ~= false then known[recipe.id] = true end
    end
    local id = TB.CharID()
    local alt = TB.db.alts[id] or {}
    TB.db.alts[id] = alt
    alt.name, alt.realm = UnitName("player"), GetRealmName and GetRealmName() or nil
    alt.class = UnitClass and select(2, UnitClass("player")) or nil
    alt.faction = UnitFactionGroup and UnitFactionGroup("player") or nil
    alt.profs = alt.profs or {}
    alt.profs[key] = known
    local learnedProfs = KnownProfessions()
    for prof in pairs(alt.profs) do if not learnedProfs[prof] then alt.profs[prof] = nil end end -- abandoned
end

-- Names of the other characters (account-wide snapshots) that know the recipe.
function R.AltsKnowing(recipeID)
    local names, me = {}, TB.CharID()
    for id, alt in pairs(TB.db.alts or {}) do
        if id ~= me then
            for _, set in pairs(alt.profs or {}) do
                if set[recipeID] then names[#names + 1] = tostring(alt.name or id) break end
            end
        end
    end
    table.sort(names)
    return names
end

-- Chance of a skill point per craft (orange 1, gray 0, else (gray - skill) / (gray - yellow)); nil without data.
function R.SkillUpChance(recipe, skill)
    local yellow, _, gray = Thresholds(recipe)
    if not yellow then return nil end
    skill = tonumber(skill) or R.Skill(recipe.prof)
    if skill < yellow then return 1 end
    if skill >= gray or gray <= yellow then return 0 end
    return (gray - skill) / (gray - yellow)
end

-- Tools the recipe needs (not consumed) that are not in the bags: { { cat, name, items } }; empty = ready.
function R.MissingTools(recipe)
    local missing = {}
    for _, cat in ipairs(recipe and TB.RECIPE_TOOLS and TB.RECIPE_TOOLS[recipe.id] or {}) do
        -- a negative entry is one specific item (-4471 Flint and Tinder)
        local info = TB.TOOL_CATS and TB.TOOL_CATS[cat] or (cat < 0 and { name = TB.ItemName(-cat), items = { -cat } }) or {}
        local owned = false
        for _, item in ipairs(info.items or {}) do
            if Count(item) > 0 then owned = true break end
        end
        if not owned then missing[#missing + 1] = { cat = cat, name = info.name or tostring(cat), items = info.items or {} } end
    end
    return missing
end

-- Seconds until a cooldown recipe can be crafted again (0 = ready); nil for recipes without a cooldown.
function R.CooldownLeft(recipe)
    if not (recipe and TB.CRAFT_COOLDOWN and TB.CRAFT_COOLDOWN[recipe.id]) then return nil end
    local api = C_TradeSkillUI and C_TradeSkillUI.GetRecipeCooldown
    if not api then return 0 end
    local ok, left = pcall(api, recipe.id)
    if not ok or (issecretvalue and issecretvalue(left)) then return 0 end
    return math.max(0, tonumber(left) or 0)
end

-- Trainer points of a profession for the player's faction (every trainer line of its recipes), built once.
local trainerPoints = {}
local function ProfessionTrainerPoints(prof)
    if trainerPoints[prof] then return trainerPoints[prof] end
    local points, seen, profession = {}, {}, TB.PROFESSION_BY_KEY and TB.PROFESSION_BY_KEY[prof]
    for spell, entry in pairs(profession and TB.CATALOG or {}) do
        if entry.line == profession.line and not (TB.RECIPE_ORIGINS and TB.RECIPE_ORIGINS[spell]) then -- no quest givers
            for _, text in ipairs(R.TrainerLocations({ id = spell })) do
                if not seen[text] then
                    seen[text] = true
                    for _, point in ipairs(R.TargetPoints({ id = spell }, text) or EMPTY_SOURCE) do
                        points[#points + 1] = { m = point.m, x = point.x, y = point.y, label = text }
                    end
                end
            end
        end
    end
    trainerPoints[prof] = points
    return points
end

-- Map targets of LEARN / Nearest Source: the recipe's own lines; a recipe learned with the profession (SKILL_LEVELS[3]
-- == 1, Apprentice rank) without lines comes from any trainer of its profession -> targets, professionTrainer
function R.LearnTargets(recipe)
    local targets = R.PinTargets(recipe, "learn")
    local levels = recipe and TB.SKILL_LEVELS and TB.SKILL_LEVELS[recipe.id]
    if #targets == 0 and levels and levels[3] == 1 and recipe.prof and R.Origin(recipe) == "TRAINER" then
        return ProfessionTrainerPoints(recipe.prof), true
    end
    return targets, false
end

-- The next rank to train: the first TB.PROFESSION_RANKS entry above the current cap, with .ready (skill and level
-- reached) and .nearest = { name, zone, map, x, y } trainer of this profession; nil at the last rank.
-- Rank teachers combine the Helper list with additional Forever profession trainer records.
-- Nearest trainer per profession and rank (rank.tr names the rank's teachers per faction; none: any trainer of the
-- profession), cached for the current map (detail repaints call NextRank on every paint).
local nearestCache = {}
TB.On("ZONE_CHANGED_NEW_AREA", function() nearestCache = {} end)
TB.On("PLAYER_ENTERING_WORLD", function() nearestCache = {} end)
local function NearestTrainer(prof, rank)
    local map = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player") or 0
    local key = prof .. ":" .. tostring(rank and rank.name)
    local hit = nearestCache[key]
    if hit and hit.map == map then return hit.nearest end
    local nearest
    local points = ProfessionTrainerPoints(prof)
    local faction = FACTION_CODE[UnitFactionGroup and UnitFactionGroup("player") or ""]
    local names = rank and type(rank.tr) == "table" and faction and rank.tr[faction]
    if type(names) == "table" and #names > 0 then
        local teaches, filtered = {}, {}
        for _, name in ipairs(names) do teaches[name] = true end
        for _, point in ipairs(points) do
            if teaches[tostring(point.label):match("^(.-) %- ") or point.label] then filtered[#filtered + 1] = point end
        end
        if #filtered > 0 then points = filtered end
    end
    local point = TB.MapPins and TB.MapPins.Nearest(points)
    if point then
        local name, zone = tostring(point.label):match("^(.-) %- (.+)$")
        nearest = { name = name or point.label, zone = zone, map = point.m, x = point.x, y = point.y }
    end
    nearestCache[key] = { map = map, nearest = nearest }
    return nearest
end

function R.NextRank(prof)
    local ranks = TB.PROFESSION_RANKS and TB.PROFESSION_RANKS[prof]
    if not ranks then return nil end
    local skill, cap = R.Skill(prof)
    for _, rank in ipairs(ranks) do
        if (rank.cap or 0) > cap then
            local result = {}
            for k, v in pairs(rank) do result[k] = v end
            local level = UnitLevel and UnitLevel("player") or 0
            result.ready = skill >= (rank.skill or 0) and level >= (rank.level or 0)
            result.cost = R.RankCost(prof, rank)
            result.nearest = NearestTrainer(prof, rank)
            return result
        end
    end
end

local sourceCache = {}
TB.On("ZONE_CHANGED_NEW_AREA", function() sourceCache = {} end)
TB.On("PLAYER_ENTERING_WORLD", function() sourceCache = {} end)
function R.NearestSource(recipe)
    if not recipe then return nil end
    local map = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player") or 0
    local hit = sourceCache[recipe.id]
    if hit and hit.map == map then return hit.label or nil end
    local point = TB.MapPins and TB.MapPins.Nearest((R.LearnTargets(recipe)))
    sourceCache[recipe.id] = { map = map, label = point and point.label or false }
    return point and point.label or nil
end

-- Copper a trainer asks for the recipe: the fee seen at a trainer (reputation discounts included) wins for trainer
-- recipes, else ForeverDB's list fee (RECIPE_TRAINER_FEES, generated only where Forever's trainer list
-- Data/TrainerFees.lua is empty or a known copy error), else that list, so a route prices recipes before the first visit.
function R.TrainerFee(recipe)
    if not recipe then return nil end
    local seen = R.Origin(recipe) == "TRAINER" and recipe.name and TB.db.trainerFees[string.lower(recipe.name)]
    return seen or (TB.RECIPE_TRAINER_FEES and TB.RECIPE_TRAINER_FEES[recipe.id])
        or (TB.TRAINER_FEES and TB.TRAINER_FEES[recipe.id]) or nil
end

-- Copper for a profession rank: a fee seen at a trainer wins ("<Rank> <Profession>", e.g. "journeyman tailoring"),
-- then Forever's trainer list (RANK_FEES, list price), then PROFESSION_RANKS (fallback list prices and books).
-- shortcut: the seen-fee key assumes the trainer lists the rank as "<Rank> <Profession>"; verify live at a trainer.
function R.RankCost(prof, rank)
    if not rank then return nil end
    local seen = rank.name and TB.db.trainerFees
        and TB.db.trainerFees[string.lower(rank.name .. " " .. (TB.ProfessionName and TB.ProfessionName(prof) or ""))]
    local listed = TB.RANK_FEES and TB.RANK_FEES[prof] and rank.name and TB.RANK_FEES[prof][rank.name]
    -- a listed 0 (Cooking/First Aid Expert/Artisan come from books) does not hide PROFESSION_RANKS' book cost
    return seen or (listed and listed > 0 and listed) or rank.cost
end

-- Merchant's Favor cost (or true when the amount is unknown); nil when the recipe is not bought with Favor.
function R.IsFavor(recipe)
    return recipe and TB.FAVOR_RECIPES and TB.FAVOR_RECIPES[recipe.id] or nil
end

function R.IsFavorite(id) return TB.char.favorites[tonumber(id) or 0] == true end
function R.ToggleFavorite(id)
    id = tonumber(id)
    if not id then return end
    TB.char.favorites[id] = not TB.char.favorites[id] or nil
    TB.Send("RECIPES_CHANGED", TB.char.profession)
end

local function Zone(map)
    local info = map and C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(map)
    return info and info.name or ""
end

-- Where a material comes from, as plain lines: made with a profession, vendors of the player's faction, drops,
-- gathering places with their zones, skinned-from mobs, disenchanting, containers (TB.REAGENT_SOURCES, generated data),
-- else for fish the fishing zones of Data/Fishing.lua.
function R.ReagentSources(itemID)
    itemID = tonumber(itemID) or 0
    local lines, src = {}, TB.REAGENT_SOURCES and TB.REAGENT_SOURCES[itemID]
    local maker = R.MakerOf(itemID)
    local made = maker and maker.prof or src and src.made
    if made then lines[#lines + 1] = string.format(L["Made with %s"], TB.ProfessionName and TB.ProfessionName(made) or made) end
    src = src or EMPTY_SOURCE
    local faction = FACTION_CODE[UnitFactionGroup and UnitFactionGroup("player") or ""]
    -- generated entries are positional: vendors {npc, name, map, x, y, side}, mobs {npc, name, map, x, y}
    for _, v in ipairs(src.v or EMPTY_SOURCE) do
        local side = v[6] or v.fac
        if not side or not faction or side == faction then
            lines[#lines + 1] = string.format(L["Vendor: %s - %s"], tostring(v[2] or v.name), Zone(v[3] or v.map))
        end
    end
    for _, m in ipairs(src.m or EMPTY_SOURCE) do
        lines[#lines + 1] = string.format(L["Drop: %s - %s"], tostring(m[2] or m.name), Zone(m[3] or m.map))
    end
    local side = faction == "A" and "alliance" or faction == "H" and "horde" or nil -- unknown faction: every spot
    local blocked = {}
    if side and (src.fish or src.fishingZones) then
        for _, spot in ipairs(TB.FISHING and TB.FISHING.spots or EMPTY_SOURCE) do
            if spot.name and spot.faction and spot.faction ~= side then blocked[spot.name] = true end
        end
    end
    local gathered = src.fish and L["Fishing: %s"] or L["Gathered: %s"]
    local zones, nodes = {}, {}
    for _, map in ipairs(src.oz or EMPTY_SOURCE) do zones[#zones + 1] = Zone(map) end
    for i, place in ipairs(src.o or EMPTY_SOURCE) do -- os = skill each node needs (0 unknown)
        local need = src.os and tonumber(src.os[i]) or 0
        if not src.fish or not blocked[place] then
            nodes[#nodes + 1] = need > 0 and (place .. " (" .. need .. ")") or place
        end
    end
    if #nodes > 0 and #zones > 0 then -- oz = zones of every node in o: one line
        lines[#lines + 1] = string.format(gathered, table.concat(nodes, ", ") .. " - " .. table.concat(zones, ", "))
    else
        for _, place in ipairs(nodes) do lines[#lines + 1] = string.format(gathered, place) end
    end
    for _, zone in ipairs(src.fishingZones or EMPTY_SOURCE) do
        if not blocked[zone] then lines[#lines + 1] = string.format(L["Fishing: %s"], zone) end
    end
    for _, m in ipairs(src.sk or EMPTY_SOURCE) do
        lines[#lines + 1] = string.format(L["Skinned: %s - %s"], tostring(m[2]), Zone(m[3]))
    end
    if src.de then lines[#lines + 1] = string.format(L["Disenchanting: item level %d-%d"], src.de[1], src.de[2]) end
    if src.ci then lines[#lines + 1] = string.format(L["Found in: %s"], src.ci) end
    if (src.fish and #nodes == 0) or (not src.fish and not src.o) then -- fish the data lists by mob drops only: the 3 zones with the largest catch share
        local best, order = {}, {}
        for _, spot in ipairs(TB.FISHING and TB.FISHING.spots or EMPTY_SOURCE) do
            local zone = (not spot.faction or not side or spot.faction == side) and spot.name and spot.name:match("^[^:]+")
            for _, fish in ipairs(spot.fish or EMPTY_SOURCE) do
                if zone and fish[1] == itemID and (best[zone] or 0) < fish[2] then best[zone] = fish[2] end
            end
        end
        for zone in pairs(best) do order[#order + 1] = zone end
        table.sort(order, function(a, b) if best[a] ~= best[b] then return best[a] > best[b] end return a < b end)
        for i = 1, min(3, #order) do lines[#lines + 1] = string.format(L["Fishing: %s"], order[i]) end
    end
    return lines
end

-- Dungeon bosses that drop a recipe's teaching item, as plain lines.
function R.BossDrops(teachItemID)
    local lines = {}
    for _, boss in ipairs(TB.RECIPE_BOSS_DROPS and TB.RECIPE_BOSS_DROPS[tonumber(teachItemID) or 0] or EMPTY_SOURCE) do
        lines[#lines + 1] = string.format(L["Boss: %s - %s"], tostring(boss[2] or boss.name), tostring(boss[3] or boss.zone or ""))
    end
    return lines
end

-- Made by Kirchlive  Beta push not for Share or Curseforge
