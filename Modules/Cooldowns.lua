----------------------------------------------------------------------
-- Profession cooldowns. Only the logged-in character is scanned. Other
-- characters keep their last server timestamps until they log in again.
----------------------------------------------------------------------
local TB = Toolbox
local CD = {}
TB.Cooldowns = CD
local SALT, SHAKER, STUDY = 19566, 15846, 1225469
local extra = { [SALT] = 71 * 3600, [STUDY] = 23 * 3600 }
local wake, pending, hadShaker

-- SpellCategories 310. The two one-hour metal recipes have individual recovery times.
local function Key(id)
    if id == 17187 or id == 1317279 or id == 22430 or id == 25146 or (id >= 17559 and id <= 17566) then
        return "alchemy310"
    end
    return id
end

local function Number(n)
    if issecretvalue and issecretvalue(n) then return end
    if type(n) == "number" then return n end
end

local function Remaining(start, duration)
    if not Number(duration) or not Number(start) then return end
    if duration == 0 then return 0 end
    if duration < 60 then return end -- global cooldown
    local elapsed = GetTime() - start
    if elapsed < -2147483.648 then elapsed = elapsed + 4294967.296 end
    return math.max(0, duration - math.max(0, elapsed))
end

local function Read(id)
    if id == SALT then
        local get = C_Item.GetItemCooldown or (C_Container and C_Container.GetItemCooldown)
        if get then
            local start, duration, enabled = get(SHAKER)
            if enabled ~= false and enabled ~= 0 then return Remaining(start, duration) end
        end
        return
    end
    local api = C_TradeSkillUI and C_TradeSkillUI.GetRecipeCooldown
    if not extra[id] and api then
        local ok, seconds = pcall(api, id)
        if ok and Number(seconds) and seconds > 0 then return seconds end
    end
    local spell = C_Spell.GetSpellCooldown and C_Spell.GetSpellCooldown(id)
    if spell then return Remaining(spell.startTime, spell.duration) end
end

local function Knows(id)
    if id == SALT then return TB.BagCount(SHAKER) > 0 and TB.Recipes.Skill("LEATHERWORKING") >= 250 end
    if IsPlayerSpell and IsPlayerSpell(id) then return true end
    if extra[id] then return false end
    local cat = TB.CATALOG[id]
    local prof = cat and TB.PROFESSION_BY_LINE[cat.line]
    if not prof or not TB.Recipes.Scanned(prof.key) then return false end
    local recipe = TB.Recipes.Find(id)
    return recipe and recipe.learned and not recipe.disabled
end

function CD.Rows()
    local rows, me = {}, TB.CharID()
    for guid, character in pairs(TB.db.cooldowns) do
        for key, entry in pairs(character.entries) do
            rows[#rows + 1] = { key = key, entry = entry, owner = character.name, realm = character.realm,
                mine = guid == me, guid = guid }
        end
    end
    local now = GetServerTime()
    table.sort(rows, function(a, b)
        local x, y = math.max(now, a.entry.ends), math.max(now, b.entry.ends)
        if x ~= y then return x < y end
        if a.mine ~= b.mine then return a.mine end
        if a.owner ~= b.owner then return a.owner < b.owner end
        if a.guid ~= b.guid then return a.guid < b.guid end
        return a.entry.id < b.entry.id
    end)
    return rows
end

-- Keep only one timer for the next transition, including offline characters.
local function Publish()
    if wake then wake:Cancel() wake = nil end
    local now, due = GetServerTime()
    for _, character in pairs(TB.db.cooldowns) do
        for _, entry in pairs(character.entries) do
            if entry.ends > now and (not due or entry.ends < due) then due = entry.ends end
        end
    end
    if due then wake = C_Timer.NewTimer(due - now + 0.25, function() CD.Refresh() end) end
    TB.Send("COOLDOWNS_CHANGED")
end

function CD.Refresh(cast)
    if not TB.loaded or TB.passive then return end
    local guid, now = TB.CharID(), GetServerTime()
    local previous = TB.db.cooldowns[guid]
    local old = previous and previous.entries or {}
    local entries = {}
    hadShaker = TB.BagCount(SHAKER) > 0
    local function Observe(id, duration)
        if id ~= cast and not Knows(id) then return end
        local key = Key(id)
        local prior = old[key]
        local seconds = Read(id)
        -- The success event can precede both cooldown APIs. Reconcile on the next scan.
        if cast == id and (not seconds or seconds <= 0) then seconds = duration end
        if seconds == nil and not prior then return end
        local ends = seconds and seconds > 0 and (now + math.ceil(seconds)) or 0
        local current = entries[key]
        if current then
            current.ends = math.max(current.ends, ends)
            current.ids[#current.ids + 1] = id
        else
            current = { id = id, ends = ends, ids = {id} }
            entries[key] = current
        end
        if id == cast or (prior and id == prior.id and Key(cast or 0) ~= key) then current.id = id end
    end
    for id, duration in pairs(TB.CRAFT_COOLDOWN) do
        local cat = TB.CATALOG[id]
        if cat and not cat.sod then Observe(id, duration) end
    end
    for id, duration in pairs(extra) do Observe(id, duration) end
    for key, entry in pairs(entries) do
        table.sort(entry.ids)
        local prior = old[key]
        if not prior and Key(cast or 0) ~= key then entry.id = entry.ids[1] end
        -- A transient zero must not erase a running timer. Any positive reading wins over the fallback.
        if entry.ends == 0 and prior then entry.ends = prior.ends end
        if entry.ends <= now and prior then entry.dismissed = prior.dismissed end
    end
    TB.db.cooldowns[guid] = { name = UnitName("player"), realm = GetRealmName(), entries = entries }
    Publish()
end

local function Schedule()
    if pending or not TB.loaded or TB.passive then return end
    pending = true
    C_Timer.After(1, function()
        pending = nil
        TB.SafeCall(CD.Refresh)
    end)
end

TB.Listen("LOGIN", Schedule)
TB.Listen("RECIPES_CHANGED", Schedule)
TB.On("SKILL_LINES_CHANGED", Schedule)
TB.On("SPELLS_CHANGED", Schedule)
TB.On("BAG_UPDATE_DELAYED", function()
    if TB.loaded and hadShaker ~= (TB.BagCount(SHAKER) > 0) then Schedule() end
end)
TB.OnUnit("UNIT_SPELLCAST_SUCCEEDED", "player", function(_, _, _, id)
    if not Number(id) or not (TB.CRAFT_COOLDOWN[id] or extra[id]) then return end
    CD.Refresh(id)
    Schedule()
end)
