-- Guild craft evidence. Read only current guild records and public guild-channel
-- broadcasts. The directory validates senders and partitions stored evidence.
local TB, D = Toolbox, Toolbox.GuildDirectory

local function Line(name)
    for _, prof in ipairs(TB.PROFESSIONS) do
        if name == prof.name or name == TB.ProfessionName(prof.key) then return prof.line end
    end
end

local function Record(t)
    return type(t) == "table" and t or {}
end

-- Bound outstanding work per protocol. A replacement header occupies
-- the same slot and expired transfers can never complete.
local function Reserve(pool, key, ttl)
    local now, count = GetTime(), 0
    for k, entry in pairs(pool) do
        if entry.expires < now then pool[k] = nil else count = count + 1 end
    end
    if count >= 64 and not pool[key] then return end
    local entry = { expires = now + ttl, parts = {} }
    pool[key] = entry
    return entry
end

-- OneForAll 6.1+ uses a counted, per-profession transfer. The generation and
-- chunk numbers are independent. Never combine partial generations or use
-- the public search channel as evidence of ownership.
local ofa = {}
D.Listen("OFAPR", function(text, sender)
    local mode, name, part, token, body = text:match("^([BD])\t([^\t]+)\t#(%d+)%.(%w+)(.*)$")
    if not mode or #token > 16 then return end
    local n, line = tonumber(part), Line(name)
    if not line or n < 1 or n > 64 then return end
    local key = D.GuildName() .. "\t" .. D.Guid(sender) .. "\t" .. line
    if mode == "B" then
        if body ~= "" then return end
        local state = Reserve(ofa, key, 30)
        if state then state.token, state.count, state.received, state.ids = token, n, 0, {} end
        return
    end
    local state = ofa[key]
    if not state or state.expires < GetTime() or state.token ~= token or n > state.count then return end
    if state.parts[n] == body then return end
    if state.parts[n] or not body:match("^,[%w,]+$") or body:find(",,") or body:sub(-1) == "," then
        ofa[key] = nil
        return
    end
    for code in body:gmatch("[^,]+") do
        local id = tonumber(code, 36)
        if #code > 7 or not id or id < 1 or #state.ids >= 1500 then ofa[key] = nil return end
        if D.Profession(id) == line then state.ids[#state.ids + 1] = id end
    end
    state.parts[n], state.received = body, state.received + 1
    if state.received == state.count then
        ofa[key] = nil
        if #state.ids > 0 then D.Put("OneForAll", sender, line, state.ids, true) end
    end
end)

D.Scanner("OneForAll", function(ctx)
    local records = Record(Record(Record(OneForAllDB).guildRecipes)[ctx.guild])
    local n = 0
    for name, book in pairs(records) do
        n = n + 1
        if n % 25 == 0 then ctx:Yield() end
        if type(name) == "string" and type(book) == "table" and type(book.t) == "number" and D.Resolve(name) then
            for profession, spells in pairs(book) do
                local line = type(spells) == "table" and Line(profession)
                if line then
                    local ids = {}
                    for id, known in pairs(spells) do
                        if known == true and type(id) == "number" and D.Profession(id) == line then ids[#ids + 1] = id end
                    end
                    -- The saved format also holds merged data from old senders.
                    if #ids > 0 then D.Put("OneForAll", name, line, ids, false, book.t) end
                end
            end
        end
    end
end)

-- GuildOS has a scoped, validated index. Never read the stale fallback list
-- retained by its UI while a newly announced list is still in transit.
D.Scanner("GuildOS", function(ctx)
    local os = GuildOS
    if type(os) ~= "table" or os.dbGuildName ~= ctx.guild or not os.IsOnGuildDB or not os:IsOnGuildDB()
        or not os.KeyOfRosterName then return end
    local index = Record(Record(os.db).professions)
    for n, name in ipairs(ctx.members) do
        if n % 25 == 0 then ctx:Yield() end
        local book = index[os:KeyOfRosterName(name)]
        if type(book) == "table" and (book.src == "native" or book.src == "addon") and type(book.ts) == "number" then
            for line, p in pairs(Record(book.profs)) do
                if type(line) == "number" and type(p) == "table" then
                    local ids = {}
                    if book.src == "addon" and type(p.recipes) == "table" then
                        for _, list in ipairs({ p.recipes, Record(p.extra) }) do
                            for _, id in ipairs(list) do
                                if type(id) == "number" and D.Profession(id) == line then ids[#ids + 1] = id end
                            end
                        end
                    end
                    D.Put("GuildOS", name, line, ids, #ids > 0, book.ts, p.rank)
                end
            end
        end
    end
end)

-- GuildY partitions identical guild names by ruleset. Never guess a matching
-- realm by prefix. Its note and relay records lack direct recipe evidence.
local function GuildyScope()
    local rules, flags = C_GameRules, Enum and Enum.GameRule or {}
    if rules then
        local function Active(id) return id and rules.IsGameRuleActive and rules.IsGameRuleActive(id) end
        if (rules.IsHardcoreActive and rules.IsHardcoreActive()) or Active(flags.HardcoreRuleset) then return "Hardcore" end
        if flags.PvPRuleset or flags.RPRuleset then
            local rp, pvp = Active(flags.RPRuleset), Active(flags.PvPRuleset)
            return rp and (pvp and "RPPvP" or "RP") or (pvp and "PvP" or "PvE")
        end
    end
    local realm = GetNormalizedRealmName and GetNormalizedRealmName()
    if not realm or realm == "" then realm = (GetRealmName() or ""):gsub("[%s%-]", "") end
    if realm ~= "" then return realm end
end

local function GuildyBook(name, profs, cleared, direct)
    for line, rec in pairs(Record(profs)) do
        if type(rec) == "table" and tonumber(line) and type(rec.ts) == "number"
            and rec.ts > (tonumber(cleared) or 0)
            and (rec.src == "self" or rec.src == "scan" or (not direct and rec.src == "link")) then
            local ids = {}
            for _, id in ipairs(Record(rec.recipes)) do
                if type(id) == "number" and D.Profession(id) == tonumber(line) then ids[#ids + 1] = id end
            end
            D.Put("GuildY", name, tonumber(line), ids, #ids > 0, rec.ts, rec.rank)
        end
    end
end

D.Scanner("GuildY", function(ctx)
    if Record(GuildyDB).version ~= 1 then return end
    local suffix = GuildyScope()
    local group = suffix and Record(GuildyDB.guilds)[ctx.guild .. "@" .. suffix]
    if Record(group).profsVersion ~= 2 then return end
    local n = 0
    for _, m in pairs(Record(group.members)) do
        n = n + 1
        if n % 25 == 0 then ctx:Yield() end
        if type(m) == "table" and type(m.name) == "string" and D.Resolve(m.name) then
            GuildyBook(m.name, m.profs, m.profsCleared)
        end
    end
end)

-- GuildY v1. A direct PROF book is sent as JSON in raw DEFLATE, with
-- NUL and byte 1 escaped on the addon channel. Ignore relayed books.
local guildy, escapes = {}, { ["\2"] = "\0", ["\3"] = "\1" }
D.Listen("GUILDY", function(text, sender)
    local api = C_EncodingUtil
    local method = Enum and Enum.CompressionMethod and Enum.CompressionMethod.Deflate
    if not (api and api.DeserializeJSON and api.DecompressString and method) then return end
    local seq, i, n, data = text:match("^~(%w+):(%d+)/(%d+):(.+)$")
    if not seq or #seq > 16 then return end
    i, n = tonumber(i), tonumber(n)
    if i < 1 or i > n or n > 13 then return end
    local key = D.GuildName() .. "\t" .. D.Guid(sender) .. "\t" .. seq
    local transfer = guildy[key]
    if not transfer or transfer.expires < GetTime() then
        transfer = Reserve(guildy, key, 60)
        if not transfer then return end
        transfer.total, transfer.count = n, 0
    end
    if transfer.total ~= n or transfer.parts[i] then return end
    transfer.parts[i], transfer.count = data, transfer.count + 1
    if transfer.count ~= n then return end
    guildy[key] = nil
    local body = table.concat(transfer.parts)
    if #body > 3072 then return end
    local raw = body:gsub("\1([\2\3])", escapes)
    local ok, json = pcall(api.DecompressString, raw, method)
    if not ok or type(json) ~= "string" or #json > 24576 then return end
    local valid, msg = pcall(api.DeserializeJSON, json)
    if not valid or type(msg) ~= "table" or msg.p ~= 1 or msg.t ~= "PROF" then return end
    if type(msg.d) == "table" and D.Resolve(msg.d.m) == sender then GuildyBook(sender, msg.d.p, 0, true) end
end)

-- KinFolkC (community, v1) is distinct from officer sync. Only plain,
-- length-framed data, bounded by the protocol's 400 parts of 240 bytes.
local function CommunityPacket(raw)
    local pos, left = 1, 20000
    local function read(depth)
        left = left - 1
        assert(left >= 0 and depth <= 12)
        local token = raw:sub(pos, pos)
        pos = pos + 1
        if token == "{" then
            local fields = {}
            while raw:sub(pos, pos) ~= "}" do
                local k = read(depth + 1)
                assert((type(k) == "string" or type(k) == "number") and fields[k] == nil)
                fields[k] = read(depth + 1)
            end
            pos = pos + 1
            return fields
        elseif token == "s" then
            local length, first = raw:match("^(%d+):()", pos)
            pos = first + tonumber(length)
            assert(pos <= #raw + 1)
            return raw:sub(first, pos - 1)
        elseif token == "n" then
            local encoded, first = raw:match("^([%d.+%-eE]+);()", pos)
            pos = first
            local number = tonumber(encoded)
            assert(number and math.abs(number) < math.huge)
            return number
        end
        assert(token == "T" or token == "F")
        return token == "T"
    end
    local message = read(0)
    if pos == #raw + 1 and type(message) == "table" and message.v == 1 then return message end
end

local function Community(sender, packet)
    if type(packet.g) ~= "string" or packet.g:lower() ~= D.GuildName():lower() then return end
    if packet.t == "profs" then
        for i, value in ipairs(Record(packet.list)) do
            if i > 12 then break end
            if type(value) == "string" then
                local name, rank = value:match("^([^:;]+):(%d*)$")
                local line = Line(name)
                if line then D.Put("KinFolk", sender, line, {}, false, nil, rank) end
            end
        end
        return
    end
    if packet.t ~= "craft" or type(packet.recipes) ~= "table" or #packet.recipes > 600 then return end
    local line, age = Line(packet.prof), packet.age or 0
    if not line or type(age) ~= "number" or age < 0 then return end
    local ids, details = {}, Record(packet.det)
    -- Names alone are ambiguous. A supplied spell or unique output must
    -- belong to this profession. KinFolk craft scans can be cumulative.
    for _, name in ipairs(packet.recipes) do
        local detail = Record(details[name])
        local spell = detail.s or (type(detail.o) == "number" and D.SpellForItem(detail.o, line))
        if type(spell) == "number" and D.Profession(spell) == line then ids[#ids + 1] = spell end
    end
    if #packet.recipes > 0 then D.Put("KinFolk", sender, line, ids, false, GetServerTime() - age, packet.skill) end
end

local pending = {}
D.Listen("KinFolkC", function(text, sender)
    if not (C_EncodingUtil and C_EncodingUtil.DecodeBase64) then return end
    local id, i, n, data = text:match("^(%d+):(%d+):(%d+):([%w+/=]+)$")
    if not id or #id > 4 or #data > 240 then return end
    i, n = tonumber(i), tonumber(n)
    if i < 1 or i > n or n > 400 then return end
    local guid = D.Guid(sender)
    -- One sequential community stream per guild member.
    local buf = pending[guid]
    if i == 1 then
        buf = Reserve(pending, guid, n * 2 + 20)
        if buf then buf.guild, buf.id, buf.n = D.GuildName(), id, n end
    end
    if not buf or buf.expires < GetTime() or buf.n ~= n or buf.id ~= id or buf.guild ~= D.GuildName() or i ~= #buf.parts + 1 then return end
    buf.parts[i] = data
    if i == n then
        pending[guid] = nil
        local ok, raw = pcall(C_EncodingUtil.DecodeBase64, table.concat(buf.parts))
        if ok and type(raw) == "string" and #raw <= 72000 then
            local parsed, msg = pcall(CommunityPacket, raw)
            if parsed and msg then Community(sender, msg) end
        end
    end
end)
