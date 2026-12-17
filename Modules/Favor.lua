----------------------------------------------------------------------
-- Toolbox - Merchant's Favor crates
-- Every Waylaid Crate (TB.CRATES, Data/Favor.lua) ranked by gold per Favor: the empty crate (unless the player owns
-- crates) + its cheapest accepted bundle, bought or crafted from raw materials (TB.CRATE_RECIPES) for the
-- professions the character has; the Performance Bonus rank adds 5 % expected Favor per rank. Plan() fills a Favor
-- goal greedily on a copy of the order book it consumes, so later crates pay for the thinner stock.
-- Method after AidVir/wow-forever-favor (app.js), reimplemented here.
----------------------------------------------------------------------
local TB = Toolbox

TB.Favor = {}
local F = TB.Favor

local PLAN_STEPS = 2000 -- crates the goal planner adds at most

-- Prices: ctx.book (planner) = per item a mutable copy of TB.Market.Book's flat {p1, q1, p2, q2, ...}; without a
-- book for the item (no market data) the unit price is used and nothing is consumed.
local function Book(ctx, id)
    if not ctx.book then return nil end
    local copy = ctx.book[id]
    if copy == nil then
        local src = TB.Market and TB.Market.Book and TB.Market.Book(id)
        copy = {}
        for i = 1, #(src or {}) do copy[i] = src[i] end
        ctx.book[id] = copy
    end
    return #copy > 0 and copy or nil
end

local function Walk(book, qty, consume)
    local cost, left, i = 0, qty, 1
    while left > 0 and i < #book do
        local take = math.min(left, book[i + 1])
        cost, left = cost + take * book[i], left - take
        if consume then book[i + 1] = book[i + 1] - take end
        i = i + 2
    end
    if left > 0 then return nil end
    if consume then -- drop empty tiers
        local j = 1
        while j < #book do
            if book[j + 1] <= 0 then table.remove(book, j) table.remove(book, j) else j = j + 2 end
        end
    end
    return cost
end

local function Cost(ctx, id, qty, consume)
    local book = Book(ctx, id)
    if book then return Walk(book, qty, consume) end
    local cost = not ctx.book and TB.Market and TB.Market.BuyCost and TB.Market.BuyCost(id, qty)
    if cost then return cost end
    local unit = TB.Auction and TB.Auction.UnitPrice and TB.Auction.UnitPrice(id)
    return unit and unit * qty or nil
end

local function Key(prof) return prof and (tostring(prof):upper():gsub("[%s']", "_")) end

-- professions crafting is allowed for: opts.craft, else the character's own
local function CraftAllowed(opts, prof)
    if opts.craft then return opts.craft[prof] or opts.craft[Key(prof)] or false end
    return TB.Recipes and TB.Recipes.Skill and (TB.Recipes.Skill(Key(prof)) or 0) > 0 or false
end

-- cheapest way to get qty of item: buy, or craft from raw (fractional mats per unit, rounded up per material)
-- -> { cost, how = "buy"|"craft", prof, mats = {{item, qty}} } or nil
local function Acquire(ctx, opts, item, qty)
    local best
    local buy = Cost(ctx, item, qty)
    if buy then best = { cost = buy, how = "buy", mats = { { item, qty } } } end
    local recipe = TB.CRATE_RECIPES and TB.CRATE_RECIPES[item]
    if recipe and CraftAllowed(opts, recipe.prof) then
        local cost, mats = 0, {}
        for _, mat in ipairs(recipe.mats or {}) do
            -- Data/Favor.lua writes { item =, qty = }; positional pairs are accepted too (like the bundles)
            local id, per = mat.item or mat[1], mat.qty or mat[2]
            local need = math.ceil(per * qty - 1e-9)
            local c = Cost(ctx, id, need)
            if not c then cost = nil break end
            cost = cost + c
            mats[#mats + 1] = { id, need }
        end
        if cost and (not best or cost < best.cost) then best = { cost = cost, how = "craft", prof = recipe.prof, mats = mats } end
    end
    return best
end

local function Evaluate(ctx, opts, crate)
    local crateCost = opts.ownCrates and 0 or (crate.id and Cost(ctx, crate.id, 1)) or nil
    local best, bestBundle, all = nil, nil, {}
    for _, bundle in ipairs(crate.bundles or {}) do
        local item, qty = bundle[1] or bundle.item, bundle[2] or bundle.qty
        local got = Acquire(ctx, opts, item, qty)
        -- every accepted bundle for the page's details (cost, how, units listed)
        local listed = TB.Market and TB.Market.Listed and TB.Market.Listed(item)
        all[#all + 1] = { item = item, qty = qty, cost = got and got.cost, how = got and got.how, listed = listed }
        if got and (not best or got.cost < best.cost) then best, bestBundle = got, bundle end
    end
    for _, b in ipairs(all) do b.best = best ~= nil and b.cost == best.cost and b.item == (bestBundle[1] or bestBundle.item) end
    local favor = (tonumber(crate.favor) or 0) * (1 + 0.05 * (tonumber(opts.bonusRank) or 0))
    local total = best and crateCost and best.cost + crateCost
    return { crate = crate, bundle = bestBundle, bundles = all, how = best and best.how, prof = best and best.prof,
        mats = best and best.mats,
        cost = best and best.cost, crateCost = crateCost, favor = favor,
        perFavor = total and favor > 0 and total / favor or nil }
end

local function Level(opts) return tonumber(opts.level) or (UnitLevel and UnitLevel("player")) or 60 end

local function Rows(ctx, opts)
    local rows, level = {}, Level(opts)
    for _, crate in ipairs(TB.CRATES or {}) do
        if (tonumber(crate.level) or 0) <= level then rows[#rows + 1] = Evaluate(ctx, opts, crate) end
    end
    table.sort(rows, function(a, b)
        if (a.perFavor ~= nil) ~= (b.perFavor ~= nil) then return a.perFavor ~= nil end
        if a.perFavor and a.perFavor ~= b.perFavor then return a.perFavor < b.perFavor end
        return tostring(a.crate.name) < tostring(b.crate.name)
    end)
    return rows
end

-- opts = { bonusRank 0-3, ownCrates, level, craft = { [prof] = true } }
-- -> rows { crate, bundle, how, mats, cost (bundle), crateCost, favor (expected), perFavor } cheapest per Favor first
function F.Rows(opts) return Rows({}, opts or {}) end

-- Cheapest gold per Merchant's Favor right now (the best crate), cached a few seconds: values Favor recipes in gold.
local bestAt, bestValue
function F.BestPerFavor()
    local now = GetTime and GetTime() or 0
    if not bestAt or now - bestAt > 5 then
        -- the FAVOR page's bonus rank and own-crates setting, so the gold value matches what that page shows
        local db = TB.Market and TB.Market.Settings and TB.Market.Settings() or (TB.db and TB.db.market) or {}
        local row = F.Rows({ bonusRank = db.favorBonus, ownCrates = db.ownCrates })[1]
        bestAt, bestValue = now, row and row.perFavor
    end
    return bestValue
end

-- Greedy: take the crate cheapest per Favor on what is still listed, consume its materials, repeat.
-- -> { total = Favor, cost, short = goal not reached, groups = {{crate, bundle, how, count, cost, favor}} }
function F.Plan(goal, opts)
    opts = opts or {}
    goal = tonumber(goal) or 0
    local ctx, groups, byKey = { book = {} }, {}, {}
    local favor, cost, steps = 0, 0, 0
    while favor < goal and steps < PLAN_STEPS do
        steps = steps + 1
        local row = Rows(ctx, opts)[1]
        if not (row and row.perFavor) then break end
        local key = tostring(row.crate.id or row.crate.name) .. "|" .. tostring(row.bundle and (row.bundle[1] or row.bundle.item)) .. "|" .. row.how
        local group = byKey[key]
        if not group then
            group = { crate = row.crate, bundle = row.bundle, how = row.how, count = 0, cost = 0, favor = 0 }
            byKey[key] = group
            groups[#groups + 1] = group
        end
        -- without an order book for its items nothing is used up and the next pick would be the same row: add every
        -- crate still needed in one step (2000 identical full recomputes froze the UI)
        local booked = not opts.ownCrates and row.crate.id and Book(ctx, row.crate.id) ~= nil
        for _, mat in ipairs(row.mats or {}) do booked = booked or Book(ctx, mat[1]) ~= nil end
        local n = booked and 1 or math.max(1, math.ceil((goal - favor) / math.max(row.favor, 1e-9)))
        local spent = row.cost + row.crateCost
        group.count, group.cost, group.favor = group.count + n, group.cost + spent * n, group.favor + row.favor * n
        favor, cost = favor + row.favor * n, cost + spent * n
        for _, mat in ipairs(row.mats or {}) do Cost(ctx, mat[1], mat[2], true) end
        if not opts.ownCrates and row.crate.id then Cost(ctx, row.crate.id, 1, true) end
    end
    return { total = favor, cost = cost, short = favor < goal, groups = groups }
end
