----------------------------------------------------------------------
-- Toolbox - Core
-- Saved data (ToolboxDB account-wide, ToolboxCharDB per character, one-time import of Forever Profession Master's
-- data), defaults, the error log, the one event frame, internal messages and deferred work.
----------------------------------------------------------------------
local addonName = ... or "Toolbox"
local TB = Toolbox
local L = TB.L

TB.db = {}        -- ToolboxDB after ADDON_LOADED; modules read TB.db at call time, never a local copy
TB.SCALE_BASE = 0.85 -- frame scale of WINDOW SCALE 100 %; pixel-exact (1 px per unit) only at 1440p/UIParent 0.64
TB.char = {}      -- ToolboxCharDB: this character's queue, recipe caches and selected profession
TB.loaded = false
TB.passive = false -- true while Forever Profession Master is loaded too: no session gate, key override or auto-show
TB.State = { errors = {} } -- session only, never saved
TB.SettingChanged = {}     -- [settingKey] = function(value): run after loading and on every change

local MAX_ERRORS = 50

-- Typed defaults: a saved value of another type is replaced, tables are filled key by key.
TB.DEFAULTS = {
    settings = {}, -- filled from TB.SETTINGS (Core/Settings.lua)
    window = { point = "CENTER", relativePoint = "CENTER", x = 0, y = 25, width = 1120, height = 720,
        scale = 1, tab = "CRAFT", openFavorites = true, theme = "modern" },
    view = { filter = "LEARNED", grouping = "INDIVIDUAL", sort = "SORT", reverse = false, show = "FILTER",
        slot = "SLOTS", shoppingMode = "QUEUE" },
    minimapAngle = 225,
    trainerRanks = {},  -- [lower-case recipe name] = rank a trainer showed
    categoryTree = {},  -- [categoryID] = { name, parent, order }
    collapsed = {},     -- ["<profession>:<categoryID>"] = true
    chars = {},         -- ["Name-Realm"] = imported FPM data of a character until its first login moves it
    prices = {},        -- [realm-faction] = { scan = time of the last full scan, items = { [itemID] = { p = copper, t = time } } }
    merchant = {},      -- [itemID] = { p = copper per unit, limited = true|"u" ("u" = seen unlimited, wins), t = time }
    trainerFees = {},   -- [lower-case recipe name] = copper a trainer asked (per character's reputation: shown as "ca.")
    cooldowns = {},     -- character GUID -> profession cooldowns with server timestamps
    cooldownAlerts = true,
    alts = {},          -- [TB.CharID()] = { name, realm, class, faction, profs = { [PROF] = { [recipeID] = true } } }
    bank = {},          -- [TB.CharID()] = { t = time, items = { [itemID] = count } } (bank snapshot of wanted items)
    guildDirectory = {}, -- scope -> roster GUID -> profession -> source -> dated evidence
    guild = {},         -- [guild name] = { [member] = { t = time, profs = { [PROF] = { [recipeID] = true } } } }
    reagentFix = {},    -- [recipeID] = { { id, count }, ... } live-read reagents that differ from the built-in catalog
}
TB.CHAR_DEFAULTS = {
    profession = nil,   -- selected profession key, e.g. "TAILORING"
    recipes = {},       -- [professionKey] = { time = time(), list = { recipe, ... } }
    queue = {},         -- { { id = recipeID, prof = professionKey, n = amount, done = crafted }, ... }
    wanted = {},        -- [recipeID] = teaching item id (SHOPPING button on unlearned recipes)
    shopping = {},      -- [itemID] = { count, labels }: materials the player added (guide steps)
    mail = {},          -- [itemID] = { qty, bags, time }: AH purchases waiting in the mailbox (Modules/Auction.lua)
    favorites = {},     -- [recipeID] = true (star in the CRAFT detail, show filter FAVORITES)
    guideRoute = {},    -- [PROF] = kept price-based route (Modules/Guide.lua), dropped when a step turns grey/unavailable
    prepChoice = {},    -- [itemID] = "buy"|"craft": the player's pick for an intermediate (default: the cheaper)
    guildPrint = nil,   -- fingerprint of the recipe list last sent to the guild (Modules/Guild.lua): login resends only on change
}

function TB.Print(text)
    DEFAULT_CHAT_FRAME:AddMessage("|cff2eb8dbToolbox|r  " .. tostring(text))
end

-- Runs fn; an error is recorded (/tb errors) instead of stopping the caller. Returns ok, results...
-- (no tables or closures per call: it wraps every event handler)
local function OnError(e) return tostring(e) .. "\n" .. debugstack(2, 3, 0) end
local function Finish(ok, ...)
    if not ok then
        local errors = TB.State.errors
        errors[#errors + 1] = ...
        if #errors > MAX_ERRORS then table.remove(errors, 1) end
    end
    return ok, ...
end
function TB.SafeCall(fn, ...)
    return Finish(xpcall(fn, OnError, ...))
end

local function Fill(target, defaults)
    for key, default in pairs(defaults) do
        if type(target[key]) ~= type(default) then
            target[key] = type(default) == "table" and CopyTable(default) or default
        elseif type(default) == "table" then
            Fill(target[key], default)
        end
    end
    return target
end
TB.Fill = Fill

----------------------------------------------------------------------
-- Events: one frame, any number of handlers per event; handler(event, ...) runs under SafeCall.
----------------------------------------------------------------------
local frame = CreateFrame("Frame")
local handlers = {}

function TB.On(event, fn)
    if not handlers[event] then
        handlers[event] = {}
        frame:RegisterEvent(event)
    end
    table.insert(handlers[event], fn)
end

-- Copy on write, so a running dispatch keeps iterating its own list when a handler calls Off.
function TB.Off(event, fn)
    local list = handlers[event]
    if not list then return end
    local kept = {}
    for _, f in ipairs(list) do
        if f ~= fn then kept[#kept + 1] = f end
    end
    handlers[event] = #kept > 0 and kept or nil
    if #kept == 0 then frame:UnregisterEvent(event) end
end

frame:SetScript("OnEvent", function(_, event, ...)
    local list = handlers[event]
    if not list then return end
    for i = 1, #list do TB.SafeCall(list[i], event, ...) end
end)

-- Unit events for one unit (e.g. UNIT_SPELLCAST_SUCCEEDED for "player") on their own frame.
function TB.OnUnit(event, unit, fn)
    local unitFrame = CreateFrame("Frame")
    unitFrame:RegisterUnitEvent(event, unit)
    unitFrame:SetScript("OnEvent", function(_, ...) TB.SafeCall(fn, ...) end)
    return unitFrame
end

----------------------------------------------------------------------
-- Internal messages (synchronous) and deferred work (once per frame per key).
-- Messages (Docs/ARCHITECTURE.md): LOGIN, PROFESSION_SELECTED(key), SESSION_CHANGED(key|nil), SESSION_DATA(key),
-- RECIPES_CHANGED(key), QUEUE_CHANGED, SHOPPING_CHANGED, AUCTION_CHANGED, ITEMS_LOADED, SETTINGS_CHANGED(key)
----------------------------------------------------------------------
local listeners = {}

function TB.Listen(message, fn)
    listeners[message] = listeners[message] or {}
    table.insert(listeners[message], fn)
end

function TB.Send(message, ...)
    for _, fn in ipairs(listeners[message] or {}) do TB.SafeCall(fn, ...) end
end

local deferred = {}
function TB.Defer(key, fn)
    if deferred[key] then return end
    deferred[key] = true
    C_Timer.After(0, function()
        deferred[key] = nil
        TB.SafeCall(fn)
    end)
end

----------------------------------------------------------------------
-- Settings (switches from TB.SETTINGS)
----------------------------------------------------------------------
function TB.GetSetting(key)
    return TB.db.settings and TB.db.settings[key]
end

function TB.SetSetting(key, value)
    TB.db.settings[key] = value
    if TB.SettingChanged[key] then TB.SafeCall(TB.SettingChanged[key], value) end
    TB.Send("SETTINGS_CHANGED", key)
end

-- GUID key for account-wide per-character data (Forever alts often share a first name; OneForAll 6.2.5 learned it).
function TB.CharID()
    return UnitGUID and UnitGUID("player") or TB.CharKey()
end

function TB.CharKey()
    return tostring(UnitName("player") or "?") .. "-" .. tostring(GetRealmName and GetRealmName() or "?")
end

----------------------------------------------------------------------
-- One-time import from Forever Profession Master (its saved table is only readable while it is loaded; the TOC's
-- OptionalDeps loads it first). FPM's own table is never written. While FPM is loaded Toolbox stays passive and turns
-- FPM off for the next start (ForeverQoL/BetaQoL pattern); in the import session it takes FPM's final state again at
-- logout, because FPM kept saving.
----------------------------------------------------------------------
local VIEW_FROM_FPM = { filter = "recipeFilter", grouping = "recipeGrouping", sort = "recipeSort",
    reverse = "recipeSortReverse", show = "recipeShow", slot = "recipeSlot", shoppingMode = "shoppingMode" }
-- FPM saved its dropdown labels; Toolbox saves keys (Docs/ARCHITECTURE.md section 3).
local FPM_VIEW_KEYS = { ["SKILL UP"] = "SKILLUP", ["HAVE MATS"] = "HAVEMATS", ["VENDOR BOP"] = "VENDOR_BOP",
    ["ITEM LVL"] = "ITEMLVL" }

-- FPM recipe object -> Toolbox recipe (see Docs/ARCHITECTURE.md "Recipe object").
local function RecipeFromFPM(r, prof)
    if type(r) ~= "table" or not tonumber(r.id) then return nil end
    local recipe = { id = tonumber(r.id), prof = prof, name = r.name, icon = r.icon, learned = r.learned ~= false,
        disabled = r.disabled == true or nil, categoryID = tonumber(r.categoryID), category = r.category,
        out = tonumber(r.outputItemID), n = 1, reagents = {} }
    for _, reagent in ipairs(type(r.reagents) == "table" and r.reagents or {}) do
        local id, count = tonumber(reagent.id), tonumber(reagent.required)
        if id and count then recipe.reagents[#recipe.reagents + 1] = { id = id, count = count } end
    end
    return recipe
end

local function ImportFPM(db, again)
    local fpm = ForeverProfessionMasterDB
    if (db.importedFPM and not again) or type(fpm) ~= "table" then return false end
    for _, key in ipairs({ "trainerRanks", "categoryTree" }) do
        if type(fpm[key]) == "table" then db[key] = CopyTable(fpm[key]) end
    end
    for toolboxKey, fpmKey in pairs(VIEW_FROM_FPM) do
        if fpm[fpmKey] ~= nil then db.view[toolboxKey] = FPM_VIEW_KEYS[fpm[fpmKey]] or fpm[fpmKey] end
    end
    for _, key in ipairs({ "point", "relativePoint", "x", "y", "width", "height", "scale" }) do
        if fpm[key] ~= nil then db.window[key] = fpm[key] end
        -- FPM's scale is a frame scale: into WINDOW SCALE percent (100 % = TB.SCALE_BASE), on the 0.05 step grid
        if key == "scale" and type(fpm.scale) == "number" then db.window.scale = math.floor(fpm.scale / TB.SCALE_BASE * 20 + 0.5) / 20 end
    end
    if type(fpm.minimapAngle) == "number" then db.minimapAngle = fpm.minimapAngle end
    if fpm.professionHotkey ~= nil then db.settings.professionKey = fpm.professionHotkey == true end
    if fpm.hideMinimapButton ~= nil then db.settings.minimapButton = not fpm.hideMinimapButton end
    if fpm.takeOverProfessions ~= nil then db.settings.takeover = fpm.takeOverProfessions == true end
    for charKey, data in pairs(type(fpm.characters) == "table" and fpm.characters or {}) do
        local char = Fill({}, TB.CHAR_DEFAULTS)
        char.profession = data.profession
        for prof, cache in pairs(type(data.recipeCache) == "table" and data.recipeCache or {}) do
            local list = {}
            for _, r in ipairs(type(cache.recipes) == "table" and cache.recipes or {}) do
                list[#list + 1] = RecipeFromFPM(r, prof)
            end
            char.recipes[prof] = { time = tonumber(cache.time) or 0, list = list }
        end
        for _, entry in ipairs(type(data.craftingQueue) == "table" and data.craftingQueue or {}) do
            local id = tonumber(tostring(entry.key or ""):match("(%d+)$"))
            if id then
                char.queue[#char.queue + 1] = { id = id, prof = entry.professionKey,
                    n = math.max(1, math.min(TB.MAX_CRAFTS, tonumber(entry.amount) or 1)), done = 0 }
            end
        end
        for recipeID, entry in pairs(type(data.shoppingRecipes) == "table" and data.shoppingRecipes or {}) do
            local item = tonumber(type(entry) == "table" and entry.item or entry) -- FPM saved { item, name }
            if tonumber(recipeID) and item then char.wanted[tonumber(recipeID)] = item end
        end
        db.chars[charKey] = char
    end
    -- FPM keyed collapsed groups by category id alone; Toolbox by "PROF:categoryID" (ids belong to one profession).
    if type(fpm.collapsedCategories) == "table" then
        db.collapsed = {}
        for _, char in pairs(db.chars) do
            for prof, cache in pairs(char.recipes or {}) do
                for _, r in ipairs(cache.list or {}) do
                    if r.categoryID and fpm.collapsedCategories[tostring(r.categoryID)] then
                        db.collapsed[prof .. ":" .. r.categoryID] = true
                    end
                end
            end
        end
    end
    db.importedFPM = true
    return true
end

-- This character's data: imported FPM data waiting in db.chars moves into ToolboxCharDB (first login after the
-- import), otherwise ToolboxCharDB is kept.
local function AdoptChar(db, fromImport)
    local charKey = TB.CharKey()
    local waiting = db.chars[charKey]
    if type(waiting) == "table" and (fromImport or type(ToolboxCharDB) ~= "table") then
        ToolboxCharDB = waiting
        db.chars[charKey] = nil
    end
    ToolboxCharDB = Fill(type(ToolboxCharDB) == "table" and ToolboxCharDB or {}, TB.CHAR_DEFAULTS)
    TB.char = ToolboxCharDB
end

function TB.LoadSettings()
    -- FPM's data is imported only into a fresh Toolbox: a later FPM session must never overwrite Toolbox's own data
    local fresh = type(ToolboxDB) ~= "table"
    if fresh then ToolboxDB = {} end
    local db = ToolboxDB
    local savedScale = type(db.window) == "table" and type(db.window.scale) == "number" and db.window.scale or nil
    for _, setting in ipairs(TB.SETTINGS) do TB.DEFAULTS.settings[setting.key] = setting.default end
    Fill(db, TB.DEFAULTS)
    -- WINDOW SCALE 100 % = the former 85 %: saved scales once into the new percent (0.85 -> 1)
    if savedScale and db.window.scaleBase ~= TB.SCALE_BASE then -- only a scale the player saved, never a default
        db.window.scale = math.floor(savedScale / TB.SCALE_BASE * 20 + 0.5) / 20 -- on the 0.05 step grid: 100 % reachable
    end
    db.window.scaleBase = TB.SCALE_BASE
    local imported = fresh and ImportFPM(db)
    db.dbVersion = TB.DB_VERSION
    AdoptChar(db, imported)
    TB.db, TB.loaded = db, true
    -- before any frame is built (frames are made on first show); without the picker every start is the default
    db.window.theme = TB.ApplyTheme(TB.THEME_PICKER and db.window.theme or TB.THEME_DEFAULT)
    TB.passive = C_AddOns.IsAddOnLoaded("ForeverProfessionMaster") == true
    if TB.passive then
        pcall(C_AddOns.DisableAddOn, "ForeverProfessionMaster")
        pcall(C_AddOns.SaveAddOns) -- (without it, closing the AddOn List with Cancel undoes the disable)
    end
    for key, fn in pairs(TB.SettingChanged) do TB.SafeCall(fn, db.settings[key]) end
    return imported
end

TB.On("ADDON_LOADED", function(_, name)
    if name == addonName and not TB.loaded then TB.State.imported = TB.LoadSettings() end
end)
TB.On("PLAYER_LOGIN", function()
    TB.Send("LOGIN")
    if TB.passive then
        TB.Print(TB.State.imported
            and L["Imported settings, queue and recipe caches from Forever Profession Master and turned it off. Type /reload to finish."]
            or L["Forever Profession Master was turned off; Toolbox leaves the profession window to it until then. Type /reload to finish."])
    end
    local errors = #TB.State.errors
    if errors > 0 then TB.Print(string.format(L["%d start-up problem(s): /tb errors"], errors)) end
end)
TB.On("PLAYER_LOGOUT", function()
    if TB.passive and TB.State.imported and ImportFPM(TB.db, true) then AdoptChar(TB.db, true) end
end)
