----------------------------------------------------------------------
-- Toolbox - Shopping page
-- The SHOPPING tab: heading, summary and the SHOPPING LIST / LEVELING ROUTE switch with CLEAR LIST. Below them the
-- purchase plan panel (TB.PurchasePanel, UI/AuctionDialog.lua) is hosted in page.planSlot: the material list, the
-- vendor purchase at a merchant and the AH plan at the Auction House. The panel detaches into its
-- own window like the crafting queue; TB.ShoppingDock gives it the slot, the dock area and the dock indicator.
----------------------------------------------------------------------
local TB = Toolbox
local L = TB.L

local page -- the built page frame; nil until the tab is first shown

-- recipe-size floor for a button label; the button widens when its text no longer fits
local function MinButton(button, width)
    TB.UI.MinFont(button.label)
    button:SetWidth(math.max(width, math.ceil(button.label:GetStringWidth()) + 16))
end

local function SetColor(label, name)
    local c = TB.COLORS[name]
    label:SetTextColor(c[1], c[2], c[3], c[4] or 1)
end

local function Mode() return TB.db.view.shoppingMode == "ROUTE" and "ROUTE" or "QUEUE" end

----------------------------------------------------------------------
-- Page
----------------------------------------------------------------------
local function Refresh()
    if not page then return end
    local queueMode = Mode() == "QUEUE"
    TB.UI.SetActive(page.routeButton, not queueMode)
    TB.UI.SetActive(page.queueButton, queueMode)
    local rows, summary, empty = TB.Shopping.Rows(Mode(), true), page.summary, nil
    if queueMode then
        local entries, crafts, wanted = TB.Queue.Entries(), 0, 0
        for _, entry in ipairs(entries) do crafts = crafts + math.max(0, (entry.n or 0) - (entry.done or 0)) end
        for _ in pairs(TB.char.wanted or {}) do wanted = wanted + 1 end
        local manual = TB.Shopping.ListCount()
        page.title:SetText(L["QUEUE SHOPPING LIST"])
        page.subtitle:SetText(L["Combined reagents of every queued recipe plus the recipe items you marked. Bag counts update automatically."])
        summary.icon:SetTexture("Interface\\Icons\\INV_Misc_Note_01")
        summary.name:SetText(L["Crafting Queue"])
        local line = string.format(L["%d RECIPES  •  %d CRAFTS LEFT"], #entries, crafts)
        if wanted > 0 then line = line .. "  •  " .. string.format(L["%d RECIPE ITEMS"], wanted) end
        if manual > 0 then line = line .. "  •  " .. string.format(L["%d LISTED ITEMS"], manual) end
        summary.mode:SetText(line)
        page.status:SetText(#entries == 0 and L["QUEUE EMPTY"] or string.format(L["%d RECIPES QUEUED"], #entries))
        empty = L["Your crafting queue is empty. Add a recipe on the CRAFT page."]
    else
        local key = TB.char.profession
        local profession = TB.PROFESSION_BY_KEY[key] -- Window keeps a valid selection before any page shows
        page.title:SetText(L["LEVELING ROUTE SHOPPING LIST"])
        page.subtitle:SetText(L["Estimated raw materials for the rest of the selected route. Crafted intermediates are not counted twice."])
        summary.icon:SetTexture(profession.icon)
        summary.name:SetText(TB.ProfessionName(key))
        summary.mode:SetText(L["LEVELING ROUTE  •  1–300"])
        page.status:SetText(L["LEVELING GUIDE MATERIALS"])
        empty = profession.gathering and L["Gathering route: no materials to buy."] or L["No materials left on this route."]
    end

    -- totals over every row, covered ones included (the panel lists only what is still to buy)
    local missingKinds, waitingMail = 0, false
    for _, data in ipairs(rows) do
        if data.toBuy > 0 then missingKinds = missingKinds + 1
        elseif data.missing > 0 and (data.inMail or 0) > 0 then waitingMail = true end
    end
    page.empty:SetText(empty)
    -- the docked panel shows its own empty text
    page.empty:SetShown(#rows == 0 and not (TB.PurchasePanel and TB.PurchasePanel.Docked and TB.PurchasePanel.Docked()))

    if #rows == 0 then
        summary.total:SetText(queueMode and L["QUEUE EMPTY"] or L["NO MATERIALS"])
        SetColor(summary.total, "muted")
    elseif missingKinds == 0 and waitingMail then
        summary.total:SetText(L["WAITING IN THE MAILBOX"])
        SetColor(summary.total, "accent")
    elseif missingKinds == 0 then
        summary.total:SetText(L["READY TO CRAFT"])
        SetColor(summary.total, "good")
    else
        summary.total:SetText(string.format(L["%d MATERIALS MISSING"], missingKinds))
        SetColor(summary.total, "warning")
    end
    TB.UI.SetEnabled(page.clearButton, TB.Shopping.CanClear and TB.Shopping.CanClear() or false,
        L["The shopping list is empty."])
    local panel = TB.PurchasePanel
    if panel and panel.Refresh then panel.Refresh(rows) end
end

local function SetMode(mode)
    TB.db.view.shoppingMode = mode
    Refresh()
end

local function Bar(anchor, height, color)
    local bar = CreateFrame("Frame", nil, page, "BackdropTemplate")
    bar:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", 0, -7)
    bar:SetPoint("TOPRIGHT", anchor, "BOTTOMRIGHT", 0, -7)
    bar:SetHeight(height)
    TB.UI.Backdrop(bar, color or TB.COLORS.panel, TB.COLORS.border)
    return bar
end

local function Build(frame)
    page = frame
    page.title, page.subtitle = TB.UI.PageHeading(page, L["QUEUE SHOPPING LIST"], "")

    local summary = CreateFrame("Frame", nil, page, "BackdropTemplate")
    summary:SetPoint("TOPLEFT", page.tbContentTop, "TOPLEFT", 0, 0)
    summary:SetPoint("TOPRIGHT", page.tbContentTop, "TOPRIGHT", 0, 0)
    summary:SetHeight(54)
    TB.UI.Backdrop(summary, TB.COLORS.panel, TB.COLORS.border)
    if TB.UI.SetKind then TB.UI.SetKind(summary, "inset") end
    summary.icon = summary:CreateTexture(nil, "ARTWORK")
    summary.icon:SetSize(34, 34)
    summary.icon:SetPoint("LEFT", 11, 0)
    summary.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    summary.name = TB.UI.Label(summary, 12, TB.COLORS.text)
    summary.mode = TB.UI.Label(summary, 9, TB.COLORS.muted)
    TB.UI.MinFont(summary.name, TB.UI.MIN_PRIMARY)
    TB.UI.MinFont(summary.mode)
    TB.UI.AlignToIcon(summary.icon, summary.name, summary.mode)
    summary.total = TB.UI.Label(summary, 11, TB.COLORS.warning, "RIGHT")
    TB.UI.MinFont(summary.total)
    summary.total:SetPoint("RIGHT", -13, 0)
    page.summary = summary

    local actions = Bar(summary, 38)
    -- SHOPPING LIST first, LEVELING ROUTE second
    page.queueButton = TB.UI.Button(actions, L["SHOPPING LIST"], 112, 28, function() SetMode("QUEUE") end)
    page.queueButton:SetPoint("LEFT", 6, 0)
    page.routeButton = TB.UI.Button(actions, L["LEVELING ROUTE"], 112, 28, function() SetMode("ROUTE") end)
    page.routeButton:SetPoint("LEFT", page.queueButton, "RIGHT", 5, 0)
    MinButton(page.queueButton, 112)
    MinButton(page.routeButton, 112)
    page.status = TB.UI.Label(actions, 9, TB.COLORS.muted)
    TB.UI.MinFont(page.status)
    page.status:SetPoint("LEFT", page.routeButton, "RIGHT", 10, 0)
    -- wipes the manual list: a second click within 3 s confirms
    page.clearButton = TB.UI.Button(actions, L["CLEAR LIST"], 94, 28, function()
        local button = page.clearButton
        if not button.armed then
            local token = {}
            button.armed = token
            button.label:SetText(L["CLEAR?"])
            C_Timer.After(3, function()
                if button.armed == token then button.armed = nil button.label:SetText(L["CLEAR LIST"]) end
            end)
            return
        end
        button.armed = nil
        button.label:SetText(L["CLEAR LIST"])
        TB.Shopping.ClearList()
    end)
    page.clearButton:SetPoint("RIGHT", -6, 0)
    MinButton(page.clearButton, 94)
    page.status:SetPoint("RIGHT", page.clearButton, "LEFT", -10, 0) -- the clear button may have widened
    page.status:SetWordWrap(false)

    -- the purchase plan panel's home: under the action bar down to the page bottom, like the crafting queue panel
    local slot = CreateFrame("Frame", nil, page)
    slot:SetPoint("TOPLEFT", actions, "BOTTOMLEFT", 0, -7)
    slot:SetPoint("BOTTOMRIGHT", page, "BOTTOMRIGHT", 0, 0)
    page.planSlot = slot
    -- docking indicator (like the crafting queue's): an accent strip along the slot top while the detached panel is
    -- dragged over it; own frame above the hosted panel
    local hintFrame = CreateFrame("Frame", nil, page)
    hintFrame:SetAllPoints(slot)
    hintFrame:SetFrameLevel((slot:GetFrameLevel() or 0) + 40)
    page.dockHint = hintFrame:CreateTexture(nil, "OVERLAY")
    page.dockHint:SetPoint("TOPLEFT")
    page.dockHint:SetPoint("TOPRIGHT")
    page.dockHint:SetHeight(3)
    page.dockHint:Hide()
    -- empty-list text above the panel
    page.empty = TB.UI.Label(hintFrame, 11, TB.COLORS.muted, "CENTER")
    page.empty:SetPoint("CENTER", slot, "CENTER", 0, 10)
    page.empty:SetWidth(430)
    page.empty:Hide()
    local panel = TB.PurchasePanel
    if panel and panel.Ensure then panel.Ensure() end -- restores a saved detached panel before the host is decided
    local window = panel and panel.Window -- the detach object; AuctionDialog hands it out by a getter (built lazily)
    if type(window) == "function" then window = window() end
    if panel and panel.SetHost and not (window and window.IsDetached and window.IsDetached()) then
        panel.SetHost(slot)
    end
end

TB.RegisterPage({ key = "SHOPPING", label = L["SHOPPING"], order = 20, build = Build, refresh = Refresh })

-- Shopping sends SHOPPING_CHANGED for merchant and wanted-recipe changes, Auction AUCTION_CHANGED for AH open/close;
-- bag and queue changes come straight from their sources. The page repaints while
-- visible (RefreshPage, deferred), else on its next show.
local function Dirty() TB.RefreshPage("SHOPPING") end
for _, message in ipairs({ "SHOPPING_CHANGED", "QUEUE_CHANGED", "AUCTION_CHANGED", "ITEMS_LOADED", "RECIPES_CHANGED",
    "PROFESSION_SELECTED" }) do
    TB.Listen(message, Dirty)
end
TB.On("BAG_UPDATE_DELAYED", Dirty)
TB.On("PLAYER_MONEY", Dirty)

-- The purchase panel (UI/AuctionDialog.lua) docks into the page's slot; the dock area is the visible slot.
TB.ShoppingDock = {
    Slot = function() return page and page.planSlot end,
    OverDockArea = function()
        local slot = page and page.planSlot
        if not (slot and slot:IsVisible()) then return false end
        local k = slot:GetEffectiveScale()
        local left, bottom, w, h = slot:GetLeft(), slot:GetBottom(), slot:GetWidth(), slot:GetHeight()
        if not (left and bottom and w and h) then return false end
        local x, y = GetCursorPosition() -- screen pixels, compared with the slot's rect in screen pixels
        left, bottom, w, h = left * k, bottom * k, w * k, h * k
        return x >= left and x <= left + w and y >= bottom and y <= bottom + h
    end,
    DockHint = function(on)
        local hint = page and page.dockHint
        if not hint then return end
        if not on then hint:Hide() return end
        local c = TB.COLORS.accent
        hint:SetColorTexture(c[1], c[2], c[3], 0.6)
        hint:Show()
    end,
}
