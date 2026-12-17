----------------------------------------------------------------------
-- Toolbox - Map pins
-- Native user waypoints for source targets and /mappin map x y (percent coordinates).
----------------------------------------------------------------------
local TB = Toolbox
local L = TB.L
local M = {}
TB.MapPins = M

local function Secret(value)
    return value ~= nil and type(issecretvalue) == "function" and issecretvalue(value)
end

local function XY(point)
    if not point then return end
    if type(point.GetXY) == "function" then return point:GetXY() end
    return point.x, point.y
end

local function WorldPosition(map, position)
    if not (C_Map and C_Map.GetWorldPosFromMapPos and map and position) then return end
    local ok, continent, point = pcall(C_Map.GetWorldPosFromMapPos, map, position)
    if not ok or Secret(continent) or not point then return end
    local x, y = XY(point)
    if Secret(x) or Secret(y) then return end
    return continent, x, y
end

local function PlayerPosition()
    if not (C_Map and C_Map.GetBestMapForUnit and C_Map.GetPlayerMapPosition) then return end
    local map = C_Map.GetBestMapForUnit("player")
    if Secret(map) then return end
    local position = C_Map.GetPlayerMapPosition(map, "player")
    if Secret(position) then return end
    return map, position
end

-- Points in visiting order: same continent by world distance (same map included), then same map by map distance
-- when no world position exists, then the rest by label; ties keep the input order.
function M.Order(points)
    local playerMap, playerPosition = PlayerPosition()
    local px, py, playerContinent, wx, wy
    if playerMap and playerPosition then
        px, py = XY(playerPosition)
        if Secret(px) or Secret(py) then px, py = nil, nil end
        playerContinent, wx, wy = WorldPosition(playerMap, playerPosition)
    end
    local list = {}
    for i, point in ipairs(type(points) == "table" and points or {}) do
        local tier, distance = 3, 0
        if playerContinent and CreateVector2D then
            local continent, x, y = WorldPosition(point.m, CreateVector2D(point.x / 100, point.y / 100))
            if continent == playerContinent then tier, distance = 1, (x - wx) ^ 2 + (y - wy) ^ 2 end
        end
        if tier == 3 and px and point.m == playerMap then
            tier, distance = 2, (point.x / 100 - px) ^ 2 + (point.y / 100 - py) ^ 2
        end
        list[#list + 1] = { point = point, tier = tier, distance = distance, index = i, label = tostring(point.label or "") }
    end
    table.sort(list, function(a, b)
        if a.tier ~= b.tier then return a.tier < b.tier end
        if a.distance ~= b.distance then return a.distance < b.distance end
        if a.label ~= b.label then return a.label < b.label end
        return a.index < b.index
    end)
    local result = {}
    for i, entry in ipairs(list) do result[i] = entry.point end
    return result
end

function M.Nearest(points)
    return M.Order(points)[1]
end

function M.Set(map, x, y, title, index, count)
    map, x, y = tonumber(map), tonumber(x), tonumber(y)
    if not map or map < 1 or not x or not y or x < 0 or x > 100 or y < 0 or y > 100 then return false end
    if not (C_Map and C_Map.SetUserWaypoint and UiMapPoint and UiMapPoint.CreateFromCoordinates) then return false end
    if C_Map.CanSetUserWaypointOnMap and not C_Map.CanSetUserWaypointOnMap(map) then return false end
    local point = UiMapPoint.CreateFromCoordinates(map, x / 100, y / 100)
    if not point then return false end
    local ok = pcall(C_Map.SetUserWaypoint, point)
    if not ok then return false end
    if C_SuperTrack and C_SuperTrack.SetSuperTrackedUserWaypoint then
        pcall(C_SuperTrack.SetSuperTrackedUserWaypoint, true)
    end
    local opened = false
    if not (InCombatLockdown and InCombatLockdown()) and C_Map.OpenWorldMap then
        opened = pcall(C_Map.OpenWorldMap, map)
    end
    local info = C_Map.GetMapInfo and C_Map.GetMapInfo(map)
    local name = title or (info and info.name) or string.format(L["Map %s"], tostring(map))
    if count and count > 1 then
        TB.Print(string.format(L["Map pin %d/%d: %s (%.1f, %.1f)"], index, count, name, x, y))
    else
        TB.Print(string.format(L["Map pin: %s (%.1f, %.1f)"], name, x, y))
    end
    return true, opened
end

function M.Show(points, title)
    local point = M.Nearest(points)
    if not point then return false end
    return M.Set(point.m, point.x, point.y, title)
end

-- First click on a key: the nearest point; each further click with the same key and points: the next one in the
-- order fixed at the first click, wrapping. Another key or changed points start again at the nearest.
local cycle = {}
function M.Cycle(key, points, title)
    if type(points) ~= "table" or #points == 0 then return false end
    local parts = {}
    for i, point in ipairs(points) do
        parts[i] = string.format("%s@%d:%.2f:%.2f", tostring(point.label), point.m, point.x, point.y)
    end
    local signature = table.concat(parts, "|")
    if cycle.key == key and cycle.signature == signature then
        cycle.index = cycle.index % #cycle.order + 1
    else
        cycle.key, cycle.signature, cycle.order, cycle.index = key, signature, M.Order(points), 1
    end
    local point, count = cycle.order[cycle.index], #cycle.order
    local ok, opened = M.Set(point.m, point.x, point.y, point.label or title, cycle.index, count)
    return ok, opened, point.label, cycle.index, count
end

function M.Command(text)
    local map, x, y = tostring(text or ""):match("^%s*(%d+)%s+(%d+%.?%d*)%s+(%d+%.?%d*)%s*$")
    if not map then
        TB.Print(L["Usage: /mappin mapID x y"])
        return false
    end
    return M.Set(map, x, y)
end

SLASH_TOOLBOX_MAPPIN1 = "/mappin"
SlashCmdList.TOOLBOX_MAPPIN = M.Command
