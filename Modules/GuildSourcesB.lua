-- Read-only adapters for observed guild broadcasts and locally available guild data.
-- Directory resolves roster identities, enforces freshness and filters unsupported spells.
local D = Toolbox.GuildDirectory
local PM, UPM, RR, GCS = "Profession Master", "Ultimate Profession Master", "Recipe Registry", "GuildCraftSync"
local lines = {
    Alchemy = 171, Blacksmithing = 164, Cooking = 185, Enchanting = 333, Engineering = 202,
    ["First Aid"] = 129, Fishing = 356, Herbalism = 182, Leatherworking = 165, Mining = 186,
    Skinning = 393, Tailoring = 197,
}

local function Map(value)
    if type(value) == "table" then return value end
end

local function Budget(ctx)
    local n = 0
    return function()
        n = n + 1
        if n == 25 then n = 0 ctx:Yield() end
    end
end

local function Stamp(value)
    return type(value) == "number" and value > 0 and value <= GetServerTime() + 300 and value or nil
end

local function Add(ids, line, spell)
    if type(spell) == "number" and D.Profession(spell) == line then ids[#ids + 1] = spell end
end

-- Profession Master 7.3.10. S is a batch of newly learned spells, never a full scan.
local escapes = { ["\2"] = "\0", ["\3"] = "\1" }
D.Listen("Pm6", function(text, sender)
    if text:sub(1, 1) == "!" then
        local inflate = C_EncodingUtil and C_EncodingUtil.DecompressString
        local method = Enum and Enum.CompressionMethod and Enum.CompressionMethod.Deflate
        if not inflate or not method or #text > 255 then return end
        local raw = text:sub(2):gsub("\1([\2\3])", escapes)
        local ok, value = pcall(inflate, raw, method)
        if not ok or type(value) ~= "string" or #value > 512 then return end
        text = value
    end
    local line, owner, batch = text:match("^S:(%d+):[^:]+:([^:]+):([%d,]+)$")
    if not line or D.Resolve(owner) ~= sender then return end
    local ids = {}
    line = tonumber(line)
    for token in batch:gmatch("%d+") do Add(ids, line, tonumber(token)) end
    if #ids > 0 then D.Put(PM, sender, line, ids, false) end
end)

D.Scanner(PM, function(ctx)
    local tick = Budget(ctx)
    if not Map(PM_Data) then return end
    -- Forever's normalized regional realm can differ from GetRealmName().
    -- Require this character in the node's own guild members and match its faction.
    local faction = UnitFactionGroup("player")
    if not faction then return end
    local suffix = faction == "Horde" and "-H" or "-A"
    local me = UnitName("player")
    if UnitNameUnmodified then
        local first, last = UnitNameUnmodified("player")
        if first and last and last ~= "" then me = first .. " " .. last end
    end
    for key, node in pairs(PM_Data) do
        local guild = Map(node) and Map(node.guilds) and Map(node.guilds[ctx.guild])
        local realm = type(key) == "string" and key:sub(1, -3)
        if realm and key:sub(-2) == suffix and guild and Map(guild.ownMembers) and me
            and (guild.ownMembers[me .. "-" .. realm] or guild.ownMembers[me])
            and Map(guild.members) and Map(node.guildmates) and Map(node.skillTimes) then
            for name in pairs(guild.members) do
                local owner = type(name) == "string" and D.Resolve(name)
                local times = owner and Map(node.skillTimes[name])
                if times then
                    for line, spells in pairs(Map(node.guildmates[name]) or {}) do
                        local ts = Stamp(times[line])
                        if ts and type(line) == "number" and Map(spells) then
                            local ids = {}
                            for _, spell in ipairs(spells) do Add(ids, line, spell) tick() end
                            if #ids > 0 then D.Put(PM, owner, line, ids, false, ts) end
                        end
                    end
                end
                tick()
            end
        end
    end
end)

-- UPM uses DeltaSync namespaces, not a TOGPmv3 chat prefix. Join only guild-tagged
-- recipe rows to their owner's profession scan date. API v1 only supplies professions.
D.Scanner(UPM, function(ctx)
    local tick = Budget(ctx)
    local data = Map(TOGPM_GuildDB) and Map(TOGPM_GuildDB.global)
    local ranks = {}
    local api = Map(TOGPM) and Map(TOGPM.API)
    if api and api.VERSION == 1 and api.GetCharacters and api.GetProfessions then
        for _, name in ipairs(api.GetCharacters()) do
            local owner = D.Resolve(name)
            if owner then
                ranks[name] = {}
                for _, prof in ipairs(api.GetProfessions(name)) do
                    if type(prof.skillRank) == "number" and prof.skillRank > 0 then ranks[name][prof.profId] = prof.skillRank end
                end
            end
            tick()
        end
    end
    if not (data and Map(data.lastScan)) then return end
    local tags = Map(data.guildRegistry) or {}
    for line, recipes in pairs(Map(data.recipes) or {}) do
        local members = {}
        for spell, row in pairs(Map(recipes) or {}) do
            if type(spell) == "number" and D.Profession(spell) == line and Map(row) and Map(row.crafters) then
                for name, tag in pairs(row.crafters) do
                    local guild = Map(tags[tag])
                    if tag ~= "personal" and guild and guild.name == ctx.guild and D.Resolve(name) then
                        local ids = members[name] or {}
                        ids[#ids + 1], members[name] = spell, ids
                    end
                    tick()
                end
            end
            tick()
        end
        for name, ids in pairs(members) do
            local ts = Map(data.lastScan[name]) and Stamp(data.lastScan[name][line])
            if ts then
                D.Put(UPM, name, line, ids, true, ts, ranks[name] and ranks[name][line])
                if ranks[name] then ranks[name][line] = nil end
            end
            tick()
        end
    end
    for name, profs in pairs(ranks) do
        local ts = Map(data.lastScan[name]) and Stamp(data.lastScan[name].skills)
        if ts then
            for line, rank in pairs(profs) do D.Put(UPM, name, line, {}, false, ts, rank) end
        end
        tick()
    end
end)

-- GuildCraftSync 1.5.178 uses compact player names. Refuse ambiguous compact
-- keys instead of assigning another character's recipes to a namesake.
local function Compact(name)
    return (name:match("^[^-]+") or ""):gsub("%s+", ""):lower()
end
local codes = { AL=171, BS=164, EN=333, EG=202, LW=165, TA=197, CK=185,
    FA=129, FI=356, MI=186, HB=182, SK=393 }

D.Scanner(GCS, function(ctx)
    local tick = Budget(ctx)
    local data = Map(GuildCraftDB) and Map(GuildCraftDB.global)
    if not (data and Map(data.characters)) then return end
    local byUID = {}
    for _, name in ipairs(ctx.members) do
        local key = Compact(name)
        if byUID[key] == nil then byUID[key] = name else byUID[key] = false end
    end
    for uid, char in pairs(data.characters) do
        local owner = type(uid) == "string" and byUID[Compact(uid)]
        if owner and Map(char) and Map(char.professions) then
            for prof, row in pairs(char.professions) do
                local line, ts = lines[prof], Map(row) and Stamp(row.updated)
                if line and ts and Map(row.recipes) then
                    local ids = {}
                    for _, recipe in ipairs(row.recipes) do
                        Add(ids, line, Map(recipe) and recipe.spellID or recipe)
                        tick()
                    end
                    if #ids > 0 then D.Put(GCS, owner, line, ids, row.count == #ids, ts, row.skill) end
                end
            end
        end
        tick()
    end
end)

-- Recipe Registry Forever stores output item IDs and negative spell IDs.
-- A positive ID can only identify a spell when the catalogue match is unique.
D.Scanner(RR, function(ctx)
    local tick = Budget(ctx)
    local data = Map(RecipeRegistryDB) and Map(RecipeRegistryDB.global)
    local guild = data and Map(data.guilds) and Map(data.guilds[ctx.guild])
    if not (guild and Map(guild.members)) then return end
    for name, char in pairs(guild.members) do
        local owner = type(name) == "string" and D.Resolve(name)
        if owner and Map(char) and Map(char.professions) then
            for prof, row in pairs(char.professions) do
                local line = lines[prof]
                local ts = Map(row) and (Stamp(row.lastUpdatedAt) or Stamp(row.lastScan))
                if line and ts and row.guildStatus == "active" and Map(row.recipes) then
                    local ids = {}
                    for key, known in pairs(row.recipes) do
                        local n = tonumber(key)
                        if known and n then Add(ids, line, n < 0 and -n or D.SpellForItem(n, line)) end
                        tick()
                    end
                    if #ids > 0 or (tonumber(row.skillRank) or 0) > 0 then
                        D.Put(RR, owner, line, ids, #ids > 0, ts, row.skillRank)
                    end
                end
            end
        end
        tick()
    end
end)

-- Short AceComm frames only. Both protocols send the recipe lists directly to
-- peers. A guild-wide manifest proves a profession, never individual spells.
local function Manifest(prefix, decode)
    local parts = {}
    D.Listen(prefix, function(text, sender)
        local op, now = text:byte(), GetTime()
        local piece = parts[sender]
        parts[sender] = nil
        if op == 1 then
            parts[sender] = { start = now, text = text:sub(2), guild = D.GuildName() }
            return
        elseif op == 2 or op == 3 then
            if not piece or piece.guild ~= D.GuildName() or now - piece.start > 8 or #piece.text + #text > 2048 then return end
            piece.text = piece.text .. text:sub(2)
            if op == 2 then parts[sender] = piece return end
            text = piece.text
        end
        decode(text, sender)
    end)
end

Manifest("GCS3", function(text, sender)
    local uid, blob = text:match("^MAN#([^#]+)#%d+#%d+#(.+)$")
    if not uid or Compact(uid) ~= Compact(sender) then return end
    for section in blob:gmatch("[^~]+") do
        local code, skill, updated = (section .. ":"):match("^(%u%u):%d+:(%d+):%d+:%d+:(%d+):")
        local ts = Stamp(tonumber(updated))
        if codes[code] and ts and tonumber(skill) > 0 then D.Put(GCS, sender, codes[code], {}, false, ts, tonumber(skill)) end
    end
end)

-- Optional codecs come from the user's installed addons. Nothing is loaded by Toolbox.
local function ReadHello(text)
    if text:sub(1, 4) == "RR1|" then
        local codec = LibStub("LibDeflate", true)
        if not codec then return end
        local raw = codec:DecodeForWoWAddonChannel(text:sub(5))
        text = raw and codec:DecompressDeflate(raw)
    end
    if type(text) ~= "string" or #text > 8192 or text:sub(1, 2) ~= "^1" then return end
    local serializer = LibStub("AceSerializer-3.0", true)
    if not serializer then return end
    local ok, hello = serializer:Deserialize(text)
    if ok then return Map(hello) end
end

Manifest("RecipeRegistry", function(text, sender)
    if not LibStub then return end
    local ok, hello = pcall(ReadHello, text)
    if not ok or not hello or hello.kind ~= "HELLO" or type(hello.sender) ~= "string"
        or D.Resolve(hello.sender) ~= sender or hello.key ~= hello.sender or not Map(hello.professions) then return end
    for _, prof in ipairs(hello.professions) do
        if lines[prof] then D.Put(RR, sender, lines[prof], {}, false) end
    end
end)
