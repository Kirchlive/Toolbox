-- Two virtual lists. Only the visible buttons exist, even for an all-profession search.
local T = Toolbox
local D, UI, L, C = T.GuildDirectory, T.UI, T.L, T.COLORS
local page, selected, lastKey
local mode = "KNOWN"
local Refresh, Details
local STEP = 50

local function Label(parent, size, color, justify)
    local f = UI.Label(parent,size,color,justify)
    f:SetWordWrap(false)
    return f
end

local function Tint(label,color)
    label:SetTextColor(color[1],color[2],color[3],1)
end

-- Format only visible recipes. Rebuild when item data arrives.
local function Materials(d)
    if d.compact then return end
    local short = {}
    for _, mat in ipairs(T.Recipes.Reagents(d.id)) do
        local icon = "|T"..T.ItemIcon(mat.id)..":15:15:0:0:64:64:5:59:5:59|t "
        short[#short+1] = icon..mat.count
    end
    d.compact = table.concat(short,"   ")
end

local function RowTip(row)
    local r=row.data
    if not r then return end
    if r.id then
        local item = T.Recipes.TeachingItem(r)
        local tip = item and UI.ItemTooltip() or GameTooltip
        tip:SetOwner(row,"ANCHOR_RIGHT")
        if item then
            tip:ClearLines()
            tip:SetHyperlink("item:"..item)
        end
        if not item or tip:NumLines()==0 then UI.RecipeSpellTooltip(tip,r) end
        tip:AddLine(L["Click to see confirmed guild crafters."],unpack(C.text))
        tip:AddLine(L["Alt+Click to Post Mats."],unpack(C.muted))
        tip:Show()
        return
    else
        GameTooltip:SetOwner(row,"ANCHOR_RIGHT")
        GameTooltip:SetText(r.name)
        GameTooltip:AddLine(r.source,unpack(C.muted))
        if r.at>0 then GameTooltip:AddLine(date("%d.%m.%Y  %H:%M",r.at),unpack(C.muted)) end
        if r.online and r.zone and r.zone~="" then GameTooltip:AddLine(r.zone,unpack(C.text)) end
        if not r.mine then GameTooltip:AddLine(L["Click to open a whisper."],unpack(C.good)) end
    end
    GameTooltip:Show()
end

local function Click(row)
    local r=row.data
    if not r then return end
    if r.id then
        if T.InsertRecipeLink(r) then return end
        if selected and selected.id==r.id then selected=nil else selected=r end
        Details()
        page.left.paint()
    elseif not r.mine and D.Resolve(r.name) then
        T.Guild.Whisper(r.name)
    end
end

local function NewRow(scroll)
    local r=CreateFrame("Button",nil,scroll.content,"BackdropTemplate")
    UI.Backdrop(r,C.background,C.border)
    r.icon=r:CreateTexture(nil,"ARTWORK")
    r.icon:SetSize(32,32)
    r.icon:SetPoint("LEFT",10,0)
    r.icon:SetTexCoord(.07,.93,.07,.93)
    r.stripe=r:CreateTexture(nil,"ARTWORK")
    r.stripe:SetPoint("TOPLEFT",1,-1)
    r.stripe:SetPoint("BOTTOMLEFT",1,1)
    r.stripe:SetWidth(4)
    r.state=Label(r,10,C.muted,"RIGHT")
    r.state:SetPoint("RIGHT",-10,0)
    r.state:SetWidth(96)
    r.title=Label(r,12,C.text)
    r.sub=Label(r,10,C.muted)
    r.title:SetPoint("LEFT",52,10)
    if scroll == page.left then
        r.mats=Label(r,10,C.muted,"RIGHT")
        r.mats:SetPoint("RIGHT",r.state,"LEFT",-8,10)
        r.title:SetPoint("RIGHT",r.mats,"LEFT",-10,0)
    else
        r.title:SetPoint("RIGHT",r.state,"LEFT",-5,10)
    end
    r.sub:SetPoint("LEFT",52,-10)
    r.sub:SetPoint("RIGHT",r.state,"LEFT",-5,-10)
    UI.Hover(r,RowTip,nil,function(self) return selected and self.data.id==selected.id and C.accent or C.border end)
    r:SetScript("OnClick",Click)
    return r
end

local function Paint(r,d)
    r.data=d
    local p=T.PROFESSION_BY_KEY[d.prof]
    local active=d.id and selected and d.id==selected.id
    local border=active and C.accent or C.border
    local bg=active and C.hover or C.background
    r:SetBackdropColor(bg[1],bg[2],bg[3],1)
    r:SetBackdropBorderColor(border[1],border[2],border[3],1)
    r.stripe:SetColorTexture(p.color[1],p.color[2],p.color[3],1)
    if d.id then
        r.icon:SetTexture((d.out and C_Item.GetItemIconByID(d.out)) or C_Spell.GetSpellTexture(d.id) or p.icon)
        r.title:SetText(d.name)
        Materials(d)
        r.mats:SetText(d.compact)
        local width=r:GetWidth() or 0
        local natural=r.mats.GetUnboundedStringWidth and r.mats:GetUnboundedStringWidth() or r.mats:GetStringWidth()
        -- Keep a readable name even on a narrow panel with a long reagent list.
        r.mats:SetWidth(math.max(1,math.min(math.ceil(natural or 0)+2,(width-175)*0.58)))
        local focus=T.Recipes.Focus(d)
        r.sub:SetText(focus and focus~="" and (L["Requires:"].." "..focus) or "")
        r.state:SetText(d.count>0 and string.format(L["%d/%d online"],d.online,d.count) or L["NO DATA"])
        Tint(r.state,d.online>0 and C.good or C.muted)
    else
        r.icon:SetTexture(p.icon)
        r.title:SetText(d.name..(d.mine and L[" (you)"] or ""))
        local rank=d.rank and (" ("..d.rank..")") or ""
        r.sub:SetText(T.ProfessionName(d.prof)..rank.."  ·  "..(selected and d.source or (d.count>0 and string.format(L["%d recipes"],d.count) or L["Profession only"])))
        r.state:SetText(d.online and L["ONLINE"] or L["OFFLINE"])
        Tint(r.state,d.online and C.good or C.muted)
    end
    r:Show()
end

local function List(parent)
    local s=UI.ScrollArea(parent)
    s.pool,s.items,s.wheelStep={}, {}, STEP*3
    function s.paint()
        local top=math.floor((s:GetVerticalScroll() or 0)/STEP)
        local limit=math.ceil((s:GetHeight() or 0)/STEP)+1
        for i=1,math.min(limit,#s.items-top) do
            local row=s.pool[i] or NewRow(s)
            s.pool[i]=row
            row:ClearAllPoints()
            row:SetPoint("TOPLEFT",0,-(top+i-1)*STEP)
            row:SetPoint("TOPRIGHT",0,-(top+i-1)*STEP)
            row:SetHeight(STEP-4)
            Paint(row,s.items[top+i])
        end
        for i=math.max(1,math.min(limit,#s.items-top)+1),#s.pool do s.pool[i]:Hide() end
    end
    function s.fill(items,reset)
        s.items=items
        s.content:SetHeight(math.max(1,#items*STEP-4))
        s:SetVerticalScroll(reset and 0 or math.min(s:GetVerticalScroll() or 0,UI.ScrollRange(s)))
        UI.UpdateScrollbar(s)
        s.paint()
    end
    s:HookScript("OnVerticalScroll",s.paint)
    s:HookScript("OnSizeChanged",s.paint)
    return s
end

Details=function()
    local items=page.members
    if selected then
        items=D.Knowers(selected.id)
        if mode=="ONLINE" then
            local online={}
            for _,who in ipairs(items) do if who.online then online[#online+1]=who end end
            items=online
        end
    end
    page.detail:SetText(selected and selected.name or L["Guild members"])
    page.back:SetShown(selected~=nil)
    page.open:SetShown(selected~=nil)
    page.link:SetShown(selected~=nil)
    page.right.fill(items,page.detailID~=(selected and selected.id))
    page.detailID=selected and selected.id
    page.noMembers:SetShown(#items==0)
    page.noMembers:SetText(selected and L["No confirmed crafter for this recipe."] or L["No matching guild members."])
end

Refresh=function(reset)
    if not page or not page:IsVisible() then return end
    local key=T.char.showFavorites and "FAVORITES" or T.char.profession
    if key~=lastKey then selected,lastKey,reset=nil,key,true end
    local title=key=="FAVORITES" and L["All professions"] or T.ProfessionName(key)
    page.title:SetText(L["Guild crafters"].."  ·  "..title)
    Tint(page.title,C.accent)
    local rows,members,stats=D.Rows(key,page.search:GetText(),mode)
    page.members,page.stats=members,stats
    page.body:SetText(D.GuildName() and string.format(L["%d of %d recipes confirmed  •  %d crafters  •  %d online  •  %d guild members"],
        stats.covered,stats.total,stats.people,stats.online,stats.roster) or (IsInGuild() and L["Waiting for a guild roster."] or L["Join a guild to see its crafters."]))
    if selected then
        local id=selected.id
        selected=nil
        for _,r in ipairs(rows) do if r.id==id then selected=r break end end
    end
    UI.UpdateDropdown(page.mode,mode)
    page.left.fill(rows,reset)
    page.empty:SetShown(#rows==0)
    page.empty:SetText(#rows==0 and stats.total==0 and L["No recipes for this profession."] or L["No matches. Try All recipes or refresh guild data."])
    Details()
end

local function Build(f)
    page=f
    f.title,f.body=UI.PageHeading(f,L["Guild crafters"],"")
    f.search=UI.EditBox(f,L["Search recipes, IDs or members…"],260,31)
    f.search:SetPoint("TOPLEFT",f.tbContentTop,"TOPLEFT",0,0)
    f.search:HookScript("OnTextChanged",function()
        T.Defer("guild:search",function() Refresh(true) end)
    end)
    f.mode=UI.Dropdown(f,{"KNOWN","ONLINE","ALL","GAPS"},
        {KNOWN=L["CONFIRMED"],ONLINE=L["ONLINE"],ALL=L["ALL RECIPES"],GAPS=L["NO DATA"]},
        function(k) mode=k Refresh(true) end)
    f.mode:SetPoint("LEFT",f.search,"RIGHT",7,0)
    local refresh=UI.Button(f,L["REFRESH"],107,31,function() D.Update(true) Refresh() end)
    refresh:SetPoint("TOPRIGHT",f.tbContentTop,"TOPRIGHT",0,0)
    local share=Label(f,10,C.muted,"RIGHT")
    share:SetPoint("RIGHT",refresh,"LEFT",-12,0)
    f.share=share
    local head=Label(f,11,C.muted)
    head:SetText(L["RECIPES"])
    -- ScrollArea places its 11px track 8px outside the viewport.
    f.left=List(f)
    f.left:SetPoint("TOPLEFT",f.search,"BOTTOMLEFT",0,-45)
    f.left:SetPoint("BOTTOMRIGHT",f,"BOTTOM",-23,0)
    f.right=List(f)
    f.right:SetPoint("TOPLEFT",f.left,"TOPRIGHT",27,0)
    f.right:SetPoint("BOTTOMRIGHT",-19,0)
    head:SetPoint("LEFT",f.left,"TOPLEFT",2,22)
    f.back=UI.Button(f,"×",27,27,function() selected=nil Details() f.left.paint() end)
    f.back:SetPoint("BOTTOMRIGHT",f.right,"TOPRIGHT",0,8)
    f.open=UI.Button(f,L["CRAFT"],68,27,function()
        if selected then T.Window.ShowRecipe(selected.id) end
    end)
    f.open:SetPoint("RIGHT",f.back,"LEFT",-5,0)
    f.link=UI.Button(f,L["LINK"],58,27,function()
        if selected and not T.InsertRecipeLink(selected) then T.Guild.Link(selected) end
    end)
    f.link:SetPoint("RIGHT",f.open,"LEFT",-5,0)
    f.detail=Label(f,12,C.text)
    f.detail:SetPoint("LEFT",f.right,"TOPLEFT",2,22)
    f.detail:SetPoint("RIGHT",f.link,"LEFT",-7,0)
    for _,field in ipairs({"empty","noMembers"}) do
        local text=Label(f,11,C.muted)
        local panel=field=="empty" and f.left or f.right
        text:SetPoint("TOPLEFT",panel,"TOPLEFT",4,-16)
        text:SetPoint("RIGHT",panel,"RIGHT",-15,0)
        text:SetWordWrap(true)
        f[field]=text
    end
end

T.RegisterPage({key="GUILD", label=L["GUILD"],order=22,build=Build,refresh=function()
    page.share:SetText(T.GetSetting("guildShare") and L["Sharing on"] or L["Sharing off"])
    Refresh()
end})
for _,event in ipairs({"GUILD_CHANGED","PROFESSION_SELECTED","SETTINGS_CHANGED","ITEMS_LOADED"}) do
    T.Listen(event,function() T.RefreshPage("GUILD") end)
end
