local _,A=...
local L=A.L
local wheel,selected,held
local entries={
    {"map",function() return L("World map","Weltkarte") end,"INV_Misc_Map_01"},
    {"bags",function() return L("Bags","Taschen") end,"INV_Misc_Bag_08"},
    {"quests",function() return L("Quests","Questlog") end,"INV_Misc_Book_09"},
    {"settings",function() return L("Settings","Einstellungen") end,"INV_Gizmo_02"},
    {"pet",function() return L("Pet spells","Tierfähigkeiten") end,"Ability_Hunter_BeastCall"},
    {"character",function() return L("Character","Charakter") end,"INV_Chest_Chain_05"}
}
local function highlight(i)
    if i==selected then return end
    selected=i
    for n,b in ipairs(wheel.items) do
        b:SetAlpha(n==i and 1 or .82)
        b.light:SetShown(n==i)
        if n==i then b.label:SetTextColor(1,.83,.43) else b.label:SetTextColor(1,.94,.78) end
    end
end
local function aim()
    local x,y=GetCursorPosition()
    local s=wheel:GetEffectiveScale()
    local cx,cy=wheel:GetCenter()
    if not cx then return end
    x,y=x/s-cx,y/s-cy
    local r=x*x+y*y
    if r<42*42 or r>270*270 then highlight(nil) return end
    local best,index=-math.huge
    for i,b in ipairs(wheel.items) do
        local dot=x*b.dx+y*b.dy
        if dot>best then best,index=dot,i end
    end
    highlight(index)
end
function A.closeWheel()
    if wheel then wheel:SetScript("OnUpdate",nil) wheel:Hide() end
    selected,held=nil,nil
end
local function accept(i)
    A.closeWheel()
    if i then A.travel(entries[i][1]) end
end
local function build()
    wheel=CreateFrame("Frame","JOAAdventureWheel",WorldFrame or UIParent)
    wheel:SetSize(390,390)
    wheel:SetPoint("CENTER",WorldFrame or UIParent,"CENTER")
    wheel:SetFrameStrata("FULLSCREEN_DIALOG")
    wheel:EnableMouse(true)
    wheel:SetScript("OnMouseDown",function(_,key)
        if key=="RightButton" then A.closeWheel() end
    end)
    local bg=wheel:CreateTexture(nil,"BACKGROUND")
    bg:SetTexture("Interface\\CHARACTERFRAME\\TempPortraitAlphaMask")
    bg:SetVertexColor(.09,.055,.025,.86)
    bg:SetAllPoints()
    -- Graduations around the compass, with a longer mark for each action.
    for i=0,59 do
        local angle=math.rad(90-i*6)
        local major=i%10==0
        local tick=wheel:CreateTexture(nil,"BORDER")
        tick:SetColorTexture(.93,.68,.32,major and .95 or .46)
        tick:SetSize(major and 4 or 2,major and 4 or 2)
        tick:SetPoint("CENTER",wheel,"CENTER",182*math.cos(angle),182*math.sin(angle))
    end
    local center=CreateFrame("Button",nil,wheel)
    center:SetSize(64,64)
    center:SetPoint("CENTER")
    center:SetNormalTexture(A.media.."Compass")
    center:RegisterForClicks("LeftButtonUp","RightButtonUp")
    center:SetScript("OnClick",A.closeWheel)
    local hint=wheel:CreateFontString(nil,"OVERLAY","GameFontHighlightSmall")
    hint:SetPoint("TOP",center,"BOTTOM",0,-6)
    hint:SetText(L("Cancel","Abbrechen"))
    wheel.items={}
    for i,e in ipairs(entries) do
        local a=math.rad(90-60*(i-1))
        local b=CreateFrame("Button",nil,wheel)
        b.dx,b.dy=math.cos(a),math.sin(a)
        b:SetSize(64,64)
        b:SetPoint("CENTER",wheel,"CENTER",127*b.dx,127*b.dy+6)
        b:RegisterForClicks("LeftButtonUp","RightButtonUp")
        local icon=b:CreateTexture(nil,"ARTWORK")
        icon:SetTexture("Interface\\Icons\\"..e[3])
        icon:SetSize(44,44)
        icon:SetPoint("CENTER")
        icon:SetTexCoord(.07,.93,.07,.93)
        local rim=b:CreateTexture(nil,"OVERLAY")
        rim:SetTexture("Interface\\Buttons\\UI-Quickslot2")
        rim:SetAllPoints()
        b.light=b:CreateTexture(nil,"OVERLAY")
        b.light:SetTexture("Interface\\Buttons\\ButtonHilight-Square")
        b.light:SetBlendMode("ADD")
        b.light:SetAllPoints()
        b.label=b:CreateFontString(nil,"OVERLAY","GameFontNormal")
        b.label:SetPoint("TOP",b,"BOTTOM",0,3)
        b.label:SetText(e[2]())
        b:SetScript("OnClick",function(_,key)
            if key=="RightButton" then A.closeWheel() else accept(i) end
        end)
        wheel.items[i]=b
    end
    A.wheelFrame=wheel
end
function A.wheel(key)
    if key=="up" then
        if held then aim() accept(selected) end
        return
    end
    if not A.db or not A.db.Cinematic.wheel or not A.active then return end
    if A.call(InCombatLockdown) then return end
    if held then return end
    if not wheel then build() elseif wheel:IsShown() then A.closeWheel() return end
    held=key=="down"
    selected=0
    highlight(nil)
    wheel:Show()
    local elapsed=0
    wheel:SetScript("OnUpdate",function(_,dt)
        elapsed=elapsed+dt
        if elapsed>15 then A.closeWheel() else aim() end
    end)
end
JOAWheel=A.wheel
