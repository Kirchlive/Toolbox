----------------------------------------------------------------------
-- Toolbox - Session
-- The trade-skill session behind the Toolbox window and the only touch of Blizzard's profession window: while the
-- `takeover` switch is on, Blizzard_Game's event dispatcher stops showing ProfessionsFrame on TRADE_SKILL_SHOW (measured
-- in the live client). ProfessionsFrame itself is never hooked, hidden or faded; the player still reaches it through the
-- micro button / book page.
----------------------------------------------------------------------
local TB = Toolbox

local REQUEST_SECONDS = 3 -- a session Toolbox asked for shows up within this time
local THROTTLE = 0.5      -- one open per profession and input

local S = { live = nil, gated = false, requested = nil, requestedAt = 0, lastTry = {}, handBack = false }
local dispatcher
TB.Session = {}

-- isTradeskill (6th return) is NeverSecret (UnitDocumentation).
function TB.Session.IsCasting()
    return select(6, UnitCastingInfo("player")) == true
end

local function BlizzardWindowShown()
    return ProfessionsFrame and ProfessionsFrame:IsShown() or false
end

-- Linked, guild and NPC lists are not the player's own: never scanned, cached or shown in Toolbox.
local function IsLocal()
    for _, name in ipairs({ "IsTradeSkillLinked", "IsTradeSkillGuild", "IsTradeSkillGuildMember", "IsNPCCrafting" }) do
        local fn = C_TradeSkillUI[name]
        if fn and fn() then return false end
    end
    return true
end

-- The dispatcher is anonymous; it is the one frame hearing TRADE_SKILL_SHOW, CONFIRM_XP_LOSS and CORPSE_IN_RANGE.
-- Not exactly one match: no gate, Blizzard's window shows as usual (never fight it).
local function FindDispatcher()
    local found
    for _, f in ipairs({ GetFramesRegisteredForEvent("TRADE_SKILL_SHOW") }) do
        if f:IsEventRegistered("CONFIRM_XP_LOSS") and f:IsEventRegistered("CORPSE_IN_RANGE") then
            if found then return nil end
            found = f
        end
    end
    return found
end

-- Register/UnregisterEvent are not protected, so the switch applies at once, also in combat.
local function SetGate(on)
    on = on == true and not TB.passive and dispatcher ~= nil
    if on == S.gated then return end
    if on then dispatcher:UnregisterEvent("TRADE_SKILL_SHOW") else dispatcher:RegisterEvent("TRADE_SKILL_SHOW") end
    S.gated = on
end

TB.Listen("LOGIN", function()
    if not TB.passive then dispatcher = FindDispatcher() end
    SetGate(TB.GetSetting("takeover"))
end)
TB.SettingChanged.takeover = SetGate -- also runs at ADDON_LOADED, before LOGIN found the dispatcher: then a no-op

-- Explicit header action. Let Blizzard reuse the live session or open its profession book.
-- Closing uses the native panel lifecycle and leaves Toolbox navigation and takeover alone.
function TB.Session.ShowDefaultUI()
    if InCombatLockdown() then return end
    if BlizzardWindowShown() then
        HideUIPanel(ProfessionsFrame)
    elseif ShowProfessionsFrame then
        ShowProfessionsFrame()
    end
end

-- The gate also dropped Blizzard's show for lists Toolbox does not own; ShowUIPanel refuses addon code in combat.
local function HandBack()
    if not (S.gated and ShowProfessionsFrame) then return end
    if InCombatLockdown() then S.handBack = true else ShowProfessionsFrame() end
end

TB.On("PLAYER_REGEN_ENABLED", function()
    if S.handBack then
        S.handBack = false
        HandBack()
    end
end)

function TB.Session.Live() return S.live end
-- Blizzard's window stays out of the way only while the gate is held (takeover on, not passive).
function TB.Session.Gated() return S.gated end

function TB.Session.IsLive(key)
    return key ~= nil and S.live == key and C_TradeSkillUI.IsTradeSkillReady() == true
end

-- Herbalism/Skinning have no recipe list of their own, only Camping recipes once seen (cached).
local function HasWindow(p)
    local cache = p.window or (TB.char.recipes and TB.char.recipes[p.key])
    return cache == true or (type(cache) == "table" and type(cache.list) == "table" and #cache.list > 0)
end

function TB.Session.Open(key)
    if TB.passive then return false, "passive" end
    local p = TB.PROFESSION_BY_KEY and TB.PROFESSION_BY_KEY[key]
    if not p then return false, "unknown" end
    if not HasWindow(p) then return false, "nowindow" end
    if InCombatLockdown() then return false, "combat" end
    local rank = 0
    if TB.Recipes then rank = TB.Recipes.Skill(key) or 0 end
    if rank <= 0 then return false, "unlearned" end
    -- an open session still loading counts as open: re-opening would run outside a hardware event (auto-show path)
    -- or re-cast Smelting on an open Smelting window
    if S.live == key then return true, TB.Session.IsLive(key) and "live" or "loading" end
    -- opening another profession would end the series the queue is crafting
    if S.live and TB.Queue and TB.Queue.IsRunning and TB.Queue.IsRunning() then return false, "busy" end
    local now = GetTime()
    if now - (S.lastTry[key] or -THROTTLE) < THROTTLE then return false, "throttle" end
    if TB.Session.IsCasting() then return false, "casting" end
    S.lastTry[key], S.requested, S.requestedAt = now, key, now
    if p.openSpell then
        -- Mining's recipe window is Smelting; the session reports skill line 186 (FPM, measured 2026-11-08)
        CastSpellByName(C_Spell.GetSpellName(p.openSpell))
    elseif C_TradeSkillUI.OpenTradeSkill(p.line) == false then
        S.requested = nil
        return false, "refused"
    end
    return true, "opening"
end

-- Window OnHide: end the session Toolbox shows, unless a craft would be cut off or Blizzard's window uses it.
function TB.Session.Close()
    if TB.passive then return false, "passive" end -- the session belongs to Forever Profession Master
    if not S.live then return false, "none" end
    if TB.Queue and TB.Queue.IsRunning and TB.Queue.IsRunning() then return false, "queue" end
    if TB.Session.IsCasting() then return false, "casting" end
    if BlizzardWindowShown() then return false, "blizzard" end
    C_TradeSkillUI.CloseTradeSkill()
    return true
end

function TB.Session.Craft(recipeID, count)
    if InCombatLockdown() then return false, "combat" end
    local recipe = TB.Recipes and TB.Recipes.Find and TB.Recipes.Find(recipeID)
    local key = recipe and recipe.prof or S.live
    if not TB.Session.IsLive(key) then return false, "notlive" end
    count = math.max(1, math.min(TB.MAX_CRAFTS, math.floor(tonumber(count) or 1)))
    if not pcall(C_TradeSkillUI.CraftRecipe, recipeID, count) then return false, "error" end
    return true
end

local function QueueData()
    TB.Defer("sessionData", function()
        if S.live and C_TradeSkillUI.IsTradeSkillReady() and not C_TradeSkillUI.IsDataSourceChanging() then
            TB.Send("SESSION_DATA", S.live)
        end
    end)
end

local function SetLive(key)
    S.live = key
    TB.Send("SESSION_CHANGED", key)
end

TB.On("TRADE_SKILL_SHOW", function()
    local info = C_TradeSkillUI.GetBaseProfessionInfo()
    local line = info and info.professionID or 0
    local p = TB.PROFESSION_BY_LINE and TB.PROFESSION_BY_LINE[line]
    local isLocal = IsLocal()
    if not isLocal or not p then
        if S.live then SetLive(nil) end
        -- links, NPC lists and skill lines Toolbox does not know (e.g. Poisons) go to Blizzard; line 0 = not ready yet
        if not isLocal or line ~= 0 then HandBack() end
        return
    end
    SetLive(p.key)
    QueueData()
    local requested = S.requested == p.key and GetTime() - S.requestedAt < REQUEST_SECONDS
    if requested then S.requested = nil end
    -- a session opened elsewhere (spellbook, crafting station) shows Toolbox; Blizzard's window keeps its own sessions
    if S.gated and not requested and not BlizzardWindowShown() and TB.Window and TB.Window.ShowProfession then
        TB.Window.ShowProfession(p.key)
    end
end)

TB.On("TRADE_SKILL_CLOSE", function()
    S.handBack = false
    -- Blizzard's own cleanup runs in ProfessionsFrame's OnHide, which a gated session never reaches
    if not BlizzardWindowShown() and C_PlayerInteractionManager and Enum and Enum.PlayerInteractionType then
        C_PlayerInteractionManager.ClearInteraction(Enum.PlayerInteractionType.Professions)
    end
    if S.live then SetLive(nil) end
end)

TB.On("TRADE_SKILL_LIST_UPDATE", QueueData)
TB.On("TRADE_SKILL_DATA_SOURCE_CHANGED", QueueData)
