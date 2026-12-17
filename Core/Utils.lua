----------------------------------------------------------------------
-- Toolbox - Utils
-- Small shared helpers: numbers, text, pixel snapping, money and time text, bag counts and item data
-- (request-once loading; arrivals are announced as ITEMS_LOADED).
----------------------------------------------------------------------
local TB = Toolbox
local L = TB.L

function TB.Clamp(value, low, high)
    value = tonumber(value) or low
    return math.max(low, math.min(high, value))
end

function TB.Trim(value)
    return (tostring(value or ""):gsub("^%s+", ""):gsub("%s+$", ""))
end

-- Whole screen pixels at the region's scale: fractional steps make gaps alternate (33/34 px).
function TB.Snap(region, value, minPixels)
    return PixelUtil.GetNearestPixelSize(value, region:GetEffectiveScale(), minPixels)
end

-- string.upper is byte-wise: also upper-case the UTF-8 Latin-1 letters (ä -> Ä), skipping ÷ (byte 183).
function TB.Upper(text)
    return (tostring(text or ""):upper():gsub("\195([\160-\182\184-\190])", function(c)
        return "\195" .. string.char(c:byte() - 32)
    end))
end

function TB.MoneyText(copper)
    copper = math.max(0, math.floor(tonumber(copper) or 0))
    local gold, silver, coins = math.floor(copper / 10000), math.floor(copper % 10000 / 100), copper % 100
    local g, s, c = GOLD_AMOUNT_SYMBOL, SILVER_AMOUNT_SYMBOL, COPPER_AMOUNT_SYMBOL
    if gold > 0 then return gold .. g .. " " .. silver .. s .. " " .. coins .. c end
    if silver > 0 then return silver .. s .. " " .. coins .. c end
    return coins .. c
end

-- Signed profit in g/s/c letters, the whole text in the detail's profit colour: "+28s 7c" good, "-3s 0c" danger.
function TB.ProfitText(copper)
    if type(copper) ~= "number" or (issecretvalue and issecretvalue(copper)) then return "" end
    local color = copper < 0 and TB.COLORS.danger or TB.COLORS.good
    return TB.ColorText((copper < 0 and "-" or "+") .. TB.MoneyText(math.abs(copper)), color[1], color[2], color[3])
end

function TB.ColorText(text, r, g, b)
    return string.format("|cff%02x%02x%02x%s|r", math.floor(r * 255 + 0.5), math.floor(g * 255 + 0.5),
        math.floor(b * 255 + 0.5), tostring(text))
end

-- "m:ss"
function TB.FormatTime(seconds)
    seconds = math.max(0, math.floor((tonumber(seconds) or 0) + 0.5))
    return string.format("%d:%02d", math.floor(seconds / 60), seconds % 60)
end

-- Bags only (the bank is not reachable while crafting).
function TB.BagCount(itemID)
    itemID = tonumber(itemID)
    return itemID and C_Item.GetItemCount(itemID) or 0
end

local bankOpen = false

-- reagents of cached recipes + wanted recipe items + the manual list + queue reagents
local function WatchedItems()
    local ids, char = {}, TB.char or {}
    for _, cache in pairs(char.recipes or {}) do
        for _, recipe in ipairs(cache.list or {}) do
            for _, reagent in ipairs(recipe.reagents or {}) do ids[reagent.id] = true end
        end
    end
    for _, item in pairs(char.wanted or {}) do if tonumber(item) then ids[tonumber(item)] = true end end
    for id in pairs(char.shopping or {}) do ids[tonumber(id) or 0] = true end
    for _, entry in ipairs(char.queue or {}) do
        local recipe = TB.Recipes and TB.Recipes.Find and TB.Recipes.Find(entry.id)
        for _, reagent in ipairs(recipe and recipe.reagents or {}) do ids[reagent.id] = true end
    end
    ids[0] = nil
    return ids
end

local function LiveBank(itemID)
    return math.max(0, C_Item.GetItemCount(itemID, true) - C_Item.GetItemCount(itemID))
end

local function SnapshotBank()
    if not (bankOpen and TB.db) then return end
    local items = {}
    for id in pairs(WatchedItems()) do
        local n = LiveBank(id)
        if n > 0 then items[id] = n end
    end
    TB.db.bank[TB.CharID()] = { t = time(), items = items }
    TB.Send("SHOPPING_CHANGED")
end

TB.On("BANKFRAME_OPENED", function() bankOpen = true SnapshotBank() end)
TB.On("BANKFRAME_CLOSED", function() bankOpen = false end)
TB.On("PLAYERBANKSLOTS_CHANGED", function() TB.Defer("utils:bank", SnapshotBank) end)

-- Units of itemID in this character's bank: live while the bank is open, else the last snapshot (0 when never seen).
function TB.BankCount(itemID)
    itemID = tonumber(itemID)
    if not itemID then return 0 end
    if bankOpen then return LiveBank(itemID) end
    local snap = TB.db and TB.db.bank[TB.CharID()]
    return snap and snap.items[itemID] or 0
end

-- Units in the bank snapshots of the other characters on this realm and faction -> total, "5 on Name, 3 on X +2"
function TB.AltCount(itemID)
    itemID = tonumber(itemID)
    local total, parts, me = 0, {}, TB.CharID()
    local realm, faction = GetRealmName(), UnitFactionGroup("player")
    for id, snap in pairs(itemID and TB.db and TB.db.bank or {}) do
        local alt = TB.db.alts[id]
        local n = id ~= me and alt and alt.realm == realm and alt.faction == faction and snap.items[itemID] or 0
        if n > 0 then
            total = total + n
            parts[#parts + 1] = { n = n, name = alt.name or "?" }
        end
    end
    table.sort(parts, function(a, b) return a.n > b.n end)
    local text = {}
    for i = 1, math.min(3, #parts) do text[i] = string.format(L["%d on %s"], parts[i].n, parts[i].name) end
    local more = #parts > 3 and (" +" .. (#parts - 3)) or ""
    return total, #parts > 0 and (table.concat(text, ", ") .. more) or nil
end

----------------------------------------------------------------------
-- Item data. GetItemInfo/GetItemIcon globals are missing on this client; C_Item answers, GetItemIconByID even
-- without the item cache. A missing item is requested once per session (a failed load must not loop).
----------------------------------------------------------------------
local requested, pending = {}, false

local function Request(itemID)
    if requested[itemID] then return end
    requested[itemID] = true
    C_Item.RequestLoadItemDataByID(itemID)
end

local function Info(itemID)
    itemID = tonumber(itemID)
    if not (itemID and itemID > 0) then return end
    local name, link, quality = C_Item.GetItemInfo(itemID)
    if not name then Request(itemID) end
    return name, link, quality
end

function TB.ItemName(itemID)
    local id = tonumber(itemID)
    return Info(id) or id and C_Item.GetItemNameByID(id) or string.format(L["Item %d"], id or 0)
end

function TB.ItemLink(itemID)
    return select(2, Info(itemID))
end

-- One Shift-click chat-link rule for the whole UI: true when the click put a link into the chat (else run the click).
local function Insert(link)
    if not (link and IsModifiedClick and IsModifiedClick("CHATLINK")) then return false end
    return ChatFrameUtil and ChatFrameUtil.InsertLink and ChatFrameUtil.InsertLink(link) and true or false
end

function TB.InsertLink(itemID)
    if not (tonumber(itemID) and IsModifiedClick and IsModifiedClick("CHATLINK")) then return false end
    return Insert(TB.ItemLink(itemID))
end

-- A recipe (table or spell id) as its "[Tailoring: X]" recipe link; the crafted item when the client has none.
local function RecipeLink(recipe, itemID)
    local spell = tonumber(type(recipe) == "table" and recipe.id or recipe)
    local link
    if spell and C_TradeSkillUI and C_TradeSkillUI.GetRecipeLink then
        local ok, value = pcall(C_TradeSkillUI.GetRecipeLink, spell)
        if ok and type(value) == "string" and value ~= "" then link = value end
    end
    if not link and spell and C_Spell and C_Spell.GetSpellLink then link = C_Spell.GetSpellLink(spell) end
    itemID = itemID or type(recipe) == "table" and recipe.out
    if not link and itemID then link = TB.ItemLink(itemID) end
    return link
end

-- Keep the client's complete hyperlinks and use the same per-craft quantities as the recipe view.
function TB.RecipeChatText(recipe, itemID)
    local r = type(recipe) == "table" and recipe or { id = recipe, out = itemID }
    if not r.id then return end
    local book = TB.Recipes.TeachingItem(r)
    local link = book and TB.ItemLink(book) or RecipeLink(r, itemID)
    local parts, missing = { link }, not link
    for _, mat in ipairs(TB.Recipes.Reagents(r)) do
        local reagent = TB.ItemLink(mat.id)
        if reagent then
            parts[#parts + 1] = mat.count .. "x" .. reagent
        else
            missing = true -- ItemLink requests uncached items. Never insert an incomplete list.
        end
    end
    if not missing then return table.concat(parts, " ") end
end

function TB.InsertRecipeLink(recipe, itemID)
    if IsAltKeyDown and IsAltKeyDown() and recipe then
        local text = TB.RecipeChatText(recipe, itemID)
        local chat = ChatFrameUtil
        local box = chat and chat.GetActiveWindow and chat.GetActiveWindow()
        if not text then
            TB.Print(L["Item data is loading. Alt-click again."])
        elseif box and box:GetMaxBytes() > 0 and #box:GetText() + #text > box:GetMaxBytes() then
            TB.Print(L["Not enough room in the chat box."])
        elseif chat and chat.InsertLink and chat.InsertLink(text) then
            return true
        elseif not box and ChatFrame_OpenChat then
            ChatFrame_OpenChat(text)
        end
        return true -- never trigger a learn, pin or selection action on Alt-click
    end
    if not (IsModifiedClick and IsModifiedClick("CHATLINK")) then return false end
    return Insert(RecipeLink(recipe, itemID))
end

function TB.ItemQuality(itemID)
    local _, _, quality = Info(itemID)
    if quality then return quality end
    return tonumber(itemID) and C_Item.GetItemQualityByID(tonumber(itemID)) or 1
end

function TB.ItemIcon(itemID)
    itemID = tonumber(itemID)
    return itemID and C_Item.GetItemIconByID(itemID) or "Interface\\Icons\\INV_Misc_QuestionMark"
end

function TB.QualityColor(quality)
    local color = ITEM_QUALITY_COLORS[tonumber(quality) or 1] or ITEM_QUALITY_COLORS[1]
    return color.r, color.g, color.b
end

-- Only items Toolbox asked for count; a burst of arrivals becomes one ITEMS_LOADED.
TB.On("GET_ITEM_INFO_RECEIVED", function(_, itemID, success)
    if not (success and requested[itemID]) or pending then return end
    pending = true
    C_Timer.After(0.3, function()
        pending = false
        TB.Send("ITEMS_LOADED")
    end)
end)

-- Made by Kirchlive  Beta push not for Share or Curseforge
