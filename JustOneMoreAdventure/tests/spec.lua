-- Run from the addon directory with lua tests/spec.lua or texlua tests/spec.lua.
local A,frames,vars={}, {}, {cameraZoomSpeed="24",cameraSmoothStyle="1",cameraYawMoveSpeed="128",UnitNameNPC="1"}
local zoom,combat,id,ammo,time=13,false,3021,327,1
local writes=0
local function noop() end
local methods={}
local mt={__index=function(t,k) if k:match("^[A-Z]") then return methods[k] or noop end end}
function CreateFrame(kind,name,parent)
    local f=setmetatable({kind=kind,name=name,parent=parent,scripts={},visible=true},mt)
    frames[#frames+1]=f
    return f
end
function methods:CreateTexture() return CreateFrame("texture",nil,self) end
function methods:CreateFontString() return CreateFrame("text",nil,self) end
function methods:GetFont() return "font",16 end
function methods:GetName() return self.name end
function methods:GetWidth() return 3440 end
function methods:GetHeight() return 1440 end
function methods:GetStringWidth() return 45 end
function methods:Show() self.visible=true end
function methods:Hide() self.visible=false end
function methods:IsShown() return self.visible end
function methods:SetShown(v) self.visible=v end
function methods:SetScript(k,v) self.scripts[k]=v end
function methods:SetItem(i) self.item=i end
function methods:SetText(s) self.text=s end
function methods:GetText() return self.text or "" end
function methods:SetChecked(b) self.checked=b end
function methods:GetChecked() return self.checked end
function methods:SetPoint(...) self.anchor={...} end
function methods:SetMinMaxValues(a,b) self.lo=a self.hi=b end
function methods:HookScript(k,v) self.scripts[k]=v end
function methods:RegisterEvent(e) if e=="UNIT_HEALTH_FREQUENT" then error("missing") end end
UIParent=CreateFrame("Frame")
WorldFrame=CreateFrame("Frame")
GameFontNormalLarge=CreateFrame("font")
SlashCmdList={}
function GetLocale() return "deDE" end
function UnitClass() return "Jäger","HUNTER" end
function UnitRace() return "Orc","Orc" end
function UnitSex() return 2 end
function GetTime() return time end
function UnitExists() return true end
function UnitHealth() return 82 end
function UnitHealthMax() return 100 end
function UnitPowerType() return 0 end
UnitPower=UnitHealth UnitPowerMax=UnitHealthMax
function GetInventoryItemID(_,s) if s==18 then return id else return 2512 end end
function GetItemInfoInstant() return id,nil,nil,nil,nil,2,2 end
C_Item={GetItemCount=function(item,bank) assert(item==2512 and not bank) return ammo end}
function GetCVar(k) return vars[k] end
function SetCVar(k,v) assert(vars[k] and not combat) writes=writes+1 vars[k]=v end
function GetCameraZoom() return zoom end
function CameraZoomIn(v) zoom=zoom-v end
function CameraZoomOut(v) zoom=zoom+v end
function InCombatLockdown() return combat end
UnitAffectingCombat=InCombatLockdown
for line in io.lines("JustOneMoreAdventure.toc") do
    if line:match("%.lua$") then assert(loadfile(line))("JustOneMoreAdventure",A) end
end
local event=frames[#frames].scripts.OnEvent
Settings={RegisterCanvasLayoutCategory=function(frame,name) assert(name=="Just One More Adventure") return frame end,RegisterAddOnCategory=function(f) A.testCanvas=f end}
Minimap=CreateFrame("Frame")
function methods:GetFrameLevel() return 1 end
local secret={}
function issecretvalue(v) return v==secret end
function methods:SetFormattedText(fmt,v)
    assert(v==secret and fmt=="%.0f%%")
    self.text="protected"
end
function methods:GetStringWidth() error("must not measure protected text") end
CurveConstants={ScaleTo100={}}
local function protect() return secret end
local received={}
function UnitPowerPercent(unit,t,raw,curve)
    assert(unit=="player" and t==0 and raw==false and curve==CurveConstants.ScaleTo100)
    received.mana=true
    return secret
end
function UnitHealthPercent(unit,pred,curve)
    assert(pred==false and curve==CurveConstants.ScaleTo100)
    received[unit]=true
    return secret
end
local v2="floatingCombatTextCombatDamage_v2"
local old="floatingCombatTextCombatDamage"
vars[v2]="1"
vars.UnitNameOwn="0"
vars.UnitNameFriendlyPetName="1"
vars.floatingCombatTextCombatHealing_v2="1"
event(nil,"PLAYER_LOGIN")
assert(not A.active and writes==0 and zoom==13)
assert(A.testCanvas and A.compass)
A.testCanvas:Show() A.testCanvas.scripts.OnShow() A.testCanvas:Hide()
local d=A.db
d.hud.font=19
d.schema=nil d.poses={} d.motion={} d.Immersive={}
d.Cinematic={weapon=true,profile="Exploration",pov=true}
A.init()
assert(not d.poses and not d.motion and not d.Immersive and d.hud.font==19 and d.Cinematic.hud)
local function click(key) A.compass.scripts.OnClick(A.compass,key) end
click("LeftButton")
assert(not A.active and writes==0)
click("RightButton")
assert(A.active=="Cinematic" and zoom==0 and vars[v2]=="0" and vars.UnitNameNPC=="0")
assert(vars.UnitNameFriendlyPetName=="0" and vars.UnitNameOwn=="0")
assert(A.hudState.hp=="OK" and A.hudState.mana=="OK" and A.hudState.pet=="OK")
local m=d.Cinematic
m.names=false A.update() assert(vars.UnitNameNPC=="1" and vars[v2]=="0")
m.numbers=false A.update() assert(vars[v2]=="1" and vars.floatingCombatTextCombatHealing_v2=="1")
m.numbers=true m.names=true A.update()
UnitHealth=protect UnitPower=protect
UIParent:Hide() UIParent.scripts.OnHide()
assert(received.mana and received.pet and received.player)
local n=0
for _,w in ipairs(frames) do
    assert(w.kind~="PlayerModel")
    if w.text=="protected" and w.parent.visible then n=n+1 end
end
assert(n==3 and A.hudState.ammo=="OK")
ammo=4554 event(nil,"BAG_UPDATE") assert(A.ammo()==4554)
UnitExists=function() return false end
event(nil,"UNIT_PET","player") assert(A.hudState.pet=="-")
UnitExists=function() return true end
event(nil,"UNIT_PET","player") assert(A.hudState.pet=="%")
local before=#frames
for i=1,10000 do event(nil,"UNIT_HEALTH","player") end
assert(#frames==before and not A.running)
combat=true click("RightButton")
assert(A.pending and not A.active and vars[v2]=="0")
combat=false event(nil,"PLAYER_REGEN_ENABLED")
assert(zoom==13 and vars.UnitNameNPC=="1" and vars[v2]=="1" and vars.UnitNameOwn=="0")
vars[v2]=nil vars[old]="1"
A.command("cinematic") assert(vars[old]=="0")
vars.cameraYawMoveSpeed="99"
A.command("standard") assert(vars[old]=="1" and vars.cameraYawMoveSpeed=="99")
UIParent:Show() UIParent.scripts.OnShow()
local pages=0
for _,w in ipairs(frames) do
    if w.text=="Erweitert" then w.scripts.OnClick() end
    if w.txt then w.scripts.OnClick() pages=pages+1 end
end
assert(pages==9)
A.journal.vars={cameraZoomSpeed={old="36",last="24"}}
A.restore() assert(vars.cameraZoomSpeed=="36")
A.command("cinematic") event(nil,"PLAYER_LOGOUT")
assert(not A.active and zoom==13 and not A.running)
print("PASS migration, native settings, compass, 9 pages, v2/legacy, combat queue, restore, 3 protected labels + ammo, 10000 updates",_VERSION)
-- Simulate native show/hide callbacks and the game's own bindings.
function methods:Show()
    if not self.visible then self.visible=true if self.scripts.OnShow then self.scripts.OnShow(self) end end
end
function methods:Hide()
    if self.visible then self.visible=false if self.scripts.OnHide then self.scripts.OnHide(self) end end
end
function SetUIVisibility(v) assert(not combat) if v then UIParent:Show() else UIParent:Hide() end end
function methods:GetEffectiveScale() return 1 end
function methods:GetCenter() return 500,400 end
local mx,my=500,400
function GetCursorPosition() return mx,my end
local function advance()
    for i=1,10 do
        for _,w in ipairs(frames) do
            if w.visible and w.scripts.OnUpdate then w.scripts.OnUpdate(w,.08) end
        end
    end
end
local book
for _,w in ipairs(frames) do
    if w.name=="JOATrailBook" then book=w book:Hide() JOATrailBook=w end
end
assert(book)
WorldMapFrame=CreateFrame("Frame") WorldMapFrame:Hide()
CharacterFrame=CreateFrame("Frame") CharacterFrame:Hide()
local bags=false
function ToggleAllBags() bags=not bags end
function IsAnyBagOpen() return bags end
function ToggleWorldMap()
    if WorldMapFrame:IsShown() then WorldMapFrame:Hide() else
        SetUIVisibility(true) WorldMapFrame:Show()
    end
end
function hooksecurefunc(k,cb)
    local f=_G[k]
    _G[k]=function(...) f(...) cb(...) end
end
A.watchPanels()
A.mode("Cinematic")
assert(m.autoReturn and not m.wheel)
A.wheel("down") assert(not A.wheelFrame)
SetUIVisibility(false)
ToggleWorldMap() advance() assert(UIParent:IsShown())
ToggleAllBags() ToggleWorldMap() advance() assert(UIParent:IsShown())
ToggleAllBags() advance() assert(not UIParent:IsShown())
SetUIVisibility(true) advance() assert(UIParent:IsShown())
ToggleWorldMap() advance() ToggleWorldMap() advance() assert(UIParent:IsShown())
SetUIVisibility(false)
ToggleAllBags() advance() assert(UIParent:IsShown() and bags)
combat=true ToggleAllBags() advance() assert(UIParent:IsShown())
combat=false advance() assert(not UIParent:IsShown())
m.wheel=true
A.wheel("down") assert(A.wheelFrame:IsShown())
my=535 A.wheel("up") assert(WorldMapFrame:IsShown() and not A.wheelFrame:IsShown())
advance() ToggleWorldMap() advance() assert(not UIParent:IsShown())
my=400 A.wheel("down") A.wheel("up") assert(not UIParent:IsShown())
A.wheel("down") event(nil,"PLAYER_REGEN_DISABLED") assert(not A.wheelFrame:IsShown())
A.wheel("click") A.wheelFrame.items[2].scripts.OnClick(nil,"LeftButton")
assert(bags and UIParent:IsShown()) advance() ToggleAllBags() advance() assert(not UIParent:IsShown())
m.autoReturn=false
ToggleWorldMap() advance() ToggleWorldMap() advance() assert(UIParent:IsShown())
m.autoReturn=true
SetUIVisibility(false) ToggleWorldMap() advance() A.mode() ToggleWorldMap() advance()
assert(UIParent:IsShown())
local youtube=false
for _,f in ipairs(frames) do if f.text=="https://www.youtube.com/@dennis_hilk" then
    f.parent.scripts.OnClick()
    for _,edit in ipairs(frames) do if edit.kind=="EditBox" and edit.text==f.text then youtube=true end end
end end
assert(youtube)
print("PASS UI visibility, M/B, stacked panels, combat wait, opt-out, manual UI, wheel actions/cancel, YouTube copy")
assert(d.Cinematic.loot==false)
local client="deDE"
function GetLocale() return client end
for _,entry in ipairs(A.languages) do
    if entry[1]~="auto" then
        client=entry[1]
        d.language="auto" A.language()
        assert(A.locale==client)
        d.language=client client="xxXX" A.language()
        assert(A.locale==entry[1])
        A.localize() A.bindings()
        if A.locale~="enUS" and A.locale~="deDE" then
            local n=0
            for k,v in pairs(A.translations[A.locale]) do
                n=n+1 assert(A.L(k,"unused")==v and #v>0)
            end
            assert(n==92)
        end
    end
end
d.language="auto" A.language() assert(A.locale=="enUS")
client="deDE" d.language="en" A.language() assert(A.locale=="enUS")
d.language="de" A.language() assert(A.locale=="deDE")
d.language="auto" A.language() A.localize() A.bindings()
A.command("cinematic")
SetUIVisibility(false)
local originalShow=UIParent.Show
local calls=0
UIParent.Show=function() calls=calls+1 error("unexpected UI reveal") end
SetUIVisibility=function() calls=calls+1 error("unexpected visibility change") end
LOOT_ITEM_SELF="Ihr erhaltet Beute: %s."
LOOT_ITEM_SELF_MULTIPLE="Ihr erhaltet Beute: %sx%d."
local link="|cff00ff00|Hitem:123:0:0:0|h[Wollstoff]|h|r"
local function loot(msg) event(nil,"CHAT_MSG_LOOT",msg) end
local n0=#frames
loot("Ihr erhaltet Beute: "..link..".")
assert(#frames==n0)
m.loot=true m.hud=false A.update()
loot(secret) loot("Andere Person erhält "..link..".")
assert(#frames==n0)
loot("Ihr erhaltet Beute: "..link.."x12.")
local layer=frames[n0+1]
assert(layer and layer.parent==WorldFrame and layer.visible)
local function visible(s)
    for i=n0+1,#frames do
        local f=frames[i]
        if f.text==s and f.parent.visible then return true end
    end
end
assert(visible("Wollstoff  ×12"))
loot("Ihr erhaltet Beute: "..link..".") assert(visible("Wollstoff"))
LOOT_ITEM_SELF_MULTIPLE="%2$d × %1$s"
loot("4 × "..link) assert(visible("Wollstoff  ×4"))
YOU_LOOT_MONEY="You loot %s"
event(nil,"CHAT_MSG_MONEY","You loot 5 Silver")
assert(visible("5 Silver") and not visible("Wollstoff  ×12"))
local n1=#frames
for i=1,100 do loot("4 × "..link) end
assert(#frames==n1)
for i=1,6 do advance() end
assert(not layer.visible and not layer.scripts.OnUpdate)
loot("4 × "..link)
m.loot=false A.update()
assert(not layer.visible and not layer.scripts.OnUpdate)
m.loot=true A.update()
loot("4 × "..link)
A.mode() loot("4 × "..link)
assert(not layer.visible and not UIParent:IsShown() and calls==0)
UIParent.Show=originalShow
print("PASS locale resolution and catalog coverage, hidden-UI loot, strict self filters, quantities, money, expiry and immediate disable")
