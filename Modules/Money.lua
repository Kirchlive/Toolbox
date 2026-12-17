----------------------------------------------------------------------
-- Toolbox - Money
-- Crafts that make money (MARKET tab, MONEY): the character's learned recipes ranked by sustainable profit per day =
-- profit per craft x crafts the market buys per day at the player's share. Method after AidVir/wow-forever-favor
-- (money.js, MIT), reimplemented: sell price after the AH cut and a lost deposit (TB.Market
-- .SellNet), reagents priced by walking the order book for a whole day's crafts (TB.Market.BuyCost), demand from the
-- measured units sold per day, reliability flags. Nil-safe without market data (then nothing ranks).
----------------------------------------------------------------------
local TB = Toolbox

TB.Money = {}
local M = TB.Money

local MIN_SALES = 5        -- fewer units sold in the history: "few sales" (risk)
local MIN_HOURS = 6        -- before this much sales history the demand is a guess
local GUESS_ABSORB = 0.25  -- guessed demand per day = a quarter of the units listed now
local CROWD_DAYS = 2       -- above this many days of supply the share shrinks (TB.Market.Share)
local OVER_DAYS = 3        -- above this many days of supply: oversupplied
local SPIKE = 0.5          -- price up 50 % on 24 h: possibly manipulated
local FALLING = -0.05      -- down 5 % a day
local SUPPLY_UP = 0.5      -- 50 % more listed than 24 h ago
local THIN = 1.15          -- a day's reagents 15 % (and 1 s) over the cheapest listings
local VENDOR_CRAFTS = 20   -- crafts a day when the product goes to the vendor
local MAX_DEPTH = 200      -- crafts priced at most for one day

local function Market() return TB.Market end
local function Call(name, ...)
    local mk = Market()
    local fn = mk and mk[name]
    if fn then return fn(...) end
end

local RARE_STATIONS = { ["Black Anvil"] = true, ["Black Forge"] = true, ["Icebellow Anvil"] = true, ["Moonwell"] = true,
    ["the Jaedenar Corrupt Moonwell"] = true, ["Sacred Moonstone"] = true }
-- Trade Goods subclasses (C_Item.GetItemInfoInstant classID 7) per gather kind; raw fish are Meat (8).
-- shortcut: classified by item subclass, not by the source's hand-kept id sets; upgrade if an item lands wrong.
local GATHER_SUBCLASS = { [9] = "HERB", [7] = "ORE", [6] = "LEATHER", [5] = "CLOTH", [8] = "FISH" }

local function GatherKind(id)
    if not (C_Item and C_Item.GetItemInfoInstant) then return nil end
    local _, _, _, _, _, classID, subclassID = C_Item.GetItemInfoInstant(id)
    return classID == 7 and GATHER_SUBCLASS[subclassID] or nil
end

local function VendorSell(id)
    if not (C_Item and C_Item.GetItemInfo) then return nil end
    local v = select(11, C_Item.GetItemInfo(id))
    return type(v) == "number" and v > 0 and v or nil
end

-- Cost of qty units of a reagent: the order book (nil when the AH cannot supply that many), a vendor, or crafting
-- it; without a book the last known unit price counts (scan or merchant memory). -> copper, how
local function UnitsCost(id, qty)
    local best, how
    local function take(cost, kind) if cost and (not best or cost < best) then best, how = cost, kind end end
    local book = Call("Book", id)
    take(Call("BuyCost", id, qty), "ah")
    local A = TB.Auction
    local unit, source = nil, nil
    if A and A.UnitPrice then unit, source = A.UnitPrice(id) end
    if unit and (source == "VENDOR" or not (book and #book > 0)) then take(unit * qty, source == "VENDOR" and "vendor" or "ah") end
    if A and A.CraftCost then
        local each, kind = A.CraftCost(id)
        if each and kind == "craft" then take(each * qty, "craft") end
    end
    return best, how
end

-- What qty units of an own gathered reagent are worth (source: count them at what selling them would bring): the
-- AH net up to the day's demand at the player's share, the vendor price for the rest; "free" mode counts nothing.
local function OwnValue(id, qty, mode)
    if mode == "free" then return 0 end
    local vendor = VendorSell(id) or 0
    local net = Call("SellNet", id)
    local cap = math.floor((Call("SoldPerDay", id) or 0) * (Call("Share", id) or 0.5))
    local onAh = (net and net > vendor) and math.min(qty, cap) or 0
    return onAh * net + (qty - onAh) * vendor
end

-- Reagents for n crafts; opts.own = bag items count free, opts.gather = { HERB = true, ... } kinds the player gathers
-- (priced by OwnValue, opts.gatherMode "market"|"free"). -> total copper, details | nil when one cannot be had
local function ReagentCost(recipe, n, opts)
    local total, details = 0, {}
    for _, reagent in ipairs(recipe.reagents or {}) do
        local need = (reagent.count or 1) * n
        if opts.own and TB.BagCount then need = math.max(0, need - TB.BagCount(reagent.id)) end
        local cost, how = 0, "bags"
        local kind = opts.gather and need > 0 and GatherKind(reagent.id)
        if kind and opts.gather[kind] then
            cost, how = OwnValue(reagent.id, need, opts.gatherMode), "own"
        elseif need > 0 then
            cost, how = UnitsCost(reagent.id, need)
            if not cost then return nil end
        end
        total = total + cost
        details[#details + 1] = { item = reagent.id, qty = (reagent.count or 1) * n, cost = cost, how = how }
    end
    return total, details
end

local function Flag(row, kind, code) table.insert(row.flags[kind], code) end

local function Evaluate(recipe, opts, timeCost)
    local id, qty = recipe.out, math.max(1, tonumber(recipe.n) or 1)
    local net = Call("SellNet", id)
    local vend = VendorSell(id)
    if not net and not vend then return nil end
    local listed = Call("Listed", id) or 0
    local perDay = Call("SoldPerDay", id)
    local hours = Call("Hours", id)
    local guess = perDay == nil or (hours ~= nil and hours < MIN_HOURS)
    if guess then perDay = listed * GUESS_ABSORB end
    local supplyDays = not guess and (perDay > 0 and listed / perDay or (listed > 0 and math.huge or 0)) or nil
    local toVendor = vend ~= nil and (not net or net <= vend)
    local sellUnit = toVendor and vend or net
    local plainShare = opts.share or (TB.Market and TB.Market.Settings and TB.Market.Settings().share) or 0.5
    local share = guess and plainShare or Call("Share", id) or plainShare
    local crafts = toVendor and VENDOR_CRAFTS or perDay * share / qty

    local top = ReagentCost(recipe, 1, opts)
    if not top then return nil end
    local n, supplyCap = math.min(MAX_DEPTH, math.max(1, math.ceil(crafts))), nil
    local deep, details = ReagentCost(recipe, n, opts)
    if not deep then -- the AH cannot supply a full day: the most crafts it can
        local lo, hi = 1, n
        while hi - lo > 1 do
            local mid = math.floor((lo + hi) / 2)
            if ReagentCost(recipe, mid, opts) then lo = mid else hi = mid end
        end
        n, supplyCap = lo, lo
        deep, details = ReagentCost(recipe, lo, opts)
        crafts = math.min(crafts, lo)
    end
    local cost = deep / n
    local profit = sellUnit * qty - cost - timeCost
    local row = { recipe = recipe, id = recipe.id, name = recipe.name, prof = recipe.prof, item = id, qty = qty,
        sellNet = sellUnit, vendor = toVendor, cost = math.floor(cost + 0.5), profit = math.floor(profit + 0.5),
        margin = cost > 0 and profit / cost or (profit > 0 and math.huge or 0), soldPerDay = perDay, share = share,
        listed = listed, supplyDays = supplyDays, crafts = crafts, daily = math.floor(profit * crafts + 0.5),
        flags = { risk = {}, warn = {}, info = {} }, details = { reagents = details } }
    -- selling breakdown for the details (own faction house: SellPrice when Market has it)
    local today = Call("SellPrice", id) or Call("Price", id)
    row.today, row.net = today, net
    row.gross = today and (Call("ProjectPrice", today, id, 1) or today) or nil
    row.deposit = vend and math.floor(vend * 0.15 + 0.5) * ((supplyDays or 0) > OVER_DAYS and 2 or 1) or 0
    row.top, row.hours, row.yourSales = math.floor(top + 0.5), hours, crafts * qty
    row.vendorEach, row.avgSold = vend, Call("AvgSold", id) -- vendor sell price (row.vendor stays the "vendor it" flag)

    if not toVendor then
        local trend = Call("Trend", id)
        local book = Call("Book", id)
        if guess then Flag(row, "info", "guess")
        elseif perDay * (hours or 24) / 24 < (opts.minSales or MIN_SALES) then Flag(row, "risk", "few_sales") end
        if perDay == 0 and (not book or #book <= 2) then Flag(row, "risk", "one_listing") end
        if trend and trend.pct24 and trend.pct24 > SPIKE then Flag(row, "risk", "spike") end
        if supplyDays and supplyDays > OVER_DAYS then Flag(row, "warn", "oversupplied") end
        if trend and trend.perDay and trend.perDay <= FALLING then Flag(row, "warn", "falling") end
        if trend and trend.supply and trend.supply >= SUPPLY_UP then Flag(row, "warn", "supply_rising") end
    elseif net then
        Flag(row, "info", "vendor_it")
    end
    if cost > top * THIN and cost - top > 100 then Flag(row, "warn", "thin_reagents") end
    if supplyCap then Flag(row, "warn", "reagent_supply") end
    row.risky = #row.flags.risk > 0

    -- unlearned recipe with a priced pattern: how many crafts pay it back
    if recipe.learned == false and TB.RECIPE_ITEMS and TB.RECIPE_ITEMS[recipe.id] then
        local pattern = TB.RECIPE_ITEMS[recipe.id][1]
        local price = pattern and TB.Auction and TB.Auction.UnitPrice and TB.Auction.UnitPrice(pattern)
        if price then
            local payback = profit > 0 and math.ceil(price / profit) or nil
            row.pattern = { item = pattern, price = price, payback = payback,
                days = payback and crafts > 0 and payback / crafts or nil }
        end
    end
    -- Favor recipe: its Favor cost in gold at today's cheapest gold per Favor (crates), and its payback
    local favor = recipe.learned == false and TB.Recipes and TB.Recipes.IsFavor and TB.Recipes.IsFavor(recipe)
    if type(favor) == "number" and opts._perFavor then
        local gold = math.floor(favor * opts._perFavor + 0.5)
        local payback = profit > 0 and math.ceil(gold / profit) or nil
        row.favor = { cost = favor, gold = gold, payback = payback, days = payback and crafts > 0 and payback / crafts or nil }
    end
    return row
end

-- opts: { sort = "daily"|"profit"|"margin", share, own (bag reagents free), gather = { HERB, ORE, LEATHER, CLOTH,
-- FISH } + gatherMode "market"|"free", minSales, minProfit (copper), minMargin (fraction), timeValue, unlearned
-- (recipes not learned yet whose required rank the skill reaches, with pattern / Favor payback), showRisky, showLoss
-- (loss and filtered rows), all (= both) }
-- -> the rows (array) carrying .rows (itself), .hidden = { loss, filtered, risky, noPrice, cooldown, station },
--    .best (first row), .hours (longest sales history)
function M.Rank(opts)
    opts = opts or {}
    local showRisky, showLoss = opts.showRisky or opts.all, opts.showLoss or opts.all
    local hidden = { loss = 0, filtered = 0, risky = 0, noPrice = 0, cooldown = 0, station = 0 }
    if opts.unlearned and TB.Favor then -- gold per Favor of the cheapest crate (BestPerFavor applies the page settings)
        if TB.Favor.BestPerFavor then opts._perFavor = TB.Favor.BestPerFavor()
        elseif TB.Favor.Rows then
            for _, f in ipairs(TB.Favor.Rows() or {}) do if f.perFavor then opts._perFavor = f.perFavor break end end
        end
    end
    -- Settings() fills the defaults (timeValue 500) the raw db table lacks on a first ranking
    local db = TB.Market and TB.Market.Settings and TB.Market.Settings() or (TB.db and TB.db.market) or {}
    local timeCost = tonumber(opts.timeValue or db.timeValue) or 0
    local R = TB.Recipes
    local rows = { hidden = hidden, hours = 0 }
    rows.rows = rows
    if not R then return rows end
    for _, p in ipairs(R.Professions and R.Professions() or {}) do
        if p.learned then
            local skill = p.rank or 0
            for _, recipe in ipairs(R.Get(p.key) or {}) do
                local usable = recipe.learned ~= false and not recipe.disabled
                if not usable and opts.unlearned and recipe.learned == false and R.RequiredRank then
                    usable = (R.RequiredRank(recipe) or math.huge) <= skill
                end
                if usable and recipe.out and recipe.reagents and #recipe.reagents > 0 then
                    local focus = TB.RECIPE_FOCUS and TB.RECIPE_FOCUS[recipe.id]
                    if TB.CRAFT_COOLDOWN and TB.CRAFT_COOLDOWN[recipe.id] then
                        hidden.cooldown = hidden.cooldown + 1 -- a cooldown caps it far below any daily demand
                    elseif focus and RARE_STATIONS[focus] and not db.rareStations then
                        hidden.station = hidden.station + 1
                    else
                        local row = Evaluate(recipe, opts, timeCost)
                        local filtered = row and row.profit > 0 and ((opts.minProfit and row.profit < opts.minProfit)
                            or (opts.minMargin and row.margin < opts.minMargin))
                        if not row then hidden.noPrice = hidden.noPrice + 1
                        elseif row.profit <= 0 and not showLoss then hidden.loss = hidden.loss + 1
                        elseif filtered and not showLoss then hidden.filtered = hidden.filtered + 1
                        elseif row.risky and not showRisky then hidden.risky = hidden.risky + 1
                        else
                            rows[#rows + 1] = row
                            rows.hours = math.max(rows.hours, row.hours or 0)
                        end
                    end
                end
            end
        end
    end
    local key = (opts.sort == "profit" or opts.sort == "margin") and opts.sort or "daily"
    table.sort(rows, function(a, b)
        if a[key] ~= b[key] then return a[key] > b[key] end
        return (a.name or "") < (b.name or "")
    end)
    rows.best = rows[1]
    return rows
end

-- Reverse recipe index from the client catalogue (TB.CATALOG[spell] = { out, re = { id, n, ... } }), built once.
local madeBy, usedIn
local function Index()
    if madeBy then return end
    madeBy, usedIn = {}, {}
    for spell, c in pairs(TB.CATALOG or {}) do
        if c.out then madeBy[c.out] = madeBy[c.out] or {}; table.insert(madeBy[c.out], spell) end
        local re = c.re or {}
        for i = 1, #re, 2 do usedIn[re[i]] = usedIn[re[i]] or {}; table.insert(usedIn[re[i]], spell) end
    end
end

local function RecipeRefs(spells)
    local out = {}
    for _, spell in ipairs(spells or {}) do
        local r = TB.Recipes and TB.Recipes.Find and TB.Recipes.Find(spell)
        local name = r and r.name or (C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(spell))
        out[#out + 1] = { id = spell, name = name, prof = r and r.prof, learned = r and r.learned ~= false }
    end
    table.sort(out, function(a, b) return (a.name or "") < (b.name or "") end)
    return out
end

-- Look up an item (MARKET tab, LOOKUP): own house price/net/listed/demand/trend, Blackwater, and the recipes that make
-- or use it.
function M.Lookup(id)
    id = tonumber(id)
    if not id then return nil end
    Index()
    local n = TB.MARKET and TB.MARKET.neutral and TB.MARKET.neutral[id]
    return { id = id, price = Call("SellPrice", id) or Call("Price", id), sellNet = Call("SellNet", id),
        listed = Call("Listed", id), perDay = Call("SoldPerDay", id), hours = Call("Hours", id), trend = Call("Trend", id),
        vendor = VendorSell(id), neutral = n and { price = n.m or (n.b and n.b[1]), listed = n.l } or nil,
        madeBy = RecipeRefs(madeBy[id]), usedIn = RecipeRefs(usedIn[id]) }
end
