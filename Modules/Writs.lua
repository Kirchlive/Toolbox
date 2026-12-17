----------------------------------------------------------------------
-- Toolbox - Craftsman's Writs
-- Gold per 100 trade-faction reputation for every writ (TB.WRITS, Data/Writs.lua): the cheapest way to get the item
-- the writ asks for (AH order book, vendor or craft it, TB.Auction.CraftCost) plus the writ itself unless the player
-- has it, and the expected cost of a sealed envelope of each rank (envelope + average fill). Method after
-- AidVir/wow-forever-favor (writs.js), reimplemented here.
----------------------------------------------------------------------
local TB = Toolbox

TB.Writs = {}
local W = TB.Writs

-- copper for qty units bought: the order book (TB.Market), else the known unit price (scan, merchant, vendor list)
local function BuyCost(id, qty)
    local cost = TB.Market and TB.Market.BuyCost and TB.Market.BuyCost(id, qty)
    if cost then return cost end
    local unit = TB.Auction and TB.Auction.UnitPrice and TB.Auction.UnitPrice(id)
    return unit and unit * qty or nil
end

-- the cheaper of buying qty and crafting it (unit craft cost; recursion and the buy/craft pick are Auction's)
local function Fill(item, qty)
    local buy = BuyCost(item, qty)
    local unit, how = nil, nil
    if TB.Auction and TB.Auction.CraftCost then unit, how = TB.Auction.CraftCost(item) end
    if how == "craft" and unit and (not buy or unit * qty < buy) then
        return math.floor(unit * qty + 0.5), "craft"
    end
    if buy then return buy, "buy" end
end

local function OtherSide(side)
    side = side or UnitFactionGroup("player")
    return side == "Horde" and "Alliance" or side == "Alliance" and "Horde" or nil
end

local function Rep(writ)
    return tonumber(writ.rep) or (TB.WRIT_REP and TB.WRIT_REP[writ.rank]) or 0
end

-- opts = { rank, prof, side (player's faction by default), haveWrit } ("All"/nil = no filter)
-- -> rows { writ, item, qty, fill, how, writCost, rep, per100, ok } cheapest per 100 rep first, unpriced last
function W.Rows(opts)
    opts = opts or {}
    local other, rows = OtherSide(opts.side), {}
    for _, writ in ipairs(TB.WRITS or {}) do
        local rankOk = not opts.rank or opts.rank == "All" or writ.rank == opts.rank
        local profOk = not opts.prof or opts.prof == "All" or writ.prof == opts.prof
        if writ.side ~= other and rankOk and profOk then
            local qty, rep = tonumber(writ.qty) or 1, Rep(writ)
            local fill, how = Fill(writ.item, qty)
            local writCost = opts.haveWrit and 0 or BuyCost(writ.id, 1)
            local ok = fill ~= nil and writCost ~= nil and rep > 0
            rows[#rows + 1] = { writ = writ, item = writ.item, qty = qty, fill = fill, how = how, writCost = writCost,
                rep = rep, ok = ok, per100 = ok and (fill + writCost) / rep * 100 or nil }
        end
    end
    table.sort(rows, function(a, b)
        if (a.per100 ~= nil) ~= (b.per100 ~= nil) then return a.per100 ~= nil end
        if a.per100 and a.per100 ~= b.per100 then return a.per100 < b.per100 end
        return (a.writ.id or 0) < (b.writ.id or 0)
    end)
    return rows
end

-- A sealed envelope gives a random writ of its rank: its price + the average fill of the writs this side can do.
-- -> { [rank] = { envelope, cost, avgFill, rep, per100 } } (fields nil where nothing is priced)
function W.Envelopes(side)
    local out, other = {}, OtherSide(side)
    for rank, envelope in pairs(TB.ENVELOPES or {}) do
        local sum, n = 0, 0
        for _, writ in ipairs(TB.WRITS or {}) do
            if writ.rank == rank and writ.side ~= other then
                local fill = Fill(writ.item, tonumber(writ.qty) or 1)
                if fill then sum, n = sum + fill, n + 1 end
            end
        end
        local avgFill = n > 0 and sum / n or nil
        local cost = BuyCost(envelope, 1)
        local rep = TB.WRIT_REP and TB.WRIT_REP[rank] or 0
        local total = cost and avgFill and cost + avgFill
        out[rank] = { envelope = envelope, cost = cost, avgFill = avgFill, rep = rep,
            per100 = total and rep > 0 and total / rep * 100 or nil }
    end
    return out
end
