----------------------------------------------------------------------
-- Toolbox - Match trade offers to enchanting recipes.
----------------------------------------------------------------------
local TB = Toolbox

-- Forever trade skill categories are independent of the client's language.
local slots = {
    INVTYPE_CHEST = 2495, INVTYPE_ROBE = 2495, INVTYPE_WRIST = 2496, INVTYPE_HAND = 2497,
    INVTYPE_FEET = 2500, INVTYPE_2HWEAPON = 2501, INVTYPE_WEAPON = 2502,
    INVTYPE_WEAPONMAINHAND = 2502, INVTYPE_WEAPONOFFHAND = 2502,
    INVTYPE_SHIELD = 2503, INVTYPE_HOLDABLE = 2504, INVTYPE_NECK = 2505, INVTYPE_CLOAK = 2506,
}
local enchants = {}
for _, cat in pairs(slots) do enchants[cat] = true end

-- Compare both sides in lesser units. Do not count conversions as castable bag stock.
local function Add(t, id, n)
    local swap = TB.ESSENCES[id]
    if swap and swap.per > 1 then id, n = swap.id, n * swap.per end
    t[id] = (t[id] or 0) + n
    return n
end

-- Each source has exactly one conversion target. Keep its own requirement in the bags.
local function CanConvert(reagents, byID, bags)
    local needed, possible = false, true
    for _, mat in ipairs(reagents) do
        if mat.bags < mat.count then
            needed = true
            local swap = TB.ESSENCES[mat.id]
            local reserve = swap and byID[swap.id]
            local count = swap and math.ceil((mat.count - mat.bags) / swap.yield) * swap.per
            if swap and bags(swap.id) - (reserve and reserve.count or 0) >= count then
                mat.convertID, mat.convertCount = swap.id, count
            else
                possible = false
            end
        end
    end
    return needed and possible
end

local function Candidate(recipe, offered, units, total, bags)
    local need, required, reagents, byID = {}, 0, {}, {}
    local ready = recipe.learned == true and not recipe.disabled
    local direct = true
    for _, mat in ipairs(TB.Recipes.Reagents(recipe)) do
        local id = mat.id
        local row = byID[id]
        if not row then
            row = { id = id, count = 0, offered = offered[id] or 0, bags = bags(id) }
            reagents[#reagents + 1], byID[id] = row, row
        end
        row.count = row.count + mat.count
        required = required + Add(need, id, mat.count)
        if row.bags < row.count then ready = false end
        if row.offered < row.count then direct = false end
    end
    if required == 0 then return end
    local overlap = 0
    for id, n in pairs(need) do overlap = overlap + math.min(n, units[id] or 0) end
    local match = overlap == required and (direct and total == required and "exact" or "covered")
        or (overlap > 0 and "partial" or "none")
    return { recipe = recipe, reagents = reagents, ready = ready, match = match,
        convert = CanConvert(reagents, byID, bags), score = overlap / (total + required - overlap) }
end

local priority = { exact = 1, covered = 2, partial = 3, none = 4 }
local function Before(a, b)
    if a.match ~= b.match then return priority[a.match] < priority[b.match] end
    if a.score ~= b.score then return a.score > b.score end
    if a.ready ~= b.ready then return a.ready end
    local x, y = a.recipe, b.recipe
    if (x.learned == true) ~= (y.learned == true) then return x.learned == true end
    if (x.name or "") ~= (y.name or "") then return (x.name or "") < (y.name or "") end
    return x.id < y.id
end

-- nil loc means no target yet. An unsupported target must never suggest unrelated recipes.
function TB.EnchantMatch(recipes, loc, offered, bagCount)
    local rows, units, total, cache = {}, {}, 0, {}
    if loc and not slots[loc] then return rows end
    for id, n in pairs(offered) do total = total + Add(units, id, n) end
    if not loc and total == 0 then return rows end
    local function Bags(id)
        if not cache[id] then cache[id] = bagCount(id) or 0 end
        return cache[id]
    end
    for _, recipe in ipairs(recipes) do
        local entry = TB.CATALOG and TB.CATALOG[recipe.id]
        local cat = recipe.categoryID
        if not enchants[cat] then cat = entry and entry.cat end
        if enchants[cat] and (not loc or cat == slots[loc] or (loc == "INVTYPE_2HWEAPON" and cat == 2502)) then
            local row = Candidate(recipe, offered, units, total, Bags)
            if row and (loc or row.match ~= "none") then rows[#rows + 1] = row end
        end
    end
    table.sort(rows, Before)
    return rows
end
