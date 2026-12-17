----------------------------------------------------------------------
-- Toolbox - Guild
-- Guild crafter directory: guildmates running Toolbox share their learned recipe ids over addon messages
-- (prefix TBXR, GUILD only). Receiving is always on; sending only with the guildShare setting (off by default).
-- Messages: H (hello), P:<prof,prof> (profession list), B:<tid>:<prof>:<n> (transfer header),
-- D:<tid>:<i>:<base36 ids> (chunk). A transfer replaces a member's list only when all n chunks arrived.
----------------------------------------------------------------------
local TB = Toolbox
local L = TB.L
local G = {}
TB.Guild = G

local PREFIX, CHUNK, EXPIRY, RESEND_DELAY, HELLO_GAP = "TBXR", 240, 10, 5, 20
local SPACING, RETRIES, ROSTER_DELAY = 0.35, 3, 12

local queue, pumping, pending, roster = {}, false, {}, nil
local lastPrint, lastHello, resendQueued, transfer = nil, -HELLO_GAP, false, 0

local function Secret(value)
    return value ~= nil and type(issecretvalue) == "function" and issecretvalue(value)
end

local function Short(name) -- Forever: realm suffixes differ per client and whispers to "Name-Realm" fail
    if type(name) ~= "string" or Secret(name) then return nil end
    return name:match("^[^%-]+")
end

local function GuildName()
    if not (IsInGuild and IsInGuild()) then return nil end
    local ok, name = pcall(GetGuildInfo, "player")
    if not ok or type(name) ~= "string" or Secret(name) or name == "" then return nil end
    return name
end

----------------------------------------------------------------------
-- Encoding: sorted spell ids in base36, comma-separated, cut into chunks of at most CHUNK bytes
----------------------------------------------------------------------
local DIGITS = "0123456789abcdefghijklmnopqrstuvwxyz"
local function Base36(n)
    local out = ""
    repeat
        local d = n % 36
        out = DIGITS:sub(d + 1, d + 1) .. out
        n = math.floor(n / 36)
    until n == 0
    return out
end

function G.Encode(ids)
    local sorted = {}
    for _, id in ipairs(ids) do sorted[#sorted + 1] = id end
    table.sort(sorted)
    for i, id in ipairs(sorted) do sorted[i] = Base36(id) end
    return table.concat(sorted, ",")
end

function G.Decode(text)
    local ids = {}
    for token in tostring(text or ""):gmatch("[0-9a-z]+") do ids[#ids + 1] = tonumber(token, 36) end
    return ids
end

function G.Chunks(text)
    local chunks, current = {}, ""
    for token in text:gmatch("[^,]+") do
        local joined = current == "" and token or current .. "," .. token
        if #joined > CHUNK then
            chunks[#chunks + 1] = current
            joined = token
        end
        current = joined
    end
    if current ~= "" or #chunks == 0 then chunks[#chunks + 1] = current end
    return chunks
end

----------------------------------------------------------------------
-- Send queue: GUILD spacing 0.35 s; a throttled send is retried up to 3 times with 4x spacing
----------------------------------------------------------------------
local function Sent(ok, result)
    -- nil/true (older clients) or 0 (Enum.SendAddonMessageResult.Success) mean sent; anything else is throttled
    return ok and (result == nil or result == true or result == 0)
end

local Pump
local function Schedule(delay)
    pumping = true
    C_Timer.After(delay, Pump)
end

function Pump()
    pumping = false
    if not TB.GetSetting("guildShare") then wipe(queue) return end -- switched off while messages waited
    local entry = table.remove(queue, 1)
    if not entry then return end
    local delay = SPACING
    if not (C_ChatInfo and C_ChatInfo.SendAddonMessage) then return end
    if not Sent(pcall(C_ChatInfo.SendAddonMessage, PREFIX, entry.text, "GUILD")) then
        if entry.tries < RETRIES then
            entry.tries = entry.tries + 1
            table.insert(queue, 1, entry)
        end
        delay = SPACING * 4
    end
    if #queue > 0 then Schedule(delay) end
end

local function Enqueue(text)
    queue[#queue + 1] = { text = text, tries = 0 }
    if not pumping then Schedule(SPACING) end
end

----------------------------------------------------------------------
-- Own recipes (learned ids per profession from the scan cache)
----------------------------------------------------------------------
local function OwnLists()
    local lists, profs = {}, {}
    for prof, cache in pairs(TB.char and TB.char.recipes or {}) do
        local ids = {}
        for _, recipe in ipairs(cache.list or {}) do
            if recipe.learned ~= false and tonumber(recipe.id) then ids[#ids + 1] = tonumber(recipe.id) end
        end
        if #ids > 0 then
            lists[prof] = G.Encode(ids)
            profs[#profs + 1] = prof
        end
    end
    table.sort(profs)
    return lists, profs
end

local function Fingerprint(lists, profs)
    local parts = {}
    for _, prof in ipairs(profs) do parts[#parts + 1] = prof .. "=" .. lists[prof] end
    return table.concat(parts, ";")
end

function G.Broadcast()
    if not (TB.GetSetting("guildShare") and GuildName()) then return false end
    local lists, profs = OwnLists()
    lastPrint = Fingerprint(lists, profs)
    if TB.char then TB.char.guildPrint = lastPrint end -- survives logout: a login resends only after a change
    Enqueue("P:" .. table.concat(profs, ","))
    for _, prof in ipairs(profs) do
        transfer = transfer + 1
        local chunks = G.Chunks(lists[prof])
        Enqueue(string.format("B:%d:%s:%d", transfer, prof, #chunks))
        for i, chunk in ipairs(chunks) do Enqueue(string.format("D:%d:%d:%s", transfer, i, chunk)) end
    end
    return true
end

local function Hello()
    if TB.GetSetting("guildShare") and GuildName() then Enqueue("H") end
end

----------------------------------------------------------------------
-- Receiving
----------------------------------------------------------------------
local function Members()
    local guild = GuildName()
    if not guild then return nil end
    TB.db.guild[guild] = TB.db.guild[guild] or {}
    return TB.db.guild[guild]
end

local function Expire()
    local now = GetTime()
    for key, t in pairs(pending) do
        if now - t.started > EXPIRY then pending[key] = nil end -- the member's old list stays
    end
end

function G.Receive(prefix, text, channel, sender)
    -- secret values cannot be compared: test them before anything else
    if Secret(prefix) or Secret(channel) or Secret(text) or Secret(sender) then return end
    if prefix ~= PREFIX or channel ~= "GUILD" or type(text) ~= "string" then return end
    local member = Short(sender)
    if not member or member == Short(UnitName("player")) then return end
    Expire()
    local kind, rest = text:match("^(%u)(.*)$")
    local dir = TB.GuildDirectory
    if dir and kind ~= "H" then
        member = dir.Resolve(sender)
        if not member then return end
    end
    if kind == "H" then
        local now = GetTime()
        if TB.GetSetting("guildShare") and now - lastHello >= HELLO_GAP then
            lastHello = now
            C_Timer.After(math.random(3, 10), G.Broadcast)
        end
    elseif kind == "P" then
        local members = Members()
        if not members then return end
        local listed = {}
        for prof in rest:sub(2):gmatch("[^,]+") do listed[prof] = true end
        if dir then dir.NativeList(member, listed) return end
        local data = members[member]
        if data then
            for prof in pairs(data.profs) do if not listed[prof] then data.profs[prof] = nil end end
        end
    elseif kind == "B" then
        local tid, prof, n = rest:match("^:(%d+):([%u_]+):(%d+)$")
        if tid and tonumber(n) <= 128 and tonumber(n) > 0 then
            pending[member .. ":" .. tid] = { guid = dir and dir.Guid(member), prof = prof, n = tonumber(n), got = {}, count = 0, started = GetTime() }
        end
    elseif kind == "D" then
        local tid, i, payload = rest:match("^:(%d+):(%d+):(.*)$")
        local t = tid and pending[member .. ":" .. tid]
        i = tonumber(i)
        if not (t and i and i >= 1 and i <= t.n) or t.got[i] then return end
        if dir and (dir.Guid(member) ~= t.guid or not payload:match("^[0-9a-z,]+$")) then return end
        t.got[i], t.count = payload, t.count + 1
        if t.count < t.n then return end
        pending[member .. ":" .. tid] = nil
        local members = Members()
        if not members then return end
        if dir then
            dir.Put("Toolbox", member, t.prof, G.Decode(table.concat(t.got, ",")), true)
            return
        end
        local set = {}
        for _, id in ipairs(G.Decode(table.concat(t.got, ","))) do set[id] = true end
        members[member] = members[member] or { profs = {} }
        members[member].profs[t.prof], members[member].t = set, time()
        TB.Send("GUILD_CHANGED")
    end
end

----------------------------------------------------------------------
-- Roster: members not in it are hidden; whisper names come from it
----------------------------------------------------------------------
function G.UpdateRoster()
    if not (GetNumGuildMembers and GetGuildRosterInfo) then return end
    local list = {}
    for i = 1, GetNumGuildMembers() or 0 do
        local ok, name, _, _, level, _, zone, _, _, online = pcall(GetGuildRosterInfo, i)
        local short = ok and Short(name)
        if short then
            list[short] = { level = not Secret(level) and level or nil, zone = not Secret(zone) and zone or nil,
                online = online == true }
        end
    end
    if next(list) then roster = list end
end

-- Guildmates who know recipeID, online first: { { name, online, zone, level } }
function G.Knowers(recipeID)
    if TB.GuildDirectory then return TB.GuildDirectory.Knowers(recipeID, true) end
    local out, members = {}, Members()
    for member, data in pairs(members or {}) do
        local info = roster and roster[member]
        if info or not roster then -- before the first roster read nobody is hidden
            for _, set in pairs(data.profs or {}) do
                if set[recipeID] then
                    out[#out + 1] = { name = member, online = info and info.online or false,
                        zone = info and info.zone, level = info and info.level }
                    break
                end
            end
        end
    end
    table.sort(out, function(a, b)
        if a.online ~= b.online then return a.online end
        return a.name < b.name
    end)
    return out
end

function G.Whisper(name)
    local target = Short(name)
    if not target then return false end
    local d = TB.GuildDirectory
    if d and (not d.Guid(name) or d.Guid(target) ~= d.Guid(name)) then return false end
    if ChatFrame_SendTell then return (pcall(ChatFrame_SendTell, target)) end
    if ChatFrame_OpenChat then return (pcall(ChatFrame_OpenChat, "/w " .. target .. " ")) end
    return false
end

-- Puts the recipe's link into the chat edit box; never sends by itself.
function G.Link(recipe)
    if type(recipe) ~= "table" then return false end
    local link = C_Spell and C_Spell.GetSpellLink and recipe.id and C_Spell.GetSpellLink(recipe.id)
    if not link and recipe.out and TB.ItemLink then link = TB.ItemLink(recipe.out) end
    if not link then return false end
    if ChatFrameUtil and ChatFrameUtil.InsertLink and ChatFrameUtil.InsertLink(link) then return true end
    if ChatFrame_OpenChat then return (pcall(ChatFrame_OpenChat, link)) end
    return false
end

----------------------------------------------------------------------
-- Wiring
----------------------------------------------------------------------
TB.On("CHAT_MSG_ADDON", function(_, ...) G.Receive(...) end)
TB.On("GUILD_ROSTER_UPDATE", function() if not TB.GuildDirectory then G.UpdateRoster() end end)
TB.On("PLAYER_LOGIN", function()
    if C_ChatInfo and C_ChatInfo.RegisterAddonMessagePrefix then pcall(C_ChatInfo.RegisterAddonMessagePrefix, PREFIX) end
    G.ready = true
    C_Timer.After(ROSTER_DELAY, function() -- guild data is not ready right after login
        if C_GuildInfo and C_GuildInfo.GuildRoster then pcall(C_GuildInfo.GuildRoster) end
        Hello() -- members answer with their lists; ours goes out on their H or after a change
        lastPrint = TB.char and TB.char.guildPrint
        local lists, profs = OwnLists()
        if Fingerprint(lists, profs) ~= lastPrint then G.Broadcast() end
    end)
end)
TB.Listen("RECIPES_CHANGED", function()
    if resendQueued or not G.ready then return end
    resendQueued = true
    C_Timer.After(RESEND_DELAY, function()
        resendQueued = false
        local lists, profs = OwnLists()
        if Fingerprint(lists, profs) ~= lastPrint then G.Broadcast() end
    end)
end)
TB.SettingChanged.guildShare = function(on)
    if on and G.ready then G.Broadcast() elseif not on then wipe(queue) end
end

-- Made by Kirchlive  Beta push not for Share or Curseforge
