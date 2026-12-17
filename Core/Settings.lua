----------------------------------------------------------------------
-- Toolbox - Settings
-- The one list of switches: saved key (ToolboxDB.settings), default, label and tooltip text. The settings page
-- and the defaults are built from it; a module reacts through TB.SettingChanged[key] = function(value).
-- A new tool adds its switches here.
----------------------------------------------------------------------
local TB = Toolbox
local L = TB.L

TB.SETTINGS = {
    { key = "takeover", default = true, label = L["Use Toolbox instead of Blizzard's profession window"] },
    { key = "professionKey", default = true, label = L["Profession key opens Toolbox"] },
    { key = "minimapButton", default = true, label = L["Minimap button"] },
    { key = "guildImport", default = true, label = L["Read compatible guild profession data from other addons"] },
    { key = "guildShare", default = false, label = L["Share my recipes with my guild (Toolbox users)"] },
}
