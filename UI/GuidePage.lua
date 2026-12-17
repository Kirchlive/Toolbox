local TB = Toolbox
local L = TB.L
local C = TB.COLORS

-- rows and tiles follow the recipe rows: icon 31, element 46 high, list step 50
local ROW_H, ROW_STEP, LINE_H, ICON = TB.UI.ROW_H, TB.UI.ROW_STEP, 16, TB.UI.ICON
local ICON_TOP = math.floor((ROW_H - ICON) / 2) -- whole pixels: the icon sits 7 below the element top

-- Box-top offset that centres a label's capitals on the icon line of an element (single-line text beside an icon).
local function CapsOnIcon(label)
    return TB.UI.Px(ICON_TOP) + TB.UI.CapCentre(label, TB.UI.Px(ICON))
end

-- Fonts at least the recipe sizes; a fixed-width button grows when its label does.
local function MinButton(button)
    TB.UI.MinFont(button.label, TB.UI.MIN_SECONDARY)
    button:SetWidth(math.max(button:GetWidth() or 0, math.ceil(button.label:GetStringWidth() or 0) + 16))
end
local BADGE = {
    STARTER = { L["Starter"], C.text }, TRAINER = { L["Trainer"], C.good }, VENDOR = { L["Vendor pattern"], C.accent },
    QUEST = { L["Quest"], { TB.GameColor("NORMAL") } }, DROP = { L["Drop"], C.warning }, NEW = { L["New"], C.danger },
    PATTERN = { L["Pattern"], C.accent },
}
local BADGE_ORDER = { "STARTER", "TRAINER", "VENDOR", "QUEST", "DROP", "NEW" }

local view -- built page: { page, title, subtitle, scroll, rows, expanded, ... }

local COIN = { Gold = "g", Silver = "s", Copper = "c" }
local function CoinText(copper)
    copper = math.floor(math.abs(copper or 0) + 0.5)
    local gold, silver, coins = math.floor(copper / 10000), math.floor(copper % 10000 / 100), copper % 100
    local parts = {}
    if gold > 0 then parts[#parts + 1] = gold .. COIN.Gold end
    if gold > 0 or silver > 0 then parts[#parts + 1] = string.format(gold > 0 and "%02d" or "%d", silver) .. COIN.Silver end
    parts[#parts + 1] = string.format((gold > 0 or silver > 0) and "%02d" or "%d", coins) .. COIN.Copper
    return table.concat(parts, " ")
end

local function Colored(text, color) return TB.ColorText(text, color[1], color[2], color[3]) end
local function Money(copper) return Colored(CoinText(copper), C.text) end
-- a gain green, a loss red as a whole (the row markers)
local function Outcome(copper)
    return Colored((copper >= 0 and "+" or "-") .. CoinText(copper), copper >= 0 and C.good or C.danger)
end
local function PlainMoney(copper) return TB.MoneyText and TB.MoneyText(math.abs(copper or 0)) or tostring(copper) end

local function SpellName(spell)
    local name = spell and C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(spell)
    return (name and name ~= "") and name or tostring(spell or "")
end

-- Rank rows (website: "Train Journeyman Tailoring before skill 75"): the static/PRICE format step.rank = { name, ... }
-- and the Guide.Plan format step.rank = "Journeyman" with at/skillReq/level/where/fee on the step.
local function RankName(step)
    return step.rankName or (type(step.rank) == "string" and step.rank) or (type(step.rank) == "table" and step.rank.name) or ""
end

local function StepName(step)
    if step.kind == "RANK" or type(step.rank) == "string" or step.rankName then
        local at = step.at or step.first
        local name, prof = RankName(step), step.prof or TB.char.profession
        local profName = prof and TB.ProfessionName(prof)
        if profName and not name:find(profName, 1, true) then name = name .. " " .. profName end
        return at and string.format(L["Train %s before skill %d"], name, at) or string.format(L["Train %s"], name)
    end
    return step.gather and step.name or SpellName(step.spell)
end

-- Rank step badge: required skill and character level, where, fee, cap; book/quest ranks name the item.
local function RankBadge(step)
    -- Guide.Plan rows carry flat at/skillReq/level/fee/where next to the rank table: the step's own fields win
    local rank, parts = type(step.rank) == "table" and step.rank or {}, {}
    local skillReq, level = step.skillReq or rank.skillReq or rank.skill, step.level or rank.level
    if skillReq then parts[#parts + 1] = string.format(L["needs skill %d"], skillReq) end
    if level and level > 0 then parts[#parts + 1] = string.format(L["level %d"], level) end
    local where = step.where or rank.where or (rank.nearest and rank.nearest.name)
    if where then parts[#parts + 1] = where end
    local fee = step.fee or rank.fee or rank.cost
    if fee and fee > 0 then parts[#parts + 1] = string.format(L["fee %s"], Money(fee)) end
    if rank.cap then parts[#parts + 1] = string.format(L["cap %d"], rank.cap) end
    if rank.item then parts[#parts + 1] = string.format(L["book: %s"], TB.ItemName(rank.item) or rank.item) end
    if rank.quest then parts[#parts + 1] = type(rank.quest) == "string" and string.format(L["quest: %s"], rank.quest) or L["quest"] end
    return table.concat(parts, "  •  ")
end

local function Skill(key)
    if TB.Recipes and TB.Recipes.Skill then return TB.Recipes.Skill(key) end
    return 0, 0
end

-- { { id, count, have, missing } } for a raw list, bags of the raw items subtracted.
local function WithBags(list)
    local rows = {}
    for _, m in ipairs(list) do
        local have = TB.BagCount and TB.BagCount(m.id) or 0
        rows[#rows + 1] = { id = m.id, count = m.count, have = have, missing = math.max(0, m.count - have) }
    end
    table.sort(rows, function(a, b) return (TB.ItemName(a.id) or "") < (TB.ItemName(b.id) or "") end)
    return rows
end

local function Missing(rows)
    local items = {}
    for _, row in ipairs(rows) do
        if row.missing > 0 then items[#items + 1] = { id = row.id, count = row.count } end
    end
    return items
end

-- Labels from a pool, one per text, stacked from y downwards; returns the next free y.
local function Lines(parent, pool, texts, x, y, width)
    for i, text in ipairs(texts) do
        local label = pool[i]
        if not label then
            label = TB.UI.Label(parent, 10, C.text)
            TB.UI.MinFont(label, TB.UI.MIN_SECONDARY)
            label:SetJustifyV("TOP")
            label:SetWordWrap(true)
            pool[i] = label
        end
        label:ClearAllPoints()
        label:SetPoint("TOPLEFT", x, -y)
        label:SetWidth(width)
        label:SetText(text)
        label:Show()
        y = y + math.max(LINE_H, math.ceil((label:GetStringHeight() or LINE_H) + 4))
    end
    for i = #texts + 1, #pool do pool[i]:Hide() end
    return y
end

local function FactList(box, facts, x, y, right)
    box.keys, box.vals = box.keys or {}, box.vals or {}
    for i, fact in ipairs(facts) do
        local key, value = box.keys[i], box.vals[i]
        if not key then
            key, value = TB.UI.Label(box, 11, C.text), TB.UI.Label(box, 11, C.text, "RIGHT")
            for _, label in ipairs({ key, value }) do TB.UI.MinFont(label, TB.UI.MIN_PRIMARY) label:SetWordWrap(false) end
            box.keys[i], box.vals[i] = key, value
        end
        local c = fact[3] or C.text
        key:SetText(fact[1])
        key:SetTextColor(c[1], c[2], c[3], c[4] or 1)
        key:ClearAllPoints()
        key:SetPoint("TOPLEFT", x, -y)
        if fact[2] then key:SetPoint("RIGHT", box, "RIGHT", -right, 0) else key:SetPoint("RIGHT", box, "RIGHT", -12, 0) end
        key:Show()
        value:SetText(fact[2] or "")
        local vc = fact[4] or C.text -- a price in the info colour
        value:SetTextColor(vc[1], vc[2], vc[3], vc[4] or 1)
        value:SetShown(fact[2] ~= nil)
        value:ClearAllPoints()
        value:SetPoint("TOPRIGHT", -right, -y)
        y = y + math.max(LINE_H, math.ceil((key:GetStringHeight() or LINE_H) + 4))
    end
    for i = #facts + 1, #box.keys do box.keys[i]:Hide() box.vals[i]:Hide() end
    return y
end

-- Aligned "Label: value" lines (the CRAFT recipe detail's look): labels muted in one column, values after the widest
-- label plus an 8-px gap, each value in its own colour; returns the next y.
local function Facts(parent, facts, x, y, width)
    parent.factKeys, parent.factValues = parent.factKeys or {}, parent.factValues or {}
    local keys, values, labelW = parent.factKeys, parent.factValues, 0
    for i, fact in ipairs(facts) do
        if not keys[i] then
            keys[i] = TB.UI.Label(parent, 10, C.muted)
            TB.UI.MinFont(keys[i], TB.UI.MIN_SECONDARY)
            keys[i]:SetWordWrap(false)
            values[i] = TB.UI.Label(parent, 10, C.text)
            TB.UI.MinFont(values[i], TB.UI.MIN_SECONDARY)
            values[i]:SetJustifyV("TOP")
            values[i]:SetWordWrap(true)
        end
        keys[i]:SetText(fact[1])
        labelW = math.max(labelW, math.ceil(keys[i]:GetStringWidth() or 0))
    end
    for i, fact in ipairs(facts) do
        local c = fact[3] or C.text
        keys[i]:ClearAllPoints()
        keys[i]:SetPoint("TOPLEFT", x, -y)
        keys[i]:Show()
        values[i]:ClearAllPoints()
        values[i]:SetPoint("TOPLEFT", x + labelW + 8, -y)
        values[i]:SetWidth(math.max(40, width - labelW - 8))
        values[i]:SetText(fact[2])
        values[i]:SetTextColor(c[1], c[2], c[3], c[4] or 1)
        values[i]:Show()
        y = y + math.max(LINE_H, math.ceil((values[i]:GetStringHeight() or LINE_H) + 4))
    end
    for i = #facts + 1, #keys do keys[i]:Hide(); values[i]:Hide() end
    parent.factValueX = x + labelW + 8
    return y
end

local function Box(parent)
    local box = CreateFrame("Frame", nil, parent, "BackdropTemplate")
    TB.UI.Backdrop(box, C.panel, C.border)
    box.lines = {}
    return box
end

local function MarketSettings() return TB.Market and TB.Market.Settings and TB.Market.Settings() or {} end

-- Control bar: the CRAFT filter row look - one row of dropdowns with one shared width, 6-px gaps,
-- 31-px toggles at the right end - instead of "LABEL: VALUE" cycle buttons spread over four places. Every value lives
-- in TB.db.market (the route mode via Guide.SetRouteMode) and re-plans the route.
----------------------------------------------------------------------
local DROP_MIN_W = 90 -- the narrowest a guide dropdown gets: below it the label is mostly ellipsis
local function Labels(values, fn) local t = {} for _, v in ipairs(values) do t[v] = fn(v) end return t end
local BAR = {
    { field = "sellMode", values = { "none", "vendor", "ah" }, default = "none",
        labels = { vendor = L["VENDORING CRAFTS"], ah = L["SELLING ON THE AH"], none = L["IGNORE RESALE"] },
        tip = L["What the route counts the crafts back at: vendor prices, the AH (up to what it buys per day) or nothing."] },
    -- the no-selling route's two criteria: fewest materials vs price (AH + vendor), in percent
    { field = "matWeight", noSell = true, values = { 0, 25, 50, 75, 100 }, default = 50,
        labels = Labels({ 0, 25, 50, 75, 100 }, function(v) return string.format(L["MATERIALS %d%% / PRICE %d%%"], v, 100 - v) end),
        tip = L["How the route picks among recipes with safe skill points: fewest materials per point against the lowest price (AH + vendor)."] },
    { field = "mode", values = { "afk", "profit" }, default = "afk",
        labels = { afk = L["FEWER STEPS"], profit = L["LOWEST COST"] },
        tip = L["FEWER STEPS queues long batches to craft unattended; LOWEST COST takes the cheapest recipe at every point."] },
    { field = "patterns", values = { "buyable", "trainer", "vendor", "all" }, default = "buyable",
        labels = { buyable = L["TRAINER + PATTERNS"], trainer = L["TRAINER ONLY"], vendor = L["+ VENDOR & QUEST"], all = L["ALL PATTERNS"] },
        tip = L["Which recipes the route may use besides the trainer's."] },
    { field = "waitDays", values = { 1, 3, 7 }, default = 3,
        labels = Labels({ 1, 3, 7 }, function(v) return string.format(L["SELL IN %d DAYS"], v) end),
        tip = L["How long you give the crafts to sell on the AH; the rest goes to a vendor."] },
    { field = "hourValue", fishing = true, values = { 10000, 50000, 100000, 200000 }, default = 100000,
        labels = Labels({ 10000, 50000, 100000, 200000 }, function(v) return string.format(L["TIME %s / HOUR"], PlainMoney(v)) end),
        tip = L["What an hour of fishing is worth to you: the route trades time against catch value."] },
    { field = "castSeconds", fishing = true, values = { 10, 15, 20 }, default = 15,
        labels = Labels({ 10, 15, 20 }, function(v) return string.format(L["%d S / CAST"], v) end),
        tip = L["Seconds per cast, including looting."] },
}
-- the OPTIONS row: character level and time value as dropdowns, the switches as chips
local OPTION_BAR = {
    { field = "charLevel", values = { "you", 10, 20, 35, 60 }, default = "you",
        labels = Labels({ "you", 10, 20, 35, 60 }, function(v)
            return v == "you" and string.format(L["LEVEL %d (YOU)"], UnitLevel and UnitLevel("player") or 60) or string.format(L["LEVEL %d"], v) end),
        tip = L["Ranks need character level 10 (past 75), 20 (past 150) and 35 (past 225): the route stops at the last rank you can train."] },
    { field = "timeValue", values = { 0, 500, 1000, 2500 }, default = 500,
        labels = Labels({ 0, 500, 1000, 2500 }, function(v) return string.format(L["TIME %s / CRAFT"], PlainMoney(v)) end),
        tip = L["What one craft of your time is worth: the route prefers fewer crafts."] },
}
local CHIPS = {
    { field = "neutral", text = L["BLACKWATER"], tip = L["Also buy from the neutral Blackwater auction house."] },
    { field = "smelt", text = L["SMELT BARS"], tip = L["Let the route smelt bars itself (Mining) when that is cheaper than buying them."] },
    { field = "rareStations", text = L["RARE STATIONS"],
        tip = L["Allow recipes that need a rare, location-bound station (e.g. Black Anvil, Black Forge, Moonwell)."] },
}

local function GetField(def)
    if def.field == "mode" then return TB.Guide.RouteMode and TB.Guide.RouteMode() or def.default end
    local v = MarketSettings()[def.field]
    if def.field == "charLevel" then return v or "you" end
    if v == nil then return def.default end
    return v
end

local function SetField(def, value)
    if def.field == "mode" and TB.Guide.SetRouteMode then
        TB.Guide.SetRouteMode(value)
    else
        MarketSettings()[def.field] = (def.field == "charLevel" and value == "you") and false or value
    end
    if TB.Guide.Replan then TB.Guide.Replan() end -- a kept route was planned with the old value
    if def.field == "timeValue" or def.field == "castSeconds" then TB.Send("MARKET_CHANGED") end
end

local function ShowTip(self)
    if not self.tip then return end
    GameTooltip:SetOwner(self, "ANCHOR_TOP")
    GameTooltip:SetText(self.tip, 1, 1, 1, 1, true)
    GameTooltip:Show()
end

local function FishCookOn(key)
    return TB.Guide.FishCookOn and TB.Guide.FishCookOn(key) or false
end

-- FROM / TO skill per profession (view only): from = the live skill, to = 300 unless the player typed a range
local function Range(key, skill)
    local saved = TB.db.view.guideRange and TB.db.view.guideRange[key] or {}
    return saved.from or math.max(1, skill or 1), saved.to or 300
end

local function SetRange(key, field, value)
    TB.db.view.guideRange = TB.db.view.guideRange or {}
    local r = TB.db.view.guideRange[key] or {}
    r[field] = value and math.max(1, math.min(300, value)) or nil
    TB.db.view.guideRange[key] = r
    if TB.Guide.Replan then TB.Guide.Replan(key) end
end

-- Options for Guide.Plan (guide-redesign.md model contract)
local function PlanOpts(key, skill)
    local s = MarketSettings()
    local from, to = Range(key, skill)
    return { from = from, to = to, sellMode = s.sellMode or "none", matWeight = s.matWeight or 50, mode = s.mode or "afk",
        level = s.charLevel or (UnitLevel and UnitLevel("player")) or 60, patterns = s.patterns or "buyable",
        waitDays = s.waitDays or 3, timeValue = s.timeValue or 500, neutral = s.neutral, smelt = s.smelt,
        stations = s.stations }
end

local function IsRank(step) return step.kind == "RANK" or type(step.rank) == "string" or step.rankName ~= nil end
local function First(step) return step.first or step.from or step.at or 0 end
local function Last(step) return step.last or step.to or First(step) end

local function ShowPattern(button)
    if not button.item then return end
    GameTooltip:SetOwner(button, "ANCHOR_RIGHT")
    GameTooltip:SetItemByID(button.item)
    if button.where then GameTooltip:AddLine(button.where, C.accent[1], C.accent[2], C.accent[3], true) end
    GameTooltip:Show()
end

----------------------------------------------------------------------
-- Material tiles (player mockup 2026-11-19): missing count, icon, name in rarity colour (no VENDOR pill, player
-- 2026-12-12); grouped into
-- AUCTION HOUSE (not sold by a vendor) and VENDOR (TB.ITEM_SOURCES bit 1), wrapped to the page width.
----------------------------------------------------------------------
local TILE_W, TILE_H, TILE_GAP = 230, ROW_H, 8 -- 230: names like "Essence of Earth" fit (live 2026-11-19)

local function TileTooltip(tile)
    if not tile.id then return end
    local tip = TB.UI.ItemTooltip()
    tip:SetOwner(tile, "ANCHOR_RIGHT")
    tip:SetItemByID(tile.id)
    if tile.note then tip:AddLine(tile.note, C.muted[1], C.muted[2], C.muted[3], true) end
    tip:Show()
end

local function CreateTile(box)
    local tile = CreateFrame("Button", nil, box, "BackdropTemplate")
    TB.UI.Backdrop(tile, box.tileColor or C.hover, C.border)
    -- icon left-aligned like the recipe rows, name (top) and count (bottom) right of it on the icon's edges
    tile.icon = tile:CreateTexture(nil, "ARTWORK")
    tile.icon:SetSize(ICON, ICON)
    tile.icon:SetPoint("TOPLEFT", 10, -ICON_TOP)
    tile.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93) -- no icon frame
    tile.name = TB.UI.Label(tile, 10, C.text)
    TB.UI.MinFont(tile.name, TB.UI.MIN_PRIMARY)
    tile.name:SetWordWrap(false)
    tile.count = TB.UI.Label(tile, 11, C.good)
    TB.UI.MinFont(tile.count, TB.UI.MIN_PRIMARY)
    tile.count:SetWordWrap(false)
    TB.UI.AlignToIcon(tile.icon, tile.name, tile.count, { tile, "RIGHT", -6 })
    TB.UI.Hover(tile, TileTooltip)
    tile:SetScript("OnClick", function(self, button) if button == "LeftButton" then TB.InsertLink(self.id) end end)
    box.tiles[#box.tiles + 1] = tile
    return tile
end

local function IsVendor(id)
    local buy, price
    if TB.Guide.BuysFromVendor then buy, price = TB.Guide.BuysFromVendor(id) end
    if price then return buy end
    return (TB.ITEM_SOURCES and TB.ITEM_SOURCES[id] or 0) % 2 == 1 -- no vendor price known: a vendor sells it
end

-- "Name - count" on one line: a long name ends in "…" before the tag, so the count stays visible.
local function NameWithTag(fs, name, tag)
    local room = fs:GetWidth() or 0
    fs:SetText(name .. " " .. tag)
    if room <= 0 or (fs:GetUnboundedStringWidth() or 0) <= room then return end
    local cut = name
    while #cut > 1 do
        local shorter = cut:gsub("[%z\1-\127\194-\244][\128-\191]*$", "")
        if shorter == cut then break end -- malformed tail: stop instead of looping
        cut = shorter
        fs:SetText(cut .. "… " .. tag)
        if (fs:GetUnboundedStringWidth() or 0) <= room then return end
    end
end

local function LayoutGroups(box, groups, width, y)
    local cols = math.max(1, math.floor((width - 24 + TILE_GAP) / (TILE_W + TILE_GAP)))
    local tileW = TB.Snap(box, (width - 24 - (cols - 1) * TILE_GAP) / cols)
    local tileH, step = TB.Snap(box, TILE_H), TB.Snap(box, TILE_H + TILE_GAP)
    local used = 0
    box.groups = {}
    for g, group in ipairs(groups) do
        local heading = box.headings[g] or TB.UI.Label(box, 10, C.text)
        TB.UI.MinFont(heading, TB.UI.MIN_SECONDARY)
        box.headings[g] = heading
        heading:SetShown(#group[2] > 0 and group[1] ~= nil) -- the step detail's tiles carry no heading
        box.groups[g] = {}
        if #group[2] > 0 then
            if group[1] then
                heading:ClearAllPoints()
                heading:SetPoint("TOPLEFT", 12, -y)
                heading:SetText(group[1])
                y = y + 20
            end
            local rows, slots = group[2], {}
            local lines = math.ceil(#rows / cols)
            if group[3] then
                local others, vendors = {}, {}
                for _, row in ipairs(rows) do table.insert(IsVendor(row.id) and vendors or others, row) end
                rows = others
                for _, row in ipairs(vendors) do rows[#rows + 1] = row end
            end
            for i, row in ipairs(rows) do
                used = used + 1
                local tile = box.tiles[used] or CreateTile(box)
                local slot = slots[i] or (i - 1)
                local col, line = slot % cols, math.floor(slot / cols)
                tile:ClearAllPoints()
                tile:SetPoint("TOPLEFT", 12 + col * (tileW + TILE_GAP), -(y + line * step))
                tile:SetSize(tileW, tileH)
                tile.id, tile.note = row.id, row.note
                -- the name in its rarity colour, " - count" behind it in white, the price alone below
                local tag = row.tag or (BreakUpLargeNumbers and BreakUpLargeNumbers(row.count) or tostring(row.count))
                tile.count:SetText(row.tag and (row.text or "") or row.text or "")
                tile.count:SetTextColor(unpack(C.text)) -- the price white with coins
                tile.icon:SetTexture(TB.ItemIcon(row.id))
                tile.name:SetTextColor(TB.QualityColor(TB.ItemQuality(row.id)))
                NameWithTag(tile.name, TB.ItemName(row.id) or tostring(row.id), Colored("- " .. tag, C.text))
                tile:Show()
                box.groups[g][i] = { id = row.id, count = row.count, text = row.text, tag = row.tag, name = tile.name:GetText(),
                    slot = slots[i] or (i - 1) }
            end
            y = y + lines * step + 4
        end
    end
    for g = #groups + 1, #box.headings do box.headings[g]:Hide() end
    for i = used + 1, #box.tiles do box.tiles[i]:Hide() end
    return y, used
end

-- What count of an item costs at the planner's price (vendor, AH book, crafting); nil without a price.
local function CostOf(id, count)
    local unit = count > 0 and TB.Guide.UnitCost and TB.Guide.UnitCost(id, count)
    return unit and math.floor(unit * count + 0.5) or nil
end

-- Route box: what is still missing, grouped into AUCTION HOUSE and VENDOR; returns the box height. priced: the cost of
-- each tile stands beside its count (hybrid guide); materials rows may bring their own cost (Guide.Plan shopping).
local function LayoutTiles(box, materials, width, gathering, priced)
    local groups = { { L["AUCTION HOUSE"], {} }, { L["VENDOR"], {} } }
    for _, row in ipairs(materials) do
        if row.missing > 0 then
            local cost = priced and (row.cost or CostOf(row.id, row.missing)) or nil
            local count = BreakUpLargeNumbers and BreakUpLargeNumbers(row.missing) or tostring(row.missing)
            local group = groups[IsVendor(row.id) and 2 or 1]
            table.insert(group[2], { id = row.id, count = row.missing, tag = count,
                text = cost and Money(cost) or nil,
                note = cost and string.format(L["%s each"], Money(math.floor(cost / row.missing + 0.5))) or nil })
        end
    end
    -- largest need first, smaller to the right; equal counts by name
    for _, group in ipairs(groups) do
        table.sort(group[2], function(a, b)
            if a.count ~= b.count then return a.count > b.count end
            return (TB.ItemName(a.id) or "") < (TB.ItemName(b.id) or "")
        end)
    end
    local y, used = LayoutGroups(box, groups, width, 12) -- headings 12 under the top (no title or buttons, 2026-12-13)
    box.empty:SetShown(used == 0)
    if used == 0 then
        box.empty:ClearAllPoints()
        box.empty:SetPoint("TOPLEFT", 12, -y)
        box.empty:SetText(gathering and L["Gathering route: no materials to buy."] or L["Nothing missing on this route."])
        y = y + LINE_H + 4
    end
    return y + 6
end

----------------------------------------------------------------------
-- The step's actions on its row, left to right: CHANGE RECIPE (price route), ADD SHOPPING, ADD QUEUE,
-- CRAFT; the step detail has no buttons any more. CRAFT follows the craft page hardware rule: the mouse-down opens the
-- session, the click queues and starts.
----------------------------------------------------------------------
local BUTTON_GAP = 8

local function CurrentRecipe(row)
    local recipe = TB.Recipes and TB.Recipes.Find and TB.Recipes.Find(row.step.spell)
    -- a learned profession without a scan only has catalogue stand-ins (learned == false): its window was never open
    local unscanned = recipe and recipe.learned == false and TB.Recipes.Scanned and not TB.Recipes.Scanned(recipe.prof)
        and (select(2, TB.Recipes.Skill(recipe.prof)) or 0) > 0
    if not recipe or unscanned then return nil, L["Open the profession once so Toolbox knows this recipe."] end
    if recipe.learned == false then return nil, L["Learn this recipe first."] end
    if (row.left or 0) <= 0 then return nil, L["No crafts left in this step."] end
    return recipe
end

local Refresh

local function QueueStep(row)
    local recipe = CurrentRecipe(row)
    if recipe and TB.Queue.Set(recipe, math.min(TB.MAX_CRAFTS, row.left)) then
        TB.Shopping.DropLabel(string.format(L["Guide: %s"], StepName(row.step))) -- the queue owns this step's need now
    end
end

local function CraftStep(row)
    view.expanded, view.reveal, view.altFor = row.index, row.index, nil
    local recipe = CurrentRecipe(row)
    if recipe and not InCombatLockdown() then
        if TB.Queue.Set(recipe, math.min(TB.MAX_CRAFTS, row.left), true) then
            TB.Shopping.DropLabel(string.format(L["Guide: %s"], StepName(row.step))) -- the queue owns this need now
        end
        -- only this step's chain: after NextEntry its intermediates stand in front of it; never another queued recipe
        TB.Queue.NextEntry()
        local target = recipe.id
        for _, entry in ipairs(TB.char.queue or {}) do
            local r = TB.Recipes.Find(entry.id)
            if r and r.learned ~= false and TB.Recipes.Craftable(r) > 0 then target = entry.id break end
            if entry.id == recipe.id then break end
        end
        TB.Queue.Start(target)
    end
    TB.SafeCall(Refresh)
end

-- CHANGE RECIPE opens the step's alternatives in place of its detail; a second click closes them.
local function ToggleAlternatives(row)
    local open = view.altFor == row.index and view.expanded == row.index
    view.altFor = not open and row.index or nil
    view.expanded, view.altCache = view.altFor, nil
    view.reveal = view.expanded
    TB.SafeCall(Refresh)
end

-- A text on an element's top line (capitals on the icon top) or bottom line (baseline on the icon bottom), x from `point`.
local function TopLine(label, point, x)
    label:ClearAllPoints()
    label:SetPoint(point, x, -(TB.UI.Px(ICON_TOP) - TB.UI.CapOffset(label)))
end
local function BottomLine(label, point, x)
    label:ClearAllPoints()
    label:SetPoint(point, x, TB.UI.Px(ROW_H) - TB.UI.Px(ICON_TOP) - TB.UI.Px(ICON) - TB.UI.BaselineOffset(label))
end

-- The name with the pattern price directly behind its text on the same baseline; a long name ends
-- in "..." before it. width: the element's; right: the name column's right offset from its right edge (negative).
local ICON_X = 106 -- the icon's left edge in a step row and a CHANGE RECIPE card
-- gap: the space between name and text (default 8; the CHANGE RECIPE lines use one space of the name's font)
local function NameAndPattern(el, width, right, pattern, gap)
    gap = gap or 8
    el.pattern:SetText(pattern or "")
    el.pattern:SetShown(pattern ~= nil)
    local patternW = pattern and math.ceil(el.pattern:GetUnboundedStringWidth() or 0) + gap or 0
    el.name:SetPoint("RIGHT", right - patternW, 0)
    if not pattern then return 0 end
    local room = width + right - patternW - (ICON_X + ICON + TB.UI.TEXT_GAP) -- the name box (AlignToIcon: icon + gap)
    local nameW = math.max(0, math.min(math.ceil(el.name:GetUnboundedStringWidth() or 0), math.floor(room)))
    el.pattern:ClearAllPoints()
    el.pattern:SetPoint("BOTTOMLEFT", el.name, "BOTTOMLEFT", nameW + gap,
        TB.UI.BaselineOffset(el.name) - TB.UI.BaselineOffset(el.pattern))
    return nameW + gap -- where the text behind the name starts, from the name's left edge
end

-- The pattern price in the old sub line's look: label and value in the info colour's label (it keeps its colouring)
local function PatternLabel(parent)
    local label = TB.UI.Label(parent, 9, C.text)
    TB.UI.MinFont(label, TB.UI.MIN_SECONDARY)
    label:SetWordWrap(false)
    return label
end

-- Returns the width the buttons take (0 when hidden). change: CHANGE RECIPE (price route plans only).
local function PaintStepButtons(row, shown, key, skill, change)
    for _, button in ipairs({ row.change, row.shop, row.queue, row.make }) do button:SetShown(shown) end
    if not shown then return 0 end
    row.change:SetShown(change)
    TB.UI.SetActive(row.change, view.altFor == row.index and view.expanded == row.index)
    -- the step's direct reagents, like its detail's tiles (one order per step label)
    local items = Missing(WithBags(TB.Guide.StepReagents(row.step, skill, false, true, TB.Guide.SafeCount(key, skill, row.step, view.plan and view.plan.steps))))
    row.shop.items, row.shop.listLabel = items, string.format(L["Guide: %s"], StepName(row.step))
    TB.UI.SetEnabled(row.shop, #items > 0, L["Nothing missing for this step."])
    local recipe, reason = CurrentRecipe(row)
    TB.UI.SetEnabled(row.queue, recipe ~= nil, reason)
    local combat = InCombatLockdown()
    TB.UI.SetEnabled(row.make, recipe ~= nil and not combat, combat and L["Crafting is unavailable during combat."] or reason)
    local w = row.shop:GetWidth() + row.queue:GetWidth() + row.make:GetWidth() + 2 * BUTTON_GAP
    return change and w + row.change:GetWidth() + BUTTON_GAP or w
end

-- The value block of a CHANGE RECIPE card and a step row: Materials Price / Vendor Outcome, Daily
-- Sales / AH Profit, each a label and its value, and the pattern price value under the name.
local VALUE_FIELDS = { "mats", "sales", "vendor", "profit", "matsV", "salesV", "vendorV", "profitV", "priceV" }
local function CreateValues(el)
    for _, field in ipairs(VALUE_FIELDS) do
        local label = TB.UI.Label(el, 9, C.text)
        TB.UI.MinFont(label, TB.UI.MIN_SECONDARY)
        label:SetWordWrap(false)
        el[field] = label
    end
end
local function ShowValues(el, shown) for _, field in ipairs(VALUE_FIELDS) do el[field]:SetShown(shown) end end

local function CreateRow(index)
    local row = CreateFrame("Button", nil, view.scroll.content, "BackdropTemplate")
    TB.UI.Backdrop(row, C.panel, C.border)
    row.accent = row:CreateTexture(nil, "ARTWORK")
    row.accent:SetPoint("TOPLEFT", 1, -1)
    row.accent:SetPoint("BOTTOMLEFT", 1, 1)
    row.accent:SetWidth(5)
    row.range = TB.UI.Label(row, 11, C.text, "CENTER")
    TB.UI.MinFont(row.range, TB.UI.MIN_PRIMARY)
    row.range:SetWidth(90) -- 90: "225 – 233" stays on one line (live 2026-11-19: it wrapped at 70)
    row.range:SetWordWrap(false)
    row.icon = row:CreateTexture(nil, "ARTWORK")
    row.icon:SetSize(ICON, ICON)
    row.icon:SetPoint("TOPLEFT", ICON_X, -ICON_TOP)
    row.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93) -- no icon frame
    -- name/badge on the icon's top and bottom edges like the recipe rows; the right edge is set per refresh
    row.name = TB.UI.Label(row, 11, C.text)
    TB.UI.MinFont(row.name, TB.UI.MIN_PRIMARY)
    row.name:SetWordWrap(false)
    row.badge = TB.UI.Label(row, 9, C.muted)
    TB.UI.MinFont(row.badge, TB.UI.MIN_SECONDARY)
    row.badge:SetWordWrap(false) -- one line: a long reagent list wrapped up over the name (shot guide3, 2026-11-25)
    TB.UI.AlignToIcon(row.icon, row.name, row.badge)
    row.pattern = PatternLabel(row)
    CreateValues(row) -- the CHANGE RECIPE card's columns on craft steps
    row.crafts = TB.UI.Label(row, 11, C.text, "RIGHT")
    TB.UI.MinFont(row.crafts, TB.UI.MIN_PRIMARY)
    row.crafts:SetWordWrap(false)
    row.chance = TB.UI.Label(row, 9, C.muted, "RIGHT")
    TB.UI.MinFont(row.chance, TB.UI.MIN_SECONDARY)
    row.chance:SetWordWrap(false)
    row.make = TB.UI.Button(row, L["CRAFT"], 70, ICON, function() CraftStep(row) end)
    row.make:SetScript("OnMouseDown", function()
        local recipe = CurrentRecipe(row)
        if recipe and not InCombatLockdown() and TB.Session then TB.Session.Open(recipe.prof) end
    end)
    row.queue = TB.UI.Button(row, L["ADD QUEUE"], 90, ICON, function() QueueStep(row) end)
    row.shop = TB.UI.Button(row, L["ADD SHOPPING"], 100, ICON, function(self)
        if self.items and #self.items > 0 then TB.Shopping.Set(self.items, self.listLabel) end
    end)
    row.change = TB.UI.Button(row, L["CHANGE RECIPE"], 110, ICON, function() ToggleAlternatives(row) end)
    row.make:SetPoint("TOPRIGHT", -12, -ICON_TOP)
    row.queue:SetPoint("RIGHT", row.make, "LEFT", -BUTTON_GAP, 0)
    row.shop:SetPoint("RIGHT", row.queue, "LEFT", -BUTTON_GAP, 0)
    row.change:SetPoint("RIGHT", row.shop, "LEFT", -BUTTON_GAP, 0)
    local buttonW = 0
    for _, button in ipairs({ row.change, row.shop, row.queue, row.make }) do
        MinButton(button)
        if TB.UI.SetFill then TB.UI.SetFill(button, C.panel) end
        buttonW = math.max(buttonW, button:GetWidth())
    end
    for _, button in ipairs({ row.change, row.shop, row.queue, row.make }) do button:SetWidth(buttonW) end
    row:SetScript("OnClick", function(self, button)
        if button == "LeftButton" and (self.outID or (self.spell and IsAltKeyDown and IsAltKeyDown()))
            and TB.InsertRecipeLink(self.spell, self.outID) then return end
        view.expanded = (view.expanded ~= self.index or view.altFor == self.index) and self.index or nil -- one at a time
        view.altFor = nil -- a row click shows the step's own detail
        view.reveal = view.expanded -- scroll the new detail into view once it is laid out
        TB.SafeCall(Refresh) -- an error lands in /tb errors instead of leaving a half-laid list
    end)
    TB.UI.Hover(row, function(self)
        if not self.outID then return end
        local tip = TB.UI.ItemTooltip()
        tip:SetOwner(self, "ANCHOR_RIGHT")
        tip:SetItemByID(self.outID)
        if (self.fullBadge or "") ~= "" then tip:AddLine(self.fullBadge, 0.8, 0.8, 0.8, true) end
        tip:Show()
    end)
    view.rows[index] = row
    return row
end

-- Pooled detail box. Queue controls live in their own panel. The
-- step's actions are on its row.
local function NewDetail()
    local detail = Box(view.scroll.content)
    detail.tileColor = C.panel
    TB.UI.Backdrop(detail, C.background, C.border)
    detail.pattern = CreateFrame("Button", nil, detail)
    detail.pattern:SetHeight(LINE_H)
    detail.pattern.label = TB.UI.Label(detail.pattern, 10, C.accent)
    TB.UI.MinFont(detail.pattern.label, TB.UI.MIN_SECONDARY)
    detail.pattern.label:SetAllPoints()
    detail.pattern:SetScript("OnEnter", ShowPattern)
    detail.pattern:SetScript("OnLeave", function() GameTooltip:Hide() end)
    detail.pattern:SetScript("OnClick", function(self, button)
        if button ~= "LeftButton" then return end
        if self.spell and IsAltKeyDown and IsAltKeyDown() then return TB.InsertRecipeLink(self.spell) end
        TB.InsertLink(self.item)
    end)
    detail.tiles, detail.headings, detail.countW = {}, {}, 78 -- material tiles like the route box, "have/need" counts
    detail.heads, detail.cells = {}, {} -- PRICE detail grid: a caps heading and a line pool per cell
    view.details[#view.details + 1] = detail
    return detail
end

-- CHANGE RECIPE view: black like the detail, set apart from the plan's rows; cards two per line,
-- each like a step row.
local function Pick(card)
    local alt = view.altStep
    view.altFor, view.expanded, view.altCache = nil, nil, nil
    if alt and card.spell ~= alt.spell and TB.Guide.Use then TB.Guide.Use(alt.key, alt.first, alt.last, card.spell) end
    TB.SafeCall(Refresh)
end

local function CreateCard(box)
    local card = CreateFrame("Button", nil, box, "BackdropTemplate")
    TB.UI.Backdrop(card, C.panel, C.border)
    card.accent = card:CreateTexture(nil, "ARTWORK")
    card.accent:SetPoint("TOPLEFT", 1, -1)
    card.accent:SetPoint("BOTTOMLEFT", 1, 1)
    card.accent:SetWidth(5)
    card.range = TB.UI.Label(card, 11, C.text, "CENTER")
    TB.UI.MinFont(card.range, TB.UI.MIN_PRIMARY)
    card.range:SetWidth(90)
    card.range:SetWordWrap(false)
    card.icon = card:CreateTexture(nil, "ARTWORK")
    card.icon:SetSize(ICON, ICON)
    card.icon:SetPoint("TOPLEFT", ICON_X, -ICON_TOP)
    card.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    card.name = TB.UI.Label(card, 11, C.text)
    TB.UI.MinFont(card.name, TB.UI.MIN_PRIMARY)
    card.name:SetWordWrap(false)
    card.price = TB.UI.Label(card, 9, C.text) -- the pattern price under the name
    TB.UI.MinFont(card.price, TB.UI.MIN_SECONDARY)
    card.price:SetWordWrap(false)
    TB.UI.AlignToIcon(card.icon, card.name, card.price)
    card.pattern = TB.UI.Label(card, 9, C.muted) -- nothing behind the name since 2026-12-13 (NameAndPattern hides it)
    TB.UI.MinFont(card.pattern, TB.UI.MIN_SECONDARY)
    card.pattern:SetWordWrap(false)
    CreateValues(card)
    for _, field in ipairs({ "skill", "crafts" }) do -- skill points over crafts, the row's right column
        local label = TB.UI.Label(card, field == "skill" and 11 or 9, C.text, "RIGHT")
        TB.UI.MinFont(label, field == "skill" and TB.UI.MIN_PRIMARY or TB.UI.MIN_SECONDARY)
        label:SetWordWrap(false)
        card[field] = label
    end
    card:SetScript("OnClick", function(self, button) if button == "LeftButton" then Pick(self) end end)
    TB.UI.Hover(card, function(self)
        if not self.outID then return end
        local tip = TB.UI.ItemTooltip()
        tip:SetOwner(self, "ANCHOR_RIGHT")
        tip:SetItemByID(self.outID)
        tip:Show()
    end)
    box.cards[#box.cards + 1] = card
    return card
end

local function NewAlternatives()
    local box = Box(view.scroll.content)
    TB.UI.Backdrop(box, C.background, C.border)
    box.title = TB.UI.Label(box, 10, C.muted)
    TB.UI.MinFont(box.title, TB.UI.MIN_SECONDARY)
    box.title:SetPoint("TOPLEFT", 12, -12)
    box.empty = TB.UI.Label(box, 10, C.muted)
    TB.UI.MinFont(box.empty, TB.UI.MIN_SECONDARY)
    box.cards = {}
    return box
end

----------------------------------------------------------------------
-- Control bar of the PRICE route (redesign 2026-11-25; the cards, shopping / selling tables and "how the route is
-- chosen" of that redesign left with the hybrid guide, 2026-12-04).
----------------------------------------------------------------------

local function BuildRedesign(content)
    -- control bar: FROM / TO boxes, dropdowns, toggles and the OPTIONS row
    local controls = Box(content)
    view.controls = controls
    controls.fromLabel = TB.UI.Label(controls, 9, C.muted)
    TB.UI.MinFont(controls.fromLabel, TB.UI.MIN_SECONDARY)
    controls.fromLabel:SetText(L["FROM SKILL"])
    controls.toLabel = TB.UI.Label(controls, 9, C.muted)
    TB.UI.MinFont(controls.toLabel, TB.UI.MIN_SECONDARY)
    controls.toLabel:SetText(L["TO SKILL"])
    for _, field in ipairs({ "from", "to" }) do
        local box = TB.UI.EditBox and TB.UI.EditBox(controls, "", 46, 31) or CreateFrame("EditBox", nil, controls)
        if TB.UI.SetFill then TB.UI.SetFill(box, C.panel) end -- the dropdown grey like CRAFT's search box
        box:SetNumeric(true)
        box:SetMaxLetters(3)
        box:SetJustifyH("CENTER")
        box:HookScript("OnEditFocusLost", function(self)
            local n = tonumber(self:GetText())
            SetRange(TB.char.profession, field, n)
            TB.SafeCall(Refresh)
        end)
        box:HookScript("OnEnterPressed", function(self) self:ClearFocus() end)
        controls[field] = box
    end
    -- one row of dropdowns (CRAFT filter row) and the OPTIONS row's dropdowns
    local function BarDropdown(def)
        local function choose(value)
            SetField(def, value)
            TB.SafeCall(Refresh)
        end
        local dropdown
        if TB.UI.Dropdown then
            dropdown = TB.UI.Dropdown(controls, def.values, def.labels, choose)
        else -- shortcut: a widget set without dropdowns (offline stubs) cycles the values on click
            dropdown = TB.UI.Button(controls, "", 150, 31, function(self)
                local now, nextValue = GetField(self.def), self.def.values[1]
                for i, v in ipairs(self.def.values) do if v == now then nextValue = self.def.values[i % #self.def.values + 1] end end
                choose(nextValue)
            end)
            dropdown.labels = def.labels
            MinButton(dropdown)
        end
        dropdown.def, dropdown.tip = def, def.tip
        dropdown.fullW = dropdown:GetWidth() -- its width for the longest option: the most it ever needs
        dropdown:HookScript("OnEnter", ShowTip)
        dropdown:HookScript("OnLeave", function() GameTooltip:Hide() end)
        return dropdown
    end
    controls.drops, controls.optionDrops = {}, {}
    for i, def in ipairs(BAR) do controls.drops[i] = BarDropdown(def) end
    for i, def in ipairs(OPTION_BAR) do controls.optionDrops[i] = BarDropdown(def) end
    -- 31-px toggles at the right end (CRAFT FAVORITES look: dropdown grey off, hover grey on)
    local function Toggle(parent, text, height, onClick, tip)
        local button = TB.UI.Button(parent, text, 60, height, onClick)
        button.baseFill, button.hoverBorderOnly, button.activeFill = C.panel, true, C.hover
        button.tip = tip
        button:HookScript("OnEnter", ShowTip)
        button:HookScript("OnLeave", function() GameTooltip:Hide() end)
        MinButton(button)
        button:SetWidth(math.max(button:GetWidth(), math.ceil(button.label:GetStringWidth() or 0) + 24))
        return button
    end
    controls.Toggle = Toggle
    controls.more = Toggle(controls, L["OPTIONS"], 31, function()
        TB.db.view.guideMore = not TB.db.view.guideMore or nil
        TB.SafeCall(Refresh)
    end, L["Character level, time per craft, Blackwater, smelting and crafting stations."])
    controls.standard = Toggle(controls, L["STANDARD ROUTE"], 31, function()
        TB.Guide.SetMode("ROUTE")
        view.expanded, view.altFor = nil, nil -- a profession/mode switch also closes CHANGE RECIPE
        TB.SafeCall(Refresh)
    end, L["The written guide's route instead of the cheapest route from this realm's prices."])
    controls.fishCook = Toggle(controls, L["FISH + COOK"], 31, function()
        local key = TB.char.profession
        if TB.Guide.SetFishCook then TB.Guide.SetFishCook(key, not FishCookOn(key)) end
        view.expanded, view.altFor = nil, nil -- a profession/mode switch also closes CHANGE RECIPE
        TB.SafeCall(Refresh)
    end, L["Plan fishing and cooking together: the cooking route uses the fish you catch."])
    controls.cookFirst = Toggle(controls, L["COOK FIRST"], 31, function()
        TB.Guide.SetCookFirst(not TB.Guide.CookFirst())
        TB.SafeCall(Refresh)
    end, L["Cook the fish you catch even when selling them raw pays more."])
    controls.chips = {}
    for i, def in ipairs(CHIPS) do
        controls.chips[i] = Toggle(controls, def.text, 26, function()
            local m = MarketSettings()
            m[def.field] = not m[def.field] or nil
            if TB.Guide.Replan then TB.Guide.Replan() end
            if def.field == "neutral" or def.field == "rareStations" then TB.Send("MARKET_CHANGED") end
            TB.SafeCall(Refresh)
        end, def.tip)
        controls.chips[i].def = def
    end
    controls.bags = TB.UI.Label(controls, 9, C.muted)
    TB.UI.MinFont(controls.bags, TB.UI.MIN_SECONDARY)
    controls.bags:SetText(L["Materials I already have: your bags count first and are free."])

end

local function Build(page)
    view = { page = page, rows = {} }
    view.title, view.subtitle = TB.UI.PageHeading(page, "", "")
    view.scroll = TB.UI.ScrollArea(page)
    view.scroll:SetPoint("TOPLEFT", page.tbContentTop, "TOPLEFT", 0, 0) -- the intro 12 px under the heading like the panels
    view.scroll:SetPoint("BOTTOMRIGHT", page, "BOTTOMRIGHT", -28, 24) -- 24: room for the window's resize grip
    local content = view.scroll.content
    view.intro = TB.UI.Label(content, 11, C.muted)
    TB.UI.MinFont(view.intro, TB.UI.MIN_PRIMARY) -- the page's text size
    view.intro:SetJustifyV("TOP")
    view.intro:SetWordWrap(true)
    view.materials = Box(content)
    view.materials.tiles, view.materials.headings = {}, {}
    view.materials.empty = TB.UI.Label(view.materials, 10, C.muted)
    TB.UI.MinFont(view.materials.empty, TB.UI.MIN_SECONDARY)
    view.legend = Box(content)
    local previous
    for _, key in ipairs(BADGE_ORDER) do
        local text = TB.UI.Label(view.legend, 9, BADGE[key][2])
        TB.UI.MinFont(text, TB.UI.MIN_SECONDARY)
        if previous then text:SetPoint("LEFT", previous, "RIGHT", 22, 0) else text:SetPoint("LEFT", 12, 0) end
        text:SetText(BADGE[key][1])
        previous = text
    end
    view.summary = Box(content)
    view.summary.replan = TB.UI.Button(view.summary, L["NEW PRICES: RE-PLAN"], 170, 26, function()
        if TB.Guide.Replan then TB.Guide.Replan() end
        TB.SafeCall(Refresh)
    end)
    MinButton(view.summary.replan)
    BuildRedesign(content)
    view.tips = Box(content)
    view.tips.title = TB.UI.Label(view.tips, 10, C.muted)
    TB.UI.MinFont(view.tips.title, TB.UI.MIN_SECONDARY)
    view.tips.title:SetPoint("TOPLEFT", 12, -9)
    view.tips.title:SetText(L["TIPS"])
    view.empty = TB.UI.Label(page, 13, C.muted, "CENTER")
    TB.UI.MinFont(view.empty, TB.UI.MIN_SECONDARY)
    view.empty:SetPoint("CENTER", 0, 20)
    view.empty:SetWidth(520)
    view.empty:SetText(L["Select a profession in the sidebar to see its 1-300 route."])
    view.mode = TB.UI.Button(page, L["CHEAPEST BY PRICE"], 160, 26, function()
        TB.Guide.SetMode(TB.Guide.Mode() == "PRICE" and "ROUTE" or "PRICE")
        view.expanded, view.altFor = nil, nil -- a profession/mode switch also closes CHANGE RECIPE
        TB.SafeCall(Refresh)
    end)
    MinButton(view.mode)
    view.mode:SetPoint("BOTTOMRIGHT", view.scroll, "TOPRIGHT", 0, 8)
    -- route style, Fishing + Cooking and COOK FIRST moved into the control bar
    view.details = {}
    view.detail = NewDetail()
end

local function BadgeText(step, skill)
    if IsRank(step) then return RankBadge(step) end
    if step.kind == "TOOL" then return string.format(L["Tool for the next step: %s"], TB.ItemName(step.tool) or step.tool) end
    if step.fish then -- a fishing spot: zone, lure, fish kept for the cooking route
        local parts = { step.zone or "" }
        if step.lure then
            parts[#parts + 1] = string.format(L["Use %s"], TB.ItemName(step.lure) or step.lure)
                .. ((step.lures or 0) > 0 and (" " .. string.format(L["x%d (%s)"], step.lures, Money(step.lureCost or 0))) or "")
        end
        -- "10% get away" only while something escapes; once the skill passed the spot's limit say nothing (audit b4)
        if (step.getAway or 0) > 0 then parts[#parts + 1] = string.format(L["%d%% get away"], step.getAway) end
        if step.noneAt and (step.getAway or 0) > 0 and step.noneAt > (skill or 0) then
            parts[#parts + 1] = string.format(L["none get away at %d"], step.noneAt)
        end
        if type(step.keep) == "number" then parts[#parts + 1] = string.format(L["Keep %d for cooking"], step.keep) end
        local fish = {} -- the two biggest catches of the step
        for id, n in pairs(step.items or {}) do fish[#fish + 1] = { id, n } end
        table.sort(fish, function(a, b) return a[2] > b[2] end)
        for i = 1, math.min(2, #fish) do parts[#parts + 1] = fish[i][2] .. " " .. (TB.ItemName(fish[i][1]) or fish[i][1]) end
        if step.sameAs and #step.sameAs > 0 then
            parts[#parts + 1] = string.format(L["same catch: %s"], table.concat(step.sameAs, ", "))
        end
        return table.concat(parts, "  •  ")
    end
    local badge = step.learn and BADGE[step.learn]
    local parts = {}
    local recipe = step.spell and TB.Recipes and TB.Recipes.Find and TB.Recipes.Find(step.spell)
    if badge and recipe then
        -- the CRAFT list's rank first, the guide's learnAt only without one (DB refresh 2026-12-13)
        local need = (TB.Recipes.RequiredRank and TB.Recipes.RequiredRank(recipe)) or step.learnAt
        if need then parts[#parts + 1] = "(" .. need .. ")" end
        parts[#parts + 1] = TB.ColorText(badge[1], badge[2][1], badge[2][2], badge[2][3])
        local nearest = TB.Recipes.NearestSource and TB.Recipes.NearestSource(recipe)
        if nearest then parts[#parts + 1] = nearest end
        local profit = TB.Auction and TB.Auction.Profit and TB.Auction.Profit(recipe)
        if profit and profit.cost then parts[#parts + 1] = string.format(L["Cost %s"], Money(profit.cost)) end
        if profit and profit.sell and profit.from ~= "VENDOR" then -- the vendor value follows on its own; "*" = last seen
            parts[#parts + 1] = string.format(L["AH %s"], Money(profit.sell)) .. (profit.from == "LAST" and "*" or "")
        end
        local each = recipe.out and C_Item and C_Item.GetItemInfo and select(11, C_Item.GetItemInfo(recipe.out))
        if type(each) == "number" and each > 0 then
            parts[#parts + 1] = string.format(L["Vendor %s"], Money(each * math.max(1, recipe.n or 1)))
        end
        return table.concat(parts, "  •  ")
    end
    if badge then
        local text = TB.ColorText(badge[1], badge[2][1], badge[2][2], badge[2][3])
        if step.learnAt then text = text .. "  " .. string.format(L["at %d"], step.learnAt) end
        parts[1] = text
    elseif step.gather then
        parts[1] = step.zone or ""
    end
    if step.caughtUses then parts[#parts + 1] = string.format(L["uses %d from your catch"], step.caughtUses) end
    -- intermediates the plan keeps for later steps / takes from earlier steps (W3: step.keep / step.uses)
    if type(step.keep) == "table" then
        for id, n in pairs(step.keep) do parts[#parts + 1] = string.format(L["keep %d %s for later"], n, TB.ItemName(id) or id) end
    end
    for id, n in pairs(step.uses or {}) do parts[#parts + 1] = string.format(L["uses %d %s from earlier steps"], n, TB.ItemName(id) or id) end
    if step.station then parts[#parts + 1] = step.station end
    -- website step row (redesign): pattern tag, reagents, what the cost includes, bags and tools
    local tag = step.patternState
    if tag == "price" and step.patternCost then parts[#parts + 1] = string.format(L["pattern %s"], Money(step.patternCost))
    elseif tag == "earlier" then parts[#parts + 1] = L["pattern: bought earlier"]
    elseif tag == "unknown" then parts[#parts + 1] = L["pattern: price unknown"]
    elseif tag == "quest" then parts[#parts + 1] = L["pattern: quest"] end
    local reagents = {}
    for _, re in ipairs(step.reagents or {}) do
        local id, n = re.id or re[1], re.n or re.count or re[2]
        if id then reagents[#reagents + 1] = (n or 1) .. " x " .. (TB.ItemName(id) or tostring(id)) end
    end
    if #reagents > 0 then parts[#parts + 1] = table.concat(reagents, ", ") end
    if (step.trainingCost or 0) > 0 then parts[#parts + 1] = string.format(L["incl. training %s"], Money(step.trainingCost)) end
    local notes = step.notes or {}
    if type(notes.bags) == "table" then
        for id, n in pairs(notes.bags) do parts[#parts + 1] = string.format(L["uses %d %s from your bags"], n, TB.ItemName(id) or id) end
    elseif notes.bags then
        parts[#parts + 1] = string.format(L["uses %d from your bags"], notes.bags)
    end
    if notes.tool then parts[#parts + 1] = string.format(L["First: get %s"], TB.ItemName(notes.tool) or tostring(notes.tool)) end
    if notes.station and not step.station then parts[#parts + 1] = string.format(L["needs %s"], notes.station) end
    return table.concat(parts, "  •  ")
end

local function PatternPrice(step, recipe)
    if not recipe or recipe.learned ~= false or step.patternState == "earlier" then return nil end
    local R = TB.Recipes
    if step.learn == "TRAINER" or (R.Origin and R.Origin(recipe)) == "TRAINER" then
        local fee = step.trainingCost or (R.TrainerFee and R.TrainerFee(recipe))
        if type(fee) == "number" and fee > 0 then return fee, L["Trainer Cost:"] end
        return nil
    end
    local item, bop
    if R.TeachingItem then item, bop = R.TeachingItem(recipe) end
    if not item then return nil end
    local unit, how
    if TB.Auction and TB.Auction.UnitPrice then unit, how = TB.Auction.UnitPrice(item) end
    if bop and how ~= "VENDOR" then return nil end -- a bind-on-pickup pattern has only its vendor price (P11)
    local price = step.patternCost or unit
    if type(price) ~= "number" or (issecretvalue and issecretvalue(price)) or price <= 0 then return nil end
    return price, how == "VENDOR" and L["Pattern Price Vendor:"] or L["Pattern Price AH:"]
end

-- The materials of the whole step at the planner's prices: the PRICE step's cost without its one-off pattern and
-- training fee, else the step's reagents priced like the tiles; nil while one has no price.
-- shortcut: a tool bought once stays in a PRICE step's sum (rare, a few silver); subtract it when the plan stores its price.
local function MatsTotal(step, skill)
    if step.cost then return step.cost - (tonumber(step.patternCost) or 0) - (tonumber(step.trainingCost) or 0) end
    local total = 0
    for _, re in ipairs(TB.Guide.StepReagents(step, skill, true)) do
        local cost = CostOf(re.id, re.count)
        if not cost then return nil end
        total = total + cost
    end
    return total > 0 and total or nil
end

-- Inline detail of one step; returns its height.
local function FillDetail(detail, key, step, index, skill, width, craftRow)
    for _, head in ipairs(detail.heads) do head:Hide() end
    for _, pool in pairs(detail.cells) do for _, label in ipairs(pool) do label:Hide() end end
    -- the detail as aligned "Label: value" lines like the CRAFT recipe detail; what the row already
    -- shows (learn source and level, the cost, the crafts count, what the cost includes, catches) is not repeated
    local facts = {}
    local function add(label, value, color) facts[#facts + 1] = { label, value, color } end
    local left = TB.Guide.CraftsLeft(step, skill)
    if not step.fish then
        local _, band, r, g, b = TB.Guide.StepBand(step, skill)
        if band and band ~= "" then add(L["Chance:"], band, { r, g, b }) end
        add(L["Crafts:"], string.format(L["%d of about %d"], left, step.crafts or 0)
            .. (step.perPoint and ("  (" .. string.format(L["%.1f per point"], step.perPoint) .. ")") or ""))
    end
    local safe = TB.Guide.SafeCount(key, skill, step, view.plan and view.plan.steps) -- inside the whole plan's 90 % buffer, like the handover
    if safe > left then add(L["Materials cover:"], string.format(L["%d crafts (9 of 10 runs)"], safe)) end
    local levels = TB.SKILL_LEVELS[step.spell] -- { yellow, gray, learn }; green has no data: the midpoint
    if levels then
        add(L["Colours:"], string.format(L["yellow %d, green %d, gray %d"], levels[1],
            math.floor((levels[1] + levels[2]) / 2), levels[2]))
    end
    local learn = step.learn and BADGE[step.learn]
    if step.where and not (learn and step.where == learn[1]) then add(L["Source:"], step.where) end
    for _, tool in ipairs(step.tools or {}) do add(L["Tool (once):"], TB.ItemName(tool) or tostring(tool)) end
    if step.credit and step.credit > 0 then
        add(L["Sells back:"], string.format(L["%s per craft"], Money(math.floor(step.credit))))
    end
    if step.chance then add(L["Catch chance:"], math.floor(step.chance * 100 + 0.5) .. "%") end
    if step.note then add(L["Note:"], step.note) end
    -- the step's own reagents (the plan step, not the static route's step of the same index) for the 90 % count
    local raw = WithBags(TB.Guide.StepReagents(step, skill, false, true, safe))
    local function Big(n) return BreakUpLargeNumbers and BreakUpLargeNumbers(n) or tostring(n) end
    local tiles = {}
    for _, row in ipairs(raw) do
        local cost = TB.Guide.Mode() == "PRICE" and CostOf(row.id, row.missing) or nil -- what the missing part costs
        tiles[#tiles + 1] = { id = row.id, count = row.count, tag = Big(row.count),
            text = cost and Money(cost) or nil,
            note = string.format(L["bags %d, missing %d"], row.have, row.missing) }
    end
    local y = LayoutGroups(detail, { { nil, tiles, true } }, width, 8) -- 12 px from the tiles to the first line
    if step.pattern then
        detail.pattern.item, detail.pattern.where, detail.pattern.spell = step.pattern, step.where, step.spell
        detail.pattern.label:SetText(string.format(L["Pattern: %s"], TB.ItemName(step.pattern) or step.pattern)
            .. (step.where and ("  -  " .. step.where) or ""))
        detail.pattern:ClearAllPoints()
        detail.pattern:SetPoint("TOPLEFT", 12, -y)
        detail.pattern:SetWidth(width - 24)
        detail.pattern:Show()
        y = y + LINE_H + 2
    else
        detail.pattern:Hide()
    end
    detail.factsY = y
    -- Keep materials and pattern full width. Reserve room beside the facts only when
    -- both the source text and the queue controls can fit.
    local queue = craftRow and key ~= "ENCHANTING" and TB.UI.NewGuideQueue and TB.Queue
    local split = queue and width >= 1000
    local left = split and math.max(480, math.floor(width * 0.39)) or width
    local factsWidth = left - 24
    if detail.queue then detail.queue:Hide() end
    -- the recipe's facts exactly as the CRAFT detail shows them (TB.CraftInfo), then the guide's own facts in the same
    -- label/value columns; without CraftInfo the guide's own aligned lines
    local stepRecipe = step.spell and TB.Recipes and TB.Recipes.Find and TB.Recipes.Find(step.spell)
    local action = TB.UI.GuideRecipeAction and TB.UI.GuideRecipeAction(detail, craftRow and stepRecipe)
    if action and (split or not queue) then factsWidth = factsWidth - action:GetWidth() - 10 end
    if TB.CraftInfo and stepRecipe then
        local lines = TB.CraftInfo.Lines(stepRecipe) or {}
        if #lines > 0 and #facts > 0 then lines[#lines + 1] = { text = " ", color = C.text } end
        for _, f in ipairs(facts) do
            lines[#lines + 1] = { text = f[1], color = C.text, value = f[2], amountColor = f[3] or C.text }
        end
        Facts(detail, {}, 12, y, width - 24) -- hide the fallback lines
        -- CraftInfo lays its labels 4 px inside its parent: a holder 8 px in puts them on the tiles' and buttons' 12-px edge
        if not detail.infoHolder then
            detail.infoHolder = CreateFrame("Frame", nil, detail)
            detail.infoHolder:SetPoint("TOPLEFT", 8, 0)
            detail.infoHolder:SetPoint("BOTTOMRIGHT", 0, 0)
        end
        detail.infoView = detail.infoView or TB.CraftInfo.NewView(detail.infoHolder)
        detail.infoLines = lines
        detail.infoHolder:SetPoint("BOTTOMRIGHT", detail, "BOTTOMRIGHT", left - width, 0)
        local used = TB.CraftInfo.Paint(detail.infoView, lines, factsWidth, y)
        if split then
            for i, line in ipairs(lines) do
                local label = detail.infoView.info[i]
                if line.value and (label.value:GetUnboundedStringWidth() or 0) > label.value:GetWidth() + 1 then
                    split = false
                    detail.infoHolder:SetPoint("BOTTOMRIGHT", detail, "BOTTOMRIGHT", 0, 0)
                    used = TB.CraftInfo.Paint(detail.infoView, lines, width - 24, y)
                    break
                end
            end
        end
        y = y + used
    else
        if detail.infoView and detail.infoView.Hide then detail.infoView:Hide() end
        detail.infoLines = nil
        y = Facts(detail, facts, 12, y, factsWidth)
    end
    if queue then
        local q = detail.queue or TB.UI.NewGuideQueue(detail)
        detail.queue = q
        local top = split and detail.factsY or y + 10
        if action then
            action:ClearAllPoints()
            if split then
                action:SetPoint("TOPRIGHT", q, "TOPLEFT", -10, 0)
            else
                action:SetPoint("TOPRIGHT", detail, "TOPRIGHT", -12, -top)
                top = top + action:GetHeight() + 8
            end
        end
        local height = q:FitHeight(y + 8 - top) -- keep padding under the facts only
        q:ClearAllPoints()
        q:SetPoint("TOPLEFT", split and left or 0, -top)
        q:SetPoint("TOPRIGHT", 0, -top)
        q:SetHeight(height)
        q:Show()
        q:Paint()
        y = top + height
    else
        if action then
            action:ClearAllPoints()
            action:SetPoint("TOPRIGHT", detail, "TOPRIGHT", -12, -detail.factsY)
            y = math.max(y, detail.factsY + action:GetHeight())
        end
        y = y + 8
    end
    local texts = {}
    for i, f in ipairs(facts) do texts[i] = f[1] .. " " .. f[2] end
    detail.texts = texts
    return y
end

local MIN_GAP = 16 -- the least gap between value columns
local function TextW(label) return math.ceil(label:GetUnboundedStringWidth() or 0) end
local PRICE_LABEL = { [L["Pattern Price AH:"]] = L["AH Price:"], [L["Pattern Price Vendor:"]] = L["Vendor Price:"],
    [L["Trainer Cost:"]] = L["Trainer Price:"] }

-- Fills the value block of a card or step row: crafts over the points, their materials' price, the vendor price of one
-- craft (yield included), the pattern price and its PatternPrice label. Vendor Outcome = the crafts sold to a vendor
-- minus Materials Price, AH Profit = the AH profit per craft x crafts (both green / red); prices in the info colour;
-- an outcome's sign width is kept as label.tbHang (it hangs left of the value x).
local function FillValues(el, recipe, out, crafts, mats, vendorEach, price, label)
    local info = C.muted -- with its alpha
    el.priceLabel = price and (PRICE_LABEL[label] or label) or nil
    el.priceText = price and (el.priceLabel .. " " .. CoinText(price)) or nil
    el.priceV:SetText(price and CoinText(price) or "")
    el.mats:SetText(L["Materials Price:"])
    el.matsV:SetText(mats and CoinText(mats) or "–")
    local perDay = out and TB.Market and TB.Market.SoldPerDay and TB.Market.SoldPerDay(out)
    local sold = type(perDay) == "number" and not (issecretvalue and issecretvalue(perDay)) and math.floor(perDay + 0.5) or nil
    local demand = sold and TB.CraftInfo and TB.CraftInfo.SalesColor and TB.CraftInfo.SalesColor(sold) or C.text
    el.sales:SetText(L["Daily Sales:"])
    el.salesV:SetText(sold and Colored(tostring(sold), demand) or "–") -- the recipe detail's demand colour
    el.vendor:SetText(L["Vendor Outcome:"])
    el.vendorV:SetText(vendorEach > 0 and mats and Outcome(vendorEach * crafts - mats) or "–")
    local profit = TB.Auction and TB.Auction.Profit and recipe and TB.Auction.Profit(recipe)
    local ah = type(profit) == "table" and profit.from ~= "VENDOR" and type(profit.profit) == "number" and profit.profit or nil
    el.profit:SetText(L["AH Profit:"])
    el.profitV:SetText(ah and Outcome(ah * crafts) or "–")
    for _, v in ipairs({ el.priceV, el.matsV }) do v:SetTextColor(info[1], info[2], info[3], info[4] or 1) end
    for _, v in ipairs({ el.vendorV, el.profitV, el.salesV }) do v:SetTextColor(C.text[1], C.text[2], C.text[3], 1) end
    for _, v in ipairs({ el.vendorV, el.profitV }) do
        local text = v:GetText() or ""
        local sign = text:match("^|c%x%x%x%x%x%x%x%x([%+%-])")
        v.tbHang = 0
        if sign then v:SetText(sign) v.tbHang = TextW(v) v:SetText(text) end
    end
end

-- The widest labels, values and signs of the two columns over a set of elements (m starts as {}).
local function MeasureValues(m, el)
    m.matsL = math.max(m.matsL or 0, TextW(el.mats), TextW(el.vendor))
    m.outL = math.max(m.outL or 0, TextW(el.sales), TextW(el.profit))
    m.matsV = math.max(m.matsV or 0, TextW(el.matsV), TextW(el.vendorV) - el.vendorV.tbHang)
    m.outV = math.max(m.outV or 0, TextW(el.salesV), TextW(el.profitV) - el.profitV.tbHang)
    m.matsHang = math.max(m.matsHang or 0, el.vendorV.tbHang)
    m.outHang = math.max(m.outHang or 0, el.profitV.tbHang)
end
local function ValuesWidth(m, gap) -- label, one space, the widest sign, the widest value
    return m.matsL + gap + m.matsHang + m.matsV, m.outL + gap + m.outHang + m.outV
end
-- the top value at the bottom value's first digit, the sign hanging left of it, one space after the longer label
local function PlaceValues(el, matsX, outX, m, gap)
    TopLine(el.mats, "TOPLEFT", matsX)
    BottomLine(el.vendor, "BOTTOMLEFT", matsX)
    TopLine(el.sales, "TOPLEFT", outX)
    BottomLine(el.profit, "BOTTOMLEFT", outX)
    local matsVX, outVX = matsX + m.matsL + gap + m.matsHang, outX + m.outL + gap + m.outHang
    TopLine(el.matsV, "TOPLEFT", matsVX)
    BottomLine(el.vendorV, "BOTTOMLEFT", matsVX - el.vendorV.tbHang)
    TopLine(el.salesV, "TOPLEFT", outVX)
    BottomLine(el.profitV, "BOTTOMLEFT", outVX - el.profitV.tbHang)
end
-- The two value columns spread evenly between the name column (nameEnd) and the block on the right (rightStart),
-- then shifted right by 10 px of a 936-px card. -> matsX, outX, gap
local function SpreadValues(nameEnd, rightStart, matsW, outW, width)
    local gap = math.max(MIN_GAP, math.floor((rightStart - nameEnd - matsW - outW) / 3))
    local shift = math.min(math.floor(width * 10 / 936 + 0.5), math.max(0, gap - MIN_GAP))
    local outX = rightStart - gap - outW + shift
    return outX - gap - matsW, outX, gap
end

-- The CHANGE RECIPE cards of one step (player mock 2026-12-13): every recipe giving a point over what is left of the
-- step (Guide.Alternatives), two per line in reading order: its own skill range, icon, name with the pattern price
-- under it ("AH Price: 9g 99s 00c" / "Vendor Price:" / "Trainer Price:"); Materials Price / Vendor Outcome and Daily
-- Sales / AH Profit (outcomes green / red): the top value starts at the bottom value's first digit, the sign hangs
-- left one space after the longer label's colon; skill points over crafts at the card's inner right edge, the two
-- value columns spread evenly between the name and them, the same x on every card. -> height
local CARD_GAP = 24 -- between the two cards of a line (the mock)
local function PaintAlternatives(box, key, step, skill, width)
    local first, last = math.max(First(step), skill), Last(step)
    local cacheKey = table.concat({ key, First(step), first, last }, ":") -- the candidates cost a catalogue pass: once
    if not (view.altCache and view.altCache.key == cacheKey) then
        view.altCache = { key = cacheKey, list = TB.Guide.Alternatives(key, first, last) }
    end
    -- order: most sure (orange) skill points over these points first - the third number of the
    -- card's "15 / 15 / 15" - then the smallest Vendor Outcome loss; otherwise the planner's order
    local list = {}
    for i, c in ipairs(view.altCache.list) do
        local entry = TB.CATALOG and TB.CATALOG[c.spell]
        local out = entry and entry.out or c.out
        local each = out and TB.Market and TB.Market.VendorSell and TB.Market.VendorSell(out) or 0
        local vendor = math.max(each, c.vendor or 0) * (c.made or 1)
        local levels = TB.SKILL_LEVELS and TB.SKILL_LEVELS[c.spell]
        list[i] = { c = c, order = i, sure = levels and math.max(0, levels[1] - first) or 0, -- as SkillPointsText counts it
            outcome = vendor > 0 and vendor * c.crafts - c.mats or -math.huge }
    end
    table.sort(list, function(a, b)
        if a.sure ~= b.sure then return a.sure > b.sure end
        if a.outcome ~= b.outcome then return a.outcome > b.outcome end
        return a.order < b.order
    end)
    for i, k in ipairs(list) do list[i] = k.c k.c.sure = k.sure end
    view.altStep = { key = key, first = First(step), last = last, spell = step.spell }
    box.title:SetText(string.format(L["RECIPES FOR SKILL %d–%d"], First(step), last))
    local cardW = TB.Snap(box, (width - 24 - CARD_GAP) / 2)
    local cardH, lineStep, top = TB.Snap(box, ROW_H), TB.Snap(box, ROW_H + BUTTON_GAP), 40
    local textW = TextW
    local m, space, nameW, rightW = {}, nil, 0, 0
    for i, c in ipairs(list) do
        local card = box.cards[i] or CreateCard(box)
        local recipe = TB.Guide.StepRecipe({ spell = c.spell, prof = key })
        local entry = TB.CATALOG and TB.CATALOG[c.spell]
        card.spell, card.outID = c.spell, entry and entry.out or c.out
        local _, _, r, g, b = TB.Guide.StepBand({ spell = c.spell, first = first, prof = key,
            learnAt = not c.learned and c.learn or nil }, skill)
        card.accent:SetColorTexture(r, g, b, 1)
        card.current = c.spell == step.spell -- the plan's own recipe, marked like the current row
        card:SetBackdropColor(unpack(card.current and C.hover or C.panel))
        -- where it gives points: from its learn rank (the planner's learn is 1 for a known recipe) to grey
        local rank = TB.Recipes and TB.Recipes.RequiredRank and TB.Recipes.RequiredRank(recipe)
        card.range:SetText((rank or c.learn) .. " – " .. c.gray)
        card.range:SetTextColor(r, g, b)
        card.icon:SetTexture(card.outID and TB.ItemIcon(card.outID)
            or (C_Spell and C_Spell.GetSpellTexture and C_Spell.GetSpellTexture(c.spell)) or "Interface\\Icons\\INV_Misc_QuestionMark")
        card.name:SetText(SpellName(c.spell))
        if card.outID then card.name:SetTextColor(TB.QualityColor(TB.ItemQuality(card.outID)))
        else card.name:SetTextColor(C.text[1], C.text[2], C.text[3]) end
        local price, label = PatternPrice({ spell = c.spell, learn = c.pattern and "PATTERN" or "TRAINER",
            patternCost = c.pattern and c.fee or nil, trainingCost = c.trainFee, patternState = c.patternState }, recipe)
        local each = card.outID and TB.Market and TB.Market.VendorSell and TB.Market.VendorSell(card.outID) or 0
        FillValues(card, recipe, card.outID, c.crafts, c.mats, math.max(each, c.vendor or 0) * (c.made or 1), price, label)
        card.price:SetText(card.priceLabel or "")
        card.priceV:SetShown(price ~= nil)
        card.vendorParts = { each = math.max(each, c.vendor or 0), made = c.made or 1, crafts = c.crafts, mats = c.mats }
        card.skill:SetText(TB.CraftInfo and TB.CraftInfo.SkillText(recipe, first) or "")
        card.crafts:SetText(string.format(L["%d crafts"], c.crafts))
        if not space then
            card.name:SetText("a a") space = textW(card.name)
            card.name:SetText("aa") space = space - textW(card.name)
            card.name:SetText(SpellName(c.spell))
        end
        nameW = math.max(nameW, textW(card.name), textW(card.price) + space + textW(card.priceV))
        MeasureValues(m, card)
        rightW = math.max(rightW, textW(card.skill), textW(card.crafts))
    end
    -- the skill points at the card's inner right edge (12 like the step rows), the value columns spread between
    local valueGap, skillRight = space or 4, 12
    local matsW, outW = ValuesWidth(m, valueGap)
    local nameX = ICON_X + ICON + TB.UI.TEXT_GAP
    local matsX, outX, gap = SpreadValues(nameX + nameW, cardW - skillRight - rightW, matsW, outW, cardW)
    box.entries = {}
    for i, c in ipairs(list) do
        local card = box.cards[i]
        card:ClearAllPoints()
        -- like a book: the left column top to bottom, then the right one
        local half = math.ceil(#list / 2)
        local col = i > half and 1 or 0
        local line = i - 1 - col * half
        card:SetPoint("TOPLEFT", 12 + col * (cardW + CARD_GAP), -(top + line * lineStep))
        card:SetSize(cardW, cardH)
        card.range:ClearAllPoints()
        card.range:SetPoint("TOPLEFT", 10, -CapsOnIcon(card.range))
        TopLine(card.skill, "TOPRIGHT", -skillRight)
        BottomLine(card.crafts, "BOTTOMRIGHT", -skillRight)
        PlaceValues(card, matsX, outX, m, valueGap)
        card.price:SetPoint("RIGHT", -(cardW - matsX + gap), 0)
        NameAndPattern(card, cardW, -(cardW - matsX + gap), nil)
        -- the pattern price value one space after its label
        card.priceV:ClearAllPoints()
        card.priceV:SetPoint("BOTTOMLEFT", card.price, "BOTTOMLEFT", textW(card.price) + space, 0)
        card:Show()
        box.entries[i] = { line = line + 1, col = col + 1, spell = c.spell, current = card.current, range = card.range:GetText(),
            name = card.name:GetText(), pattern = card.priceText, vendorParts = card.vendorParts, sure = c.sure,
            priceLabelW = textW(card.price),
            mats = card.mats:GetText() .. " " .. card.matsV:GetText(), sales = card.sales:GetText() .. " " .. card.salesV:GetText(),
            vendor = card.vendor:GetText() .. " " .. card.vendorV:GetText(), profit = card.profit:GetText() .. " " .. card.profitV:GetText(),
            skill = card.skill:GetText(), crafts = card.crafts:GetText(), card = card }
    end
    for i = #list + 1, #box.cards do box.cards[i]:Hide() end
    box.empty:SetShown(#list == 0)
    if #list == 0 then
        box.empty:ClearAllPoints()
        box.empty:SetPoint("TOPLEFT", 12, -top)
        box.empty:SetText(L["No recipe gives points over these skill points."])
        return top + LINE_H + 12
    end
    return top + math.ceil(#list / 2) * lineStep - BUTTON_GAP + 12
end

function Refresh()
    if not view then return end
    local key = TB.char.profession
    local route = key and TB.Guide.Route(key)
    view.scroll:SetShown(route ~= nil)
    view.empty:SetShown(route == nil)
    -- Fishing has its own price route (spots and lures, TB.Fishing); the other gathering routes have none
    view.mode:SetShown(route ~= nil and (key == "FISHING" or not TB.PROFESSION_BY_KEY[key].gathering))
    if not route then
        view.title:SetText(L["PROFESSION LEVELING"])
        view.subtitle:SetText("")
        return
    end
    local offset = view.scroll:GetVerticalScroll() or 0 -- kept across refreshes (bags, items); a new profession starts at the top
    if view.key ~= key then view.key, view.expanded, view.altFor, offset = key, nil, nil, 0 end
    local skill, maximum = Skill(key)
    local content = view.scroll.content
    local width = math.max(700, (view.scroll:GetWidth() or 780) - 4)
    local priceMode = TB.Guide.Mode() == "PRICE"
    local cookingLine = key == "COOKING" or key == "FISHING"
    local fishCook = priceMode and cookingLine and FishCookOn(key) and TB.Guide.FishCookSteps
    local steps, priced, combined
    if fishCook then steps, combined = TB.Guide.FishCookSteps() end
    if steps then priced = combined end
    view.planState = nil
    -- Guide.Plan (redesign model): the whole from..to route with summary, shopping and selling lists
    local plan
    if priceMode and not combined and TB.Guide.Plan then
        local ok, result = pcall(TB.Guide.Plan, key, PlanOpts(key, skill))
        if ok and type(result) == "table" then
            if result.steps and #result.steps > 0 then plan, steps, priced = result, result.steps, true end
            view.planState = result.planning and "planning" or result.stuck and result or nil
        else
            view.planState = nil
        end
    end
    -- Materials, Steps and Totals may each start a synchronous PriceRoute.
    -- Only use them as fallbacks after the sliced planner finishes.
    local planning = view.planState == "planning"
    if planning then steps, priced = {}, true end
    if not steps then steps, priced = TB.Guide.Steps(key, skill) end
    local materials
    if not planning and not (plan and plan.shopping) and not (priceMode and (key == "FISHING" or combined)) then
        materials = WithBags(TB.Guide.Materials(key, skill))
    end
    view.plan = plan
    if combined then view.expanded, view.altFor = nil, nil end -- the combined rows carry their facts in the row (no per-step detail)
    view.mode.label:SetText(priceMode and L["STANDARD ROUTE"] or L["CHEAPEST BY PRICE"])
    view.mode:SetShown(not priceMode and (key == "FISHING" or not TB.PROFESSION_BY_KEY[key].gathering))
    local crafts, recipes, seen = 0, 0, {}
    for _, step in ipairs(steps) do
        if step.spell and not step.gather then
            crafts = crafts + TB.Guide.CraftsLeft(step, skill)
            if not seen[step.spell] then seen[step.spell], recipes = true, recipes + 1 end
        end
    end
    local from, to = Range(key, skill)
    local fishingRoute = key == "FISHING" or combined ~= nil
    local more = TB.db.view.guideMore
    view.title:SetText(TB.Upper(TB.ProfessionName(key)) .. "  •  " .. (priceMode and (from .. "–" .. to) or "1–300"))
    local subtitle
    if priceMode then
        local age = TB.Market and TB.Market.Age and TB.Market.Age()
        subtitle = age and string.format(L["Market data %d min old  •  this realm's auction house"], math.floor(age / 60))
            or L["No market data yet: prices come from your own AH scans."]
        if combined then
            subtitle = string.format(L["Fishing %d  •  Cooking %d"], combined.fishSkill or 0, combined.cookSkill or 0) .. "  •  " .. subtitle
        end
        if not priced then subtitle = subtitle .. "  •  " .. L["no prices yet: standard route"] end
    else
        subtitle = string.format(L["Skill %d/%d  •  %d crafts left  •  %d recipes  •  %d materials"],
            skill or 0, maximum or 0, crafts, recipes, #materials)
        local cost = TB.Guide.TotalCost(key, skill)
        if cost > 0 then subtitle = subtitle .. "  •  " .. string.format(L["%s to spend"], Money(cost)) end
    end
    view.subtitle:SetText(subtitle)

    local y = 0
    view.intro:ClearAllPoints()
    view.intro:SetPoint("TOPLEFT", 0, 0)
    view.intro:SetWidth(width - 8)
    view.intro:SetText(route.intro or TB.PROFESSION_BY_KEY[key].desc or "")
    y = y + math.ceil((view.intro:GetStringHeight() or LINE_H) + 10)

    local controls = view.controls
    controls:SetShown(priceMode)
    if priceMode then
        controls:ClearAllPoints()
        controls:SetPoint("TOPLEFT", 0, -y)
        controls:SetWidth(width)
        local craftBar = not (key == "FISHING" and not combined)
        if not controls.from:HasFocus() then controls.from:SetText(tostring(from)) end
        if not controls.to:HasFocus() then controls.to:SetText(tostring(to)) end
        local x, rowY, shown = 12, 8, {}
        local function place(frame, w, gap, dy)
            if x + w > width - 12 then x, rowY = 12, rowY + 37 end
            frame:ClearAllPoints()
            frame:SetPoint("TOPLEFT", x, -(rowY + (dy or 0)))
            x = x + w + (gap or 6)
        end
        for _, f in ipairs({ controls.fromLabel, controls.from, controls.toLabel, controls.to }) do f:SetShown(craftBar) end
        if craftBar then
            place(controls.fromLabel, math.ceil(controls.fromLabel:GetStringWidth() or 60), 6, 11)
            place(controls.from, 46, 12)
            place(controls.toLabel, math.ceil(controls.toLabel:GetStringWidth() or 40), 6, 11)
            place(controls.to, 46, 12)
        end
        local mainDrops, optionDrops = {}, {}
        for _, dropdown in ipairs(controls.drops) do
            local def = dropdown.def
            local main = (not def.fishing and craftBar) or (def.fishing and not craftBar)
            if def.noSell and GetField(BAR[1]) ~= "none" then main = false end -- the weighting is the no-selling route's
            local option = def.fishing and combined ~= nil
            dropdown:SetShown((main or (option and more)) and true or false)
            if main then mainDrops[#mainDrops + 1] = dropdown elseif option then optionDrops[#optionDrops + 1] = dropdown end
        end
        for _, dropdown in ipairs(controls.optionDrops) do
            dropdown:SetShown((craftBar and more) and true or false)
            if craftBar then optionDrops[#optionDrops + 1] = dropdown end
        end
        -- one shared width per row, wide enough for every option (CRAFT filter row); room = what the row has left
        -- after FROM/TO: the dropdowns shrink to fit it in one row, their labels truncate
        local function share(list, room)
            local w = 0
            for _, dropdown in ipairs(list) do
                local value = GetField(dropdown.def)
                if TB.UI.UpdateDropdown and dropdown.menu then TB.UI.UpdateDropdown(dropdown, value)
                else dropdown.label:SetText(dropdown.labels[value] or tostring(value)) end
                w = math.max(w, dropdown.fullW or dropdown:GetWidth() or 0)
            end
            if room and #list > 0 then
                w = math.min(w, math.max(DROP_MIN_W, math.floor((room - (#list - 1) * 6) / #list)))
            end
            for _, dropdown in ipairs(list) do
                if TB.UI.SetDropdownWidth and dropdown.menu then TB.UI.SetDropdownWidth(dropdown, w) else dropdown:SetWidth(w) end
            end
        end
        share(mainDrops, width - 12 - x)
        for _, dropdown in ipairs(mainDrops) do
            place(dropdown, dropdown:GetWidth())
            shown[#shown + 1] = dropdown.label:GetText()
        end
        -- toggles at the right end; they wrap to their own row when the dropdowns need the width
        local toggles = {}
        if craftBar then toggles[#toggles + 1] = controls.more end
        if cookingLine then toggles[#toggles + 1] = controls.fishCook end
        if combined then toggles[#toggles + 1] = controls.cookFirst end
        if not craftBar then toggles[#toggles + 1] = controls.standard end -- craft professions: one of the options (below)
        local toggleW = 0
        for _, t in ipairs(toggles) do toggleW = toggleW + t:GetWidth() + 6 end
        local tx = width - 12 - toggleW + 6
        if tx < x then rowY = rowY + 37 end
        for _, t in ipairs({ controls.more, controls.fishCook, controls.cookFirst, controls.standard }) do t:Hide() end
        for _, t in ipairs(toggles) do
            t:ClearAllPoints()
            t:SetPoint("TOPLEFT", tx, -rowY)
            t:Show()
            tx = tx + t:GetWidth() + 6
        end
        TB.UI.SetActive(controls.more, more and true or false)
        TB.UI.SetActive(controls.fishCook, combined ~= nil)
        TB.UI.SetActive(controls.cookFirst, TB.Guide.CookFirst and TB.Guide.CookFirst() or false)
        -- OPTIONS row: level / time (and the fishing values of the combined route) + switch chips
        controls.stations = controls.stations or {}
        local stationTexts, chipTexts = {}, {}
        local stations = (more and craftBar) and TB.Guide.Stations and TB.Guide.Stations(key) or {}
        for _, chip in ipairs(controls.chips) do chip:Hide() end
        local optRow, optFrames
        if more then
            x, rowY = 12, rowY + 37
            optRow, optFrames = rowY, {}
            local base = place
            place = function(frame, w, gap, dy) base(frame, w, gap, dy) optFrames[#optFrames + 1] = frame end
            share(optionDrops)
            for _, dropdown in ipairs(optionDrops) do
                place(dropdown, dropdown:GetWidth())
                shown[#shown + 1] = dropdown.label:GetText()
            end
            if craftBar then
                for _, chip in ipairs(controls.chips) do
                    local on = MarketSettings()[chip.def.field] and true or false
                    TB.UI.SetActive(chip, on)
                    chip:Show()
                    place(chip, chip:GetWidth(), 6, 3)
                    chipTexts[#chipTexts + 1] = chip.label:GetText() .. (on and ": ON" or ": OFF")
                end
            end
        end
        for i, st in ipairs(stations) do
            local chip = controls.stations[i]
            if not chip then
                chip = controls.Toggle(controls, "", 26, function(self)
                    local m = MarketSettings()
                    m.stationsOff = m.stationsOff or {}
                    m.stationsOff[self.station] = not m.stationsOff[self.station] or nil
                    if TB.Guide.Replan then TB.Guide.Replan() end
                    TB.SafeCall(Refresh)
                end, L["Crafting stations I can use: off removes the recipes that need it."])
                controls.stations[i] = chip
            end
            chip.station = st.name
            chip.label:SetText(TB.Upper and TB.Upper(st.name) or st.name)
            chip:SetWidth(math.max(60, math.ceil(chip.label:GetStringWidth() or 0) + 24))
            TB.UI.SetActive(chip, st.on and true or false)
            chip:Show()
            place(chip, chip:GetWidth(), 6, 3)
            stationTexts[#stationTexts + 1] = string.format(st.on and L["%s: ON"] or L["%s: OFF"], TB.Upper and TB.Upper(st.name) or st.name)
        end
        for i = #stations + 1, #controls.stations do controls.stations[i]:Hide() end
        if more and craftBar then -- STANDARD ROUTE is one of the options
            controls.standard:Show()
            place(controls.standard, controls.standard:GetWidth(), 6)
        end
        -- the options sit on the right in one row; a row that had to wrap stays left-aligned
        if optFrames and rowY == optRow and #optFrames > 0 then
            local shift = math.floor(width - 12 - (x - 6))
            for _, frame in ipairs(optFrames) do
                local point, rel, relPoint, ox, oy = frame:GetPoint(1)
                frame:SetPoint(point, rel, relPoint, (ox or 0) + shift, oy or 0)
            end
        end
        controls.bags:SetShown((more and craftBar) and true or false)
        local extra = 0
        if more and craftBar then
            controls.bags:ClearAllPoints()
            controls.bags:SetPoint("TOPLEFT", 12, -(rowY + 37))
            extra = 18
        end
        controls.shown, controls.stationTexts, controls.chipTexts = shown, stationTexts, chipTexts
        controls:SetHeight(rowY + 31 + 8 + extra)
        y = y + controls:GetHeight() + 7
    end

    local totals
    if priceMode and not planning then
        if plan and plan.summary then totals = plan
        elseif TB.Guide.Totals then totals = TB.Guide.Totals(key) end
    end
    -- the summary: a list, one fact per line, label left and value right - what the route costs,
    -- its steps, crafts and crafting time (intermediates included), what the crafts bring at the vendor and on the AH;
    -- fishing: catches, time, worth; then the notices that apply
    local sum = plan and plan.summary
    if not sum and totals and not fishingRoute then
        sum = { vendorSales = totals.vendorValue, materials = totals.spend, ahNet = totals.net, steps = totals.steps,
            crafts = totals.crafts }
    end
    local fishSum = priceMode and fishingRoute and TB.Guide.FishingSummary and TB.Guide.FishingSummary(steps) or nil
    local facts = {}
    local function add(label, value, color, valueColor) facts[#facts + 1] = { label, value, color, valueColor } end
    if fishSum then
        add(L["Catches:"], tostring(math.floor(fishSum.catches or 0)))
        add(L["Time:"], string.format(L["%.1f h"], fishSum.hours or 0))
        add(L["Worth:"], Money(fishSum.worth or 0))
        if (fishSum.cost or 0) > 0 then add(L["To Spend:"], Money(fishSum.cost)) end
    elseif sum and priceMode and not combined then
        add(L["To Spend:"], CoinText(sum.materials or 0), nil, C.muted) -- prices in the info colour
        add(L["Steps:"], tostring(sum.steps or #steps))
        add(L["Crafts:"], tostring(sum.crafts or crafts))
        local seconds, all = 0, 0
        local bought = {} -- what the plan buys adds no crafts (the 278 Bolt of Runecloth tiles)
        for _, e in ipairs(plan and plan.shopping or {}) do bought[e.id] = true end
        if TB.Guide.CraftTime then seconds, all = TB.Guide.CraftTime(steps, skill, bought) end
        if all > (sum.crafts or crafts) then add(L["Intermediate Crafts:"], tostring(all - (sum.crafts or crafts))) end
        if seconds > 0 then
            add(L["Crafting Time:"], seconds >= 3600 and string.format(L["%.1f h"], seconds / 3600)
                or string.format(L["%d min"], math.ceil(seconds / 60)))
        end
        if sum.vendorSales then add(L["Vendor Outcome:"], Outcome(sum.vendorSales - (sum.materials or 0))) end -- vendor sales minus materials
        if sum.ahNet then add(L["AH Profit:"], Outcome(sum.ahNet)) end -- the AH sales minus the materials, green / red
    end
    local function notice(text, color) add(text, nil, color) end
    if totals then
        if totals.capped then
            notice(string.format(L["Stops at %d: %s needs character level %d"], totals.capped.at or 0,
                tostring(totals.capped.rank or ""), totals.capped.level or 0), C.warning)
        end
        if totals.stuck then
            local names = {}
            for _, item in ipairs(totals.stuck.items or {}) do
                names[#names + 1] = (item.need and (item.need .. " ") or "") .. (TB.ItemName(item.id) or tostring(item.id))
            end
            notice(string.format(L["Stuck at %d: the AH lacks %s"], totals.stuck.skill or 0, table.concat(names, ", ")), C.danger)
        end
    end
    if view.planState == "planning" then
        notice(L["Planning the route..."])
    elseif type(view.planState) == "table" and view.planState.stuck and not totals then
        local st = view.planState.stuck
        local names = {}
        for _, item in ipairs(type(st) == "table" and st.items or {}) do names[#names + 1] = TB.ItemName(item.id) or tostring(item.id) end
        notice(string.format(L["Stuck at %d: the AH lacks %s"], type(st) == "table" and st.skill or 0, table.concat(names, ", ")), C.danger)
    end
    if priceMode and #facts == 0 then
        local age = TB.Market and TB.Market.Age and TB.Market.Age()
        notice(age and string.format(L["Market data %d min old"], math.floor(age / 60))
            or L["No market data yet: prices come from your own AH scans (Tools/update_market.py fetches this realm's AH)."])
    end
    local stale = priceMode and TB.Guide.Stale and TB.Guide.Stale(key) or false
    local summary = view.summary
    -- the whole route's material tiles (hybrid: also on the PRICE route, each with its cost; Guide.Plan's shopping list
    -- when there is one)
    local box = view.materials
    local tileRows = materials
    if plan and plan.shopping then
        tileRows = {}
        for _, e in ipairs(plan.shopping) do
            local n = (e.ah or 0) + (e.vendor or 0)
            if n == 0 then n = e.n or 0 end
            tileRows[#tileRows + 1] = { id = e.id, count = n, missing = n, cost = e.cost }
        end
    end
    local shown = not planning and not (priceMode and fishingRoute)
    box:SetShown(shown)
    if shown then
        box:ClearAllPoints()
        box:SetPoint("TOPLEFT", 0, -y)
        box:SetWidth(width)
        local boxHeight = LayoutTiles(box, tileRows, width, TB.PROFESSION_BY_KEY[key].gathering, priceMode and priced)
        box:SetHeight(boxHeight)
        y = y + boxHeight + 7
    end

    -- the summary under the route's materials
    summary:SetShown(#facts > 0)
    summary.replan:SetShown(stale and true or false)
    summary.shownLines, summary.facts = {}, facts
    for i, f in ipairs(facts) do summary.shownLines[i] = f[1] .. (f[2] and (" " .. f[2]) or "") end
    if #facts > 0 then
        summary:ClearAllPoints()
        summary:SetPoint("TOPLEFT", 0, -y)
        summary:SetWidth(width)
        local h = FactList(summary, facts, 12, 9, 12 + (stale and 178 or 0))
        summary.replan:ClearAllPoints()
        summary.replan:SetPoint("TOPRIGHT", -8, -8)
        summary:SetHeight(math.max(h + 8, 42))
        y = y + summary:GetHeight() + 7
    end

    -- the learn-badge legend belongs to the written route; the PRICE route names the source in every row (audit a7)
    view.legend:SetShown(not priceMode)
    if not priceMode then
        view.legend:ClearAllPoints()
        view.legend:SetPoint("TOPLEFT", 0, -y)
        view.legend:SetSize(width, 30)
        y = y + 37
    end

    local current = not combined and not (priceMode and priced) and TB.Guide.CurrentStep(key, skill, true, steps) or nil
    local _, class = UnitClass("player")
    local classColor = RAID_CLASS_COLORS and class and RAID_CLASS_COLORS[class]
    local height, stepY = TB.Snap(content, ROW_H), TB.Snap(content, ROW_STEP)
    view.stepY = stepY
    for _, detail in ipairs(view.details) do detail:Hide() end
    if view.alts then view.alts:Hide() end
    view.detailTop, view.detailBottom = nil, nil
    local usedDetails, openIndexes, laid, valueRows = 0, {}, {}, {}
    local priceRows = priceMode and priced and true or false
    local folded, foldFirst, foldLast, foldCount, currentIndex = {}, nil, nil, 0, nil
    local function StepDone(step, sk)
        if IsRank(step) then
            if step.done ~= nil then return step.done end
            return (sk or 0) > (step.at or First(step))
        end
        return not step.gather and step.spell ~= nil and TB.Guide.CraftsLeft(step, sk) == 0 and (sk or 0) >= Last(step)
    end
    if priceRows and not combined then
        for index, step in ipairs(steps) do
            if not StepDone(step, skill) then currentIndex = index break end
        end
        current = currentIndex and steps[currentIndex] or current
        view.showDone = view.showDone or {}
        if not view.showDone[key] then
            for index = 1, (currentIndex or #steps + 1) - 1 do
                folded[index] = true
                foldFirst, foldLast, foldCount = foldFirst or First(steps[index]), Last(steps[index]), foldCount + 1
            end
        end
        -- the current step opens by itself once per step (audit c8)
        if currentIndex and not steps[currentIndex].fish and not IsRank(steps[currentIndex]) then
            local autoKey = key .. ":" .. currentIndex .. ":" .. First(steps[currentIndex])
            if view.autoKey ~= autoKey then view.autoKey, view.expanded, view.altFor = autoKey, currentIndex, nil end
        end
    end
    -- one row for the folded done steps: "4 STEPS DONE (1-171)  •  SHOW"
    view.fold = view.fold or (function()
        local fold = CreateFrame("Button", nil, content, "BackdropTemplate")
        TB.UI.Backdrop(fold, C.background, C.border)
        fold.label = TB.UI.Label(fold, 10, C.muted)
        TB.UI.MinFont(fold.label, TB.UI.MIN_SECONDARY)
        fold.label:SetPoint("LEFT", 12, 0)
        fold:SetScript("OnClick", function()
            view.showDone[TB.char.profession] = not view.showDone[TB.char.profession] or nil
            TB.SafeCall(Refresh)
        end)
        TB.UI.Hover(fold, nil)
        return fold
    end)()
    view.fold:Hide()
    view.fold.label:SetTextColor(TB.GameColor("TRIVIAL")) -- the SHOW / HIDE toggle in grey
    if priceRows and not combined and view.showDone[key] and (currentIndex or 1) > 1 then
        view.fold:ClearAllPoints()
        view.fold:SetPoint("TOPLEFT", 0, -y)
        view.fold:SetSize(width, 30)
        view.fold.label:SetText(L["HIDE THE DONE STEPS"])
        view.fold:Show()
        y = y + 30 + (stepY - height)
    end
    for index, step in ipairs(steps) do
        if folded[index] then
        if index == 1 then
            view.fold:ClearAllPoints()
            view.fold:SetPoint("TOPLEFT", 0, -y)
            view.fold:SetSize(width, 30)
            view.fold.label:SetText(string.format(L["%d STEPS DONE (%d-%d)  •  SHOW"], foldCount, foldFirst or 0, foldLast or 0))
            view.fold:Show()
            y = y + 30 + (stepY - height)
        end
        else
        -- combined route: fishing rows count with the fishing skill, cooking rows with the cooking skill
        local skill = combined and (step.prof == "FISHING" and combined.fishSkill or combined.cookSkill) or skill
        local row = view.rows[index] or CreateRow(index)
        row.index, row.step, laid[index] = index, step, true
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", 0, -y)
        row:SetSize(width, height)
        local rank = IsRank(step)
        local label, r, g, b, left = "", C.text[1], C.text[2], C.text[3], 0
        if not rank then
            _, label, r, g, b = TB.Guide.StepBand(step, skill)
            left = TB.Guide.CraftsLeft(step, skill)
        end
        -- A finished step loses its difficulty colour even when the recipe would still give points.
        row.done = not rank and not step.gather and step.spell ~= nil and left == 0 and (skill or 0) >= Last(step)
        if row.done then r, g, b = C.muted[1], C.muted[2], C.muted[3] end
        local isCurrent = step == current
        if isCurrent and classColor then
            row.accent:SetColorTexture(classColor.r, classColor.g, classColor.b, 1)
        else
            row.accent:SetColorTexture(r, g, b, 1)
        end
        row:SetBackdropColor(unpack(isCurrent and C.hover or C.panel))
        row.range:SetText(First(step) .. " – " .. Last(step))
        row.range:SetTextColor(r, g, b)
        local entry = TB.CATALOG and step.spell and TB.CATALOG[step.spell]
        if rank then
            -- the Guide decides for its rank steps; Guide.Plan rank rows carry no flag: done once the skill passed them
            if step.done ~= nil then row.done = step.done else row.done = (skill or 0) > (step.at or First(step)) end
            if row.done then r, g, b = C.muted[1], C.muted[2], C.muted[3] else r, g, b = TB.GameColor("NORMAL") end
            row.accent:SetColorTexture(r, g, b, 1)
            row.range:SetText(tostring(step.at or First(step)))
            row.range:SetTextColor(r, g, b)
            label = ""
            -- the website's training band: accent-tinted row (done ranks stay plain)
            if not row.done then
                local a, p = C.accent, C.panel
                row:SetBackdropColor(p[1] * 0.82 + a[1] * 0.18, p[2] * 0.82 + a[2] * 0.18, p[3] * 0.82 + a[3] * 0.18, 1)
            end
        end
        row.icon:SetTexture(rank and "Interface\\Icons\\INV_Misc_Book_11" or step.fish and "Interface\\Icons\\Trade_Fishing"
            or entry and entry.out and TB.ItemIcon(entry.out)
            or (step.spell and C_Spell and C_Spell.GetSpellTexture and C_Spell.GetSpellTexture(step.spell))
            or "Interface\\Icons\\INV_Misc_QuestionMark")
        row.name:SetText(StepName(step))
        row.outID, row.spell = entry and entry.out or nil, step.spell
        if row.done then
            row.name:SetTextColor(C.muted[1], C.muted[2], C.muted[3])
        elseif row.outID and not rank then
            row.name:SetTextColor(TB.QualityColor(TB.ItemQuality(row.outID)))
        else
            row.name:SetTextColor(C.text[1], C.text[2], C.text[3])
        end
        -- craft steps: the pattern price behind the name, Mats Total Price under it in white, the
        -- skill points over the crafts left of the step's buttons; other rows keep their info line. The info line stays
        -- in the row tooltip.
        local info = BadgeText(step, skill)
        local craftRow = not rank and not step.fish and not step.gather and step.spell ~= nil and step.kind ~= "TOOL"
        local recipe = craftRow and TB.Recipes and TB.Recipes.Find and TB.Recipes.Find(step.spell) or nil
        -- craft steps: the CHANGE RECIPE card's layout - the pattern price under the name, the value
        -- columns Materials Price / Vendor Outcome and Daily Sales / AH Profit (placed after the loop, one x for all rows)
        local values = craftRow and not combined
        ShowValues(row, values and true or false)
        row.values = values or nil
        if values then
            local entry2 = TB.CATALOG and TB.CATALOG[step.spell]
            local out = entry2 and entry2.out
            local each = out and TB.Market and TB.Market.VendorSell and TB.Market.VendorSell(out) or 0
            local price, plabel = PatternPrice(step, recipe)
            FillValues(row, recipe, out, step.crafts or left, MatsTotal(step, skill), each * (tonumber(entry2 and entry2.n) or 1),
                price, plabel)
            row.priceV:SetShown(price ~= nil)
        end
        row.badge:SetText(values and (row.priceLabel or "") or info)
        local badgeColor = values and C.text or C.muted
        row.badge:SetTextColor(badgeColor[1], badgeColor[2], badgeColor[3], badgeColor[4] or 1)
        row.fullBadge = info -- the row tooltip shows the full step line
        if craftRow then
            row.crafts:SetText(recipe and TB.CraftInfo and TB.CraftInfo.SkillText(recipe, First(step)) or "")
            row.chance:SetText(left > 0 and string.format(L["%d crafts"], left) or L["done"])
        else
            row.crafts:SetText(step.catches and string.format(L["%d catches  •  %.1f h"], step.catches, step.hours or 0)
                or step.gather and L["Gathering route"]
                or rank and (row.done and L["done"] or string.format(L["train at %d"], step.at or First(step)))
                or (left > 0 and string.format(L["%d crafts"], left) or L["done"]))
            -- fishing spots: their catch worth and gold per hour under it
            row.chance:SetText(step.fish and step.value and (string.format(L["worth %s"], Money(step.value))
                .. ((step.hours or 0) > 0 and ("  •  " .. string.format(L["%s / h"], Money(step.value / step.hours))) or "")) or "")
        end
        local countColor = craftRow and C.text or C.muted -- counts white
        row.chance:SetTextColor(countColor[1], countColor[2], countColor[3], countColor[4] or 1)
        row.left = left
        local buttons = craftRow and not combined
        local buttonsW = PaintStepButtons(row, buttons, key, skill or 0, buttons and priceRows and TB.Guide.Alternatives ~= nil)
        local right = 12 + (buttonsW > 0 and buttonsW + 12 or 0)
        -- crafts: cap top on the icon top; chance: baseline on the icon bottom; range: capitals on the icon line.
        row.range:ClearAllPoints()
        row.range:SetPoint("TOPLEFT", 10, -CapsOnIcon(row.range))
        TopLine(row.crafts, "TOPRIGHT", -right)
        BottomLine(row.chance, "BOTTOMRIGHT", -right)
        local textW = math.ceil(math.max(row.crafts:GetStringWidth() or 0, row.chance:GetStringWidth() or 0))
        local nameRight = -(right + textW + 12)
        row.badge:SetPoint("RIGHT", nameRight, 0)
        NameAndPattern(row, width, nameRight, nil)
        if values then row.tbRight, row.tbTextW, valueRows[#valueRows + 1] = right, textW, row end
        row:Show()
        y = y + stepY
        local open = view.expanded == index
        if open then
            if step.gather or rank then
                view.expanded, view.altFor = nil, nil -- a profession/mode switch also closes CHANGE RECIPE
            elseif view.altFor == index then
                -- CHANGE RECIPE: the step's alternatives in place of its detail
                view.alts = view.alts or NewAlternatives()
                local box = view.alts
                box:SetFrameLevel(content:GetFrameLevel() + 10)
                box:ClearAllPoints()
                box:SetPoint("TOPLEFT", 0, -(y - (stepY - height)))
                box:SetWidth(width)
                local h = PaintAlternatives(box, key, step, skill or 0, width)
                box:SetHeight(h)
                box:Show()
                box.index = index
                openIndexes[#openIndexes + 1] = index
                view.detailTop, view.detailBottom = y - (stepY - height), y - (stepY - height) + h
                y = y + h + (stepY - height)
            else
                usedDetails = usedDetails + 1
                local detail = view.details[usedDetails] or NewDetail()
                detail:SetFrameLevel(content:GetFrameLevel() + 10) -- above the rows and boxes it sits between
                detail:ClearAllPoints()
                detail:SetPoint("TOPLEFT", 0, -(y - (stepY - height)))
                detail:SetWidth(width)
                local h = FillDetail(detail, key, step, index, skill or 0, width, craftRow)
                detail:SetHeight(h)
                detail:Show()
                detail.index = index
                openIndexes[#openIndexes + 1] = index
                if view.expanded == index then
                    view.detail = detail
                    view.detailTop, view.detailBottom = y - (stepY - height), y - (stepY - height) + h
                end
                y = y + h + (stepY - height)
            end
        end
        end -- not folded
    end
    for index, row in pairs(view.rows) do if not laid[index] then row:Hide() end end
    view.openIndexes = openIndexes
    -- the craft steps' value columns at one x on every row, spread between the name and the skill points / crafts
    -- before the buttons like on the CHANGE RECIPE cards
    if #valueRows > 0 then
        local m, nameW, rightEnd, space = {}, 0, 0, nil
        for _, row in ipairs(valueRows) do
            if not space then
                local keep = row.name:GetText()
                row.name:SetText("a a") space = TextW(row.name)
                row.name:SetText("aa") space = space - TextW(row.name)
                row.name:SetText(keep)
            end
            MeasureValues(m, row)
            nameW = math.max(nameW, TextW(row.name), TextW(row.badge) + space + TextW(row.priceV))
            rightEnd = math.max(rightEnd, row.tbRight + row.tbTextW)
        end
        local matsW, outW = ValuesWidth(m, space)
        local nameX = ICON_X + ICON + TB.UI.TEXT_GAP
        local matsX, outX, gap = SpreadValues(nameX + nameW, width - rightEnd - 12, matsW, outW, width)
        for _, row in ipairs(valueRows) do
            PlaceValues(row, matsX, outX, m, space)
            row.badge:SetPoint("RIGHT", -(width - matsX + gap), 0)
            NameAndPattern(row, width, -(width - matsX + gap), nil)
            row.priceV:ClearAllPoints()
            row.priceV:SetPoint("BOTTOMLEFT", row.badge, "BOTTOMLEFT", TextW(row.badge) + space, 0)
        end
    end

    local tips = view.tips
    tips:ClearAllPoints()
    tips:SetPoint("TOPLEFT", 0, -y)
    tips:SetWidth(width)
    local tipTexts = {}
    local tipsFolded = priceMode and not TB.db.view.guideTips
    if not tipsFolded then
        for _, tip in ipairs(route.tips or {}) do tipTexts[#tipTexts + 1] = "•  " .. tip end
    end
    tips.title:SetText(priceMode and (L["TIPS (STANDARD ROUTE)"] .. "  •  " .. (tipsFolded and L["SHOW"] or L["HIDE"])) or L["TIPS"])
    tips:EnableMouse(priceMode)
    tips:SetScript("OnMouseUp", priceMode and function()
        TB.db.view.guideTips = not TB.db.view.guideTips or nil
        TB.SafeCall(Refresh)
    end or nil)
    local hasTips = route.tips and #route.tips > 0
    tips:SetShown(hasTips and true or false)
    local tipsHeight = #tipTexts > 0 and (Lines(tips, tips.lines, tipTexts, 12, 28, width - 24) + 8) or 30
    if #tipTexts == 0 then Lines(tips, tips.lines, {}, 12, 28, width - 24) end
    tips:SetHeight(tipsHeight)
    if hasTips then y = y + tipsHeight end

    content:SetSize(width, math.max(1, y))
    if view.scroll.UpdateScrollChildRect then view.scroll:UpdateScrollChildRect() end
    if view.reveal and view.reveal == view.expanded and view.detailBottom then
        local visible = view.scroll:GetHeight() or 0
        if view.detailBottom > offset + visible then offset = view.detailBottom - visible end -- show the whole detail
        if view.detailTop - ROW_STEP < offset then offset = math.max(0, view.detailTop - ROW_STEP) end
    end
    view.reveal = nil
    -- current heights, not GetVerticalScrollRange: it lags a resize and reset the offset to the top
    local range = TB.UI.ScrollRange and TB.UI.ScrollRange(view.scroll) or (view.scroll:GetVerticalScrollRange() or 0)
    view.scroll:SetVerticalScroll(math.max(0, math.min(offset, range)))
    TB.UI.SnapScroll(view.scroll) -- a scale change while the page is shown moves the rows' 1-px edges (review DATA-10)
end

TB.RegisterPage({ key = "GUIDE", retain = true, label = L["GUIDE"], order = 30, build = Build, refresh = function() Refresh() end })

for _, message in ipairs({ "PROFESSION_SELECTED", "SESSION_CHANGED", "RECIPES_CHANGED", "ITEMS_LOADED", "SHOPPING_CHANGED",
    "TRAINER_CHANGED" }) do
    TB.Listen(message, function() TB.RefreshPage("GUIDE") end)
end
-- The embedded queue updates its own counts. Replan once after the batch,
-- including an early stop, instead of rebuilding the route after each craft.
local pendingInventory
local function InventoryChanged()
    if TB.Queue and TB.Queue.IsBatch and TB.Queue.IsBatch() then
        pendingInventory = true
    else
        pendingInventory = nil
        TB.RefreshPage("GUIDE")
    end
end
TB.On("SKILL_LINES_CHANGED", InventoryChanged)
TB.On("BAG_UPDATE_DELAYED", InventoryChanged)
TB.Listen("QUEUE_CHANGED", function()
    if pendingInventory then InventoryChanged() end
end)

-- Made by Kirchlive  Beta push not for Share or Curseforge
