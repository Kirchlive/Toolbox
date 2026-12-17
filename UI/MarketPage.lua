----------------------------------------------------------------------
-- Toolbox - Market page
-- The MARKET tab: MONEY (crafts ranked by profit
-- per day, TB.Money.Rank), LOOKUP (one item, TB.Money.Lookup), FISHING (spots ranked by gold, TB.Fishing.RankSpots),
-- WRITS (gold per 100 reputation, TB.Writs.Rows) and FAVOR (gold per Merchant's Favor, TB.Favor.Rows / Plan).
-- Layout like CRAFT and SHOPPING: mode switch, a CRAFT-style filter row of dropdowns (toggles after them), a
-- SHOPPING-style summary box, then the list panel with sortable column headers and CRAFT-style two-line rows (status
-- stripe, icon, rarity-coloured name, muted second line with flag chips; cells with a muted second line). Rows show
-- item tooltips, link on shift-click, open the recipe on right-click (MONEY) and expand into a three-column detail.
-- Settings live in TB.db.market; every module is optional (missing data shows an explanation).
----------------------------------------------------------------------
local TB = Toolbox
local L = TB.L
local C = TB.COLORS

local page -- the built page frame; nil until the tab is first shown
local ROW_H, ROW_GAP, LINE_H, ICON = 48, 4, 15, 31
local GAP, CTRL_H, PAD = 8, 31, 6 -- element gap, dropdown height, 6 px dropdown row gap (layout rules)
local MODES = { "MONEY", "LOOKUP", "FISHING", "WRITS", "FAVOR" }
local GATHER = { "HERB", "ORE", "LEATHER", "CLOTH", "FISH" } -- own gathered reagent kinds (TB.Money.Rank opts.gather)
local GATHER_LABEL = { HERB = L["HERBS"], ORE = L["ORE"], LEATHER = L["LEATHER"], CLOTH = L["CLOTH"], FISH = L["FISH"] }
local RULESETS = { [1] = "PvP", [2] = "PvE", [3] = "RP", [15] = "RP-PvP" }
local CRATE_PREFIX = "^Waylaid Crate: "

-- Columns right of the name, from the right edge leftwards: key, header, width.
local COLUMNS = {
    MONEY = { { "daily", L["PROFIT / DAY"], 96 }, { "yours", L["YOURS / DAY"], 100 }, { "sell", L["SELL / DAY"], 116 },
        { "profit", L["PROFIT"], 96 }, { "cost", L["COST"], 90 }, { "get", L["YOU GET"], 90 } },
    LOOKUP = { { "value", L["VALUE"], 520 } },
    FISHING = { { "perDay", L["GOLD / DAY"], 96 }, { "perHour", L["GOLD / HOUR"], 96 }, { "catches", L["CATCHES / H"], 90 } },
    WRITS = { { "per100", L["PER 100 REP"], 100 }, { "rep", L["REP"], 50 }, { "writCost", L["WRIT"], 90 },
        { "fill", L["FILL"], 90 }, { "how", L["HOW"], 80 }, { "rank", L["RANK"], 100 } },
    FAVOR = { { "perFavor", L["PER FAVOR"], 90 }, { "favor", L["FAVOR"], 64 }, { "total", L["TOTAL"], 90 },
        { "crate", L["CRATE"], 80 }, { "cost", L["FILL"], 84 }, { "bundle", L["BUNDLE"], 170 }, { "how", L["HOW"], 120 } },
}
local NAME_HEADER = { MONEY = L["CRAFT"], LOOKUP = L["ITEM"], FISHING = L["SPOT"], WRITS = L["WRIT"], FAVOR = L["CRATE"] }

-- Flag codes of TB.Money.Rank rows (risk / warn / info): chip text and the reason in tooltip and details.
local FLAG = { few_sales = L["few sales"], one_listing = L["one listing"], spike = L["price spike"],
    oversupplied = L["oversupplied"], falling = L["price falling"], supply_rising = L["supply rising"],
    thin_reagents = L["thin reagents"], reagent_supply = L["reagent supply"], guess = L["guess"],
    vendor_it = L["vendor it"], listed_high = L["listed high"] }
local FLAG_REASON = {
    few_sales = L["Few units left the AH in the sales history."],
    one_listing = L["The price rests on one listing and nothing sold."],
    spike = L["The price is over 1.5x its earlier level: possibly manipulated."],
    oversupplied = L["More than 3 days of supply are listed."],
    falling = L["The price falls 5 % or more a day."],
    supply_rising = L["50 % more listed than 24 h ago: others craft it too."],
    thin_reagents = L["A day's reagents cost 15 % more than the cheapest listings."],
    reagent_supply = L["The AH cannot supply a full day's reagents: crafts capped."],
    guess = L["Under 6 h of sales history: demand guessed from the listings."],
    vendor_it = L["The vendor pays more than the AH after cut and deposit."],
    listed_high = L["Listed far above what it sold for."] }
-- source words in caps like the purchase panel
local HOW = { ah = L["AH"], buy = L["AH"], AH = L["AH"], vendor = L["VENDOR"], craft = L["CRAFT"], own = L["OWN"],
    bags = L["BAGS"], rawAH = L["RAW ON AH"], cookedAH = L["COOKED ON AH"], cookedVendor = L["COOKED TO VENDOR"],
    rawVendor = L["RAW TO VENDOR"] }

local function Settings()
    TB.db.market = TB.db.market or {}
    return TB.db.market
end

local function Mode()
    local mode = TB.db.view.marketMode
    for _, key in ipairs(MODES) do if key == mode then return mode end end
    return "MONEY"
end

local function Money(copper) return copper and TB.MoneyText(math.floor(copper + 0.5)) or "–" end
-- counts: whole numbers from 10 on, one decimal below (no "240.0" catches or "10.0" Favor)
local function Count(v)
    if not v then return "–" end
    return v >= 10 and tostring(math.floor(v + 0.5)) or string.format("%.1f", v)
end

local function Call(module, name, ...)
    local api = TB[module]
    if not (api and type(api[name]) == "function") then return nil end
    local ok, result = pcall(api[name], ...)
    return ok and result or nil
end

local function Tint(text, color)
    if not (text and color and TB.ColorText) then return text end
    return TB.ColorText(text, color[1], color[2], color[3])
end

local function SetColor(label, color)
    color = type(color) == "table" and color or C[color] or C.text
    label:SetTextColor(color[1], color[2], color[3], color[4] or 1)
end

local function Faction() return UnitFactionGroup and UnitFactionGroup("player") or nil end
local function Arrow(trend)
    local d = type(trend) == "table" and (trend.perDay or trend.pct24)
    if not d or math.abs(d) < 0.03 then return "" end
    return d > 0 and (" ▲" .. math.floor(d * 100 + 0.5) .. "%") or (" ▼" .. math.floor(-d * 100 + 0.5) .. "%")
end

-- "Market data 12 min old · EU PvE Horde", or nil without market data
local function AgeLine()
    local age = TB.Market and TB.Market.Age and TB.Market.Age()
    if not age then return nil end
    local data = TB.MARKET or {}
    local house = string.format("%s %s %s", string.upper(data.region or "eu"), RULESETS[data.ruleset or 2] or "PvE",
        Faction() or "")
    return string.format(L["Market data %d min old · %s"], math.floor(age / 60), house)
end

-- the item's rarity colour, muted for things the character cannot craft (learned == false)
local function NameColor(item, learned)
    if learned == false then return C.muted end
    if not (item and TB.QualityColor and TB.ItemQuality) then return C.text end
    local r, g, b = TB.QualityColor(TB.ItemQuality(item))
    return r and { r, g, b, 1 } or C.text
end

local function Join(parts, sep) return #parts > 0 and table.concat(parts, sep or "\n") or nil end

----------------------------------------------------------------------
-- Rows: per mode a list of { name, sub, icon, item, recipe, status, color, cells = {key = text}, subs = {key = text},
-- sortv = {key = number}, detail = { col1, col2, col3 } | nil, actions = bool } and a summary { title, line, status }
----------------------------------------------------------------------
local function Chips(flags)
    local out = {}
    for _, group in ipairs({ "risk", "warn", "info" }) do
        local color = group == "info" and C.muted or C.warning
        for _, code in ipairs(flags and flags[group] or {}) do
            -- "guess" is said once in the summary, not on every row (audit A.2)
            if code ~= "guess" then out[#out + 1] = Tint(FLAG[code] or string.lower(tostring(code)), color) end
        end
    end
    return table.concat(out, "  ")
end

local function Reasons(flags)
    local out = {}
    for _, group in ipairs({ "risk", "warn", "info" }) do
        for _, code in ipairs(flags and flags[group] or {}) do out[#out + 1] = FLAG_REASON[code] or FLAG[code] or tostring(code) end
    end
    return out
end

local function MoneyDetail(r)
    local reagents = { L["REAGENTS PER CRAFT"] }
    local n = math.max(1, math.ceil(r.crafts or 1)) -- Money prices ceil(crafts) crafts of reagents
    for _, reagent in ipairs(r.details and r.details.reagents or r.reagents or {}) do
        reagents[#reagents + 1] = string.format("%s × %s  (%s, %s)", Count((reagent.qty or 0) / n), TB.ItemName(reagent.item),
            HOW[reagent.how] or reagent.how or "?", Money((reagent.cost or 0) / n))
    end
    reagents[#reagents + 1] = string.format(L["%s crafts a day: %s (cheapest listings only: %s)"], Count(r.crafts),
        Money(r.cost and r.crafts and r.cost * r.crafts), Money(r.top and r.crafts and r.top * r.crafts))
    local vendorEach = r.vendorEach or (type(r.vendor) == "number" and r.vendor) or (r.vendor == true and r.sellNet) or nil
    local selling = { L["SELLING"],
        string.format(L["Cheapest listing: %s"], Money(r.today)),
        string.format(L["Sold average: %s"], Money(r.avgSold)),
        string.format(L["Price used: %s"], Money(r.gross)),
        string.format(L["AH cut 5 %%  •  lost deposit %s"], Money(r.deposit)),
        string.format(L["Net per unit: %s"], Money(r.sellNet or r.net)),
        string.format(L["Vendor would pay: %s"], Money(vendorEach)) }
    local market = { L["MARKET"],
        string.format(L["Off the AH per day: %s (%s h history)"], Count(r.soldPerDay), r.hours and tostring(math.floor(r.hours)) or "–"),
        string.format(L["Days of supply: %s  •  %s listed"], Count(r.supplyDays), r.listed and tostring(r.listed) or "–"),
        string.format(L["Your share: %d %%  •  %s crafts a day"], math.floor((r.share or 0) * 100 + 0.5), Count(r.crafts)) }
    for _, reason in ipairs(Reasons(r.flags)) do market[#market + 1] = reason end
    local p = type(r.pattern) == "table" and r.pattern
    if p then
        market[#market + 1] = string.format(L["Pattern %s: %s · pays back after %s crafts (%s days)"], TB.ItemName(p.item),
            Money(p.price), p.payback and tostring(p.payback) or "–", Count(p.days))
    end
    local f = type(r.favor) == "table" and r.favor
    if f then
        market[#market + 1] = string.format(L["Pattern for %d Favor (~%s at today's crate prices) · pays back after %s crafts (%s days)"],
            f.cost or 0, Money(f.gold), f.payback and tostring(f.payback) or "–", Count(f.days))
    end
    local recipe = r.recipe
    if type(recipe) == "table" then
        local levels = TB.SKILL_LEVELS and TB.SKILL_LEVELS[recipe.id]
        local focus = TB.RECIPE_FOCUS and TB.RECIPE_FOCUS[recipe.id]
        market[#market + 1] = string.format(L["%s · learn %s · colours %s · %s"], tostring(recipe.prof or ""),
            tostring(levels and levels[3] or recipe.learn or "?"),
            levels and string.format("%d %d %d", levels[1] or 0, math.floor(((levels[1] or 0) + (levels[2] or 0)) / 2), levels[2] or 0) or "?",
            focus and tostring(focus) or L["no station"])
    end
    return { Join(reagents), Join(selling), Join(market) }
end

local function ProfName(key)
    return key and (TB.ProfessionName and TB.ProfessionName(key) or tostring(key)) or ""
end

local function MoneyRows()
    local s = Settings()
    local gather = {}
    for _, key in ipairs(GATHER) do if s.gather and s.gather[key] then gather[key] = true end end
    local result = Call("Money", "Rank", { sort = s.moneySort or "daily", minProfit = s.minProfit, minMargin = s.minMargin,
        minSales = s.minSales, showRisky = s.showRisky == true, showLoss = s.showLoss == true, unlearned = s.unlearned == true,
        gather = next(gather) and gather or nil, gatherMode = s.gatherMode or "market" })
    if not result then return nil end
    local list = result.rows or result
    local rows, guessed = {}, false
    for _, r in ipairs(list) do
        for _, code in ipairs(r.flags and r.flags.info or {}) do if code == "guess" then guessed = true end end
        local learned = type(r.recipe) == "table" and r.recipe.learned
        local chips = Chips(r.flags)
        local sub = ProfName(r.prof) .. (chips ~= "" and ("  •  " .. chips) or "")
        rows[#rows + 1] = { name = r.name or TB.ItemName(r.item), sub = sub, icon = TB.ItemIcon(r.item), item = r.item,
            recipe = r.recipe, color = NameColor(r.item, learned), actions = type(r.recipe) == "table",
            status = r.risky and "warning" or ((r.daily or 0) > 0 and "good" or "muted"), flags = r.flags,
            raw = r,
            cells = { get = Money(r.sellNet or r.net), cost = Money(r.cost), profit = Money(r.profit),
                sell = Count(r.soldPerDay), yours = Count(r.yourSales or (r.crafts and r.crafts * (r.qty or 1))),
                daily = Money(r.daily) },
            subs = { profit = (r.margin and r.margin < math.huge) and string.format("%d %%", math.floor(r.margin * 100 + 0.5)) or nil,
                sell = r.listed and string.format(L["%d listed%s"], r.listed,
                    r.supplyDays and r.supplyDays < math.huge and string.format(" · %s d", Count(r.supplyDays)) or "") or nil },
            sortv = { get = r.sellNet or r.net, cost = r.cost, profit = r.profit, sell = r.soldPerDay, yours = r.yourSales,
                daily = r.daily } }
    end
    local hist = result.hours
    guessed = guessed or (hist ~= nil and hist < 6)
    local best = result.best or list[1]
    local h = type(result.hidden) == "table" and result.hidden or nil
    return rows, {
        title = best and string.format(L["Best: %s  •  %s / day"], tostring(best.name or TB.ItemName(best.item)), Money(best.daily))
            or L["No profitable craft with these filters."],
        line = string.format(L["%d profitable crafts  •  %s h sales history%s"], #list, hist and tostring(math.floor(hist)) or "–",
            guessed and L["  •  demand guessed from the listings"] or ""),
        status = h and string.format(L["Hidden: %d lose money · %d filtered · %d unreliable · %d no price · %d cooldown · %d rare station"],
            h.loss or 0, h.filtered or 0, h.risky or 0, h.noPrice or 0, h.cooldown or 0, h.station or 0) or nil,
        statusColor = "muted" }
end

-- item ids Toolbox knows (catalog reagents/outputs + market data), for the name search
local function KnownItems()
    local ids = {}
    for _, recipe in pairs(TB.CATALOG or {}) do
        if recipe.out then ids[recipe.out] = true end
        for i = 1, #(recipe.re or {}), 2 do ids[recipe.re[i]] = true end -- TB.CATALOG reagents: flat { id, n, ... }
    end
    for id in pairs(TB.MARKET and TB.MARKET.items or {}) do ids[id] = true end
    return ids
end

-- -> the exact match (or an item link / ID), and up to 12 partial matches by name
local function FindItems(text)
    text = (text or ""):lower():gsub("^%s+", ""):gsub("%s+$", "")
    if text == "" then return nil, {} end
    local id = tonumber(text:match("item:(%d+)") or text)
    if id then return id, {} end
    local exact, matches = nil, {}
    for item in pairs(KnownItems()) do
        local name = (TB.ItemName(item) or ""):lower()
        if name == text then exact = item end
        if name:find(text, 1, true) and #matches < 12 then matches[#matches + 1] = item end
    end
    table.sort(matches, function(a, b) return (TB.ItemName(a) or "") < (TB.ItemName(b) or "") end)
    return exact or (#matches == 1 and matches[1]) or nil, matches
end

local function LookupRows()
    local id = page.lookupItem
    if not id then
        if page.matches and #page.matches > 0 then -- live suggestions: click one to look it up
            local rows = {}
            for _, item in ipairs(page.matches) do
                local price = TB.Market and TB.Market.Price and TB.Market.Price(item)
                local listed = TB.Market and TB.Market.Listed and TB.Market.Listed(item)
                rows[#rows + 1] = { name = TB.ItemName(item), icon = TB.ItemIcon(item), item = item, pick = item,
                    color = NameColor(item), status = "muted", sub = string.format(L["item %d"], item),
                    cells = { value = string.format(L["%s  •  %s listed"], Money(price), listed and tostring(listed) or "–") } }
            end
            return rows, { title = L["Pick an item"], line = string.format(L["%d matches"], #rows) }
        end
        return {}, { title = L["Look up an item"], line = L["Type an item name (3+ letters), an ID or paste an item link."] }
    end
    local info = Call("Money", "Lookup", id)
    if not info then return {}, { title = TB.ItemName(id), line = L["No market data for this item."] } end
    local rows = {}
    local function add(label, value) rows[#rows + 1] = { name = label, icon = TB.ItemIcon(id), item = id, status = "good",
        cells = { value = value } } end
    add(TB.ItemName(id), string.format(L["item %d"], id))
    add(L["Price"], string.format(L["%s (sell net %s)%s"], Money(info.price), Money(info.sellNet), Arrow(info.trend)))
    add(L["Vendor"], Money(info.vendor))
    local t = type(info.trend) == "table" and info.trend
    if t then
        local function pct(v) return v and string.format("%+d %%", math.floor(v * 100 + 0.5)) or "–" end
        add(L["Trend"], string.format(L["price %s / day · %s in 24 h · listings %s"], pct(t.perDay), pct(t.pct24), pct(t.supply)))
    end
    add(L["Listed"], info.listed and tostring(info.listed) or "–")
    add(L["Off the AH per day"], string.format(L["%s (%s h history)"], Count(info.perDay), info.hours and tostring(math.floor(info.hours)) or "–"))
    if info.neutral then add(L["Blackwater"], string.format(L["%s · %s listed"], Money(info.neutral.price), info.neutral.listed and tostring(info.neutral.listed) or "–")) end
    local function names(list)
        local out = {}
        for i, r in ipairs(list or {}) do
            if i > 12 then out[#out + 1] = "+" .. (#list - 12) break end
            out[#out + 1] = type(r) == "table" and (r.name or tostring(r.id)) or tostring(r)
        end
        return #out > 0 and table.concat(out, ", ") or "–"
    end
    add(L["Made by"], names(info.madeBy))
    add(L["Used in"], names(info.usedIn))
    return rows, { title = TB.ItemName(id), line = string.format(L["%s  •  %s listed  •  %s off the AH per day"],
        Money(info.price), info.listed and tostring(info.listed) or "–", Count(info.perDay)) }
end

local function FishingRows()
    local s = Settings()
    local hours = s.hoursPerDay or s.fishHours or 2
    local pole = TB.Guide and TB.Guide.BestPole and TB.Guide.BestPole() or nil
    local list = Call("Fishing", "RankSpots", { mode = s.catchMode or "best", hoursPerDay = hours, pole = pole,
        seconds = s.castSeconds or 15, level = UnitLevel and UnitLevel("player"), faction = Faction() })
    if not list then return nil end
    local rows = {}
    for _, r in ipairs(list) do
        local fish = { L["PER DAY"] }
        for _, f in ipairs(r.fish or {}) do
            fish[#fish + 1] = string.format("%s × %s  (%s, %s)", Count(f.n), TB.ItemName(f.id), HOW[f.outlet] or f.outlet or "?",
                Money(f.value))
        end
        local same = { L["SAME CATCH"] }
        for _, name in ipairs(r.sameAs or {}) do same[#same + 1] = name end
        local spot = type(r.spot) == "table" and r.spot.name or r.spot -- RankSpots hands the spot data table
        local lure = type(r.lure) == "table" and r.lure.id or r.lure
        local levels = type(r.levels) == "table" and string.format(L["levels %d-%d"], r.levels[1] or 0, r.levels[2] or 0) or nil
        local sub = {}
        if levels then sub[#sub + 1] = levels end
        sub[#sub + 1] = lure and lure ~= 0 and string.format(L["lure %s"], TB.ItemName(lure)) or L["no lure"]
        if r.chance then sub[#sub + 1] = string.format(L["catch %d %%"], math.floor(r.chance * 100 + 0.5)) end
        local perHourCatches = r.catches and r.catches / math.max(1, hours)
        rows[#rows + 1] = { name = tostring(spot or r.zone or "?"), sub = table.concat(sub, "  •  "), icon = 136245,
            status = (r.perHour or 0) > 0 and "good" or "muted", item = lure ~= 0 and lure or nil,
            detail = { Join(fish), #same > 1 and Join(same) or nil },
            cells = { perDay = Money(r.perDay), perHour = Money(r.perHour), catches = Count(perHourCatches) },
            sortv = { perDay = r.perDay, perHour = r.perHour, catches = perHourCatches } }
    end
    local best = list[1]
    local bestName = best and (type(best.spot) == "table" and best.spot.name or best.spot)
    return rows, { title = best and string.format(L["Best spot: %s  •  %s / hour"], tostring(bestName), Money(best.perHour))
            or L["No fishing spot for your level and skill."],
        line = string.format(L["%d h a day  •  %d s per cast  •  pole +%d"], hours, s.castSeconds or 15, pole or 0) }
end

local function WritProfs()
    local seen, list = {}, { "ALL" }
    for _, w in ipairs(TB.WRITS or {}) do
        if w.prof and not seen[w.prof] then seen[w.prof] = true list[#list + 1] = w.prof end
    end
    table.sort(list, function(a, b) if a == "ALL" then return true end if b == "ALL" then return false end return a < b end)
    return list
end

local function CraftPath(item)
    local maker = TB.Recipes and TB.Recipes.MakerOf and TB.Recipes.MakerOf(item)
    if type(maker) ~= "table" then return nil end
    local parts = { L["CRAFT"], tostring(maker.name or "?") }
    for _, r in ipairs(maker.reagents or {}) do parts[#parts + 1] = string.format("%d × %s", r.count or 0, TB.ItemName(r.id)) end
    return Join(parts)
end

local function WritRows()
    local s = Settings()
    local side = Faction()
    local have = s.haveWrit ~= false
    local list = Call("Writs", "Rows", { rank = s.writRank ~= "ALL" and s.writRank or nil,
        prof = s.writProf ~= "ALL" and s.writProf or nil, side = side, haveWrit = have })
    if not list then return nil end
    local rows = {}
    for _, r in ipairs(list) do
        local writ = r.writ or {}
        local item = r.item or writ.item
        local sub = { tostring(writ.rank or ""), string.format(L["skill %s"], tostring(writ.skill or "?")) }
        if writ.prof then table.insert(sub, 1, ProfName(writ.prof)) end
        if writ.side then sub[#sub + 1] = string.format(L["%s only"], writ.side) end
        local price = TB.Auction and TB.Auction.UnitPrice and TB.Auction.UnitPrice(writ.id)
        rows[#rows + 1] = { name = string.format("%s × %d", TB.ItemName(item), r.qty or writ.qty or 1), item = item,
            sub = table.concat(sub, "  •  "), icon = TB.ItemIcon(item), color = NameColor(item),
            status = r.ok ~= false and "good" or "muted",
            detail = { r.how == "craft" and CraftPath(item) or nil,
                Join({ L["WRIT"], string.format(have and L["On the AH: %s (not counted: you have it)"] or L["On the AH: %s"], Money(price)) }) },
            cells = { rank = tostring(writ.rank or ""), how = HOW[r.how] or (r.how and string.upper(r.how)) or "–",
                fill = Money(r.fill), writCost = have and L["have"] or Money(r.writCost),
                rep = tostring(r.rep or writ.rep or ""), per100 = Money(r.per100) },
            sortv = { fill = r.fill, writCost = r.writCost, rep = r.rep or writ.rep, per100 = r.per100 } }
    end
    local env = Call("Writs", "Envelopes", side)
    local parts = {}
    for _, rank in ipairs({ "Journeyman", "Expert", "Artisan" }) do
        local e = env and env[rank]
        if e then parts[#parts + 1] = string.format(L["%s envelope: %s / 100 rep"], rank, Money(e.per100)) end
    end
    local best = rows[1]
    return rows, { title = best and string.format(L["Cheapest reputation: %s  •  %s / 100 rep"], best.name, best.cells.per100)
            or L["No writ for these filters."],
        line = #parts > 0 and table.concat(parts, "  •  ") or L["Envelopes: no price yet."] }
end

local function FavorOpts()
    local s = Settings()
    return { bonusRank = s.favorBonus or 0, level = UnitLevel and UnitLevel("player"), ownCrates = s.ownCrates == true }
end

local function FavorRows()
    local list = Call("Favor", "Rows", FavorOpts())
    if not list then return nil end
    local rows = {}
    for _, r in ipairs(list) do
        local crate, bundle = r.crate or {}, r.bundle or {}
        local item, qty = bundle.item or bundle[1], bundle.qty or bundle[2]
        local trend = item and TB.Market and TB.Market.Trend and TB.Market.Trend(item)
        local bundles = { L["BUNDLES"] }
        for _, b in ipairs(r.bundles or {}) do
            local bi, bq = b.item or (b.bundle and (b.bundle.item or b.bundle[1])), b.qty or (b.bundle and (b.bundle.qty or b.bundle[2]))
            bundles[#bundles + 1] = string.format("%s%d × %s: %s (%s%s)", b.best and "» " or "", bq or 0, TB.ItemName(bi),
                Money(b.cost), HOW[b.how] or b.how or "–", b.listed and string.format(L[", %d listed"], b.listed) or "")
        end
        local mats = { L["CRAFTED FROM"] }
        for _, m in ipairs(r.how == "craft" and r.mats or {}) do mats[#mats + 1] = string.format("%d × %s", m[2] or 0, TB.ItemName(m[1])) end
        local total = r.cost and ((r.crateCost or 0) + r.cost) or nil
        local sub = {}
        for _, v in ipairs({ crate.tier, crate.cat, crate.level and string.format(L["level %d"], crate.level) or nil }) do
            if v then sub[#sub + 1] = tostring(v) end
        end
        rows[#rows + 1] = { name = (tostring(crate.name or "?"):gsub(CRATE_PREFIX, "")), sub = table.concat(sub, "  •  "),
            icon = TB.ItemIcon(crate.id), item = crate.id, color = NameColor(crate.id),
            status = r.perFavor and "good" or "muted",
            detail = { #bundles > 1 and Join(bundles) or nil, #mats > 1 and Join(mats) or nil },
            cells = { bundle = item and string.format("%d × %s", qty or 0, TB.ItemName(item)) or "",
                cost = Money(r.cost), crate = Settings().ownCrates and L["own"] or Money(r.crateCost), total = Money(total),
                favor = r.favor and tostring(math.floor(r.favor + 0.5)) or "–", perFavor = Money(r.perFavor),
                how = r.how == "craft" and string.format("%s · %s", L["CRAFT"], string.upper(ProfName(r.prof))) or (HOW[r.how] or r.how or "") },
            subs = { bundle = Arrow(trend) ~= "" and Arrow(trend):gsub("^ ", "") or nil, favor = crate.estimated and L["est."] or nil },
            sortv = { cost = r.cost, crate = r.crateCost, total = total, favor = r.favor, perFavor = r.perFavor } }
    end
    local p, summary = page.plan, nil
    if p then
        local parts = {}
        for _, g in ipairs(p.groups or {}) do
            parts[#parts + 1] = string.format("%d × %s", g.count or 0, (tostring(g.crate and g.crate.name or "?"):gsub(CRATE_PREFIX, "")))
        end
        summary = { title = string.format(L["%d Favor: %d crates for %s · %s per Favor"], p.goal, p.count, Money(p.cost),
                Money(p.total and p.total > 0 and p.cost / p.total)),
            line = table.concat(parts, ", "),
            status = p.short and string.format(L["The AH runs out after ~%d Favor"], math.floor(p.total or 0)) or nil,
            statusColor = "warning" }
    else
        local best = rows[1]
        summary = { title = best and string.format(L["Cheapest Favor: %s  •  %s per Favor"], best.name, best.cells.perFavor)
                or L["No crate for your level."],
            line = L["Pick a GOAL to plan the crates for a Favor target."] }
    end
    return rows, summary
end

local SOURCES = { MONEY = MoneyRows, LOOKUP = LookupRows, FISHING = FishingRows, WRITS = WritRows, FAVOR = FavorRows }

----------------------------------------------------------------------
-- Filter row: dropdowns (CRAFT's filter row) and toggles; each control = { key, modes, keys(), label(key), get, set }
----------------------------------------------------------------------
local function Pct(v) return math.floor((v or 0) * 100 + 0.5) end
local function Labels(keys, fmt) local t = {} for _, k in ipairs(keys) do t[k] = fmt(k) end return t end
local function Field(field, default) return function(s) local v = s[field] if v == nil then return default end return v end,
    function(s, v) s[field] = v end end

-- Merchant's Favor the unlearned favourite and queued Favor recipes still cost (the WANTED PATTERNS goal).
local function WantedFavor()
    local R, total, seen = TB.Recipes, 0, {}
    if not (R and R.Find and R.IsFavor) then return 0 end
    local function add(id)
        id = tonumber(id)
        if not id or seen[id] then return end
        seen[id] = true
        local recipe = R.Find(id)
        local cost = recipe and recipe.learned == false and R.IsFavor(recipe)
        if type(cost) == "number" then total = total + cost end
    end
    for id in pairs(TB.char and TB.char.favorites or {}) do add(id) end
    for _, entry in ipairs(TB.char and TB.char.queue or {}) do add(entry.id) end
    return total
end

local GOALS = { 0, 180, 1000, 1500, 6000, "wanted", "custom" }

local DROPDOWNS = {
    { key = "sort", modes = { MONEY = true }, keys = { "daily", "profit", "margin" },
        labels = { daily = L["SORT: PER DAY"], profit = L["SORT: PER CRAFT"], margin = L["SORT: MARGIN"] },
        get = (Field("moneySort", "daily")), set = function(s, v) s.moneySort = v page.sorts.MONEY = nil end },
    { key = "share", modes = { MONEY = true }, keys = { 0.1, 0.25, 0.5, 0.75, 1 },
        fmt = function(k) return string.format(L["SHARE %d%%"], Pct(k)) end, field = "share", default = 0.5 },
    { key = "time", modes = { MONEY = true }, keys = { 0, 500, 1000, 2500, 10000 },
        fmt = function(k) return string.format(L["TIME %s / CRAFT"], Money(k)) end, field = "timeValue", default = 500 },
    { key = "minProfit", modes = { MONEY = true }, keys = { 0, 100, 1000, 10000 },
        fmt = function(k) return string.format(L["MIN PROFIT %s"], Money(k)) end, field = "minProfit", default = 0 },
    { key = "minMargin", modes = { MONEY = true }, keys = { 0, 0.05, 0.1, 0.25 },
        fmt = function(k) return string.format(L["MIN MARGIN %d%%"], Pct(k)) end, field = "minMargin", default = 0 },
    { key = "minSales", modes = { MONEY = true }, keys = { 0, 5, 10, 25 },
        fmt = function(k) return string.format(L["MIN UNITS %d"], k) end, field = "minSales", default = 5 }, -- Money's default
    { key = "recipes", modes = { MONEY = true }, keys = { "learned", "all" },
        labels = { learned = L["LEARNED RECIPES"], all = L["WITH UNLEARNED"] },
        get = function(s) return s.unlearned and "all" or "learned" end, set = function(s, v) s.unlearned = v == "all" end },
    { key = "gatherMode", modes = { MONEY = true }, keys = { "market", "free" },
        labels = { market = L["OWN: MARKET VALUE"], free = L["OWN: FREE"] }, field = "gatherMode", default = "market" },
    { key = "catch", modes = { FISHING = true }, keys = { "best", "cook", "raw" },
        labels = { best = L["BEST OUTLET"], cook = L["COOK EVERYTHING"], raw = L["RAW ONLY"] }, field = "catchMode", default = "best" },
    { key = "hours", modes = { FISHING = true }, keys = { 1, 2, 4, 8 },
        fmt = function(k) return string.format(L["%d H / DAY"], k) end,
        get = function(s) return s.hoursPerDay or s.fishHours or 2 end, set = function(s, v) s.hoursPerDay = v end },
    { key = "seconds", modes = { FISHING = true }, keys = { 10, 15, 20 },
        fmt = function(k) return string.format(L["CAST %ds"], k) end, field = "castSeconds", default = 15 },
    { key = "rank", modes = { WRITS = true }, keys = { "ALL", "Journeyman", "Expert", "Artisan" },
        fmt = function(k) return k == "ALL" and L["ALL RANKS"] or string.upper(k) end, field = "writRank", default = "ALL" },
    { key = "prof", modes = { WRITS = true }, keys = WritProfs,
        fmt = function(k) return k == "ALL" and L["ALL PROFESSIONS"] or string.upper(ProfName(k)) end, field = "writProf", default = "ALL" },
    { key = "bonus", modes = { FAVOR = true }, keys = { 0, 1, 2, 3 },
        fmt = function(k) return string.format(L["BONUS +%d%%"], 5 * k) end, field = "favorBonus", default = 0 },
    { key = "goal", modes = { FAVOR = true }, keys = GOALS,
        fmt = function(k)
            if k == 0 then return L["GOAL: NONE"] end
            if k == "wanted" then return L["GOAL: WANTED PATTERNS"] end
            if k == "custom" then return L["GOAL: CUSTOM"] end
            return string.format(L["GOAL: %d FAVOR"], k)
        end, field = "favorGoal", default = 0 },
}
for _, spec in ipairs(DROPDOWNS) do
    if spec.field then spec.get, spec.set = Field(spec.field, spec.default) end
end

-- toggles: { key, modes, label, get(s) -> bool, flip(s), row (MONEY puts toggles on row 2) }
local TOGGLES = {
    { "risky", { MONEY = true }, L["UNRELIABLE"], function(s) return s.showRisky == true end, function(s) s.showRisky = not s.showRisky end },
    { "loss", { MONEY = true }, L["LOSSES"], function(s) return s.showLoss == true end, function(s) s.showLoss = not s.showLoss end },
    { "stations", { MONEY = true }, L["RARE STATIONS"], function(s) return s.rareStations == true end, function(s) s.rareStations = not s.rareStations end },
    { "haveWrit", { WRITS = true }, L["HAVE WRIT"], function(s) return s.haveWrit ~= false end, function(s) s.haveWrit = s.haveWrit == false end },
    { "ownCrates", { FAVOR = true }, L["OWN CRATES"], function(s) return s.ownCrates == true end, function(s) s.ownCrates = not s.ownCrates end },
    { "neutral", { MONEY = true, WRITS = true, FAVOR = true }, L["BLACKWATER"], function(s) return s.neutral == true end,
        function(s) s.neutral = not s.neutral end },
}

local function Plan(goal)
    local plan = goal and goal > 0 and Call("Favor", "Plan", goal, FavorOpts()) or nil
    local count = 0
    for _, g in ipairs(plan and plan.groups or {}) do count = count + (g.count or 0) end
    page.plan = plan and { goal = goal, count = count, cost = plan.cost, total = plan.total, short = plan.short,
        groups = plan.groups } or nil
end

-- the Favor goal in numbers: preset, wanted patterns, or the custom box
local function GoalValue()
    local s = Settings()
    local goal = s.favorGoal or 0
    if goal == "wanted" then return WantedFavor() end
    if goal == "custom" then return math.floor(tonumber(s.favorCustom) or 0) end
    return tonumber(goal) or 0
end

local Refresh -- forward

local function PaintFilters(mode)
    local f, s = page.filters, Settings()
    local shown, width = {}, 0
    for _, spec in ipairs(DROPDOWNS) do
        local dropdown = f.drop[spec.key]
        local on = spec.modes[mode] == true
        dropdown:SetShown(on)
        if on then
            TB.UI.UpdateDropdown(dropdown, spec.get(s))
            shown[#shown + 1] = dropdown
            width = math.max(width, dropdown.naturalWidth or dropdown:GetWidth() or 0)
        end
    end
    local x = 0
    f.search:SetShown(mode == "LOOKUP")
    if mode == "LOOKUP" then x = 320 + PAD end
    for _, dropdown in ipairs(shown) do -- one shared width (CRAFT's filter row), 6 px apart
        TB.UI.SetDropdownWidth(dropdown, width)
        dropdown:ClearAllPoints()
        dropdown:SetPoint("TOPLEFT", f.bar, "TOPLEFT", PAD + x, -PAD)
        x = x + width + PAD
    end
    local custom = mode == "FAVOR" and s.favorGoal == "custom"
    f.custom:SetShown(custom)
    if custom then
        f.custom:ClearAllPoints()
        f.custom:SetPoint("TOPLEFT", f.bar, "TOPLEFT", PAD + x, -PAD)
        x = x + 90 + PAD
    end
    -- toggles: after the dropdowns (8 px), MONEY on a second row with the gather kinds
    local row2 = mode == "MONEY"
    local tx, ty = row2 and 0 or (x + GAP - PAD), row2 and -(PAD + CTRL_H + PAD) or -PAD
    for _, spec in ipairs(TOGGLES) do
        local button = f.toggle[spec[1]]
        local on = spec[2][mode] == true
        button:SetShown(on)
        if on then
            TB.UI.SetActive(button, spec[4](s) == true)
            button:ClearAllPoints()
            button:SetPoint("TOPLEFT", f.bar, "TOPLEFT", PAD + tx, ty)
            tx = tx + button:GetWidth() + PAD
        end
    end
    for i, key in ipairs(GATHER) do
        local button = f.gather[key]
        button:SetShown(row2)
        if row2 then
            TB.UI.SetActive(button, s.gather and s.gather[key] == true)
            button:ClearAllPoints()
            button:SetPoint("TOPLEFT", f.bar, "TOPLEFT", PAD + tx + (i == 1 and GAP - PAD or 0), ty)
            tx = tx + button:GetWidth() + PAD + (i == 1 and GAP - PAD or 0)
        end
    end
    -- the bar follows the rows it uses (audit B.7)
    f.bar:SetHeight(PAD + CTRL_H + PAD + (row2 and CTRL_H + PAD or 0))
end

----------------------------------------------------------------------
-- Painting
----------------------------------------------------------------------
local function RowTooltip(row)
    local data = row.data
    if not (data and GameTooltip) then return end
    GameTooltip:SetOwner(row, "ANCHOR_RIGHT")
    local link = data.item and TB.ItemLink and TB.ItemLink(data.item)
    if link then GameTooltip:SetHyperlink(link) else GameTooltip:SetText(data.name or "?", C.text[1], C.text[2], C.text[3]) end
    for _, reason in ipairs(Reasons(data.flags)) do GameTooltip:AddLine(reason, C.warning[1], C.warning[2], C.warning[3], true) end
    if data.recipe then GameTooltip:AddLine(L["Right-click: open the recipe  •  Shift-click: link"], C.muted[1], C.muted[2], C.muted[3]) end
    GameTooltip:Show()
end

local function RowClick(row, mouseButton)
    local data = row.data
    if not data then return end
    if mouseButton == "LeftButton" and type(data.recipe) == "table" and IsAltKeyDown and IsAltKeyDown()
        and TB.InsertRecipeLink(data.recipe) then return end
    if mouseButton == "LeftButton" and TB.InsertLink(data.item) then return end -- Shift-left-click links the row's item
    if data.pick then -- a LOOKUP suggestion
        page.lookupItem, page.matches = data.pick, nil
        page.filters.search:SetText(TB.ItemName(data.pick) or "")
        return Refresh()
    end
    if mouseButton == "RightButton" and type(data.recipe) == "table" and TB.Window and TB.Window.ShowRecipe then
        return TB.Window.ShowRecipe(data.recipe.id)
    end
    page.expanded = page.expanded ~= row.index and row.index or nil
    Refresh("expand")
end

local function NewRow(content)
    local row = CreateFrame("Button", nil, content, "BackdropTemplate")
    TB.UI.Backdrop(row, C.background, C.border)
    row:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    row.stripe = row:CreateTexture(nil, "ARTWORK") -- CRAFT rows: status on the left edge
    row.stripe:SetPoint("TOPLEFT", 1, -1)
    row.stripe:SetPoint("BOTTOMLEFT", row, "TOPLEFT", 1, -(ROW_H - 1))
    row.stripe:SetWidth(3)
    row.icon = row:CreateTexture(nil, "ARTWORK")
    row.icon:SetSize(ICON, ICON)
    row.icon:SetPoint("TOPLEFT", 12, -((ROW_H - ICON) / 2))
    row.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    row.name = TB.UI.Label(row, 11, C.text)
    row.name:SetPoint("TOPLEFT", row.icon, "TOPRIGHT", 9, -1)
    row.name:SetWordWrap(false)
    row.sub = TB.UI.Label(row, 9, C.muted)
    row.sub:SetPoint("BOTTOMLEFT", row.icon, "BOTTOMRIGHT", 9, 1)
    row.sub:SetWordWrap(false)
    row.cells, row.subs = {}, {}
    TB.UI.Hover(row, RowTooltip)
    row:SetScript("OnClick", RowClick)
    return row
end

-- Only a single row is expanded. Build its detail controls on demand.
local function AddDetail(row)
    row.cols = {}
    for i = 1, 3 do
        local col = TB.UI.Label(row, 9, C.muted)
        col:SetJustifyV("TOP")
        col:SetWordWrap(true)
        row.cols[i] = col
    end
    -- MONEY: what the row ranks, one click into the queue / the shopping list
    row.queue = TB.UI.Button(row, L["ADD TO QUEUE"], 120, 28, function(self)
        local d = self:GetParent().data
        local r = d and d.raw
        if r and TB.Queue and TB.Queue.Add then TB.Queue.Add(r.recipe, math.max(1, math.floor((r.crafts or 1) + 0.5))) end
    end)
    row.shop = TB.UI.Button(row, L["ADD TO SHOPPING"], 140, 28, function(self)
        local d = self:GetParent().data
        local r = d and d.raw
        if not (r and TB.Shopping and TB.Shopping.Add) then return end
        local items = {}
        for _, reagent in ipairs(r.details and r.details.reagents or {}) do
            if reagent.how ~= "bags" then items[#items + 1] = { id = reagent.item, count = reagent.qty } end
        end
        TB.Shopping.Add(items, "Market: " .. tostring(r.name or ""))
    end)
    row.queue:Hide()
    row.shop:Hide()
end

-- header: one clickable label per column; the active sort column in the accent, click again = reverse (audit A.5)
local function LayoutColumns(mode)
    local header = page.header
    header.name:SetText(NAME_HEADER[mode])
    for _, cell in pairs(header.cells) do cell:Hide() end
    local sort = page.sorts[mode]
    local x = -10
    for i, col in ipairs(COLUMNS[mode]) do
        local cell = header.cells[i]
        if not cell then
            cell = CreateFrame("Button", nil, header)
            cell.label = TB.UI.Label(cell, 8, C.muted, "RIGHT")
            cell.label:SetAllPoints()
            cell.label:SetWordWrap(false)
            cell:SetScript("OnClick", function(self)
                local m = Mode()
                local cur = page.sorts[m]
                page.sorts[m] = { key = self.key, reverse = cur and cur.key == self.key and not cur.reverse or false }
                Refresh("sort")
            end)
            header.cells[i] = cell
        end
        cell.key = col[1]
        cell:ClearAllPoints()
        cell:SetPoint("RIGHT", header, "RIGHT", x, 0)
        cell:SetSize(col[3], 27)
        local active = sort and sort.key == col[1]
        cell.label:SetText(col[2] .. (active and (sort.reverse and " ▲" or " ▼") or ""))
        SetColor(cell.label, active and "accent" or "muted")
        cell:Show()
        x = x - col[3] - GAP
    end
    page.nameRight = x -- the name column ends left of the last column
end

local function Lines(text)
    if not text then return 0 end
    local n = 1
    for _ in text:gmatch("\n") do n = n + 1 end
    return n
end

local function SortRows(mode, rows)
    local sort = page.sorts[mode]
    if not sort then return end
    table.sort(rows, function(a, b)
        local x, y = a.sortv and a.sortv[sort.key], b.sortv and b.sortv[sort.key]
        if x == nil or y == nil then return x ~= nil end -- unknown values last
        if sort.reverse then return x < y end
        return x > y
    end)
end

local function PaintRows(mode, rows)
    local content = page.scroll.content
    local width = (page.scroll.GetWidth and page.scroll:GetWidth() or 800) - 0
    local colW = math.floor((width - 60 - 2 * GAP) / 3)
    local y = 0
    for i, data in ipairs(rows) do
        local row = page.rows[i] or NewRow(content)
        page.rows[i] = row
        row.index, row.data = i, data
        local cols = page.expanded == i and data.detail
        if page.expanded == i and mode == "MONEY" then cols = MoneyDetail(data.raw) end
        local open = type(cols) == "table" and (cols[1] or cols[2] or cols[3]) ~= nil
        local lines = 0
        if open then
            if not row.cols then AddDetail(row) end
            for c = 1, 3 do lines = math.max(lines, Lines(cols[c])) end
        end
        local actions = open and data.actions and mode == "MONEY"
        local height = ROW_H + (open and (lines * LINE_H + 12 + (actions and 36 or 0)) or 0)
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", content, "TOPLEFT", 0, -y)
        row:SetPoint("RIGHT", content, "RIGHT", 0, 0)
        row:SetHeight(height)
        local stripe = C[data.status or "muted"] or C.muted
        row.stripe:SetColorTexture(stripe[1], stripe[2], stripe[3], 1)
        row.icon:SetTexture(data.icon)
        row.name:SetText(data.name)
        row.name:SetPoint("RIGHT", row, "RIGHT", page.nameRight, 0)
        SetColor(row.name, data.color or (data.status == "muted" and "muted" or "text"))
        row.sub:SetText(data.sub or "")
        row.sub:SetPoint("RIGHT", row, "RIGHT", page.nameRight, 0)
        for _, cell in pairs(row.cells) do cell:Hide() end
        for _, cell in pairs(row.subs) do cell:Hide() end
        local x = -10
        for c, col in ipairs(COLUMNS[mode]) do
            local cell = row.cells[c] or TB.UI.Label(row, 10, C.text, "RIGHT")
            local sub = row.subs[c] or TB.UI.Label(row, 9, C.muted, "RIGHT")
            row.cells[c], row.subs[c] = cell, sub
            local subText = data.subs and data.subs[col[1]]
            cell:ClearAllPoints()
            cell:SetPoint("TOPRIGHT", row, "TOPRIGHT", x, subText and -9 or -((ROW_H - LINE_H) / 2))
            cell:SetWidth(col[3])
            cell:SetWordWrap(false)
            cell:SetText(data.cells and data.cells[col[1]] or "")
            cell:Show()
            sub:ClearAllPoints()
            sub:SetPoint("TOPRIGHT", row, "TOPRIGHT", x, -26)
            sub:SetWidth(col[3])
            sub:SetWordWrap(false)
            sub:SetText(subText or "")
            sub:SetShown(subText ~= nil)
            x = x - col[3] - GAP
        end
        if row.cols then
            for c = 1, 3 do
                local col = row.cols[c]
                col:ClearAllPoints()
                col:SetPoint("TOPLEFT", row, "TOPLEFT", 54 + (c - 1) * (colW + GAP), -(ROW_H + 4))
                col:SetWidth(colW)
                col:SetText(open and cols[c] or "")
                col:SetShown(open and cols[c] ~= nil)
            end
            row.queue:SetShown(actions and true or false)
            row.shop:SetShown(actions and true or false)
            if actions then
                row.shop:ClearAllPoints()
                row.shop:SetPoint("BOTTOMRIGHT", row, "BOTTOMRIGHT", -10, 6)
                row.queue:ClearAllPoints()
                row.queue:SetPoint("RIGHT", row.shop, "LEFT", -PAD, 0)
            end
        end
        row:Show()
        y = y + height + ROW_GAP
    end
    for i = #rows + 1, #page.rows do page.rows[i]:Hide() end
    content:SetHeight(math.max(1, y))
    if TB.UI.UpdateScrollbar then TB.UI.UpdateScrollbar(page.scroll) end
end

Refresh = function(action)
    if not page then return end
    local mode = Mode()
    -- Expanding or sorting changes presentation only. The data listeners below
    -- refresh the source separately whenever a ranking input changes.
    if action and page.displayedRows then
        if action == "sort" then
            SortRows(mode, page.displayedRows)
            LayoutColumns(mode)
        end
        PaintRows(mode, page.displayedRows)
        return
    end
    for _, key in ipairs(MODES) do TB.UI.SetActive(page.modeButtons[key], key == mode) end
    local TITLES = { MONEY = L["MONEY MAKING"], LOOKUP = L["LOOK UP AN ITEM"], FISHING = L["FISHING FOR GOLD"],
        WRITS = L["CRAFTSMAN'S WRITS"], FAVOR = L["MERCHANT'S FAVOR"] }
    local SUBTITLES = { MONEY = L["Crafts ranked by what you can sell each day, not only by the margin."],
        LOOKUP = L["Price, listings and units taken off the AH per day for one item, and what is made from it."],
        FISHING = L["Fishing spots ranked by gold: each fish goes to its best outlet up to what the market takes."],
        WRITS = L["Writs ranked by gold per 100 trade-faction reputation."],
        FAVOR = L["Waylaid Crates ranked by gold per Merchant's Favor."] }
    page.title:SetText(TITLES[mode])
    page.subtitle:SetText(SUBTITLES[mode])
    PaintFilters(mode)
    local age = AgeLine()
    page.age:SetText(age or L["NO MARKET DATA"])
    SetColor(page.age, age and "muted" or "warning")
    if mode == "FAVOR" then Plan(GoalValue()) end -- bonus, crates, goal or prices changed: plan again
    local rows, summary = SOURCES[mode]()
    if type(rows) ~= "table" then rows, summary = {}, nil end
    SortRows(mode, rows)
    LayoutColumns(mode)
    page.displayedRows = rows
    PaintRows(mode, rows)
    local empty
    if #rows == 0 and mode ~= "LOOKUP" then
        empty = age and L["Nothing to list with your professions and the current prices."]
            or L["Scan the Auction House or run Tools/update_market.py --once and reload the UI."]
    end
    page.empty:SetText(empty or "")
    page.empty:SetShown(empty ~= nil)
    summary = summary or {}
    page.summary.title:SetText(summary.title or "")
    page.summary.line:SetText(summary.line or "")
    page.summary.status:SetText(summary.status or "")
    SetColor(page.summary.status, summary.statusColor or "accent")
end

local function SetMode(mode)
    TB.db.view.marketMode = mode
    page.expanded = nil -- the open row and the scroll position belong to the mode (audit A.9)
    if page.scroll.SetVerticalScroll then page.scroll:SetVerticalScroll(0) end
    Refresh()
end

local function SmallButton(parent, width, onClick)
    local button = TB.UI.Button(parent, "", width, CTRL_H, onClick)
    TB.UI.MinFont(button.label)
    return button
end

local function Build(frame)
    page = frame
    page.rows, page.sorts = {}, {}
    page.title, page.subtitle = TB.UI.PageHeading(page, L["MONEY MAKING"], "")

    -- mode switch like SHOPPING's (31 px, 6 px gaps) + data age right
    local modes = CreateFrame("Frame", nil, page)
    modes:SetPoint("TOPLEFT", page.tbContentTop, "TOPLEFT", 0, 0)
    modes:SetPoint("TOPRIGHT", page.tbContentTop, "TOPRIGHT", 0, 0)
    modes:SetHeight(CTRL_H)
    page.modeButtons = {}
    local LABELS = { MONEY = L["MONEY"], LOOKUP = L["LOOKUP"], FISHING = L["FISHING"], WRITS = L["WRITS"], FAVOR = L["FAVOR"] }
    local prev
    for _, key in ipairs(MODES) do
        local button = SmallButton(modes, 110, function() SetMode(key) end)
        button.label:SetText(LABELS[key])
        if prev then button:SetPoint("LEFT", prev, "RIGHT", PAD, 0) else button:SetPoint("LEFT", 0, 0) end
        page.modeButtons[key] = button
        prev = button
    end
    page.age = TB.UI.Label(modes, 9, C.muted, "RIGHT")
    TB.UI.MinFont(page.age)
    page.age:SetPoint("RIGHT", 0, 0)
    page:HookScript("OnShow", function() page.age:SetText(AgeLine() or L["NO MARKET DATA"]) end)

    -- filter row: dropdowns, toggles, search / custom goal (PaintFilters places them)
    local bar = CreateFrame("Frame", nil, page, "BackdropTemplate")
    bar:SetPoint("TOPLEFT", modes, "BOTTOMLEFT", 0, -GAP)
    bar:SetPoint("TOPRIGHT", modes, "BOTTOMRIGHT", 0, -GAP)
    bar:SetHeight(PAD + CTRL_H + PAD)
    TB.UI.Backdrop(bar, C.panel, C.border)
    local f = { bar = bar, drop = {}, toggle = {}, gather = {} }
    for _, spec in ipairs(DROPDOWNS) do
        local keys = type(spec.keys) == "function" and spec.keys() or spec.keys
        local labels = spec.labels or Labels(keys, spec.fmt)
        local dropdown = TB.UI.Dropdown(bar, keys, labels, function(key)
            spec.set(Settings(), key)
            page.expanded = nil
            Refresh()
        end)
        if spec.key == "sort" then dropdown.showActive = true end
        dropdown.naturalWidth = dropdown:GetWidth()
        f.drop[spec.key] = dropdown
    end
    for _, spec in ipairs(TOGGLES) do
        local flip = spec[5]
        local button = SmallButton(bar, math.max(90, 8 * #spec[3] + 30), function() flip(Settings()) Refresh() end)
        button.label:SetText(spec[3])
        f.toggle[spec[1]] = button
    end
    for _, key in ipairs(GATHER) do
        local button = SmallButton(bar, 86, function()
            local st = Settings()
            st.gather = st.gather or {}
            st.gather[key] = not st.gather[key] or nil
            Refresh()
        end)
        button.label:SetText(GATHER_LABEL[key])
        f.gather[key] = button
    end
    f.custom = TB.UI.EditBox(bar, L["Favor"], 90, CTRL_H)
    if f.custom.SetNumeric then f.custom:SetNumeric(true) end
    f.custom:SetScript("OnEnterPressed", function(edit)
        edit:ClearFocus()
        Settings().favorCustom = tonumber(edit:GetText())
        Refresh()
    end)
    f.search = TB.UI.EditBox(bar, L["Item name, ID or link"], 320, CTRL_H)
    f.search:SetPoint("TOPLEFT", bar, "TOPLEFT", PAD, -PAD)
    f.search:SetScript("OnEnterPressed", function(edit)
        edit:ClearFocus()
        local id, matches = FindItems(edit:GetText())
        page.lookupItem, page.matches = id, matches
        Refresh()
    end)
    -- live suggestions from 3 letters on (audit A.6)
    f.search:HookScript("OnTextChanged", function(edit, userInput)
        if userInput == false then return end
        local text = edit:GetText() or ""
        if #text < 3 then page.matches = nil return end
        local _, matches = FindItems(text)
        page.lookupItem, page.matches = nil, matches
        Refresh()
    end)
    page.filters = f

    -- summary box like SHOPPING's queue card: headline, muted line, status right
    local summary = CreateFrame("Frame", nil, page, "BackdropTemplate")
    summary:SetPoint("TOPLEFT", bar, "BOTTOMLEFT", 0, -GAP)
    summary:SetPoint("TOPRIGHT", bar, "BOTTOMRIGHT", 0, -GAP)
    summary:SetHeight(50)
    TB.UI.Backdrop(summary, C.panel, C.border)
    summary.title = TB.UI.Label(summary, 11, C.text)
    summary.title:SetPoint("TOPLEFT", 12, -9)
    summary.title:SetWordWrap(false)
    summary.line = TB.UI.Label(summary, 9, C.muted)
    summary.line:SetPoint("BOTTOMLEFT", 12, 9)
    summary.line:SetPoint("RIGHT", -12, 0)
    summary.line:SetWordWrap(false)
    summary.status = TB.UI.Label(summary, 9, C.accent, "RIGHT")
    summary.status:SetPoint("TOPRIGHT", -12, -10)
    summary.status:SetWordWrap(false)
    page.summary = summary

    -- the list panel: sortable header + rows, down to the page bottom
    local panel = CreateFrame("Frame", nil, page, "BackdropTemplate")
    panel:SetPoint("TOPLEFT", summary, "BOTTOMLEFT", 0, -GAP)
    panel:SetPoint("BOTTOMRIGHT", page, "BOTTOMRIGHT", 0, 0)
    TB.UI.Backdrop(panel, C.panel, C.border)
    if TB.UI.SetKind then TB.UI.SetKind(panel, "inset") end
    local header = CreateFrame("Frame", nil, panel, "BackdropTemplate")
    header:SetPoint("TOPLEFT", 14, -12)
    header:SetPoint("TOPRIGHT", -32, -12)
    header:SetHeight(27)
    TB.UI.Backdrop(header, C.background, C.border)
    header.name = TB.UI.Label(header, 8, C.muted)
    header.name:SetPoint("LEFT", 52, 0)
    header.cells = {}
    page.header = header
    page.scroll = TB.UI.ScrollArea(panel)
    page.scroll:SetPoint("TOPLEFT", header, "BOTTOMLEFT", 0, -5)
    page.scroll:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -32, 12)
    page.empty = TB.UI.Label(panel, 11, C.muted, "CENTER")
    page.empty:SetPoint("CENTER", panel, "CENTER", 0, 10)
    page.empty:SetWidth(460)
    page.empty:Hide()
end

TB.RegisterPage({ key = "MARKET", label = L["MARKET"], order = 25, retain = true, build = Build, refresh = function() Refresh() end })

-- Prices and recipes affect all rankings. Fishing also values the best pole in bags or equipped.
local function Dirty() TB.RefreshPage("MARKET") end
local function PoleChanged()
    if page and Mode() == "FISHING" then Dirty() end
end
TB.On("BAG_UPDATE_DELAYED", PoleChanged)
TB.On("PLAYER_EQUIPMENT_CHANGED", PoleChanged)
TB.On("PLAYER_LEVEL_UP", Dirty)
TB.On("SKILL_LINES_CHANGED", Dirty)
for _, message in ipairs({ "AUCTION_CHANGED", "MARKET_CHANGED", "RECIPES_CHANGED", "ITEMS_LOADED" }) do
    TB.Listen(message, Dirty)
end
