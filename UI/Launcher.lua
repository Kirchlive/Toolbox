----------------------------------------------------------------------
-- Toolbox - Launcher
-- Every way to open the window: minimap button (drag around the ring), LibDataBroker launcher (when a broker
-- display provides the library), AddOns menu (compartment) and the profession key (P) override. All share one
-- click rule (left = toggle, right = settings) and one tooltip.
----------------------------------------------------------------------
local TB = Toolbox
local L = TB.L
local C = TB.COLORS

local ICON = "Interface\\AddOns\\Toolbox\\Media\\Logo"
local MINIMAP_PADDING = 10

-- Key Bindings > AddOns: "Open or close Toolbox" (Toolbox/Bindings.xml, TOOLBOX_TOGGLE)
BINDING_HEADER_TOOLBOX = TB.TITLE
BINDING_NAME_TOOLBOX_TOGGLE = L["Open or close Toolbox"]

local applied, pending = nil, false -- profession keys the override holds ("" = none), deferred by combat

local function HandleClick(mouseButton)
    if mouseButton == "RightButton" then
        TB.Window.SetTab("SETTINGS")
        TB.Window.Show()
    else
        TB.Window.Toggle()
    end
end

local function TooltipLines(tooltip)
    tooltip:AddLine(TB.TITLE, C.accent[1], C.accent[2], C.accent[3])
    tooltip:AddLine(L["Recipes, crafting queue, shopping lists and leveling guides."], 0.90, 0.92, 0.95)
    tooltip:AddLine(L["Left-click: open or close   Right-click: settings"], 0.72, 0.76, 0.82)
    local key = applied and applied:match("^%S+")
    tooltip:AddLine(key and string.format(L["Also: %s or /tb"], GetBindingText(key)) or L["Also: /tb"],
        C.muted[1], C.muted[2], C.muted[3])
end

----------------------------------------------------------------------
-- Addon compartment (TOC AddonCompartmentFunc*)
----------------------------------------------------------------------
function Toolbox_OnAddonCompartmentClick(_, mouseButton)
    HandleClick(mouseButton)
end

function Toolbox_OnAddonCompartmentEnter(_, menuButton)
    GameTooltip:SetOwner(type(menuButton) == "table" and menuButton or UIParent, "ANCHOR_LEFT")
    TooltipLines(GameTooltip)
    GameTooltip:Show()
end

function Toolbox_OnAddonCompartmentLeave()
    GameTooltip:Hide()
end

----------------------------------------------------------------------
-- Minimap button (named child of Minimap, so button collectors find it)
----------------------------------------------------------------------
local minimapButton

local function PlaceMinimapButton()
    if not (minimapButton and minimapButton:GetParent() == Minimap) then return end -- a collector re-parented it
    local angle = math.rad(tonumber(TB.db.minimapAngle) or 225)
    local radius = (Minimap:GetWidth() or 140) * 0.5 + MINIMAP_PADDING
    minimapButton:ClearAllPoints()
    minimapButton:SetPoint("CENTER", Minimap, "CENTER", math.cos(angle) * radius, math.sin(angle) * radius)
end

local function FollowCursor()
    local mx, my = Minimap:GetCenter()
    if not mx then return end
    local cx, cy = GetCursorPosition()
    local scale = Minimap:GetEffectiveScale() -- cursor in screen pixels, GetCenter in Minimap units
    TB.db.minimapAngle = math.deg(math.atan2(cy / scale - my, cx / scale - mx))
    PlaceMinimapButton()
end

local function ApplyMinimapButton()
    if not minimapButton then return end
    minimapButton:SetShown(TB.GetSetting("minimapButton") and true or false)
    PlaceMinimapButton()
end

local function CreateMinimapButton()
    if minimapButton or not Minimap then return end
    local button = CreateFrame("Button", "ToolboxMinimapButton", Minimap)
    button:SetSize(32, 32)
    button:SetFrameStrata("MEDIUM")
    button:SetFrameLevel(8)
    button:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    button:RegisterForDrag("LeftButton")
    local border = button:CreateTexture(nil, "BACKGROUND")
    border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
    border:SetSize(54, 54)
    border:SetPoint("TOPLEFT")
    local icon = button:CreateTexture(nil, "ARTWORK")
    icon:SetTexture(ICON)
    icon:SetSize(20, 20)
    icon:SetPoint("CENTER")
    local highlight = button:CreateTexture(nil, "HIGHLIGHT")
    highlight:SetTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
    highlight:SetBlendMode("ADD")
    highlight:SetAllPoints()

    local function BeginDrag()
        button.dragged = true
        button:SetScript("OnUpdate", FollowCursor)
    end
    local function EndDrag()
        button:SetScript("OnUpdate", nil)
        FollowCursor()
        C_Timer.After(0, function() button.dragged = nil end) -- the click after a drag is not a toggle
    end
    button:SetScript("OnDragStart", BeginDrag)
    button:SetScript("OnDragStop", EndDrag)
    -- collectors may swallow the drag callbacks; Shift-drag keeps the button movable
    button:SetScript("OnMouseDown", function(_, mouseButton)
        if mouseButton == "LeftButton" and IsShiftKeyDown() then BeginDrag() end
    end)
    button:SetScript("OnMouseUp", function(_, mouseButton)
        if mouseButton == "LeftButton" and button:GetScript("OnUpdate") then EndDrag() end
    end)
    button:SetScript("OnClick", function(_, mouseButton)
        if not button.dragged then HandleClick(mouseButton) end
    end)
    button:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_LEFT")
        TooltipLines(GameTooltip)
        GameTooltip:Show()
    end)
    button:SetScript("OnLeave", function() GameTooltip:Hide() end)
    minimapButton = button
    ApplyMinimapButton()
end

TB.SettingChanged.minimapButton = ApplyMinimapButton

----------------------------------------------------------------------
-- LibDataBroker launcher (broker bars ship the library; no dependency of our own)
----------------------------------------------------------------------
local function CreateBrokerLauncher()
    if type(LibStub) == "nil" then return end
    local ok, broker = pcall(LibStub, "LibDataBroker-1.1", true)
    if not (ok and broker and broker.NewDataObject) then return end
    pcall(broker.NewDataObject, broker, "Toolbox", {
        type = "launcher", icon = ICON, label = TB.TITLE, text = TB.TITLE,
        OnClick = function(_, mouseButton) HandleClick(mouseButton) end,
        OnTooltipShow = TooltipLines,
    })
end

----------------------------------------------------------------------
-- Profession key: the keys bound to TOGGLEPROFESSIONBOOK (P) click ToolboxToggleButton through override bindings.
-- The player's own bindings stay untouched. Override changes are protected in combat: deferred to its end.
----------------------------------------------------------------------
local owner = CreateFrame("Frame")
local toggleButton = CreateFrame("Button", "ToolboxToggleButton", UIParent)
toggleButton:SetSize(1, 1)
toggleButton:SetPoint("TOPLEFT", UIParent, "TOPLEFT", -20, 20)
toggleButton:SetAlpha(0)
toggleButton:RegisterForClicks("AnyUp")
toggleButton:SetScript("OnClick", function()
    if not TB.Window.IsShown() then TB.Window.SetTab("CRAFT") end
    TB.Window.Toggle()
end)

local function WantedKeys()
    if TB.passive or not TB.GetSetting("professionKey") then return {} end
    return { GetBindingKey("TOGGLEPROFESSIONBOOK") }
end

local function ApplyBindings()
    if not IsLoggedIn() then return end -- LOGIN applies them
    if InCombatLockdown() then
        pending = true
        return
    end
    pending = false
    ClearOverrideBindings(owner)
    local keys = WantedKeys()
    for _, key in ipairs(keys) do
        pcall(SetOverrideBindingClick, owner, true, key, "ToolboxToggleButton", "LeftButton")
    end
    applied = table.concat(keys, " ")
end

TB.SettingChanged.professionKey = ApplyBindings
-- override changes fire UPDATE_BINDINGS too: reapply only when the wanted keys differ
TB.On("UPDATE_BINDINGS", function()
    if table.concat(WantedKeys(), " ") ~= applied then ApplyBindings() end
end)
TB.On("PLAYER_REGEN_ENABLED", function()
    if pending then ApplyBindings() end
end)

TB.Listen("LOGIN", function()
    CreateMinimapButton()
    CreateBrokerLauncher()
    ApplyBindings()
end)
