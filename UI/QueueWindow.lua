----------------------------------------------------------------------
-- Toolbox - Detachable crafting queue
-- The CRAFTING QUEUE panel of the craft page moves into its own window when its dot handle is dragged off the main
-- window; dropped on the main window's bottom-right quadrant (or closed with ✕) it goes back. The mechanics live in
-- UI/Detach.lua (shared with the purchase plan); this file names the queue's window, saved key and dock area.
-- Saved: db.window.queueWin = { detached, x, y, w, h }.
----------------------------------------------------------------------
local TB = Toolbox

-- The main window's bottom-right quadrant, compared in screen pixels (frames with different scales).
local function OverDockArea()
    local main = _G.ToolboxFrame
    if not (main and main:IsShown()) then return false end
    local k = main:GetEffectiveScale()
    local left, bottom, w, h = main:GetLeft(), main:GetBottom(), main:GetWidth(), main:GetHeight()
    if not (left and bottom and w and h) then return false end
    local x, y = GetCursorPosition()
    left, bottom, w, h = left * k, bottom * k, w * k, h * k
    return x >= left + w / 2 and x <= left + w and y >= bottom and y <= bottom + h / 2
end

local function CQ() return TB.CraftQueue end
local window = TB.Detach.New({
    name = "ToolboxQueueWindow", savedKey = "queueWin", defaults = { 420, 300 }, min = { 320, 220 }, strata = "HIGH",
    available = function() return CQ() ~= nil and CQ().SetDetached ~= nil end,
    dockArea = OverDockArea,
    setDetached = function(shell) if CQ() and CQ().SetDetached then CQ().SetDetached(shell) end end,
    docked = function() return CQ() ~= nil and CQ().Docked ~= nil and CQ().Docked() end,
    dockHint = function(on) if CQ() and CQ().DockHint then CQ().DockHint(on) end end,
})

TB.QueueWindow = {
    Init = window.Init, Detach = window.Detach, Dock = window.Dock, IsDetached = window.IsDetached,
    Shell = window.Shell, Window = window,
}

-- CraftPage may have built the panel before this file loaded (it calls Init itself when this file came first).
if TB.CraftQueue and TB.CraftQueue.Panel and TB.CraftQueue.Panel() and TB.CraftQueue.Panel().handle then
    TB.QueueWindow.Init(TB.CraftQueue.Panel(), TB.CraftQueue.Panel().handle)
end
