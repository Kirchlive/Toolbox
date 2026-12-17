local TB = Toolbox
local L = TB.L

TB.Queue = {}
local Q = TB.Queue

local SERIES_GAP = 4      -- s after a finished cast without the next one: fallback end of a series (casts can take 25 s)
local START_TIMEOUT = 6   -- s after CraftRecipe without any cast: nothing started
local MAX_DEPTH = 2       -- intermediate levels resolved before an entry (bars before bronze before ...)
local PERIOD_GAP = 0.12   -- s from a SUCCEEDED to the next START (measured 80-180 ms, 2026-11-25): first bar period

local series  -- { id, entry, target, done, base, casting, inCast, lastCast, castStart, castEnd, duration, sent, stopped,
              --   final, guids, period, slotStart, before, shown }
local ended   -- { s, at }: a series that ended early, revived if its next cast still starts (late end signal)
local ticker
local last    -- { code, entry, reason }: result of the last start or series, cleared when the queue changes

local function Changed()
    TB.Send("QUEUE_CHANGED")
end

local function Remaining(entry)
    return math.max(0, (tonumber(entry.n) or 0) - (tonumber(entry.done) or 0))
end

-- Get builds the catalogue list of an unlearned profession once, so its queued recipes resolve after a reload.
local function RecipeOf(entry)
    return TB.Recipes.Find(entry.id) or (TB.Recipes.Get(entry.prof) and TB.Recipes.Find(entry.id))
end

local function IsLearned(entry)
    local recipe = RecipeOf(entry)
    return recipe ~= nil and recipe.learned ~= false, recipe
end

function Q.Entries()
    return TB.char.queue
end

-- Cooldown recipes (Mooncloth, transmutes; TB.CRAFT_COOLDOWN) are queued once: a second craft waits for the cooldown.
local function MaxCrafts(recipeID)
    return TB.CRAFT_COOLDOWN and TB.CRAFT_COOLDOWN[recipeID] and 1 or TB.MAX_CRAFTS
end

local function Cooling(recipe)
    local left = recipe and TB.Recipes.CooldownLeft and TB.Recipes.CooldownLeft(recipe)
    return left ~= nil and left > 0
end

local function Buys(itemID, maker, listing)
    if listing then return true end -- the list's tree shows both branches and counts what the bags can craft (wave 8)
    local choice = TB.char.prepChoice and TB.char.prepChoice[itemID]
    if choice then return choice == "buy" end
    if maker and TB.Recipes.Craftable(maker) > 0 then return false end
    if not (TB.Auction and TB.Auction.CraftCost) then return false end
    local _, how = TB.Auction.CraftCost(itemID)
    return how == "buy"
end

----------------------------------------------------------------------
-- Expand: what the queue consumes and makes. Learned makers of the same profession craft what learned entries
-- miss (yield-aware, MAX_DEPTH levels); unlearned entries only consume.
-- -> need[item] = units, made[item] = units, extra = { { recipe, crafts, before = consumer entry } }, from[item] = { names }
-- listing = true: the shopping list's view (undecided intermediates are listed, not expanded; see Buys).
----------------------------------------------------------------------
function Q.Expand(entries, listing)
    local need, needLearned, made, from, extra = {}, {}, {}, {}, {}
    local function add(recipe, crafts, learned)
        if crafts <= 0 then return end
        if learned and recipe.out then made[recipe.out] = (made[recipe.out] or 0) + crafts * (tonumber(recipe.n) or 1) end
        for _, reagent in ipairs(recipe.reagents or {}) do
            need[reagent.id] = (need[reagent.id] or 0) + reagent.count * crafts
            if learned then needLearned[reagent.id] = (needLearned[reagent.id] or 0) + reagent.count * crafts end
            from[reagent.id] = from[reagent.id] or {}
            from[reagent.id][recipe.name or tostring(recipe.id)] = true
        end
    end
    local consumers = {}
    for _, entry in ipairs(entries) do
        local learned, recipe = IsLearned(entry)
        if recipe then
            add(recipe, Remaining(entry), learned)
            if learned then consumers[#consumers + 1] = { recipe = recipe, entry = entry } end
        end
    end
    for _ = 1, MAX_DEPTH do
        local nextConsumers = {}
        for _, consumer in ipairs(consumers) do
            for _, reagent in ipairs(consumer.recipe.reagents or {}) do
                local short = (needLearned[reagent.id] or 0) - (made[reagent.id] or 0) - TB.BagCount(reagent.id)
                local maker, yield = TB.Recipes.MakerOf(reagent.id)
                if short > 0 and maker and maker.prof == consumer.recipe.prof and not Buys(reagent.id, maker, listing) then
                    local crafts = math.ceil(short / yield)
                    add(maker, crafts, true)
                    extra[#extra + 1] = { recipe = maker, crafts = crafts, before = consumer.entry }
                    nextConsumers[#nextConsumers + 1] = { recipe = maker, entry = consumer.entry }
                end
            end
        end
        consumers = nextConsumers
    end
    return need, made, extra, from
end

-- First learned entry with materials; else the first learned one (it reports MISSING). nil, code when none.
local function Pick(queue)
    local firstLearned
    for _, entry in ipairs(queue) do
        local learned, recipe = IsLearned(entry)
        if learned and Remaining(entry) > 0 and not Cooling(recipe) then -- a cooling recipe would block the head
            if TB.Recipes.Craftable(recipe) > 0 then return entry end
            firstLearned = firstLearned or entry
        end
    end
    if firstLearned then return firstLearned end
    return nil, #queue == 0 and "EMPTY" or "ONLY_UNLEARNED"
end

local function IndexOf(queue, entry)
    for index, other in ipairs(queue) do if other == entry then return index end end
end

-- Puts the intermediates Expand found in front of their consumer (raises and moves an already queued one).
local function PlaceIntermediates(queue)
    local _, _, extra = Q.Expand(queue)
    for i = #extra, 1, -1 do -- deepest level last in the list, so it ends up first
        local item = extra[i]
        local at = not Cooling(item.recipe) and IndexOf(queue, item.before)
        if at then
            local present
            for index, other in ipairs(queue) do if other.id == item.recipe.id then present = index end end
            if present then
                local entry = queue[present]
                entry.n = math.min(MaxCrafts(entry.id), entry.n + item.crafts)
                if present > at then table.insert(queue, at, table.remove(queue, present)) end
            else
                table.insert(queue, at, { id = item.recipe.id, prof = item.recipe.prof,
                    n = math.min(MaxCrafts(item.recipe.id), item.crafts), done = 0 })
            end
        end
    end
    if #extra > 0 then Changed() end -- rows and their indexes moved (a mouse-down without click)
end

function Q.NextEntry()
    local queue = TB.char.queue
    PlaceIntermediates(queue)
    return Pick(queue)
end

----------------------------------------------------------------------
-- Editing
----------------------------------------------------------------------
function Q.Add(recipe, n)
    if not (recipe and tonumber(recipe.id) and recipe.prof) then return false, "norecipe" end
    if not recipe.reagents or #recipe.reagents == 0 then
        TB.Print(string.format(L["No reagent information is available for %s."], tostring(recipe.name)))
        return false, "noreagents"
    end
    local left = TB.Recipes.CooldownLeft and TB.Recipes.CooldownLeft(recipe)
    if left and left > 0 then
        TB.Print(string.format(L["%s is on cooldown."], tostring(recipe.name)))
        return false, "cooldown"
    end
    local cap = MaxCrafts(recipe.id)
    n = math.max(1, math.min(cap, math.floor(tonumber(n) or 1)))
    local queue = TB.char.queue
    local entry
    for _, other in ipairs(queue) do if other.id == recipe.id then entry = other break end end
    if not entry then
        entry = { id = recipe.id, prof = recipe.prof, n = 0, done = 0 }
        queue[#queue + 1] = entry
    end
    if cap < TB.MAX_CRAFTS and entry.n + n > cap then
        TB.Print(string.format(L["%s has a cooldown: it is queued once."], tostring(recipe.name)))
    end
    entry.n = math.max(1, math.min(cap, entry.n + n))
    TB.db.view.shoppingMode = "QUEUE"
    last = nil
    Changed()
    return true
end

function Q.Set(recipe, n, first)
    local ok, why = Q.Add(recipe, 1)
    if not ok then return ok, why end
    local queue = TB.char.queue
    for index, entry in ipairs(queue) do
        if entry.id == recipe.id then
            entry.n = math.max(1, math.min(MaxCrafts(recipe.id), math.floor(tonumber(n) or 1)))
            -- the running entry keeps room for the cast in progress, so its success is still counted
            if series and series.entry == entry then entry.n = math.max(entry.n, (tonumber(entry.done) or 0) + 1) end
            if first and index > 1 then table.insert(queue, 1, table.remove(queue, index)) end
            break
        end
    end
    last = nil
    Changed()
    return true
end

-- Removing the running entry (or clearing) ends the client's repeat; the running cast is still counted.
function Q.Remove(index)
    local entry = table.remove(TB.char.queue, index)
    if not entry then return end
    if series and series.entry == entry then Q.Stop() end
    last = nil
    Changed()
end

function Q.Clear()
    wipe(TB.char.queue)
    if series then Q.Stop() end
    last = nil
    Changed()
end

----------------------------------------------------------------------
-- Running
----------------------------------------------------------------------
-- the queue's own switch: the session opens by entry.prof below; an open Favorites list stays open
local function SelectProfession(prof)
    if TB.char.showFavorites or prof == TB.char.profession then return end
    if TB.Window and TB.Window.SelectProfession then TB.Window.SelectProfession(prof, true) end
end

function Q.Prepare()
    if series or InCombatLockdown() then return end
    local entry = Q.NextEntry()
    if not entry then return end
    SelectProfession(entry.prof)
    if not TB.Session.IsLive(entry.prof) then TB.Session.Open(entry.prof) end
end

local function SetLast(code, entry, reason)
    last = { code = code, entry = entry, reason = reason }
    Changed()
    return false, reason or code
end

-- "NEXT: <entry> – CLICK CRAFT QUE"; without a next entry Status derives EMPTY / ONLY_UNLEARNED live, so learning a
-- queued recipe (RECIPES_CHANGED) enables the queue CRAFT again without a stored code to clear.
local function ToNext()
    local entry = Pick(TB.char.queue)
    last = entry and { code = "NEXT", entry = entry } or nil
    Changed()
end

local EndSeries -- forward

local function Watch()
    if not series then return end
    local now = GetTime()
    if not series.casting then
        if now - series.sent > START_TIMEOUT then EndSeries("NOTHING_STARTED") end
    elseif not series.inCast and now - series.lastCast > SERIES_GAP then
        EndSeries("GAP")
    elseif series.inCast and series.duration and series.duration > 0 and now > series.castEnd + SERIES_GAP then
        EndSeries("GAP") -- the cast's end event never came (e.g. a secret spell ID)
    end
end

local function Follow(s)
    series, ended, last = s, nil, nil
    ticker = ticker or C_Timer.NewTicker(0.5, Watch)
end

-- A series exists (running or stopped) or just ended early: a second CraftRecipe could cut into the client's repeat.
function Q.Busy()
    return series ~= nil or (ended ~= nil and GetTime() - ended.at < SERIES_GAP)
end

-- OnClick: crafts the next learned entry's whole remaining count (one CraftRecipe; the client repeats it). With
-- recipeID (detail CRAFT) that queued entry is crafted instead, at most limit times.
function Q.Start(recipeID, limit)
    if InCombatLockdown() then
        TB.Print(L["Crafting is unavailable during combat."])
        return SetLast("COMBAT", nil, "combat")
    end
    if Q.Busy() then return false, "busy" end
    local entry, code
    if recipeID then
        for _, other in ipairs(TB.char.queue) do if other.id == recipeID then entry = other break end end
        if not (entry and IsLearned(entry)) then return false, "norecipe" end
    else
        entry, code = Q.NextEntry()
    end
    if not entry then
        last = nil -- derived live by Status (see ToNext)
        Changed()
        return false, code
    end
    local craftable = TB.Recipes.Craftable(RecipeOf(entry))
    if craftable <= 0 then return SetLast("MISSING", entry) end
    SelectProfession(entry.prof)
    if not TB.Session.IsLive(entry.prof) then
        -- normally opened by Prepare on mouse-down (so this call is throttled); the next click crafts
        local ok, why = TB.Session.Open(entry.prof)
        if ok or why == "throttle" then return SetLast("OPENING", entry, ok and why or "opening") end
        return SetLast(why == "combat" and "COMBAT" or "STOPPED", entry, why)
    end
    -- answers only for the open session (inventory 16.10), e.g. an anvil or a cooking fire
    for _, req in ipairs(C_TradeSkillUI.GetRecipeRequirements(entry.id) or {}) do
        if req.met == false then return SetLast("REQUIRES", entry, req.name) end
    end
    -- the client's own count of the open session (reagent bank included) caps a stale bag cache
    local api = C_TradeSkillUI.GetCraftableCount
    if api then
        local ok, live = pcall(api, entry.id)
        if ok and type(live) == "number" and not (issecretvalue and issecretvalue(live)) then
            craftable = math.min(craftable, live)
        end
    end
    local count = math.min(Remaining(entry), craftable, tonumber(limit) or TB.MAX_CRAFTS)
    if count < 1 then return SetLast("MISSING", entry) end
    Follow({ id = entry.id, entry = entry, target = count, done = 0, base = tonumber(entry.done) or 0, guids = {},
        sent = GetTime() })
    local ok, reason = TB.Session.Craft(entry.id, (count == 1 and craftable >= 2) and 2 or count)
    if not series then return false, "blocked" end
    if not ok then
        series = nil
        if ticker then ticker:Cancel() ticker = nil end
        return SetLast(reason == "combat" and "COMBAT" or "STOPPED", entry, reason)
    end
    entry.carry = nil -- crafts a failed extension carried over are part of this series now (CraftNow)
    Changed()
    return true
end

-- Casts a running series of this recipe still owes (the running/next one included), else 0.
function Q.Pending(recipeID)
    if not (series and series.id == recipeID and series.casting and not series.stopped) then return 0 end
    return math.max(0, series.target - series.done) -- own count: the client may hold one padding cast (Start)
end

-- Detail CRAFT: crafts this recipe at most as often as the materials allow. During a running
-- series of the same recipe every click extends it: CraftRecipe(id, N) mid-repeat replaces the casts left with N,
-- running cast included, without interrupting it (measured 2026-11-25), so N = casts left + the new ones. Another
-- recipe, a stopped series or the early-end window: the crafts are only queued (a click after the series crafts them).
function Q.CraftNow(recipe, amount)
    if not (recipe and recipe.id) then return false, "norecipe" end
    amount = math.max(1, math.floor(tonumber(amount) or 1))
    local left = Q.Pending(recipe.id)
    local n = math.min(amount, TB.Recipes.Craftable(recipe) - left) -- the series still uses materials for `left` casts
    if n < 1 then return false, "missing" end
    if not Q.Busy() then
        local ok, why = Q.Add(recipe, n)
        if not ok then return ok, why end
        local carry = 0 -- crafts an earlier click asked for during a single craft (see below); Start caps by materials
        for _, entry in ipairs(TB.char.queue) do if entry.id == recipe.id then carry = tonumber(entry.carry) or 0 end end
        return Q.Start(recipe.id, n + carry)
    end
    if left == 0 or InCombatLockdown() then
        local ok, why = Q.Add(recipe, n)
        return ok, ok and "queued" or why
    end
    n = math.min(n, TB.MAX_CRAFTS - left)
    if n < 1 then return false, "max" end
    local ok, why = Q.Add(recipe, n)
    if not ok then return ok, why end
    local sent, reason = TB.Session.Craft(recipe.id, left + n)
    if not sent then return false, reason end -- the new crafts stay queued for the next click
    if tonumber(C_TradeSkillUI.GetRemainingRecasts()) ~= left + n - 1 then
        series.entry.carry = (tonumber(series.entry.carry) or 0) + n
        Changed()
        return true, "carried"
    end
    series.target, series.final = series.target + n, nil
    Changed()
    return true, "extended"
end

-- OnClick of STOP: ends the client's repeat after the running cast (that cast still counts).
-- shortcut: StopRecipeRepeat is in the live API dump but not in this client's docs; if a live STOP raises
-- ADDON_ACTION_BLOCKED, drop the call and tell the player to press Escape or move instead.
function Q.Stop()
    if not series then return end
    if C_TradeSkillUI.StopRecipeRepeat then C_TradeSkillUI.StopRecipeRepeat() end
    series.stopped = true
    Changed()
end

-- A stopped series is still counted until its running cast ends, but no longer shows as running.
function Q.IsBatch()
    return series ~= nil and not series.stopped and series.target > 1
end

function Q.IsRunning()
    return series ~= nil and not series.stopped
end

EndSeries = function(reason)
    local s = series
    series = nil
    if ticker then ticker:Cancel() ticker = nil end
    local queue, entry = TB.char.queue, s.entry
    local index = IndexOf(queue, entry)
    if index and Remaining(entry) == 0 then table.remove(queue, index) end
    if s.stopped then
        last = { code = "STOPPED", entry = entry, reason = "USER" }
    elseif reason == "INTERRUPTED" or reason == "FAILED" or reason == "BLOCKED" or reason == "NOTHING_STARTED" then
        last = { code = "STOPPED", entry = entry, reason = reason }
    elseif s.done < s.target then
        last = { code = "MISSING", entry = entry } -- the client stopped early: materials ran out
        ended = { s = s, at = GetTime() }
        C_Timer.After(SERIES_GAP + 0.05, function() if not series then Changed() end end) -- Busy() ends: CRAFT enables again
    elseif #queue == 0 then
        last = { code = "DONE" }
    else
        return ToNext()
    end
    Changed()
end

local function SpellMatches(s, spellID)
    return s and not (issecretvalue and issecretvalue(spellID)) and tonumber(spellID) == s.id
end

local trimmed -- { id, at }: the recipe whose padded repeat OnCastSucceeded just ended
local TRIM_GUARD = 5 -- seconds a stray cast of that recipe is stopped again

local function OnCastStart(_, _, _, spellID)
    -- a padding cast that slipped past the trim (2026-11-25 vest): no series and no CRAFT click took it, so end the
    -- repeat once more; shortcut: the cast that already started still completes, only the ones after it are stopped
    if not series and trimmed and GetTime() - trimmed.at < TRIM_GUARD and not (issecretvalue and issecretvalue(spellID))
        and tonumber(spellID) == trimmed.id and C_TradeSkillUI.StopRecipeRepeat then
        trimmed = nil
        C_TradeSkillUI.StopRecipeRepeat()
    end
    -- an early end signal was wrong if the series casts on within the gap: keep counting it
    local resumed = not series and ended and GetTime() - ended.at < SERIES_GAP and SpellMatches(ended.s, spellID)
    if resumed then Follow(ended.s) end
    if not SpellMatches(series, spellID) then return end
    local now = GetTime()
    series.casting, series.inCast, series.lastCast = true, true, now
    local _, _, _, startMS, endMS = UnitCastingInfo("player")
    if startMS and endMS and not (issecretvalue and (issecretvalue(startMS) or issecretvalue(endMS))) then
        series.castStart, series.castEnd = startMS / 1000, endMS / 1000
        series.duration = series.castEnd - series.castStart
    end
    -- bar slot of this cast: START-to-START period (cast + gap), averaged over the measured intervals
    if series.slotStart then
        local interval = now - series.slotStart
        series.period = series.period and (series.period + interval) / 2 or interval
    elseif series.duration and series.duration > 0 then
        series.period = series.duration + PERIOD_GAP
    end
    series.slotStart, series.before = now, series.done
    -- First START enables Pending and a resumed series needs its bar back. Later
    -- starts only change timing, already read by the running bar's OnUpdate.
    if resumed or series.done == 0 then Changed() end
end

local strays = {}
local function CountStray(castGUID, spellID)
    if issecretvalue and (issecretvalue(spellID) or issecretvalue(castGUID)) then return end
    if castGUID then
        if strays[castGUID] then return end
        if #strays > 200 then wipe(strays) end
        strays[castGUID] = true
    end
    local id = tonumber(spellID)
    for index, entry in ipairs(TB.char.queue) do
        if entry.id == id and Remaining(entry) > 0 then
            entry.done = (tonumber(entry.done) or 0) + 1
            if Remaining(entry) == 0 then table.remove(TB.char.queue, index) end
            Changed()
            return
        end
    end
end

local function OnCastSucceeded(_, _, castGUID, spellID)
    if not SpellMatches(series, spellID) then
        if not series then CountStray(castGUID, spellID) end
        return
    end
    if castGUID and not (issecretvalue and issecretvalue(castGUID)) then
        if series.guids[castGUID] then return end -- one success per cast
        series.guids[castGUID] = true
    end
    series.casting, series.inCast, series.lastCast = true, false, GetTime()
    series.done = series.done + 1
    series.entry.done = math.min(series.entry.n, (tonumber(series.entry.done) or 0) + 1)
    -- Blizzard reads GetRemainingRecasts() + 1 as the casts left including the running one (ProfessionsCrafting:747)
    local rr = C_TradeSkillUI.GetRemainingRecasts()
    if series.done >= series.target and (tonumber(rr) or 0) > 0 and C_TradeSkillUI.StopRecipeRepeat then
        C_TradeSkillUI.StopRecipeRepeat()
        trimmed = { id = series.id, at = GetTime() }
    end
    if series.done >= series.target or series.final or rr == 0 then
        EndSeries("DONE")
    else
        TB.Send("QUEUE_PROGRESS") -- only the count moved: no full repaint mid-series
    end
end

local function OnCastEnded(event, _, _, spellID)
    if not SpellMatches(series, spellID) then return end
    EndSeries(event == "UNIT_SPELLCAST_FAILED" and "FAILED" or "INTERRUPTED")
end

TB.OnUnit("UNIT_SPELLCAST_START", "player", OnCastStart)
TB.OnUnit("UNIT_SPELLCAST_SUCCEEDED", "player", OnCastSucceeded)
TB.OnUnit("UNIT_SPELLCAST_FAILED", "player", OnCastEnded)
TB.OnUnit("UNIT_SPELLCAST_INTERRUPTED", "player", OnCastEnded)

-- The client's repeat ended (materials out, StopRecipeRepeat): a running cast is the last one.
TB.On("UPDATE_TRADESKILL_CAST_STOPPED", function(_, isScrapping)
    if not series or isScrapping then return end
    if not series.casting then return end -- a late stop of an earlier series; START_TIMEOUT covers a real non-start
    if series.inCast then series.final = true else EndSeries("CAST_STOPPED") end
end)

TB.On("ADDON_ACTION_BLOCKED", function(_, addon)
    if series and not series.casting and addon == "Toolbox" then EndSeries("BLOCKED") end
end)

-- The status a click left behind turns into the next step once its cause is gone.
TB.Listen("SESSION_DATA", function(key)
    if last and last.code == "OPENING" and last.entry and last.entry.prof == key then ToNext() end
end)
TB.On("PLAYER_REGEN_ENABLED", function()
    if last and last.code == "COMBAT" then ToNext() end
end)
-- Bought, looted or moved materials: a stored MISSING/NEXT is derived again, a live status just repaints.
TB.On("BAG_UPDATE_DELAYED", function()
    if series or #TB.char.queue == 0 then return end
    if not last then Changed()
    elseif last.code == "MISSING" or last.code == "NEXT" then ToNext() end
end)
-- A rescan can change which entries are learned or craftable: the panel re-reads the derived status.
TB.Listen("RECIPES_CHANGED", function(key)
    for _, entry in ipairs(TB.char.queue) do
        if entry.prof == key then return Changed() end
    end
end)

----------------------------------------------------------------------
-- State for the UI (codes, never labels: the page formats them)
----------------------------------------------------------------------
-- -> code, entry, reason; codes READY, CRAFTING, MISSING, DONE, NEXT, OPENING, COMBAT, ONLY_UNLEARNED, STOPPED,
-- REQUIRES (reason = the object's name), EMPTY; STOPPED reasons USER, INTERRUPTED, FAILED, BLOCKED, NOTHING_STARTED,
-- a Session.Open refusal (nowindow, unlearned, refused, passive, casting) or a Session.Craft refusal; OPENING reasons
-- opening, loading
function Q.Status()
    if series then
        if series.stopped then return "STOPPED", series.entry, "USER" end
        return InCombatLockdown() and "COMBAT" or "CRAFTING", series.entry
    end
    if last then return last.code, last.entry, last.reason end
    local entry, code = Pick(TB.char.queue)
    if entry then return "READY", entry end
    return code
end

function Q.Progress()
    if not series then return nil end
    local target, base, period = math.max(1, series.target), series.base or 0, series.period
    local pos = series.done
    if series.slotStart and period and period > 0 then
        pos = series.before + math.min(0.999, (GetTime() - series.slotStart) / period)
    end
    pos = math.max(series.shown or 0, math.min(target, pos))
    series.shown = pos
    return { entry = series.entry, fraction = (base + pos) / (base + target), done = series.done, target = target,
        timeLeft = period and math.max(0, (target - pos) * period) or nil }
end

-- Saved entries from older sessions: keep only { id number, known profession, n >= 1 }; finished ones go.
TB.Listen("LOGIN", function()
    local queue = TB.char.queue
    for i = #queue, 1, -1 do
        local e = queue[i]
        local valid = type(e) == "table" and tonumber(e.id) and type(e.prof) == "string"
            and (not TB.PROFESSION_BY_KEY or TB.PROFESSION_BY_KEY[e.prof])
        if valid then
            e.n = math.max(1, math.min(MaxCrafts(tonumber(e.id)), math.floor(tonumber(e.n) or 1)))
            e.done = math.max(0, math.floor(tonumber(e.done) or 0))
            e.carry = nil -- a click's intent of the last session
            valid = e.done < e.n
        end
        if not valid then table.remove(queue, i) end
    end
end)
