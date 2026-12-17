-- Local evidence from the current roster. Never relay another addon's records.
local T = Toolbox
local D = {}
T.GuildDirectory = D
local listeners, scanners = {}, {}
local context, index, expires, generation, lastScan = nil, nil, nil, 0, nil
local TTL = 30 * 86400
local function Secret(x) return issecretvalue and issecretvalue(x) end
local function External() return T.GetSetting("guildImport") ~= false end
local scanning
local function Changed()
    index = nil
    if scanning then return end
    T.Defer("guild:directory", function() T.Send("GUILD_CHANGED") end)
end

function D.GuildName() return context and context.guild end
function D.Resolve(name)
    if not context or Secret(name) or type(name) ~= "string" then return end
    local lower = name:lower()
    local member = context.names[lower]
    if member == nil then
        local short = context.shorts[lower:match("^[^-]+")]
        -- Forever returns bare roster names even for realm-qualified senders.
        if short and (not lower:find("-",1,true) or not short:find("-",1,true)) then member = short end
    end
    if member then return member end
end
function D.Guid(name)
    local full = D.Resolve(name)
    return full and context.byName[full].guid or nil
end
function D.Profession(id)
    local entry = T.CATALOG and T.CATALOG[id]
    if entry and not entry.sod and T.PROFESSION_BY_LINE[entry.line] then return entry.line end
end
local outputs
function D.SpellForItem(item, line)
    if not item then return end
    if not outputs then
        outputs = {}
        for id, entry in pairs(T.CATALOG) do
            if entry.out and D.Profession(id) then
                local list = outputs[entry.out] or {}
                outputs[entry.out] = list
                list[#list+1] = id
            end
        end
    end
    local found
    for _, id in ipairs(outputs[item] or {}) do
        if not line or line == D.Profession(id) then
            if found then return end
            found = id
        end
    end
    return found
end

function D.Listen(prefix, fn) listeners[prefix] = fn end
function D.Scanner(source, fn) scanners[source] = fn end

-- A complete snapshot only replaces the same provider's previous snapshot.
-- Never turn an unsupported recipe list into an empty full scan.
function D.Put(source, name, skill, ids, complete, timestamp, rank)
    if source ~= "Toolbox" and not External() then return false end
    local guid = D.Guid(name)
    local p = T.PROFESSION_BY_LINE[skill] or T.PROFESSION_BY_KEY[skill]
    if not guid or not p or not p.line or type(ids) ~= "table" or #ids > 4096 then return false end
    local now = GetServerTime()
    if timestamp ~= nil and not tonumber(timestamp) then return false end
    local at = tonumber(timestamp) or now
    if at ~= at or at <= now - TTL or at > now + 300 then return false end
    local valid = {}
    for _, id in ipairs(ids) do
        if type(id) == "number" and D.Profession(id) == p.line then valid[id] = true end
    end
    if #ids > 0 and not next(valid) then return false end
    local records = context.records
    local member = records[guid] or {}
    local sources = member[p.key] or {}
    local old = sources[source]
    local hint = #ids == 0 and not complete
    if old and not hint and (old.scan or 0) > at then return false end
    if old and hint and old.at > at then return false end
    if old and not complete and old.at > now - TTL then
        for id, seen in pairs(old.spells) do
            local recorded = seen == true and (old.scan or old.at) or seen
            if not valid[id] and recorded > now - TTL then
                valid[id] = recorded
            end
        end
    end
    records[guid], member[p.key] = member, sources
    local level = tonumber(rank)
    local current = level and level > 0 and level <= 1000 and math.floor(level) or nil
    if old and (not current or old.at > at) then current=old.rank end
    sources[source] = { at = math.max(at,old and old.at or 0), spells = valid, rank = current,
        scan = not hint and at or old and old.scan }
    Changed()
    return true
end

function D.Receive(prefix, text, channel, sender)
    if not context or not External() or Secret(prefix) or Secret(text) or Secret(channel) or Secret(sender) then return end
    if channel ~= "GUILD" or type(text) ~= "string" or #text > 255 then return end
    local fn = listeners[prefix]
    if not fn then return end
    local full = D.Resolve(sender)
    if full then T.SafeCall(fn, text, full, channel) end
end

-- Cache readers share one time-sliced worker. Dropping the roster cancels it.
local worker
function D.Scan()
    if not context or not External() or scanning then return end
    scanning = true
    local ctx, token = context, generation
    lastScan = GetTime()
    local jobs, started = {}, 0
    function ctx:Yield()
        if not debugprofilestop or debugprofilestop()-started >= 2 then coroutine.yield() end
    end
    for _, fn in pairs(scanners) do jobs[#jobs+1] = fn end
    local function step()
        if token ~= generation or not External() then return end
        if not worker then
            local fn = table.remove(jobs)
            if not fn then scanning=nil Changed() return end
            worker = coroutine.create(fn)
        end
        started = debugprofilestop and debugprofilestop() or 0
        local ok = coroutine.resume(worker, ctx)
        if not ok or coroutine.status(worker) == "dead" then
            if not ok then ctx.failed = (ctx.failed or 0) + 1 end
            worker = nil
        end
        if worker or #jobs > 0 then C_Timer.After(0, step) else scanning=nil Changed() end
    end
    step()
end

local function Scope()
    if not (IsInGuild and IsInGuild() and GetGuildInfo) then return end
    local guild = GetGuildInfo("player")
    if Secret(guild) or not guild or guild == "" then return end
    local club = C_Club and C_Club.GetGuildClubId and C_Club.GetGuildClubId()
    local mode = C_GameRules and C_GameRules.GetActiveGameMode and C_GameRules.GetActiveGameMode()
    local scope = table.concat({WOW_PROJECT_ID or 0, mode or 0, GetRealmName() or "",
        UnitFactionGroup("player") or "", club or 0, guild}, "|")
    return scope, guild
end

local function Bind(map, key, name)
    if map[key] == nil then map[key] = name elseif map[key] ~= name then map[key] = false end
end

function D.Update(force)
    if not T.loaded or not T.db or not T.db.guildDirectory then return end
    local scope, guild = Scope()
    if context and context.scope ~= scope then
        context, worker, lastScan, scanning = nil, nil, nil, nil
        generation = generation + 1
        Changed()
    end
    if not scope or not GetNumGuildMembers or not GetGuildRosterInfo then return end
    local n = GetNumGuildMembers() or 0
    if n == 0 then return end
    local changed = not context or #context.members ~= n
    local names, shorts, members, byName, roster = {}, {}, {}, {}, {}
    for i=1,n do
        local name, _, _, level, _, zone, _, _, online, _, _, _, _, _, _, _, guid = GetGuildRosterInfo(i)
        if not Secret(name) and not Secret(guid) and type(name)=="string" and type(guid)=="string" and guid~="" then
            local info = {name=name, guid=guid, level=not Secret(level) and level or nil,
                zone=not Secret(zone) and zone or nil, online=not Secret(online) and online==true}
            local old = context and context.roster[guid]
            if not old or old.online ~= info.online or old.zone ~= info.zone or old.name ~= name or old.level ~= info.level then changed=true end
            roster[guid], byName[name] = info, info
            members[#members+1] = name
            Bind(names, name:lower(), name)
            Bind(shorts, name:match("^[^-]+"):lower(), name)
        end
    end
    if #members == 0 then return end
    local scan = force or not lastScan or GetTime()-lastScan > 90
    if not changed and not scan and #members==n then return end
    local records = T.db.guildDirectory[scope] or {}
    T.db.guildDirectory[scope] = records
    if #members == n then
        local cutoff = GetServerTime()-TTL
        for guid, data in pairs(records) do
            if not roster[guid] then
                records[guid] = nil
            elseif scan then
                for prof, sources in pairs(data) do
                    for source, book in pairs(sources) do
                        if book.at <= cutoff then sources[source]=nil end
                    end
                    if not next(sources) then data[prof]=nil end
                end
                if not next(data) then records[guid]=nil end
            end
        end
    end
    context = context or {guild=guild, scope=scope, records=records}
    context.names, context.shorts, context.members, context.byName, context.roster = names, shorts, members, byName, roster
    -- Upgrade a legacy name-keyed TBXR list only once, on a complete roster.
    local legacy = T.db.guild and T.db.guild[guild]
    if legacy and #members == n then
        for name, old in pairs(legacy) do
            if D.Guid(name) and old.t then
                for key, set in pairs(old.profs or {}) do
                    local ids = {}
                    for id in pairs(set) do ids[#ids+1]=id end
                    D.Put("Toolbox",name,key,ids,true,old.t)
                end
            end
        end
        T.db.guild[guild]=nil
    end
    if scan then D.Scan() end
    Changed()
end

function D.NativeList(name, listed)
    local guid = D.Guid(name)
    local member = guid and context.records[guid]
    for key, sources in pairs(member or {}) do
        if not listed[key] and sources.Toolbox then sources.Toolbox = nil Changed() end
    end
end

local function Before(a,b)
    if a.online ~= b.online then return a.online end
    return a.name < b.name
end

-- Keep only GUID references per spell. Resolve detailed provenance lazily
-- when the recipe is selected, rather than copying all source strings.
local function Index()
    local now = GetServerTime()
    if index and now < expires then return index end
    index, expires = { spells={}, professions={}, people={} }, now + TTL
    if not context then return index end
    local allow = External()
    for guid, info in pairs(context.roster) do
        local alt = T.db.alts[guid]
        local function add(key, source, set, at, rank, scan)
            local p = T.PROFESSION_BY_KEY[key]
            if not p or not p.line or (at and at + TTL <= now) then return end
            if at then expires = math.min(expires, at+TTL) end
            local prof = index.professions[key] or {}
            index.professions[key] = prof
            local who = prof[guid] or {name=info.name, guid=guid, online=info.online, level=info.level,
                zone=info.zone, sources={}, count=0, prof=key}
            prof[guid], index.people[guid] = who, true
            who.sources[source] = {set=set, at=at, rank=rank, scan=scan}
            for id, seen in pairs(set) do
                local stamp = seen == true and (scan or at) or seen
                if D.Profession(id) == p.line and (type(stamp)~="number" or stamp+TTL > now) then
                    if type(stamp) == "number" then expires=math.min(expires,stamp+TTL) end
                    local owners = index.spells[id] or {count=0, online=0, members={}}
                    index.spells[id] = owners
                    if not owners.members[guid] then
                        owners.members[guid] = who
                        owners.count = owners.count+1
                        if info.online then owners.online=owners.online+1 end
                        who.count = who.count+1
                    end
                end
            end
        end
        for key, sources in pairs(context.records[guid] or {}) do
            for source, data in pairs(sources) do
                if source == "Toolbox" or allow then add(key, source, data.spells, data.at, data.rank, data.scan) end
            end
        end
        for key, set in pairs(alt and alt.profs or {}) do add(key,"Toolbox (local)",set) end
    end
    return index
end

local function Detail(who,id)
    local names, at, rank = {}, 0, nil
    for source, data in pairs(who.sources) do
        local seen = id and data.set[id]
        local stamp = type(seen)=="number" and seen or (id and data.scan or data.at)
        if not id or (seen and (not stamp or stamp+TTL>GetServerTime())) then
            names[#names+1] = source
            if stamp and stamp>at then at=stamp end
            if data.rank then rank=math.max(rank or 0,data.rank) end
        end
    end
    table.sort(names)
    return {name=who.name, online=who.online, zone=who.zone, level=who.level, prof=who.prof, count=who.count,
        source=table.concat(names," + "), at=at, rank=rank, mine=who.guid==T.CharID()}
end

function D.Knowers(id, others)
    local hit, out = Index().spells[id], {}
    for guid, who in pairs(hit and hit.members or {}) do
        if not others or guid ~= T.CharID() then out[#out+1]=Detail(who,id) end
    end
    table.sort(out,Before)
    return out
end

local catalog = {}
local function Catalog(key)
    if not catalog[key] then
        local list = {}
        local faction = ({Alliance=1,Horde=2})[UnitFactionGroup("player")]
        for id, entry in pairs(T.CATALOG) do
            local line = D.Profession(id)
            local p = line and T.PROFESSION_BY_LINE[line]
            if p and (not entry.fa or not faction or entry.fa==faction) and (key=="FAVORITES" or p.key==key) then
                list[#list+1] = {id=id, prof=p.key, out=entry.out}
            end
        end
        catalog[key] = list
    end
    return catalog[key]
end

local function Match(name,q)
    return name and name:lower():find(q,1,true)
end

function D.Rows(key, query, mode)
    local data, rows, members = Index(), {}, {}
    local q = (query or ""):lower():match("^%s*(.-)%s*$")
    local people, known, online, total = {}, 0, 0, 0
    for prof, group in pairs(data.professions) do
        if key=="FAVORITES" or prof==key then
            for guid, who in pairs(group) do
                people[guid]=true
                if (mode~="ONLINE" or who.online) and (q=="" or Match(who.name,q) or Match(T.ProfessionName(prof),q)) then
                    members[#members+1]=Detail(who)
                end
            end
        end
    end
    table.sort(members,Before)
    local list = Catalog(key)
    for _, r in ipairs(list) do
        local hit = data.spells[r.id]
        if hit then known=known+1 end
        if (mode=="ALL" or (mode=="GAPS" and not hit) or (mode=="KNOWN" and hit) or (mode=="ONLINE" and hit and hit.online>0)) then
            local name = C_Spell.GetSpellName(r.id) or string.format(T.L["Recipe %d"],r.id)
            local matched = q=="" or Match(name,q) or tostring(r.id)==q or tostring(r.out or "")==q
            if not matched and hit then
                for _, who in pairs(hit.members) do if Match(who.name,q) then matched=true break end end
            end
            if matched then rows[#rows+1]={id=r.id, name=name, prof=r.prof, out=r.out, learned=false,
                count=hit and hit.count or 0, online=hit and hit.online or 0} end
        end
    end
    T.Recipes.SortDefault(rows)
    for guid in pairs(people) do
        total=total+1
        if context.roster[guid].online then online=online+1 end
    end
    return rows,members,{covered=known, total=#list, people=total, online=online, roster=context and #context.members or 0}
end

local function Refresh()
    T.Defer("guild:roster", D.Update)
end
T.Listen("LOGIN",function()
    if C_ChatInfo and C_ChatInfo.RegisterAddonMessagePrefix then
        for prefix in pairs(listeners) do pcall(C_ChatInfo.RegisterAddonMessagePrefix,prefix) end
    end
    Refresh()
end)
T.On("PLAYER_GUILD_UPDATE",Refresh)
T.On("GUILD_ROSTER_UPDATE",Refresh)
T.On("CHAT_MSG_ADDON",function(_,...) D.Receive(...) end)
T.Listen("RECIPES_CHANGED",Changed)
T.SettingChanged.guildImport=function(on)
    generation,worker,scanning=generation+1,nil,nil
    Changed()
    if on then D.Update(true) end
end
