local _,A=...
local call=A.call
local root=WorldFrame or UIParent
local driver=CreateFrame("Frame",nil,root)
local cells={}
local keys={"hp","mana","pet","ammo"}
local function overlay(kind)
    local f=call(CreateFrame,kind,nil,root)
    if f then
        f:EnableMouse(false)
        f:SetFrameStrata("HIGH")
        f:Hide()
    end
    return f
end
local hud=overlay("Frame")
local cross=overlay("Frame")
cross:SetSize(14,14)
cross:SetPoint("CENTER",root)
for i=1,2 do
    local t=cross:CreateTexture(nil,"OVERLAY")
    t:SetSize(i==1 and 2 or 14,i==1 and 14 or 2)
    t:SetPoint("CENTER")
    t:SetColorTexture(1,.93,.73,.85)
end
for i,k in ipairs(keys) do
    local c=CreateFrame("Frame",nil,hud)
    c:EnableMouse(false)
    c.icon=c:CreateTexture(nil,"ARTWORK")
    c.icon:SetTexture(A.media.."Icon"..(i-1))
    c.icon:SetPoint("LEFT")
    c.label=c:CreateFontString(nil,"OVERLAY","GameFontNormalLarge")
    c.label:SetPoint("LEFT",c.icon,"RIGHT",1,0)
    c.label:SetShadowOffset(1,-2)
    c.label:SetShadowColor(.08,.035,.01,1)
    cells[k]=c
end
function A.ammo()
    local slot=call(GetInventorySlotInfo,"AmmoSlot") or 0
    local id=call(GetInventoryItemID,"player",slot)
    if not id then
        if GetInventoryItemTexture and not call(GetInventoryItemTexture,"player",slot) then return 0 end
        return nil
    end
    return call(C_Item and C_Item.GetItemCount,id,false,false,false) or call(GetItemCount,id,false)
        or call(GetInventoryItemCount,"player",slot)
end
local function percent(n,max)
    if max and max>0 and n then return math.ceil(100*n/max) end
end
local function value(k)
    if k=="ammo" then
        if A.hunter then return A.ammo() end
    elseif k=="mana" then
        if call(UnitPowerType,"player")==0 then
            return percent(call(UnitPower,"player",0),call(UnitPowerMax,"player",0))
        end
    else
        local u=k=="pet" and "pet" or "player"
        if u=="player" or call(UnitExists,u) then return percent(call(UnitHealth,u),call(UnitHealthMax,u)) end
    end
end
-- Pass restricted numbers straight to an approved display widget. No comparisons,
-- arithmetic, concatenation or size queries on protected values.
local function paintPercent(label,k)
    local curve=CurveConstants and CurveConstants.ScaleTo100
    if not curve then return false end
    if k=="mana" then
        label:SetFormattedText("%.0f%%",UnitPowerPercent("player",0,false,curve))
    else
        local u=k=="pet" and "pet" or "player"
        label:SetFormattedText("%.0f%%",UnitHealthPercent(u,false,curve))
    end
    return true
end
A.hudState={}
local pulse,alarm
local pulse,alarm
local function layout(m,combat)
    local h=A.db.hud
    pulse=false
    local show=m and m.hud and (h.hidden or UIParent:IsShown()) and (not h.combat or combat)
    cross:SetAlpha(h.opacity)
    cross:SetShown(show and h.cross or false)
    hud:SetShown(show or false)
    if not show then alarm=nil return end
    local size=h.compact and 31 or 46
    local width=0
    local font=GameFontNormalLarge:GetFont()
    for _,k in ipairs(keys) do
        local c=cells[k]
        local n=h[k] and value(k)
        local direct=h[k] and not n and (k=="hp" or (k=="pet" and call(UnitExists,"pet"))
            or (k=="mana" and (A.hunter or call(UnitPowerType,"player")==0)))
        local visible=direct or (n and (k=="ammo" or not h[k.."full"] or n<100))
        A.hudState[k]=visible and "OK" or "-"
        c:SetShown(visible and true or false)
        if visible then
            local low=n and n<=h[k.."l"]
            local warn=low and h[k.."warn"]
            if k=="ammo" then
                if low and not alarm and h.sound then call(PlaySound,8959,"SFX") end
                alarm=low and h.sound
            end
            if k=="hp" then pulse=low and h.pulse end
            c.label:SetFont(font,h.font,"OUTLINE")
            if warn then c.label:SetTextColor(1,.45,.24) else c.label:SetTextColor(1,.94,.76) end
            if direct then
                local ok,painted=pcall(paintPercent,c.label,k)
                if ok and painted then A.hudState[k]="%" else
                    c.label:SetText("–")
                    A.hudState[k]="?"
                end
            else
                c.label:SetText(n..(k=="ammo" and "" or "%"))
            end
            c.icon:SetSize(size,size)
            c:SetAlpha(h[k.."a"])
            c:ClearAllPoints()
            c:SetPoint("LEFT",hud,"LEFT",width,0)
            local w=size+h.font*(k=="ammo" and 3.8 or 3.1)
            c:SetSize(w,size)
            width=width+w+h.gap
        end
    end
    hud:SetSize(math.max(1,width-h.gap),size)
    hud:SetScale(h.scale)
    hud:SetAlpha(h.opacity)
    hud:ClearAllPoints()
    hud:SetPoint("CENTER",root,"BOTTOM",root:GetWidth()*h.x/100/h.scale,root:GetHeight()*h.y/100/h.scale)
end

local function tick()
    cells.hp:SetAlpha(A.db.hud.hpa*(.83+.17*math.sin(GetTime()*4)))
end
function A.stopOverlay()
    hud:Hide()
    cross:Hide()
    driver:SetScript("OnUpdate",nil)
    A.running,pulse,alarm=nil,nil,nil
end
function A.refresh()
    if not A.active then A.stopOverlay() return end
    layout(A.db.Cinematic,call(UnitAffectingCombat,"player"))
    A.running=pulse and "HP" or nil
    driver:SetScript("OnUpdate",pulse and tick or nil)
end
