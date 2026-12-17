-- Passive current-guild imports. No requests, responses, partner relays or chat content.
local T, D = Toolbox, Toolbox.GuildDirectory
local function obj(v) return type(v) == "table" and v or {} end
local function fresh(t)
    return type(t) == "number" and t > GetServerTime() - 2592000 and t <= GetServerTime() + 300
end

-- Keep bounded, guild-scoped transfers. Never publish fragments.
local buffers = {}
local function reserve(key)
    local now, count = GetTime(), 0
    for k, v in pairs(buffers) do
        if now >= v.deadline then buffers[k] = nil else count = count + 1 end
    end
    if count >= 64 and not buffers[key] then return end
    local entry = {deadline = now + 90, parts = {}, count = 0}
    buffers[key] = entry
    return entry
end

local function chunk(key, i, n, data, revision)
    if not i or not n or i < 1 or i > n or n > 80 or #data > 200 then return end
    local b = buffers[key]
    if not b or b.deadline <= GetTime() or revision > b.rev then
        b = reserve(key)
        if not b then return end
        b.rev, b.total = revision, n
    end
    if revision ~= b.rev or n ~= b.total then return end
    if b.parts[i] then
        if b.parts[i] ~= data then buffers[key] = nil end
        return
    end
    b.parts[i], b.count = data, b.count + 1
    if b.count == n then
        buffers[key] = nil
        return table.concat(b.parts)
    end
end

-- WhoCanF protocol 1. Only the matching roster owner can send this record.
D.Listen("WhoCanF", function(text, sender)
    local guid, rev, pos, total, body = text:match("^D%^1%^([^%^]+)%^(%w+)%^(%w+)%^(%w+)%^(.+)$")
    if not guid or guid ~= D.Guid(sender) then return end
    local at = tonumber(rev, 36)
    if not fresh(at) then return end
    local data = chunk("W:" .. D.GuildName() .. ":" .. guid, tonumber(pos, 36), tonumber(total, 36), body, at)
    if not data then return end
    local owner, guild, list = data:match("^([^%^]+)%^[^%^]*%^([^%^]+)%^%w+%^([^%^]*)")
    if guild ~= D.GuildName() or D.Resolve(owner) ~= sender then return end
    local parsed = {}
    for block in list:gmatch("[^~]+") do
        local skill, level, scanned, tokens = block:match("^(%w+):(%w+):%w+:([01]):[^:]*:([^:]*)")
        if not skill then return end
        local line, rank = tonumber(skill, 36), tonumber(level, 36)
        if not line or parsed[line] or not rank or rank > 1000 then return end
        local ids = {}
        if scanned == "1" and tokens ~= "" then
            for token in (tokens .. ","):gmatch("([^,]*),") do
                local raw = token:match("^(%w+)%.%w+$") or token:match("^(%w+)$")
                if not raw or #raw > 7 then return end
                ids[#ids+1] = tonumber(raw, 36)
            end
        end
        parsed[line] = {rank = rank, ids = ids}
    end
    for line, p in pairs(parsed) do
        D.Put("WhoCanForever", sender, line, p.ids, #p.ids > 0, at, p.rank)
    end
end)

D.Scanner("WhoCanForever", function(ctx)
    local db = obj(WhoCanForeverDB)
    if db.schema ~= 1 or obj(WhoCanForever).PROTO ~= "1" then return end
    for i, member in ipairs(ctx.members) do
        local rec = obj(obj(db.chars)[D.Guid(member)])
        if rec.guild == ctx.guild and fresh(rec.rev) and (not rec.name or D.Resolve(rec.name) == member) then
            for line, p in pairs(obj(rec.profs)) do
                if type(p) == "table" then
                    local ids = {}
                    if p.scanned == true then
                        for spell, known in pairs(obj(p.recipes)) do
                            if known == true and type(spell) == "number" then ids[#ids+1] = spell end
                        end
                    end
                    D.Put("WhoCanForever", member, line, ids, #ids > 0, rec.rev, p.rank)
                end
            end
        end
        if i % 25 == 0 then ctx:Yield() end
    end
end)

-- Six least-significant bits per character. Providers use different alphabets.
local function unpackBits(text, alphabet, map)
    local ids = {}
    for i = 1, #text do
        local v = alphabet:find(text:sub(i, i), 1, true)
        if not v then return end
        v = v - 1
        for bit = 1, 6 do
            if v % 2 == 1 then
                local spell = map[(i - 1) * 6 + bit]
                if spell then ids[#ids+1] = spell end
            end
            v = math.floor(v / 2)
        end
    end
    return ids
end

-- ForeverGuild+ protocol 4, append-only catalogue 1. Derive bit positions
-- from Toolbox's own sorted catalogue, including disabled IDs as placeholders.
-- A changed order disables that line's bitmap. Explicit extra IDs still work.
local fingerprints = {
    [129]=201836273, [164]=198246463, [165]=1175150516, [171]=358655149,
    [185]=278755644, [186]=1474731336, [197]=567708661, [202]=1411072780, [333]=1898041728,
}
local maps = {}
local function fgMap(line)
    if not fingerprints[line] then return end
    if maps[line] == nil then
        local ids = line == 165 and {461692} or {}
        for id, entry in pairs(T.CATALOG) do
            if entry.line == line and id ~= 818 and id ~= 1294289 and id ~= 1328948
                and (id < 1277779 or id > 1277784) then ids[#ids+1] = id end
        end
        table.sort(ids)
        local hash = 0
        for _, id in ipairs(ids) do hash = (hash * 31 + id) % 2147483647 end
        maps[line] = hash == fingerprints[line] and ids or false
    end
    return maps[line]
end

local function sheet(owner, line, at, rank, bits, extra)
    if not fresh(at) or not line or not rank or rank < 1 or rank > 1000 then return end
    if type(bits) ~= "string" or #bits > 256 then return end
    local map = bits ~= "" and fgMap(line)
    local ids = unpackBits(bits, "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+/", map or {})
    if not ids then return end
    for _, id in ipairs(extra) do ids[#ids+1] = id end
    D.Put("ForeverGuild+", owner, line, ids, map and #ids > 0 or false, at, rank)
end

D.Listen("ForeverGuild", function(text, sender)
    local payload = text:match("^4;C;(.+)$")
    if not payload then
        local key, pos, total, data = text:match("^4;K;(%d+);(%d+);(%d+);C;(.+)$")
        if not key then return end
        payload = chunk("F:" .. D.GuildName() .. ":" .. D.Guid(sender) .. ":" .. key, tonumber(pos), tonumber(total), data, 1)
    end
    if not payload then return end
    for row in payload:gmatch("[^%^]+") do
        local stamp, who, skill, rank, bits, extra = row:match("^S,(%d+),([^,]+),(%d+),(%d+),%d+,([^,]*),([%d~]*),[^,]*$")
        if stamp and D.Resolve(who) == sender then
            local ids = {}
            for id in extra:gmatch("%d+") do ids[#ids+1] = tonumber(id) end
            sheet(sender, tonumber(skill), tonumber(stamp), tonumber(rank), bits == "-" and "" or bits, ids)
        end
    end
end)

D.Scanner("ForeverGuild+", function(ctx)
    local db = obj(ForeverGuildDB)
    local key = obj(obj(db.characters)[UnitGUID("player")]).guildKey
    if type(key) ~= "string" or key:match("^[^/]+/(.+)$") ~= ctx.guild then return end
    local items = obj(obj(db.cache)[key]).shared
    local i = 0
    for k, v in pairs(obj(items)) do
        if type(k) == "string" and type(v) == "table" and not v.removed then
            local who, line = k:match("^S:(.+):(%d+)$")
            local member = who and D.Resolve(who)
            if member and D.Resolve(v.by) == member and tonumber(line) == v.prof then
                sheet(member, v.prof, v.t, v.skill, v.scanned and v.known or "", v.scanned and obj(v.extra) or {})
            end
        end
        i = i + 1
        if i % 25 == 0 then ctx:Yield() end
    end
end)

-- GuildUnionChat publishes individual WU profession records on its bulk
-- prefix. Only the matching local catalogue can disambiguate its bitmap.
local unionMaps = {}
local function unionMap(hu, line)
    if unionMaps[line] then return unionMaps[line] end
    if hu.PREFIX ~= "HU20" or type(hu.PackHash) ~= "function" then return end
    local rows, names, map = {}, {}, {}
    for _, kind in ipairs({"i", "s"}) do
        local src = obj(kind == "i" and hu.CRAFT_ITEMS or hu.CRAFT_SPELLS)[line]
        if type(src) == "table" then
            if #src > 1032 or #src % 2 ~= 0 then return end
            for i = 1, #src, 2 do
                local id, rank = src[i], src[i+1]
                if type(id) ~= "number" or type(rank) ~= "number" then return end
                rows[#rows+1] = {id=id, rank=rank, kind=kind}
            end
        end
    end
    if #rows == 0 then return end
    table.sort(rows, function(a, b)
        if a.rank ~= b.rank then return a.rank < b.rank end
        if a.kind ~= b.kind then return a.kind < b.kind end
        return a.id < b.id
    end)
    for i, row in ipairs(rows) do
        names[i] = i .. row.kind .. row.id
        map[i] = row.kind == "s" and row.id or D.SpellForItem(row.id, line)
    end
    local ok, digest = pcall(hu.PackHash, names)
    if not ok or type(digest) ~= "string" then return end
    map.hash, map.limit = digest:sub(-3), math.ceil(#rows / 6)
    unionMaps[line] = map
    return map
end

local function unionRecord(owner, line, stamp, data)
    if not owner or not T.PROFESSION_BY_LINE[line] or not fresh(stamp) or type(data) ~= "string" then return end
    local level, hash, bits = data:match("^(%d+),(%w%w%w),([%w+/]*)$")
    local rank = tonumber(level or data:match("^(%d+)$"))
    if not rank or rank < 1 or rank > 450 then return end
    local map = hash and unionMap(obj(GuildUnionInternal), line)
    local ids = {}
    if map and map.hash == hash and #bits <= map.limit then
        ids = unpackBits(bits, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", map)
    end
    D.Put("GuildUnionChat", owner, line, ids, #ids > 0, stamp, rank)
end

D.Listen("HU20B", function(text, sender)
    local tag, line, stamp, data = text:match("^WU~([^~]+)~OF~(%d+)~(%d+)~(.+)$")
    local localTag = obj(GuildUnionInternal).myTag
    if not tag or (localTag and localTag ~= tag) then return end
    unionRecord(sender, tonumber(line), tonumber(stamp), data)
end)

D.Scanner("GuildUnionChat", function(ctx)
    local hu = obj(GuildUnionInternal)
    if not hu.myTag or hu.PREFIX ~= "HU20" then return end
    local store = obj(obj(obj(hu.db).wuStore)[hu.myTag]).OF
    local i = 0
    for _, v in pairs(obj(store)) do
        if type(v) == "table" then unionRecord(D.Resolve(v.n), tonumber(v.k), v.t, v.d) end
        i = i + 1
        if i % 25 == 0 then ctx:Yield() end
    end
end)

-- Guild Forge 1.4.x sends a counted L list with M continuations. Ignore
-- deltas, cooldowns and trainer sightings. @ tokens are output items.
D.Listen("GFORGE2R", function(text, sender)
    local kind, who, skill, data = text:match("^([LM])|([^|]+)|(%w+)|(.+)$")
    if not kind or D.Resolve(who) ~= sender then return end
    local line = tonumber(skill, 36)
    if not T.PROFESSION_BY_LINE[line] then return end
    local key = "G:" .. D.GuildName() .. ":" .. D.Guid(sender) .. ":" .. line
    local b = buffers[key]
    if kind == "L" then
        local count, values = data:match("^(%w+)|(.+)$")
        local n = count and tonumber(count, 36)
        if not n or n < 1 or n > 1024 then buffers[key] = nil return end
        b = reserve(key)
        if not b then return end
        b.total, b.seen, data = n, {}, values
    end
    if not b or b.deadline <= GetTime() then return end
    for token in (data .. ","):gmatch("([^,]*),") do
        local item, digits = token:match("^(@?)([0-9a-z]+)$")
        local id = digits and tonumber(digits, 36)
        if not id or id < 1 or #digits > 7 or b.seen[token] then buffers[key] = nil return end
        b.seen[token], b.count = true, b.count + 1
        if item == "@" then id = D.SpellForItem(id, line) end
        if id then b.parts[#b.parts+1] = id end
    end
    if b.count >= b.total then
        buffers[key] = nil
        if b.count == b.total and #b.parts > 0 then
            D.Put("Guild Forge", sender, line, b.parts, #b.parts == b.total)
        end
    end
end)
