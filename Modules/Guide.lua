local TB = Toolbox
local L = TB.L

TB.Guide = {}
local Guide = TB.Guide

Guide.BAND_LABEL = { L["GUARANTEED"], L["LIKELY"], L["POSSIBLE"], L["NO SKILL-UP"] }
local BAND_LABEL = Guide.BAND_LABEL

function Guide.Route(key)
    return TB.GUIDES[key]
end

-- The step's recipe as the recipe list knows it (cache, trainer ranks), else a stub with its id and name.
function Guide.StepRecipe(step)
    local R = TB.Recipes
    local recipe = R and R.Find and R.Find(step.spell)
    if recipe then return recipe end
    local name = C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(step.spell)
    return { id = step.spell, name = name, prof = step.prof }
end

-- First step whose range holds the skill, else the next one ahead. Gathering bands only with includeGather. A missing
-- BOP tool's craft step is current from its skill on (it sits right before the step that needs it); rank steps are notes.
function Guide.CurrentStep(key, skill, includeGather, steps)
    steps = steps or Guide.Steps(key, skill)
    if not steps then return end
    skill = math.max(1, tonumber(skill) or 1)
    for pass = 1, 2 do
        for index, step in ipairs(steps) do
            if (includeGather or not step.gather) and step.kind ~= "RANK" then
                local inside = skill >= step.first and (skill < step.last or step.kind == "TOOL")
                if (pass == 1 and inside) or (pass == 2 and skill < step.first) then
                    return step, index
                end
            end
        end
    end
end

-- Band of the step's recipe where the player is or will start it: 1..4, "LOCKED" below its required rank, nil without
-- data (gathering). Returns band, label, r, g, b.
function Guide.StepBand(step, skill)
    local r, g, b = TB.COLORS.muted[1], TB.COLORS.muted[2], TB.COLORS.muted[3]
    if not step.spell then return nil, step.gather and L["GATHERING"] or "", r, g, b end
    local at = math.max(tonumber(skill) or 0, step.first)
    local R = TB.Recipes
    -- the CRAFT list's rank first, the guide's own learnAt only without one (as R.LearnColor; DB refresh 2026-12-13)
    local required = (R and R.RequiredRank and R.RequiredRank(Guide.StepRecipe(step))) or step.learnAt
    if required and at < required then
        r, g, b = TB.GameColor("IMPOSSIBLE")
        return "LOCKED", string.format(L["REQUIRES %d"], required), r, g, b
    end
    local band = R and R.Band and R.Band(Guide.StepRecipe(step), at)
    if not band then return nil, "", r, g, b end
    r, g, b = TB.GameColor(TB.BAND_COLOR[band])
    return band, BAND_LABEL[band], r, g, b
end

-- Expected crafts from the skill to the step's end (rule of the Tailoring source): orange gives a point per craft, from
-- yellow to gray the chance is (gray - skill) / (gray - yellow); gray gives nothing. Each point from yellow to gray takes a
-- geometric number of attempts (variance (1 - p) / p^2). Returns mean, variance; variance nil = no thresholds (the
-- step's own estimate, scaled to the part left). A TOOL step is one craft.
local Z90 = 1.2816 -- one-sided 90 % quantile of the normal distribution
local function Stats(step, skill)
    if step.gather or not step.spell then return 0, 0 end
    if step.kind == "TOOL" then return 1, 0 end
    local from = math.max(step.first, tonumber(skill) or 0)
    if from >= step.last then return 0, 0 end
    local levels = TB.SKILL_LEVELS[step.spell]
    if not levels then return (step.crafts or 0) * (step.last - from) / math.max(1, step.last - step.first), nil end
    local yellow, gray, total, variance = levels[1], levels[2], 0, 0
    for s = from, step.last - 1 do
        if s < yellow then
            total = total + 1
        elseif s < gray then
            local p = (gray - s) / (gray - yellow)
            total = total + 1 / p
            variance = variance + (1 - p) / (p * p)
        end
    end
    return total, variance
end

function Guide.CraftsLeft(step, skill, safe)
    local mean, variance = Stats(step, skill)
    if variance == nil then return math.ceil(mean * (safe and 1.15 or 1) - 1e-9) end
    if safe then mean = mean + Z90 * math.sqrt(variance) end
    return math.ceil(mean - 1e-9)
end

function Guide.SafeCrafts(steps, skill)
    local stats, sum = {}, 0
    for i, step in ipairs(steps) do
        local mean, variance = Stats(step, skill)
        stats[i] = { mean, variance }
        sum = sum + (variance or 0)
    end
    local buffer, counts = Z90 * math.sqrt(sum), {}
    for i, step in ipairs(steps) do
        local mean, variance = stats[i][1], stats[i][2]
        if variance == nil then
            counts[step] = math.ceil(mean * 1.15 - 1e-9)
        else
            counts[step] = math.ceil(mean + (sum > 0 and buffer * variance / sum or 0) - 1e-9)
        end
    end
    return counts
end

-- Items a recipe can make but that are bought or gathered as they are, never expanded into their reagents: the leather
-- conversions (Light <- Ruined Leather Scraps, Medium <- Light, Heavy <- Medium, Thick <- Heavy, Rugged <- Thick leather;
-- skinned directly) and Cured
-- Rugged Hide (needs Refined Deeprock Salt; the guides buy it). Expanding them turned Thick/Rugged Leather into tens of
-- thousands of Light Leather (fork F5, 2026-11-19). shortcut: hand-kept list; extend when a guide lists another one.
local RAW = { [2318] = true, [2319] = true, [4234] = true, [4304] = true, [8170] = true, [15407] = true }

-- Recipe (same profession, not Season of Discovery) making an item, so intermediates can be expanded: [line][item].
local makers
local function MakerOf(line, item)
    if RAW[item] then return nil end
    if not makers then
        makers = {}
        for spell, entry in pairs(TB.CATALOG or {}) do
            if entry.out and entry.re and not entry.sod then
                makers[entry.line] = makers[entry.line] or {}
                local known = makers[entry.line][entry.out]
                if not known or spell < known then makers[entry.line][entry.out] = spell end
            end
        end
    end
    local spell = makers[line] and makers[line][item]
    return spell and TB.CATALOG[spell], spell
end

-- A recipe's reagents as the catalogue's flat { item, count, ... } list, through TB.Recipes.Reagents so Forever's live
-- corrections (TB.db.reagentFix) price the GUIDE like the CRAFT list (DB refresh 2026-12-13); nil without an entry.
local function Re(spell, entry)
    local list = TB.Recipes and TB.Recipes.Reagents and TB.Recipes.Reagents(spell)
    if not (type(list) == "table" and #list > 0) then return entry and entry.re end
    local flat = {}
    for _, r in ipairs(list) do
        flat[#flat + 1] = r.id
        flat[#flat + 1] = r.count or 1
    end
    return flat
end

-- Direct reagents of a step: { { id, count } } for `all` = the whole step (its estimate) or the crafts still expected
-- (crafts: a count decided by the caller, e.g. the plan-wide 90 % count).
function Guide.StepReagents(step, skill, all, safe, crafts)
    local entry = TB.CATALOG and TB.CATALOG[step.spell]
    local re = Re(step.spell, entry)
    if not (entry and re) then return {} end
    crafts = crafts or (all and (step.crafts or 0) or Guide.CraftsLeft(step, skill, safe))
    local list = {}
    for i = 1, #re, 2 do
        if crafts > 0 then list[#list + 1] = { id = re[i], count = re[i + 1] * crafts } end
    end
    return list
end

-- Seconds the steps' crafts still take, the intermediates made from raw materials (Runecloth ->
-- Bolt of Runecloth) included, at the client's cast times - as the plan has it: an intermediate the plan buys
-- (bought[item], its shopping list) adds no crafts, and what the bags hold is used first.
-- -> seconds, crafts incl. intermediates
function Guide.CraftTime(steps, skill, bought)
    local seconds, count, bags = 0, 0, {}
    bought = bought or {}
    local function cast(spell)
        local info = C_Spell and C_Spell.GetSpellInfo and C_Spell.GetSpellInfo(spell)
        local ms = info and info.castTime
        return (type(ms) == "number" and not (issecretvalue and issecretvalue(ms))) and ms / 1000 or 0
    end
    local function craft(spell, n, line, depth)
        if n <= 0 or depth > 4 then return end
        seconds, count = seconds + n * cast(spell), count + n
        local re = Re(spell, TB.CATALOG[spell])
        for i = 1, re and #re or 0, 2 do
            local id = re[i]
            local maker, makerSpell = MakerOf(line, id)
            if maker and not bought[id] then
                if bags[id] == nil then bags[id] = TB.BagCount and TB.BagCount(id) or 0 end
                local need = re[i + 1] * n
                local have = math.min(bags[id], need)
                bags[id] = bags[id] - have
                craft(makerSpell, math.ceil((need - have) / (tonumber(maker.n) or 1)), line, depth + 1)
            end
        end
    end
    for _, step in ipairs(steps or {}) do
        local entry = step.spell and not step.gather and step.kind ~= "RANK" and TB.CATALOG and TB.CATALOG[step.spell]
        if entry then craft(step.spell, Guide.CraftsLeft(step, skill), entry.line, 0) end
    end
    return seconds, count
end

-- Raw materials of steps; intermediates are covered first by what the steps themselves make, then (countBags) by the
-- bags, the rest is expanded into its reagents (review MODEL-2: kept bolts are not bought again as cloth).
local function Combine(steps, skill, all, countBags, safe, counts)
    local need, consumed, left = {}, {}, {}
    local line
    counts = counts or (safe and not all and Guide.SafeCrafts(steps, skill))
    for _, step in ipairs(steps) do
        local entry = TB.CATALOG and TB.CATALOG[step.spell]
        if entry then
            line = line or entry.line
            local crafts = all and (step.crafts or 0) or Guide.CraftsLeft(step, skill)
            if crafts > 0 and entry.out then left[entry.out] = (left[entry.out] or 0) + crafts * (entry.n or 1) end
            for _, reagent in ipairs(Guide.StepReagents(step, skill, all, safe, counts and counts[step])) do
                local into = MakerOf(entry.line, reagent.id) and consumed or need
                into[reagent.id] = (into[reagent.id] or 0) + reagent.count
            end
        end
    end
    local bagsCounted = {}
    local function Use(id, count, depth)
        if countBags and not bagsCounted[id] then
            bagsCounted[id] = true
            left[id] = (left[id] or 0) + (TB.BagCount and TB.BagCount(id) or 0)
        end
        local take = math.min(count, left[id] or 0)
        left[id] = (left[id] or 0) - take
        count = count - take
        if count <= 0 then return end
        local maker, makerSpell = MakerOf(line, id)
        if not maker or depth > 3 then
            need[id] = (need[id] or 0) + count
            return
        end
        local crafts = count / (maker.n or 1)
        local re = Re(makerSpell, maker)
        for i = 1, #re, 2 do
            local part = re[i]
            if MakerOf(line, part) then
                Use(part, re[i + 1] * crafts, depth + 1)
            else
                need[part] = (need[part] or 0) + re[i + 1] * crafts
            end
        end
    end
    for id, count in pairs(consumed) do Use(id, count, 1) end
    local list = {}
    for id, count in pairs(need) do list[#list + 1] = { id = id, count = math.ceil(count - 1e-9) } end
    return list
end

-- Raw materials of one step (intermediates expanded; bags not counted): the whole step or what is still needed.
function Guide.StepMaterials(step, skill, all)
    return Combine({ step }, skill, all, false)
end

-- Raw materials for the steps fromIndex..toIndex (default: all) not finished at this skill; intermediates in the bags
-- count. Unsorted (the shopping list sorts). Gathering professions get none: their materials are gathered.
-- safe: materials for the 90 % craft count (shopping handover, step detail); default: the expected count (route box).
-- The 90 % counts always come from the whole remaining plan (one shared buffer), also for a single step's range.
function Guide.Materials(key, skill, fromIndex, toIndex, safe)
    local profession, all = TB.PROFESSION_BY_KEY[key], Guide.Steps(key, skill)
    if not all or (profession and profession.gathering) then return {} end
    local steps, plan = {}, {}
    for index = 1, #all do
        if not all[index].gather then
            plan[#plan + 1] = all[index]
            if index >= (fromIndex or 1) and index <= (toIndex or #all) then steps[#steps + 1] = all[index] end
        end
    end
    return Combine(steps, skill, false, true, safe, safe and Guide.SafeCrafts(plan, skill) or nil)
end

-- One step's 90 % craft count inside the whole remaining plan (the page's "materials cover N crafts").
function Guide.SafeCount(key, skill, step, steps)
    local plan = {}
    for _, s in ipairs(steps or Guide.Steps(key, skill) or {}) do
        if not s.gather then plan[#plan + 1] = s end
    end
    return Guide.SafeCrafts(plan, skill)[step] or Guide.CraftsLeft(step, skill, true)
end

local function HasPrices()
    local M = TB.Market
    return M ~= nil and M.Age ~= nil and M.Age() ~= nil
end
function Guide.Mode()
    local chosen = TB.db and TB.db.view and TB.db.view.guideMode
    if chosen == "PRICE" or chosen == "ROUTE" then return chosen end
    return HasPrices() and "PRICE" or "ROUTE"
end

function Guide.SetMode(mode)
    TB.db.view.guideMode = mode == "PRICE" and "PRICE" or "ROUTE"
end

local function OwnsTool(info)
    for _, item in ipairs(info.items or {}) do
        if (TB.BagCount and TB.BagCount(item) or 0) > 0 then return true end
    end
    return false
end

-- A craft step for the first missing BOP tool of the step's recipe that the same profession can make, else nil.
function Guide.ToolStep(step)
    local cats = step.spell and TB.RECIPE_TOOLS and TB.RECIPE_TOOLS[step.spell]
    local entry = cats and TB.CATALOG and TB.CATALOG[step.spell]
    if not entry then return nil end
    for _, cat in ipairs(cats) do
        -- a negative entry names one specific item (-4471 Flint and Tinder), not a tool category
        local info = cat < 0 and { items = { -cat } } or TB.TOOL_CATS and TB.TOOL_CATS[cat]
        if info and not OwnsTool(info) then
            for _, item in ipairs(info.items or {}) do
                local _, spell = MakerOf(entry.line, item)
                if spell and TB.TOOL_BOP and TB.TOOL_BOP[item] then
                    return { kind = "TOOL", spell = spell, tool = item, first = step.first, last = step.first, crafts = 1 }
                end
            end
        end
    end
end

-- Expected crafts over the points a..b-1 of a recipe (skill-up chance per point, floored at 5 %).
local function Expected(spell, a, b)
    local lv = TB.SKILL_LEVELS and TB.SKILL_LEVELS[spell]
    if not (lv and lv[1] and lv[2] and lv[2] > lv[1]) then return math.max(0, b - a) end
    local n = 0
    for s = a, b - 1 do n = n + 1 / math.max(0.05, s < lv[1] and 1 or (lv[2] - s) / (lv[2] - lv[1])) end
    return n
end

-- A priced step cut at skill `at` into the points below and from it (website: step 1-45, rank 75, step 75-94; the FROM
-- SKILL cut). Crafts and economics split by expected crafts; learning (pattern, training, alt) stays on the first part,
-- keep-for-later on the second, uses on the first. -> part below at, part from at
local function SplitStep(step, at)
    local whole = Expected(step.spell, step.first, step.last)
    local r = whole > 0 and Expected(step.spell, step.first, at) / whole or (at - step.first) / math.max(1, step.last - step.first)
    local a, b = {}, {}
    for k, v in pairs(step) do a[k], b[k] = v, v end
    a.last, b.first = at, at
    local crafts = tonumber(step.crafts) or 0
    a.crafts = math.floor(crafts * r + 0.5)
    b.crafts = crafts - a.crafts
    local once = (tonumber(step.patternCost) or 0) + (tonumber(step.trainingCost) or 0)
    if step.cost then
        local run = step.cost - once
        a.cost, b.cost = run * r + once, run * (1 - r)
    end
    for _, f in ipairs({ "ahValue", "vendorValue" }) do
        if step[f] then a[f], b[f] = step[f] * r, step[f] * (1 - r) end
    end
    if step.net then a.net, b.net = (a.ahValue or 0) - (a.cost or 0), (b.ahValue or 0) - (b.cost or 0) end
    b.learn, b.learnAt, b.patternCost, b.trainingCost, b.alt, b.uses = nil, nil, nil, nil, nil, nil
    if step.pattern then b.patternState = "earlier" end -- "pattern: bought earlier"
    a.keep = nil
    return a, b
end
Guide.SplitStep = SplitStep

local function Skill(key)
    if TB.Recipes and TB.Recipes.Skill then return TB.Recipes.Skill(key) end
    return 0, 0
end

-- priced: a precomputed PRICE route to list instead of Guide.PriceRoute (the cooking half of Fishing + Cooking)
function Guide.Steps(key, skill, priced)
    local route = Guide.Route(key)
    if not route then return nil end
    local base = route.steps
    priced = priced or Guide.Mode() == "PRICE" and Guide.PriceRoute(key, skill)
    if priced then base = priced.steps end
    local ranks = TB.PROFESSION_RANKS and TB.PROFESSION_RANKS[key]
    local _, maximum = Skill(key)
    -- the first rank comes with the profession, unless it is not learned yet (its Apprentice fee counts then)
    local list, nextRank = {}, (tonumber(skill) or 0) < 1 and 1 or 2
    local upcoming = TB.Recipes and TB.Recipes.NextRank and TB.Recipes.NextRank(key)
    local function Emit(step)
        while ranks and ranks[nextRank] and (nextRank == 1 or step.last > (ranks[nextRank - 1].cap or 0)) do
            local rank = ranks[nextRank]
            local fee = {} -- the rank with its fee from Recipes.RankCost (seen > Forever list > OneForAll)
            for k, v in pairs(rank) do fee[k] = v end
            if TB.Recipes and TB.Recipes.RankCost then fee.cost = TB.Recipes.RankCost(key, rank) end
            if upcoming and upcoming.name == rank.name then fee.nearest = upcoming.nearest end -- where to train it
            list[#list + 1] = { kind = "RANK", rank = fee, first = math.max(1, rank.skill or 1), last = math.max(1, rank.skill or 1),
                done = (tonumber(maximum) or 0) >= (rank.cap or math.huge) }
            nextRank = nextRank + 1
        end
        if not (step.spell and TB.CRAFT_COOLDOWN and TB.CRAFT_COOLDOWN[step.spell]) then
            local tool = Guide.ToolStep(step)
            if tool then list[#list + 1] = tool end
            list[#list + 1] = step
        end
    end
    for _, step in ipairs(base) do
        -- a priced step running past the cap of the current rank is listed in two parts around its training row
        local idx = nextRank - 1 -- caps ahead: this rank's, then the next ones' (a step may span two)
        while priced and step.crafts and step.spell and ranks and ranks[idx] do
            local cap = ranks[idx].cap
            if cap and step.first < cap and step.last > cap then
                local below, above = SplitStep(step, cap)
                Emit(below)
                step = above
            elseif cap and step.first >= cap then
                -- past this cap already: look at the next one
            else
                break
            end
            idx = idx + 1
        end
        Emit(step)
    end
    return list, priced
end

-- Copper still to spend: rank trainings not done + (PRICE mode) the route's material and learning cost from the skill on.
function Guide.TotalCost(key, skill)
    local steps, priced = Guide.Steps(key, skill)
    local total = 0
    for _, step in ipairs(steps or {}) do
        if step.kind == "RANK" and not step.done then total = total + (step.rank.cost or 0) end
        if priced and step.cost and step.last > (tonumber(skill) or 0) then total = total + step.cost end
    end
    return total
end

local function VendorPrice(id)
    if TB.TOOL_VENDOR and TB.TOOL_VENDOR[id] then return TB.TOOL_VENDOR[id], false end
    local A = TB.Auction
    local listed, single
    if A and A.VendorUnit then listed, single = A.VendorUnit(id) end
    local seen = TB.db and type(TB.db.merchant) == "table" and TB.db.merchant[id]
    -- a price seen at a merchant; limited only when neither that merchant nor the database knows unlimited supply
    -- (a thread seen at a limited-stock merchant is still sold everywhere: Fine Thread, Rune Thread)
    if type(seen) == "table" and seen.p then return seen.p, seen.limited ~= "u" and (not listed or single == true) end
    return listed, single
end

local function Num(v) return type(v) == "number" and not (issecretvalue and issecretvalue(v)) and v or nil end

-- The one buy-source rule (plan, route box, step tiles; the standard route's database rule, 871b3cc GuidePage IsVendor):
-- what a vendor sells in unlimited supply is bought there, even when a thin AH listing is a few copper cheaper (Fine
-- Thread, Yellow Dye, Bleach); a limited single-NPC item (Enchanted Leather, Felcloth) only without an AH price
--. ah: an AH unit price already known (false = none; nil = look it up).
function Guide.BuysFromVendor(id, ah)
    local vendor, limited = VendorPrice(id)
    if not vendor then return false end
    if not limited then return true, vendor end
    if ah == nil and TB.Auction and TB.Auction.UnitPrice then
        local source
        ah, source = TB.Auction.UnitPrice(id)
        if source == "VENDOR" then ah = nil end -- UnitPrice's vendor fallback is not an AH offer
    end
    return not Num(ah), vendor
end

-- the cheapest of: the market book walked for qty units, crafting it, the vendor (thread, vials, flux are cheaper from
-- a vendor even when listed on the AH: audit 2026-11-25), the unit price
local function UnitCost(id, qty)
    local M, A = TB.Market, TB.Auction
    local vendor, limited = VendorPrice(id)
    local best = not limited and vendor or nil
    local craft = Num(A and A.CraftCost and A.CraftCost(id))
    if craft and (not best or craft < best) then best = craft end
    if best and not limited and vendor then return best end -- vendor goods cost the vendor price (BuysFromVendor)
    local deep = qty and qty > 0 and M and M.BuyCost and Num(M.BuyCost(id, qty))
    if deep and (not best or deep / qty < best) then best = deep / qty end
    if not best then best = Num(A and A.UnitPrice and A.UnitPrice(id)) end
    return best or vendor -- a limited vendor as the last resort
end
Guide.UnitCost = UnitCost -- the page prices its material tiles with the planner's own rule

-- Market settings (TB.db.market, lazy defaults from Modules/Market.lua): route mode, time value, selling window.
local function MarketSettings()
    TB.db.market = TB.db.market or {}
    return TB.db.market
end
-- Options of the plan being built (Guide.Plan): from, to, level, sellMode, patterns, stationsOff ...; a missing option
-- falls back to the saved setting (TB.db.market), then to the default.
local cur = {}
local function Opt(name, default)
    local v = cur[name]
    if v == nil then v = MarketSettings()[name] end
    if v == nil then return default end
    return v
end
-- what the route counts back for the crafts: "none" (the default since 2026-12-04: the no-selling route), "vendor" or
-- "ah" (AH share of the measured demand, rest vendor)
local function SellMode() local m = Opt("sellMode", "none") return (m == "ah" or m == "vendor") and m or "none" end
-- No-selling route: share of "fewest materials" against "price (AH + vendor)", 0..1; default 50 %.
local function MatWeight()
    if SellMode() ~= "none" then return 0 end
    return math.max(0, math.min(100, tonumber(Opt("matWeight", 50)) or 50)) / 100
end
-- which unlearned recipes may join: "buyable" (trainer + patterns with a price + quest patterns), "trainer", "vendor"
-- (trainer + vendor/quest patterns), "all" (every pattern, owned or unpriced = free)
local function Patterns() return Opt("patterns", "buyable") end
local function CharLevel() return tonumber(Opt("level")) or (UnitLevel and UnitLevel("player")) or 60 end
function Guide.RouteMode()
    local m = cur.mode or MarketSettings().mode
    return m == "profit" and "profit" or "afk"
end
function Guide.SetRouteMode(mode)
    MarketSettings().mode = mode == "profit" and "profit" or "afk"
end

local RARE_STATIONS = { ["Black Anvil"] = true, ["Black Forge"] = true, ["Icebellow Anvil"] = true, ["Moonwell"] = true,
    ["the Jaedenar Corrupt Moonwell"] = true, ["Sacred Moonstone"] = true }

-- Cost of a teaching item: market or vendor price; nil when it has none (drops, Favor).
local function PatternCost(spell)
    local entry = TB.RECIPE_ITEMS and TB.RECIPE_ITEMS[spell]
    local item = type(entry) == "table" and entry[1] or entry
    if not item then return nil end
    local M = TB.Market
    local price = M and M.Price and M.Price(item)
    if not price and TB.Auction and TB.Auction.UnitPrice then price = TB.Auction.UnitPrice(item) end
    if type(price) == "number" and not (issecretvalue and issecretvalue(price)) then return price, item end
end

local function ToolUsable(item)
    local req = TB.TOOL_REQ and TB.TOOL_REQ[item]
    if not req then return true end
    if (req.level or 0) > CharLevel() then return false end
    if req.prof and (req.skill or 0) > 0 and TB.Recipes and TB.Recipes.Skill then
        return (tonumber((TB.Recipes.Skill(req.prof))) or 0) >= req.skill
    end
    return true
end

local function ToolCost(spell)
    local total, items, prices = 0, {}, {}
    for _, cat in ipairs(TB.RECIPE_TOOLS and TB.RECIPE_TOOLS[spell] or {}) do
        local info = cat < 0 and { items = { -cat } } or TB.TOOL_CATS and TB.TOOL_CATS[cat]
        if info and not OwnsTool(info) then
            local best, bestItem
            for _, item in ipairs(info.items or {}) do
                if not (TB.TOOL_BOP and TB.TOOL_BOP[item]) and ToolUsable(item) then
                    local price = UnitCost(item)
                    if price and (not best or price < best) then best, bestItem = price, item end
                end
            end
            if not best then return nil end
            total, items[#items + 1], prices[bestItem] = total + best, bestItem, best
        end
    end
    return total, items, prices
end

local function VendorSell(item)
    if not (item and C_Item and C_Item.GetItemInfo) then return 0 end
    return Num(select(11, C_Item.GetItemInfo(item))) or 0
end

local function SaleCredit(item, made, crafts, cost, future, mode)
    if not item then return 0, 0, 0 end
    local vendor = VendorSell(item)
    local sell = SellMode()
    if sell == "none" then return 0, 0, vendor end
    local units = math.max(1, crafts * made)
    local keep = math.min(units, future and future[item] or 0)
    local replace = 0
    if keep > 0 then
        local buy = UnitCost(item)
        local v, limited = VendorPrice(item)
        if limited then v = nil end
        replace = keep * 0.9 * math.min(buy or math.huge, v or math.huge)
        if replace == math.huge then replace = 0 end
    end
    local rest = units - keep
    local ah, M = 0, TB.Market
    local net = M and M.SellNet and Num(M.SellNet(item)) -- per unit
    if sell == "ah" and net and net > vendor and M.SoldPerDay and M.Share then
        local window = MarketSettings().waitDays or 3
        ah = math.min(rest, math.floor((Num(M.SoldPerDay(item)) or 0) * (Num(M.Share(item)) or 0.5) * window))
        if (mode or Guide.RouteMode()) == "afk" then net = net * 0.9 end
    end
    local value = (replace + ah * (net or 0) + math.min((rest - ah) * vendor, 0.75 * cost * crafts)) / crafts
    return math.max(0, value), ah, vendor
end

-- Time slicing (Guide.Plan): inside the planner coroutine a slice yields after 4 ms; outside it never yields.
local slice
local function Breathe()
    if slice and debugprofilestop and debugprofilestop() - slice > 4 then coroutine.yield() end
end

-- reagents without a price that kept a recipe out (what a stuck plan lacks): { {spell, learn, gray, id, n} }
local blocked = {}

local function Candidates(key, free, future, mode)
    local R, profession = TB.Recipes, TB.PROFESSION_BY_KEY[key]
    local line, list = profession and profession.line, {}
    blocked = {}
    for spell, entry in pairs(TB.CATALOG or {}) do
        local levels = TB.SKILL_LEVELS and TB.SKILL_LEVELS[spell]
        if entry.line == line then Breathe() end
        if entry.line == line and entry.re and not entry.sod and levels
            and not (TB.CRAFT_COOLDOWN and TB.CRAFT_COOLDOWN[spell]) then
            local recipe = Guide.StepRecipe({ spell = spell, prof = key })
            local learned = recipe.learned == true
            local learn = learned and 1 or (R and R.RequiredRank and R.RequiredRank(recipe))
            local origin = not learned and R and R.Origin and R.Origin(recipe)
            -- only learned or trainer recipes: teaching items are not priced, and Favor recipes cost Merchant's Favor,
            -- not the gold TB.BUY_PRICES lists for them (DATA-GEN 2026-11-24)
            local favor = not learned and TB.FAVOR_RECIPES and TB.FAVOR_RECIPES[spell]
            local pattern, patternItem, patternState
            local mode = Patterns()
            local trainer = learned or origin == nil or origin == "TRAINER"
            if not trainer then
                pattern, patternItem = PatternCost(spell)
                if pattern then patternState = "price"
                else
                    local e = TB.RECIPE_ITEMS and TB.RECIPE_ITEMS[spell]
                    patternItem = type(e) == "table" and e[1] or e
                    if origin == "QUEST" and mode ~= "trainer" then pattern, patternState = 0, "quest"
                    elseif mode == "all" then pattern, patternState = 0, "unknown" end
                end
                if mode == "trainer" or (mode == "vendor" and origin ~= "VENDOR" and origin ~= "QUEST") then pattern = nil end
                if mode == "all" then favor = nil end
            end
            local focus = TB.RECIPE_FOCUS and TB.RECIPE_FOCUS[spell]
            local off = Opt("stationsOff")
            local station = not (focus and ((RARE_STATIONS[focus] and not Opt("rareStations"))
                or (type(off) == "table" and off[focus])))
            local tools, toolItems, toolPrices = ToolCost(spell)
            if learn and not favor and station and tools and (trainer or pattern) then
                -- reagents priced at the depth the recipe's whole range needs (about 1.5 crafts per point)
                local crafts = math.max(1, math.ceil((levels[2] - math.max(learn, 1)) * 1.5))
                local cost, mats, re = 0, 0, Re(spell, entry)
                for i = 1, #re, 2 do
                    mats = mats + re[i + 1]
                    -- free[id]: true = owned (costs nothing), a number = a fixed price (a caught fish, Fishing + Cooking)
                    local fixed = free[re[i]]
                    local price = fixed == true and 0 or type(fixed) == "number" and fixed
                        or UnitCost(re[i], re[i + 1] * crafts)
                    if not price then
                        blocked[#blocked + 1] = { spell = spell, learn = learn, gray = levels[2], id = re[i],
                            n = re[i + 1] }
                        cost = nil break
                    end
                    cost = cost + price * re[i + 1]
                end
                if cost then
                    local train = not learned and not pattern and (R and R.TrainerFee and R.TrainerFee(recipe)) or 0
                    local fee = learned and 0 or (pattern or train)
                    local made = tonumber(entry.n) or 1
                    local credit, ahUnits, vendor = SaleCredit(entry.out, made, crafts, cost, future, mode)
                    list[#list + 1] = { spell = spell, learned = learned, learn = learn, yellow = levels[1],
                        gray = levels[2], cost = cost, mats = mats, credit = credit, once = fee + tools, fee = fee, out = entry.out,
                        made = made, vendor = vendor, ahShare = ahUnits / math.max(1, crafts * made),
                        pattern = pattern and patternItem or nil, patternState = patternState,
                        trainFee = train > 0 and train or nil, tools = #toolItems > 0 and toolItems or nil,
                        toolPrices = toolPrices, focus = focus }
                end
            end
        end
    end
    return list
end

local function Chance(c, s) return s < c.yellow and 1 or (c.gray - s) / (c.gray - c.yellow) end
local function PointCost(c, s, timeValue)
    local p, net = Chance(c, s), (c.score or c.cost) - (c.credit or 0)
    return (net >= 0 and net / p or net) + timeValue / p
end
-- AFK mode (fewer, longer steps to queue and craft unattended): a switch costs ten points' worth at the CURRENT skill
-- (at least 20 + s copper per point, repo's stickMin; it used the recipe's learn skill before, audit 2026-11-25), so short
-- segments only win when much cheaper.
local function SwitchPenalty(c, s)
    return 10 * math.max(20 + s, c.cost)
end
local SLOW = 3 -- crafts per point above which a recipe is slow (AFK skips it when a fast one costs at most 2x)

-- Cost of candidate c over the points first..last-1 (materials over the chance, plus its once cost when not the step's own).
local function RunCost(c, first, last)
    local cost, crafts = 0, 0
    for s = first, last - 1 do
        if s < c.learn or s >= c.gray then return nil end
        local p = Chance(c, s)
        cost, crafts = cost + c.cost / p, crafts + 1 / p
    end
    return cost, crafts
end

-- CHANGE RECIPE: every candidate that gives a point at each of first..last-1, cheapest materials
-- first. -> { candidate + crafts (expected over those points, rounded up), mats (their materials' cost) }
function Guide.Alternatives(key, first, last)
    if not (first and last) or first >= last then return {} end -- a done step: no points left to compare
    local saved, list = blocked, {}
    for _, c in ipairs(Candidates(key, {}, nil, Guide.RouteMode())) do
        local mats, crafts = RunCost(c, first, last)
        if mats then
            c.mats, c.crafts = math.floor(mats + 0.5), math.ceil(crafts - 1e-9)
            list[#list + 1] = c
        end
    end
    blocked = saved -- a planner run in progress keeps its stuck list
    table.sort(list, function(a, b) if a.mats ~= b.mats then return a.mats < b.mats end return a.spell < b.spell end)
    return list
end

-- Weighted craft cost of the no-selling route: w x materials + (1 - w) x price. Materials become copper through the
-- candidates' average price per material unit (k = sum cost / sum materials), so both criteria count on one scale and
-- the step costs (c.cost) stay real copper. w = 0 leaves the price alone. -> the candidates, c.score set (pure).
function Guide.Score(cands, w)
    local cost, mats = 0, 0
    for _, c in ipairs(cands) do
        if (c.mats or 0) > 0 then cost, mats = cost + c.cost, mats + c.mats end
    end
    local k = mats > 0 and cost / mats or 0
    for _, c in ipairs(cands) do
        c.score = w > 0 and ((1 - w) * c.cost + w * (c.mats or 0) * k) or nil
    end
    return cands
end

-- -> steps, spend, nil | nil, nil, stuck skill (no candidate covers that point)
local function Plan(cands, from, to, mode, pins)
    Guide.Score(cands, MatWeight())
    -- points the player gave a recipe of their choice (CHANGE RECIPE, Guide.Use): only that candidate plans there
    local forced = {}
    for _, pin in ipairs(pins or {}) do
        for i, c in ipairs(cands) do
            if c.spell == pin.spell then
                for s = math.max(pin.first, c.learn), math.min(pin.last, c.gray) - 1 do forced[s] = i end
            end
        end
    end
    local afk, timeValue = (mode or Guide.RouteMode()) == "afk", MarketSettings().timeValue or 500
    local prev, back = {}, {}
    local anyCost, anyIdx = 0, 0 -- cheapest state at the current point (0 = start)
    for s = from, to - 1 do
        Breathe()
        local cur, b = {}, {}
        local fastBest -- AFK: the cheapest point cost of a fast recipe here
        if afk then
            for _, c in ipairs(cands) do
                if s >= c.learn and s < c.gray and 1 / Chance(c, s) <= SLOW then
                    local add = PointCost(c, s, timeValue)
                    if not fastBest or add < fastBest then fastBest = add end
                end
            end
        end
        local only = forced[s]
        for i, c in ipairs(cands) do
            if s >= c.learn and s < c.gray and (not only or only == i) then
                local add, cont = PointCost(c, s, timeValue), prev[i]
                local slow = not only and afk and fastBest and 1 / Chance(c, s) > SLOW and fastBest <= 2 * add
                if not slow then
                    local switch = anyCost + c.once + (afk and anyIdx ~= 0 and SwitchPenalty(c, s) or 0)
                    if cont and cont <= switch + 1e-6 then cur[i], b[i] = cont + add, i else cur[i], b[i] = switch + add, anyIdx end
                end
            end
        end
        back[s + 1], prev, anyCost, anyIdx = b, cur, nil, nil
        for i, cost in pairs(cur) do
            if not anyCost or cost < anyCost - 1e-6 or (math.abs(cost - anyCost) <= 1e-6 and i < anyIdx) then anyCost, anyIdx = cost, i end
        end
        if not anyCost then return nil, nil, s end
    end
    local steps, i, t = {}, anyIdx, to
    while t > from do
        local c, pred = cands[i], back[t][i]
        local p = Chance(c, t - 1)
        local add = c.cost / p + (pred ~= i and c.once or 0)
        local first = steps[1]
        if first and first.idx == i then
            first.first, first.crafts, first.cost = t - 1, first.crafts + 1 / p, first.cost + add
        else
            table.insert(steps, 1, { idx = i, first = t - 1, last = t, spell = c.spell, crafts = 1 / p, cost = add,
                learn = not c.learned and (c.pattern and "PATTERN" or "TRAINER") or nil,
                learnAt = not c.learned and c.learn or nil, pattern = c.pattern, patternCost = c.pattern and c.fee or nil,
                tools = c.tools, credit = c.credit, trainingCost = c.trainFee, patternState = c.patternState,
                station = c.focus, known = c.learned or nil })
        end
        i, t = pred, t - 1
    end
    -- AFK: a step under 5 points joins its previous neighbour when that recipe still gives points there and the extra
    -- material cost stays within one switch penalty (repo's merge rule with its cost guard)
    if afk then
        local i = 2
        while i <= #steps do
            local step, before = steps[i], steps[i - 1]
            local c, own = cands[before.idx], cands[step.idx]
            local run, crafts = RunCost(c, step.first, step.last)
            local mine = RunCost(own, step.first, step.last)
            local picked = false
            for s = step.first, step.last - 1 do picked = picked or forced[s] ~= nil end
            if step.last - step.first < 5 and not picked and run and mine and run - mine <= SwitchPenalty(c, step.first) then
                before.crafts, before.cost, before.last = before.crafts + crafts, before.cost + run, step.last
                table.remove(steps, i)
            else
                i = i + 1
            end
        end
    end
    -- per step: economics, the runner-up recipe over the same points, tools a previous step already bought
    local spend, owned = 0, {}
    for _, step in ipairs(steps) do
        local c = cands[step.idx]
        for item, price in pairs(c.toolPrices or {}) do
            if owned[item] then step.cost = step.cost - price end -- bought by an earlier step: owned now
            owned[item] = true
        end
        local crafts = step.crafts
        local units = crafts * (c.made or 1)
        step.ahValue = (c.credit or 0) * crafts                 -- what the plan counts back (AH share + capped vendor)
        step.vendorValue = units * (c.vendor or 0)              -- vendoring every craft
        step.net = step.ahValue - step.cost                     -- profit (> 0) or loss of the step
        step.perPoint = crafts / math.max(1, step.last - step.first)
        step.vendorEach = c.vendor or 0 -- the crafted item's vendor sell price per unit (details "vendor each")
        local altCost, alt
        for j, o in ipairs(cands) do
            if j ~= step.idx then
                local run, n = RunCost(o, step.first, step.last)
                if run then
                    run = run + (o.learned and 0 or o.once)
                    if not altCost or run < altCost then altCost, alt = run, { recipe = o.spell, crafts = math.ceil(n - 1e-9) } end
                end
            end
        end
        if alt then alt.extra = math.floor(altCost - step.cost + 0.5) step.alt = alt end
        step.idx, step.crafts, spend = nil, math.ceil(crafts - 1e-9), spend + step.cost
    end
    return steps, spend
end

local function KeptValid(kept, skill)
    for _, step in ipairs(kept.steps) do
        if step.last > skill then
            local levels = TB.SKILL_LEVELS and TB.SKILL_LEVELS[step.spell]
            if not (levels and TB.CATALOG and TB.CATALOG[step.spell]) or levels[2] <= math.max(skill, step.first) then
                return false
            end
        end
    end
    return true
end

-- A failed plan (prices missing) is not retried on every paint: only after new prices arrived, at most every 5 s
-- (AUCTION_CHANGED fires per item while the AH list is read).
local unpriced, pricesAt = {}, 0 -- [key] = GetTime() of the failed plan; time of the last AUCTION_CHANGED
TB.Listen("AUCTION_CHANGED", function() pricesAt = GetTime() end)

local function BestPole(skill)
    local level = UnitLevel and UnitLevel("player") or 60
    local equipped = GetInventoryItemID and GetInventoryItemID("player", 16)
    local best = 0
    for _, pole in ipairs(TB.FISHING and TB.FISHING.poles or {}) do
        local have = equipped == pole.id or (TB.BagCount and TB.BagCount(pole.id) or 0) > 0
        if have and (pole.lvl or 0) <= level and (pole.skill or 0) <= skill and (pole.bonus or 0) > best then
            best = pole.bonus
        end
    end
    return best
end

-- Fishing rank rows (Journeyman, Expert book, Artisan quest) from TB.FISHING.ranks above the skill, cost from the route.
local function FishRankRows(fishing, skill)
    local rows = {}
    local max = TB.Recipes and TB.Recipes.Skill and select(2, TB.Recipes.Skill("FISHING")) or 0
    for _, rank in ipairs(TB.FISHING and TB.FISHING.ranks or {}) do
        local at = (rank.cap or 75) - 75
        if at > skill then
            local cost = 0
            for _, rr in ipairs(fishing and fishing.ranks or {}) do if rr.name == rank.name then cost = rr.cost end end
            rows[#rows + 1] = { kind = "RANK", prof = "FISHING", first = at, last = at, done = (tonumber(max) or 0) >= (rank.cap or math.huge),
                rank = { name = rank.name .. " " .. (TB.ProfessionName and TB.ProfessionName("FISHING") or "Fishing"),
                    level = rank.level, cost = cost, cap = rank.cap, item = rank.book, quest = rank.quest } }
        end
    end
    return rows
end

-- The fishing rank the level cut stops at: the first rank whose cap lies above the stop point ({at, level, rank}).
local function FishCapped(at)
    for _, rank in ipairs(TB.FISHING and TB.FISHING.ranks or {}) do
        if (rank.cap or 0) > at then return { at = at, level = rank.level or 0, rank = rank.name } end
    end
    return { at = at }
end

-- Public for the MARKET tab's fishing spot ranking; skill defaults to the character's fishing skill.
function Guide.BestPole(skill)
    return BestPole(skill or (TB.Recipes and TB.Recipes.Skill and TB.Recipes.Skill("FISHING")) or 0)
end

local function FishOpts(skill, extra)
    local settings = MarketSettings()
    local opts = { level = UnitLevel and UnitLevel("player") or 60, faction = UnitFactionGroup and UnitFactionGroup("player"),
        hourValue = settings.hourValue, pole = BestPole(skill), seconds = settings.castSeconds or 15 }
    for k, v in pairs(extra or {}) do opts[k] = v end
    return opts
end

local fishCache, fishCookCache = {}, {} -- the second: Fishing + Cooking (Guide.FishCookRoute)
local function FishingRoute(skill, target)
    local opts = FishOpts(skill)
    local _, cap = Skill("FISHING")
    local cacheKey = table.concat({ skill, target, cap or 0, tostring(opts.level), tostring(MarketSettings().timeValue),
        tostring(opts.hourValue), opts.pole, opts.seconds }, ":") -- the route trades hours against catch value
    if fishCache.key == cacheKey then return fishCache.route end
    local ok, raw = pcall(TB.Fishing.Route, skill, target, opts)
    if not ok then raw = nil end
    local steps, ranks, r = {}, FishRankRows(raw, skill), 1
    for _, step in ipairs(raw and raw.steps or {}) do -- TB.Fishing.Route -> { steps, ranks, cost, hours, capped, stuck }
        while ranks[r] and ranks[r].first <= step.from do steps[#steps + 1], r = ranks[r], r + 1 end
        local spot, lure = step.spot or {}, step.lure
        steps[#steps + 1] = { first = step.from, last = step.to, gather = true, fish = true, name = spot.name,
            zone = spot.where, note = lure and lure.id and TB.ItemName and TB.ItemName(lure.id) or nil, lure = lure and lure.id,
            catches = step.catches, casts = step.casts, hours = step.hours, cost = step.lureCost, lureCost = step.lureCost, lures = step.lures,
            items = step.items, value = step.value, getAway = step.getAway, sameAs = step.sameAs, noneAt = step.noneAt,
            chance = step.chance, ahValue = step.value, net = (step.value or 0) - (step.lureCost or 0) }
    end
    while ranks[r] do steps[#steps + 1], r = ranks[r], r + 1 end
    local route = steps[1] and { target = target, steps = steps, capped = raw and raw.capped and FishCapped(raw.capped) or nil,
        stuck = raw and raw.stuck and { skill = raw.stuck, items = {} } or nil, hours = raw and raw.hours } or nil
    fishCache.key, fishCache.route = cacheKey, route
    return route
end

-- The route ends at the last rank the character's level can train (Journeyman 10, Expert 20, Artisan 35; a rank level
-- of 0 is unknown and does not cut). -> target, { at, level, rank } or nil
local function LevelCap(key, target)
    local level = CharLevel()
    local ranks = TB.PROFESSION_RANKS and TB.PROFESSION_RANKS[key] or {}
    for i, rank in ipairs(ranks) do
        if (rank.level or 0) > level and i > 1 then
            local at = ranks[i - 1].cap or target
            if at < target then return at, { at = at, level = rank.level, rank = rank.name } end
            break
        end
    end
    return target, nil
end

-- item -> units later steps of a first-pass route use of what earlier steps make (keep-for-later intermediates)
local function FutureUse(steps)
    local made, future = {}, {}
    for _, step in ipairs(steps or {}) do
        local entry = TB.CATALOG and TB.CATALOG[step.spell]
        local re = Re(step.spell, entry)
        for i = 1, re and #re or 0, 2 do
            local id = re[i]
            if made[id] then future[id] = (future[id] or 0) + re[i + 1] * (step.crafts or 0) end
        end
        if entry and entry.out then made[entry.out] = true end
    end
    return future
end

-- "Keep N for later steps" / "uses N from earlier steps" (step.keep / step.uses: { [item] = units }) and how to learn
local function Label(steps)
    local stock, from = {}, {}
    for idx, step in ipairs(steps) do
        local re = Re(step.spell, TB.CATALOG and TB.CATALOG[step.spell])
        for i = 1, re and #re or 0, 2 do
            local id, need = re[i], re[i + 1] * (step.crafts or 0)
            local have = stock[id] or 0
            if have > 0 then
                local n = math.min(have, need)
                stock[id] = have - n
                step.uses = step.uses or {}
                step.uses[id] = (step.uses[id] or 0) + n
                local src = steps[from[id]]
                src.keep = src.keep or {}
                src.keep[id] = (src.keep[id] or 0) + n
            end
        end
        if entry and entry.out then
            stock[entry.out], from[entry.out] = (stock[entry.out] or 0) + (step.crafts or 0) * (tonumber(entry.n) or 1), idx
        end
        if TB.Recipes and TB.Recipes.SourceDetails and TB.Recipes.SourceLabel then -- learned trainer recipes too
            local ok, label = pcall(function()
                return TB.Recipes.SourceLabel(TB.Recipes.SourceDetails(Guide.StepRecipe({ spell = step.spell, prof = step.prof })))
            end)
            if ok and type(label) == "string" and label ~= "" then step.where = label end
        end
    end
end

local stuck = {} -- [key] = { skill, items = {{id, need}} } of the last failed plan

-- plan with the free-material passes and the keep-for-later second pass -> steps, cost | nil, nil, stuck skill
local function PlanRoute(key, skill, target, mode)
    local free, steps, cost, at = {}, nil, nil, nil
    local pins = TB.char.guideUse and TB.char.guideUse[key]
    for _ = 1, 3 do
        steps, cost, at = Plan(Candidates(key, free, nil, mode), skill, target, mode, pins)
        if not steps then break end
        local need, changed = {}, false
        for _, step in ipairs(steps) do
            local re = Re(step.spell, TB.CATALOG[step.spell])
            for i = 1, #re, 2 do need[re[i]] = (need[re[i]] or 0) + re[i + 1] * step.crafts end
        end
        for id, count in pairs(need) do
            local owned = (TB.BagCount and TB.BagCount(id) or 0) >= count
            if owned ~= (free[id] == true) then free[id], changed = owned or nil, true end
        end
        if not changed then break end
    end
    if not steps then return nil, nil, at end
    local future = FutureUse(steps)
    if next(future) then -- second pass: intermediates later steps use are worth their replacement value
        local again, againCost = Plan(Candidates(key, free, future, mode), skill, target, mode, pins)
        if again then steps, cost = again, againCost end
    end
    for _, step in ipairs(steps) do step.prof = key end
    Label(steps)
    return steps, cost
end

-- Settings a kept route depends on (a change re-plans it).
local function RouteSig()
    local off = {}
    for name, on in pairs(type(Opt("stationsOff")) == "table" and Opt("stationsOff") or {}) do
        if on then off[#off + 1] = name end
    end
    table.sort(off)
    return table.concat({ SellMode(), Patterns(), CharLevel(), tostring(Opt("rareStations", false)),
        table.concat(off, ","), Opt("waitDays", 3), Opt("timeValue", 500), tostring(Opt("neutral", false)), MatWeight() }, "|")
end

function Guide.PriceRoute(key, skill)
    local route = Guide.Route(key)
    if not (route and route.steps[1]) then return nil end
    skill = math.max(1, tonumber(skill) or 1)
    local target = tonumber(cur.to) or route.steps[#route.steps].last
    if key == "FISHING" and TB.Fishing and TB.Fishing.Route then return FishingRoute(skill, target) end
    if (TB.PROFESSION_BY_KEY[key] or {}).gathering then return nil end
    local capped
    target, capped = LevelCap(key, target)
    if target <= skill then return nil end
    local kept, sig = TB.char.guideRoute[key], RouteSig()
    if type(kept) == "table" and kept.target == target and kept.steps and kept.mode == Guide.RouteMode()
        and kept.sig == sig and (kept.from or 0) <= skill and KeptValid(kept, skill) then return kept end
    local failed = unpriced[key]
    if failed and (pricesAt < failed or GetTime() - failed < 5) then return nil end
    -- shortcut: an owned material is free only when the bags cover the whole plan's need of it (all or nothing)
    local steps, cost, at = PlanRoute(key, skill, target, Guide.RouteMode())
    if not steps then
        -- the static route stays on screen; Guide.Totals says why (what the AH lacks at which skill)
        local items, seen = {}, {}
        for _, b in ipairs(blocked) do
            if at and b.learn <= at and at < b.gray and not seen[b.id] then
                seen[b.id], items[#items + 1] = true, { id = b.id, need = b.n }
            end
        end
        stuck[key] = { skill = at, items = items }
        TB.char.guideRoute[key], unpriced[key] = nil, GetTime()
        return nil
    end
    stuck[key] = nil
    kept = { target = target, steps = steps, cost = cost, mode = Guide.RouteMode(), at = time(), capped = capped,
        sig = sig, from = skill }
    TB.char.guideRoute[key] = kept
    return kept
end

local plans, jobs = {}, {} -- Guide.Plan: [key] = { sig, route } finished plans; running planner coroutines

local function Changed() -- every kept route re-plans
    wipe(TB.char.guideRoute)
    wipe(unpriced)
    wipe(plans) wipe(jobs)
    TB.Send("RECIPES_CHANGED") -- the GUIDE page repaints on it
end

function Guide.Use(key, first, last, spell)
    TB.char.guideUse = TB.char.guideUse or {}
    local list = {}
    for _, pin in ipairs(TB.char.guideUse[key] or {}) do
        if pin.last <= first or pin.first >= last then list[#list + 1] = pin end
    end
    if spell then list[#list + 1] = { first = first, last = last, spell = spell } end
    TB.char.guideUse[key] = #list > 0 and list or nil
    Changed()
end

-- Market data (updater or full scan) is newer than the kept route: the page offers to re-plan.
function Guide.Stale(key)
    local kept = TB.char and TB.char.guideRoute and TB.char.guideRoute[key]
    local age = type(kept) == "table" and kept.at and TB.Market and TB.Market.Age and TB.Market.Age()
    return type(age) == "number" and time() - age > kept.at or false
end
-- Drop the kept plan (one profession, or all without key): the page calls it after every settings change.
function Guide.Replan(key)
    if key then
        if TB.char.guideRoute then TB.char.guideRoute[key] = nil end
        unpriced[key] = nil
    else
        if TB.char.guideRoute then wipe(TB.char.guideRoute) end
        wipe(unpriced)
    end
    fishCache.key, fishCookCache.key = nil, nil
    if key then plans[key], jobs[key] = nil, nil else wipe(plans) wipe(jobs) end
end

-- Totals of the PRICE route from the skill on: { spend, ahValue, vendorValue, net, steps, crafts, other = { steps, spend }
-- (the other route mode), capped, stuck, hours (fishing) }, or { stuck } when no route could be planned.
function Guide.Totals(key, skill)
    skill = math.max(1, tonumber(skill) or 1)
    local route = Guide.PriceRoute(key, skill)
    if not route then return stuck[key] and { stuck = stuck[key] } or nil end
    local t = { spend = 0, ahValue = 0, vendorValue = 0, steps = 0, crafts = 0, hours = 0, capped = route.capped,
        stuck = route.stuck }
    for _, step in ipairs(route.steps) do
        if step.kind ~= "RANK" and step.last > skill then
            t.steps, t.crafts = t.steps + 1, t.crafts + (step.crafts or step.catches or 0)
            t.spend = t.spend + (step.cost or 0)
            t.ahValue, t.vendorValue = t.ahValue + (step.ahValue or 0), t.vendorValue + (step.vendorValue or 0)
            t.hours = t.hours + (step.hours or 0)
        end
    end
    t.net = t.ahValue - t.spend
    if key ~= "FISHING" and route.target then
        if not route.other then -- the other mode, planned once per kept route for the comparison line
            local other = Guide.RouteMode() == "afk" and "profit" or "afk"
            local steps, cost = PlanRoute(key, skill, route.target, other)
            route.other = steps and { steps = #steps, spend = cost } or false
        end
        t.other = route.other or nil
    end
    return t
end

local function Sell(id)
    local M = TB.Market
    local function call(name, ...) local fn = M and M[name] if fn then return Num(fn(...)) end end
    return call, M
end

local function Reagents(spell)
    local re, list = Re(spell, TB.CATALOG and TB.CATALOG[spell]), {}
    for i = 1, re and #re or 0, 2 do list[#list + 1] = { id = re[i], n = re[i + 1] } end
    return list
end

-- the rank a RANK row trains, flattened for the page: before skill at, skill and level needed, where, fee
local function RankRow(key, row)
    local rank, ranks = row.rank or {}, TB.PROFESSION_RANKS and TB.PROFESSION_RANKS[key] or {}
    for i, r in ipairs(ranks) do
        if r.name == rank.name then row.at = i > 1 and ranks[i - 1].cap or 1 break end
    end
    row.rankName, row.skillReq, row.level, row.fee = rank.name, rank.skill, rank.level, rank.cost
    local n = rank.nearest
    if type(n) == "table" then row.where = n.zone and (tostring(n.name) .. ", " .. n.zone) or tostring(n.name or "") end
end

local function Build(key, opts)
    local skill = Skill(key)
    local from = math.max(1, math.floor(tonumber(opts.from) or tonumber(skill) or 1))
    local kept = Guide.PriceRoute(key, from)
    if not kept then return stuck[key] and { key = key, stuck = stuck[key] } or false end
    local rows = {}
    for _, row in ipairs(Guide.Steps(key, from, kept) or {}) do
        if row.kind == "RANK" then
            RankRow(key, row)
            if (row.at or 0) > from or not row.done then rows[#rows + 1] = row end -- trainings still ahead of FROM
        elseif row.kind == "TOOL" then
            if row.first >= from then rows[#rows + 1] = row end
        elseif row.last > from then
            if row.first < from and row.spell and row.crafts then local _, above = SplitStep(row, from) row = above end
            rows[#rows + 1] = row
        end
    end
    local call = Sell()
    local shopping, buys, selling, made, kept4 = {}, {}, {}, {}, {}
    local summary = { materials = 0, vendorSales = 0, ahSales = 0, steps = 0, crafts = 0, from = from,
        to = kept.target }
    local bags = {}
    for _, row in ipairs(rows) do
        if row.kind == "RANK" then
            if not row.done then summary.materials = summary.materials + (row.fee or 0) end
        elseif row.spell and row.kind ~= "TOOL" and row.cost then
            summary.steps, summary.crafts = summary.steps + 1, summary.crafts + (row.crafts or 0)
            summary.materials = summary.materials + row.cost
            row.reagents = Reagents(row.spell)
            row.notes = { keep = row.keep, uses = row.uses, station = row.station, tool = row.tools }
            -- what the route buys: reagents minus what earlier steps make (uses) and what the bags hold
            for _, r in ipairs(row.reagents) do
                local need = r.n * (row.crafts or 0) - (row.uses and row.uses[r.id] or 0)
                if bags[r.id] == nil then bags[r.id] = TB.BagCount and TB.BagCount(r.id) or 0 end
                local have = math.min(bags[r.id], math.max(0, need))
                if have > 0 then
                    bags[r.id] = bags[r.id] - have
                    row.notes.bags = row.notes.bags or {}
                    row.notes.bags[r.id] = have
                end
                need = need - have
                if need > 0 then
                    local b = buys[r.id]
                    if not b then b = { id = r.id, n = 0, before = 0 } buys[r.id] = b shopping[#shopping + 1] = b end
                    b.n = b.n + need
                    if row.first < 225 then b.before = b.before + need end
                end
            end
            local entry = TB.CATALOG[row.spell]
            if entry and entry.out then
                made[entry.out] = (made[entry.out] or 0) + (row.crafts or 0) * (tonumber(entry.n) or 1)
                kept4[entry.out] = (kept4[entry.out] or 0) + (row.keep and row.keep[entry.out] or 0)
            end
        end
    end
    -- shopping: the cheaper source per item (a vendor wins a tie), biggest first
    for _, b in ipairs(shopping) do
        local deep = call("BuyCost", b.id, b.n)
        local ah, source = deep and deep / b.n, nil
        if not ah and TB.Auction and TB.Auction.UnitPrice then ah, source = TB.Auction.UnitPrice(b.id) end
        if source == "VENDOR" then ah = nil end -- UnitPrice's vendor fallback is not an AH offer
        ah = Num(ah)
        local fromVendor, vendor = Guide.BuysFromVendor(b.id, ah or false)
        if fromVendor then
            b.ah, b.vendor, b.supply, b.cost = 0, b.n, { vendorPrice = vendor }, vendor * b.n
        else
            b.ah, b.vendor, b.supply, b.cost = b.n, 0, { listed = call("Listed", b.id) }, ah and ah * b.n or nil
        end
        b.when = b.before == b.n and "before" or b.before == 0 and "after" or { before = b.before }
        b.have = TB.BagCount and TB.BagCount(b.id) or 0
    end
    table.sort(shopping, function(a, b) if a.n ~= b.n then return a.n > b.n end return a.id < b.id end)
    -- selling: what the crafts leave after the route's own use, AH up to the share of demand over the selling window
    local window, hours = Opt("waitDays", 3), nil
    for id, units in pairs(made) do
        local left = units - (kept4[id] or 0)
        if left > 0 then
            local perDay, listed = call("SoldPerDay", id), call("Listed", id)
            local guess = not perDay and listed and listed > 0 -- no sales history yet: Money's listings guess
            if guess then perDay = listed * 0.25 end
            local ahEach, vendorEach = call("SellNet", id), VendorSell(id)
            local share = call("Share", id) or 0.5
            local put = 0
            if ahEach and perDay and ahEach > vendorEach then put = math.min(left, math.floor(perDay * share * window)) end
            local h = call("Hours", id)
            if h and (not hours or h > hours) then hours = h end
            local trend = TB.Market and TB.Market.Trend and TB.Market.Trend(id)
            local sale = { id = id, made = left, perDay = perDay, listed = listed, putOnAH = put,
                days = put > 0 and perDay and perDay * share > 0 and put / (perDay * share) or nil, ahEach = ahEach,
                trend = trend, avgSold = call("AvgSold", id), guess = guess or nil,
                supplyDays = not guess and listed and perDay and perDay > 0 and listed / perDay or nil, -- a guess is never oversupplied
                vendorEach = vendorEach, value = put * (ahEach or 0) + (left - put) * vendorEach }
            selling[#selling + 1] = sale
            summary.vendorSales = summary.vendorSales + left * vendorEach
            summary.ahSales = summary.ahSales + sale.value
        end
    end
    table.sort(selling, function(a, b) if a.value ~= b.value then return a.value > b.value end return a.id < b.id end)
    summary.vendorNet = summary.vendorSales - summary.materials
    summary.ahNet = summary.ahSales - summary.materials
    if key ~= "FISHING" then
        if kept.other == nil then -- the other route mode once per kept route, for the comparison line
            local other = Guide.RouteMode() == "afk" and "profit" or "afk"
            local steps, cost = PlanRoute(key, from, kept.target, other)
            kept.other = steps and { mode = other, steps = #steps, spend = cost } or false
        end
        if kept.other then
            summary.other = { mode = kept.other.mode, steps = kept.other.steps, diff = (kept.cost or 0) - (kept.other.spend or 0) }
        end
    end
    return { key = key, from = from, to = kept.target, mode = kept.mode, sellMode = SellMode(), at = kept.at,
        capped = kept.capped, steps = rows, summary = summary, shopping = shopping, selling = selling, salesHours = hours }
end

local function PlanSig(key, opts)
    local saved = cur
    cur = opts
    -- Training changes the cap without moving FROM. Rebuild rank rows and fees, keeping recipe prices.
    local skill, cap = Skill(key)
    local sig = table.concat({ key, tostring(opts.from or skill), cap or 0, tostring(opts.to), Guide.RouteMode(), RouteSig() }, "|")
    cur = saved
    return sig
end

local Resume
Resume = function(key, job)
    cur, slice = job.opts, debugprofilestop and debugprofilestop() or nil
    local previous = blocked -- interleaved jobs must keep their own missing materials
    blocked = job.blocked or {}
    local ok, result = coroutine.resume(job.co)
    job.blocked, blocked = blocked, previous
    cur, slice = {}, nil
    if not ok then
        jobs[key], plans[key] = nil, { sig = job.sig, route = false }
        if geterrorhandler then geterrorhandler()(result) end
        return false
    end
    if coroutine.status(job.co) == "dead" then
        jobs[key], plans[key] = nil, { sig = job.sig, route = result }
        return result
    end
    if not job.scheduled and C_Timer then -- the next slice next frame; the page repaints when the plan is done
        job.scheduled = true
        C_Timer.After(0, function()
            job.scheduled = false
            if jobs[key] ~= job then return end
            if Resume(key, job) ~= nil then
                if TB.RefreshPage and TB.char.profession == key then TB.RefreshPage("GUIDE") end
                TB.Send("GUIDE_RECOMMENDATION_READY", key)
            end
        end)
    end
    return nil
end

function Guide.Plan(key, opts)
    opts = opts or {}
    local sig = PlanSig(key, opts)
    local done = plans[key]
    if done and done.sig == sig then return done.route or nil end
    local job = jobs[key]
    if not job or job.sig ~= sig then
        job = { sig = sig, opts = opts }
        job.co = coroutine.create(function() return Build(key, opts) end)
        jobs[key] = job
    end
    -- An item or inventory event can repaint the page before the next slice.
    if job.scheduled then return { key = key, planning = true } end
    local result = Resume(key, job)
    if result == nil then return { key = key, planning = true } end
    return result or nil
end

-- Stations the profession's recipes need, for the page's toggles: { { name, rare, on } }, sorted.
function Guide.Stations(key)
    local profession = TB.PROFESSION_BY_KEY[key]
    local line, seen, list = profession and profession.line, {}, {}
    local off = MarketSettings().stationsOff
    for spell, entry in pairs(TB.CATALOG or {}) do
        local focus = entry.line == line and not entry.sod and TB.RECIPE_FOCUS and TB.RECIPE_FOCUS[spell] -- SoD rows are hidden
        if focus and not seen[focus] then
            seen[focus] = true
            local rare = RARE_STATIONS[focus] == true
            list[#list + 1] = { name = focus, rare = rare,
                on = not (type(off) == "table" and off[focus]) and (not rare or MarketSettings().rareStations == true) }
        end
    end
    table.sort(list, function(a, b) return a.name < b.name end)
    return list
end

-- The current step names this recipe and still gives points.
function Guide.Recommended(recipe)
    if not (recipe and recipe.id and recipe.prof) then return false end
    local skill = TB.Recipes and TB.Recipes.Skill and TB.Recipes.Skill(recipe.prof) or 0
    -- A mouseover can be the first request for a profession. Use the same sliced
    -- planner as the page, without replacing an in-flight custom range.
    local key, steps = recipe.prof
    if Guide.Mode() == "PRICE" and not (TB.PROFESSION_BY_KEY[key] or {}).gathering then
        if jobs[key] then return false end
        local plan = Guide.Plan(key, { from = math.max(1, skill or 1), to = 300, level = MarketSettings().charLevel })
        if plan and plan.planning then return false end
        steps = plan and plan.steps
    end
    local step = Guide.CurrentStep(key, skill, false, steps)
    if not (step and step.spell == recipe.id) then return false end
    local band = Guide.StepBand(step, skill)
    return band ~= 4 and band ~= "LOCKED"
end

local function CookFirst() return MarketSettings().cookFirst ~= false end
function Guide.SetCookFirst(on) MarketSettings().cookFirst = on and true or false end
Guide.CookFirst = CookFirst

-- fish units the cooking steps use: { [fish item] = units } (only fish in `fish`)
local function FishUse(steps, fish)
    local use = {}
    for _, step in ipairs(steps or {}) do
        local re = Re(step.spell, TB.CATALOG and TB.CATALOG[step.spell])
        for i = 1, re and #re or 0, 2 do
            local id = re[i]
            if fish[id] then use[id] = (use[id] or 0) + re[i + 1] * (step.crafts or 0) end
        end
    end
    return use
end

-- -> { fishing = TB.Fishing.Route result, cooking = { steps, cost }, kept = { [fish] = n }, hours, catches, cost } or nil
function Guide.FishCookRoute()
    if not (TB.Fishing and TB.Fishing.Route and TB.FISHING) then return nil end
    local level = UnitLevel and UnitLevel("player") or 60
    local faction = UnitFactionGroup and UnitFactionGroup("player")
    local fishSkill = math.max(1, tonumber((Skill("FISHING"))) or 1)
    local cookSkill = math.max(1, tonumber((Skill("COOKING"))) or 1)
    local cook = Guide.Route("COOKING")
    local cookTarget = cook and cook.steps[1] and cook.steps[#cook.steps].last or 300
    local settings, cookFirst = MarketSettings(), CookFirst()
    local cacheKey = table.concat({ fishSkill, cookSkill, tostring(level), tostring(faction), tostring(settings.hourValue),
        tostring(settings.timeValue), tostring(cookFirst), Guide.RouteMode(), BestPole(fishSkill), settings.castSeconds or 15 }, ":")
    if fishCookCache.key == cacheKey then return fishCookCache.route end
    -- fish this character can catch at all (open spots), each at what the catch is worth to the kitchen
    local catchable, over = {}, {}
    for _, spot in ipairs(TB.Fishing.Spots(level, faction)) do
        for _, f in ipairs(spot.fish or {}) do catchable[f[1]] = true end
    end
    for id in pairs(catchable) do over[id] = TB.Fishing.CatchValue(id, cookFirst) end
    local first = Plan(Candidates("COOKING", over), cookSkill, cookTarget)
    local want = FishUse(first, catchable)
    local ok, fishing = pcall(TB.Fishing.Route, fishSkill, 300, FishOpts(fishSkill, { want = want }))
    if not ok then fishing = nil end
    local caught, catches = {}, 0
    for _, step in ipairs(fishing and fishing.steps or {}) do
        catches = catches + (step.catches or 0)
        for id, n in pairs(step.items or {}) do caught[id] = (caught[id] or 0) + n end
    end
    -- second pass: only what the route catches is the kitchen's own; the rest is bought like any reagent
    local own = {}
    for id in pairs(caught) do own[id] = over[id] or TB.Fishing.CatchValue(id, cookFirst) end
    local steps, cost = Plan(Candidates("COOKING", own), cookSkill, cookTarget)
    if not steps then steps, cost = first, nil end
    -- "uses N from your catch" per cooking step, "keep N for cooking" per fishing step (catch order)
    local left, kept = {}, {}
    for id, n in pairs(caught) do left[id] = n end
    for _, step in ipairs(steps or {}) do
        local re = Re(step.spell, TB.CATALOG and TB.CATALOG[step.spell])
        local uses = 0
        for i = 1, re and #re or 0, 2 do
            local id = re[i]
            if left[id] and left[id] > 0 then
                local n = math.min(left[id], re[i + 1] * (step.crafts or 0))
                left[id], uses, kept[id] = left[id] - n, uses + n, (kept[id] or 0) + n
            end
        end
        step.caughtUses = uses > 0 and uses or nil
        step.station = TB.RECIPE_FOCUS and TB.RECIPE_FOCUS[step.spell] or nil
    end
    local keepLeft = {}
    for id, n in pairs(kept) do keepLeft[id] = n end
    for _, step in ipairs(fishing and fishing.steps or {}) do
        local keep = 0
        for id, n in pairs(step.items or {}) do
            local k = math.min(n, keepLeft[id] or 0)
            if k > 0 then keep, keepLeft[id] = keep + k, keepLeft[id] - k end
        end
        step.keep = keep > 0 and keep or nil
    end
    local route = (fishing or steps) and { fishing = fishing, cooking = steps and { steps = steps, cost = cost } or nil,
        kept = kept, catches = catches, hours = fishing and fishing.hours or 0,
        cost = (fishing and fishing.cost or 0) + (cost or 0), fishSkill = fishSkill, cookSkill = cookSkill } or nil
    fishCookCache.key, fishCookCache.route = cacheKey, route
    return route
end

-- Rows of the combined route: fishing rank rows and spots (gathering rows with spot, lure, catches, hours, keep N),
-- then the cooking steps (with their rank rows) priced with the caught fish.
function Guide.FishCookSteps()
    local route = Guide.FishCookRoute()
    if not route then return nil end
    local list = {}
    local ranks, r = FishRankRows(route.fishing, route.fishSkill), 1
    for _, step in ipairs(route.fishing and route.fishing.steps or {}) do
        while ranks[r] and ranks[r].first <= step.from do list[#list + 1], r = ranks[r], r + 1 end
        local spot = step.spot or {}
        list[#list + 1] = { first = step.from, last = step.to, gather = true, fish = true, name = spot.name, zone = spot.where,
            lure = step.lure and step.lure.id, catches = step.catches, casts = step.casts, hours = step.hours, keep = step.keep,
            prof = "FISHING", value = step.value, lures = step.lures, lureCost = step.lureCost, items = step.items,
            getAway = step.getAway, sameAs = step.sameAs, noneAt = step.noneAt, chance = step.chance,
            ahValue = step.value, net = (step.value or 0) - (step.lureCost or 0) }
    end
    while ranks[r] do list[#list + 1], r = ranks[r], r + 1 end
    if route.cooking then
        local cooking = Guide.Steps("COOKING", route.cookSkill, { steps = route.cooking.steps })
        for _, step in ipairs(cooking or {}) do
            if step.kind == "RANK" or step.last > route.cookSkill then list[#list + 1] = step end
        end
    end
    return list, route
end

----------------------------------------------------------------------
-- Fishing cards (website: time, casts at N s, catches, catch worth, lures + ranks, per hour) over a list of rows: the
-- FISHING PRICE route's steps or Guide.FishCookSteps() (its fishing rows). -> { hours, casts, catches, worth, lures,
-- ranks, cost, perHour, seconds } or nil without fishing rows.
----------------------------------------------------------------------
function Guide.FishingSummary(rows)
    local sum, any = { hours = 0, casts = 0, catches = 0, worth = 0, lures = 0, ranks = 0 }, false
    for _, row in ipairs(rows or {}) do
        if row.fish then
            any = true
            sum.hours = sum.hours + (row.hours or 0)
            sum.casts = sum.casts + (row.casts or 0)
            sum.catches = sum.catches + (row.catches or 0)
            sum.worth = sum.worth + (row.value or 0)
            sum.lures = sum.lures + (row.lureCost or 0)
        elseif row.kind == "RANK" and row.prof == "FISHING" and not row.done then
            sum.ranks = sum.ranks + (row.rank and row.rank.cost or 0)
        end
    end
    if not any then return nil end
    sum.casts = math.floor(sum.casts + 0.5)
    sum.cost = sum.lures + sum.ranks
    sum.perHour = sum.hours > 0 and (sum.worth - sum.cost) / sum.hours or nil
    sum.seconds = MarketSettings().castSeconds or 15
    return sum
end

-- Fishing + Cooking is chosen per profession page (the Cooking guide no longer opens combined because Fishing's was on).
function Guide.FishCookOn(key)
    local by = TB.db and TB.db.view and TB.db.view.fishCookBy
    return by and by[key] == true or false
end
function Guide.SetFishCook(key, on)
    local view = TB.db.view
    view.fishCookBy = view.fishCookBy or {}
    view.fishCookBy[key] = on and true or nil
end

-- One-time lift of a saved fishing hour value from the old 1 g default to the new 10 g default; any other
-- saved value was set by the player and stays. The old global Fishing + Cooking flag is dropped (now per profession).
TB.Listen("LOGIN", function()
    local m = TB.db and TB.db.market
    if m and not m.hourValueLifted then
        if m.hourValue == 10000 then m.hourValue = 100000 end
        m.hourValueLifted = true
    end
    if TB.db and TB.db.view and TB.db.view.fishCook ~= nil then TB.db.view.fishCook = nil end
end)
