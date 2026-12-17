----------------------------------------------------------------------
-- Toolbox - Commands
-- /toolbox and /tb: toggle, open a page, scale, reset, the error log and help.
----------------------------------------------------------------------
local TB = Toolbox
local L = TB.L

local PAGES = { craft = "CRAFT", recipes = "CRAFT", live = "CRAFT", shopping = "SHOPPING", shop = "SHOPPING", guide = "GUIDE",
    settings = "SETTINGS" }

local function Open(tab)
    TB.Window.SetTab(tab) -- before Show: the show builds and refreshes only that page
    TB.Window.Show()
end

SLASH_TOOLBOX1, SLASH_TOOLBOX2 = "/toolbox", "/tb"
SlashCmdList.TOOLBOX = function(message)
    local command, rest = TB.Trim(message):lower():match("^(%S*)%s*(.-)$")
    if command == "" or command == "toggle" then
        TB.Window.Toggle()
    elseif PAGES[command] then
        Open(PAGES[command])
    elseif command == "queue" then
        TB.db.view.shoppingMode = "QUEUE"
        TB.Send("SHOPPING_CHANGED")
        Open("SHOPPING")
    elseif command == "scale" then
        local value = tonumber(rest)
        if not value then return TB.Print(L["Usage: /tb scale 0.75-1.35"]) end
        TB.Window.SetScale(value)
        TB.Print(string.format(L["Scale set to %d%%."], math.floor(TB.db.window.scale * 100 + 0.5)))
    elseif command == "reset" then
        TB.Window.ResetPosition()
        TB.Print(L["Window position and scale reset."])
    elseif command == "errors" then
        local errors = TB.State.errors
        if #errors == 0 then return TB.Print(L["No errors recorded this session."]) end
        for index, text in ipairs(errors) do TB.Print(index .. ". " .. text) end
    elseif command == "help" then
        TB.Print(L["/tb - open or close Toolbox"])
        TB.Print(L["/tb craft | shopping | queue | guide | settings"])
        TB.Print(L["/tb scale 0.75-1.35 | reset | errors"])
    else
        TB.Print(L["Unknown command. Type /tb help."])
    end
end
