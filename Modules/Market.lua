----------------------------------------------------------------------
-- Toolbox - Market
-- One view of the Auction House market per item from two sources: the updater's realm-exact snapshot
-- (Data/Market.lua -> TB.MARKET, written outside the game by Tools/update_market.py) and Toolbox's own full scans
-- (TB.Auction.ScanBook / ScanSales). Per item the newest source wins; sales prefer the updater entry. Methods after
-- AidVir/wow-forever-favor (MIT, see NOTICE.txt), reimplemented here. Every call is nil-safe without data.
----------------------------------------------------------------------
local TB = Toolbox

TB.Market = {}
local M = TB.Market

local AH_CUT, DEPOSIT, CROWD_DAYS, OVER_DAYS, FLOOR = 0.95, 0.15, 2, 3, 0.4
local DEFAULTS = { share = 0.5, timeValue = 500, waitDays = 3, neutral = false, mode = "afk",
    hourValue = 100000 } -- copper per hour of the player's time (fishing route), 10 g like the source

local function Secret(v) return issecretvalue ~= nil and issecretvalue(v) end

-- TB.db.market with the defaults filled in (lazily: TB.db exists only after login)
function M.Settings()
    local db = TB.db
    if not db then return DEFAULTS end
    if type(db.market) ~= "table" then db.market = {} end
    for key, value in pairs(DEFAULTS) do
        if db.market[key] == nil then db.market[key] = value end
    end
    return db.market
end

local function Tiers(book) return type(book) == "table" and #book >= 2 and book or nil end

-- the updater's entry of an item (faction house, or Blackwater with neutral)
local function Api(id, neutral)
    local market = TB.MARKET
    local items = type(market) == "table" and (neutral and market.neutral or market.items)
    return type(items) == "table" and items[tonumber(id) or 0] or nil
end

local function Updated()
    return type(TB.MARKET) == "table" and tonumber(TB.MARKET.updated) or nil
end

-- the own full scan's tiers and when they were read
local function Scan(id)
    local auction = TB.Auction
    if not (auction and auction.ScanBook) then return nil end
    local book, at = auction.ScanBook(id)
    if Tiers(book) then return book, tonumber(at) or 0 end
end

local function SumUnits(book)
    local n = 0
    for i = 2, #book, 2 do n = n + (tonumber(book[i]) or 0) end
    return n
end

-- "scan" | "api" | nil: the newer of the own scan and the updater's snapshot (a tie goes to the own scan)
function M.Source(id)
    local _, at = Scan(id)
    local api = Api(id)
    local hasApi = api ~= nil and Tiers(api.b) ~= nil
    -- a carried last-known price (s = seen) loses to any own scan read after it
    if at and (not hasApi or at >= (tonumber(api.s) or Updated() or 0)) then return "scan" end
    if hasApi then return "api" end
end

-- two tier lists merged by unit price
local function Merge(a, b)
    local out, i, j = {}, 1, 1
    while i <= #a or j <= #b do
        if j > #b or (i <= #a and a[i] <= b[j]) then
            out[#out + 1], out[#out + 2], i = a[i], a[i + 1], i + 2
        else
            out[#out + 1], out[#out + 2], j = b[j], b[j + 1], j + 2
        end
    end
    return out
end

-- {p1, q1, p2, q2, ...} cheapest first (unit copper, units), Blackwater merged in when db.market.neutral (buying
-- only: own = true gives the own-faction book, where the player sells); or nil
function M.Book(id, own)
    local source, book = M.Source(id), nil
    if source == "scan" then book = Scan(id) elseif source == "api" then book = Api(id).b end
    local neutral = not own and M.Settings().neutral and Api(id, true)
    if neutral and Tiers(neutral.b) then book = book and Merge(book, neutral.b) or neutral.b end
    return book
end

-- copper for qty units walking the book cheapest first; nil when the book cannot supply them
function M.BuyCost(id, qty)
    qty = tonumber(qty) or 0
    if qty <= 0 then return 0 end
    local book = M.Book(id)
    if not book then return nil end
    local left, cost = qty, 0
    for i = 1, #book - 1, 2 do
        local take = math.min(left, tonumber(book[i + 1]) or 0)
        cost, left = cost + take * book[i], left - take
        if left <= 0 then return cost end
    end
end

-- units listed now (the updater's count, else the winner's tiers)
function M.Listed(id)
    local source = M.Source(id)
    if source == "api" then
        local entry = Api(id)
        return tonumber(entry.l) or SumUnits(entry.b)
    end
    local book = source == "scan" and Scan(id)
    return book and SumUnits(book) or 0
end

-- { d = units per day, a = average sold copper, h = hours of history }: the updater's entry, else the own scan (its
-- hours are store-wide, so a longer own history is no better estimate for one item)
local function Sales(id)
    local auction = TB.Auction
    local scan = auction and auction.ScanSales and auction.ScanSales(id)
    scan = type(scan) == "table" and (tonumber(scan.h) or 0) > 0 and scan or nil
    local entry = Api(id)
    local api = entry and (tonumber(entry.h) or 0) > 0 and { d = entry.d, a = entry.a, h = entry.h } or nil
    return api or scan
end

-- hours of sales history behind SoldPerDay (the chosen source), or nil
function M.Hours(id)
    local sales = Sales(id)
    return sales and tonumber(sales.h) or nil
end

-- average price units were taken off the AH at (the sales source Hours/SoldPerDay use)
function M.AvgSold(id)
    local sales = Sales(id)
    return sales and tonumber(sales.a) or nil
end

function M.SoldPerDay(id)
    local sales = Sales(id)
    return sales and tonumber(sales.d) or nil
end

local function Lower(listing, avg)
    avg = tonumber(avg)
    if avg and avg <= 0 then avg = nil end
    if listing and avg then return math.min(listing, avg) end
    return listing or avg
end

-- unit price to reckon with: the lower of the cheapest listing and the average sold price
function M.Price(id)
    local book = M.Book(id)
    local sales = Sales(id)
    return Lower(book and book[1], sales and sales.a)
end

-- selling price to reckon with: the same rule on the own-faction house only (Blackwater is never a place to sell)
function M.SellPrice(id)
    local book = M.Book(id, true)
    local sales = Sales(id)
    return Lower(book and book[1], sales and sales.a)
end

-- the updater's side only (Auction.UnitPrice uses it, so it never calls back into Auction) -> copper, updated unix
function M.ApiPrice(id)
    local entry = Api(id)
    if not entry then return nil end
    local book = Tiers(entry.b)
    local price = Lower(book and book[1], entry.a)
    if price then return price, tonumber(entry.s) or Updated() end
end

-- Seconds since this item's updater price was seen: 0 for a current snapshot entry, > 0 for a last known price the
-- updater carried (s = seen; not listed now, Listed() = 0, no sales invented; dropped after 7 days); nil without one
function M.PriceAge(id)
    local entry = Api(id)
    if not (entry and Tiers(entry.b) or entry and entry.a) then return nil end
    local seen = tonumber(entry.s)
    return seen and math.max(0, time() - seen) or 0
end

-- { perDay, pct24, supply } from the updater's market points (t = { p24, p72, l24, l72 }, named or in that order)
function M.Trend(id)
    local entry = Api(id)
    local t = entry and type(entry.t) == "table" and entry.t
    if not t then
        -- no trend points: the own scan's sold prices, counted at half
        local perDay = TB.Auction and TB.Auction.ScanSoldTrend and TB.Auction.ScanSoldTrend(id)
        return perDay and { perDay = perDay, sold = true } or nil
    end
    local m0, p24, p72 = tonumber(entry.m), tonumber(t.p24 or t[1]), tonumber(t.p72 or t[2])
    if not (m0 and m0 > 0) then return nil end
    local pct24 = p24 and p24 > 0 and m0 / p24 - 1 or nil
    local perDay = p72 and p72 > 0 and (m0 / p72) ^ (1 / 3) - 1 or pct24
    if not perDay then return nil end
    local l0, l24 = tonumber(entry.l), tonumber(t.l24 or t[3])
    return { perDay = perDay, pct24 = pct24, supply = l0 and l24 and l24 > 0 and l0 / l24 - 1 or nil }
end

-- p days ahead: a falling price keeps falling (at most -50 % a day, never below 40 %); a rise is never projected
function M.ProjectPrice(p, id, days)
    p = tonumber(p)
    if not p then return nil end
    local trend = M.Trend(id)
    if not (trend and trend.perDay < 0) then return p end
    return math.floor(p * math.max(FLOOR, (1 + math.max(trend.perDay, -0.5)) ^ (tonumber(days) or 1)))
end

local function SupplyDays(id)
    local perDay = M.SoldPerDay(id)
    if not (perDay and perDay > 0) then return nil end
    return M.Listed(id) / perDay
end

-- the player's share of the daily sales, shrinking in proportion once more than 2 days of supply are listed
function M.Share(id)
    local share = tonumber(M.Settings().share) or DEFAULTS.share
    local days = SupplyDays(id)
    if days and days > CROWD_DAYS then share = share * CROWD_DAYS / days end
    return share
end

local function VendorSell(id)
    if not (C_Item and C_Item.GetItemInfo) then return 0 end
    local sell = select(11, C_Item.GetItemInfo(tonumber(id) or 0))
    -- not cached yet: ask the client once (TB.ItemLink's request); ITEMS_LOADED repaints the pages (P15)
    if sell == nil and TB.ItemLink and tonumber(id) then TB.ItemLink(id) end
    if Secret(sell) then return 0 end
    return tonumber(sell) or 0
end
M.VendorSell = VendorSell -- one public vendor sell price (copper per unit) for pages without their own copy

-- copper per unit sold: the price projected a day ahead, minus the 5 % cut and a lost deposit (15 % of the vendor
-- price, twice when more than 3 days of supply are listed); the vendor price when that pays more.
-- -> copper, "ah"|"vendor" (nil without any price)
function M.SellNet(id)
    local vendor, price = VendorSell(id), M.SellPrice(id)
    if not price then
        if vendor > 0 then return vendor, "vendor" end
        return nil
    end
    local days = SupplyDays(id)
    local deposit = math.floor(vendor * DEPOSIT + 0.5) * (days and days > OVER_DAYS and 2 or 1)
    local net = math.floor(M.ProjectPrice(price, id, 1) * AH_CUT) - deposit
    if net <= vendor then return vendor, "vendor" end
    return net, "ah"
end

-- seconds since the newest market data (the updater's snapshot or the own full scan); nil without any
function M.Age()
    local now, ages = time(), {}
    local updated = Updated()
    if updated then ages[#ages + 1] = now - updated end
    local state = TB.Auction and TB.Auction.ScanState and TB.Auction.ScanState()
    if type(state) == "table" and state.age then ages[#ages + 1] = state.age end
    if #ages == 0 then return nil end
    return math.min(unpack(ages))
end
