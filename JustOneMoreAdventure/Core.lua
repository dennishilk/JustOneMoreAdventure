local _, A = ...
function A.L(en,de)
    if A.locale=="deDE" then return de or en end
    local dict=A.translations and A.translations[A.locale]
    return (dict and dict[en]) or en
end
function A.call(fn,...)
    if type(fn)=="function" then
        local ok,a,b,c,d,e,f,g=pcall(fn,...)
        if ok and not (issecretvalue and (issecretvalue(a) or issecretvalue(b))) then return a,b,c,d,e,f,g end
    end
end
function A.copy(t)
    local result={}
    for k,v in pairs(t) do result[k]=type(v)=="table" and A.copy(v) or v end
    return result
end
A.media="Interface\\AddOns\\JustOneMoreAdventure\\Media\\"
function A.init()
    local _,class=UnitClass("player")
    A.hunter=class=="HUNTER"
    local d=JOAOptions or {}
    d.hud=d.hud or {hp=true,mana=true,pet=true,ammo=true,hidden=true,x=0,y=6,scale=1,opacity=.5,
        gap=12,font=16,hpa=1,manaa=1,peta=1,ammoa=1,hpl=25,manal=15,petl=25,ammol=50}
    d.profiles=d.profiles or {Exploration={yaw=45,pitch=45,zoom=8,useyaw=true,usepitch=true,usezoom=true,follow=true},
        Hunting={yaw=85,pitch=85,zoom=18,useyaw=true,usepitch=true,usezoom=true,follow=true},
        Classic={yaw=100,pitch=100,zoom=20}}
    if d.schema~=2 then
        local old=d.Cinematic or {}
        d.Cinematic={profile=old.profile or "Exploration",pov=old.pov~=false,hud=true,names=true,numbers=true}
        d.motion,d.poses,d.Classic,d.Immersive,d.Clean,d.last,d.edit=nil,nil,nil,nil,nil,nil,nil
        d.schema=2
    end
    if d.Cinematic.autoReturn==nil then d.Cinematic.autoReturn=true end
    if d.Cinematic.loot==nil then d.Cinematic.loot=false end
    A.db=d
    JOAOptions=d
    JOARecovery=JOARecovery or {}
    A.journal=JOARecovery
    A.restore()
end
function A.say(s) print("|cffedbb72JOA|r  "..s) end
function A.statusText()
    local s=A.active or "Standard"
    if A.pending then s=s..A.L(" • after combat"," • nach dem Kampf") end
    return s
end
function A.update()
    A.listenLoot()
    if not A.active or not A.db.Cinematic.loot then A.clearLoot() end
    if not A.active or not A.db.Cinematic.wheel then A.closeWheel() end
    if not A.active or not A.db.Cinematic.autoReturn then A.endWatch() end
    A.apply()
    A.refresh()
    A.draw()
    if A.nativeRefresh then A.nativeRefresh() end
end
function A.mode(name)
    A.active=name=="Cinematic" and name or nil
    A.update()
end
function A.command(s)
    if not A.db then return end
    s=s:lower():match("^%s*(.-)%s*$")
    local m=A.db.Cinematic
    if s=="toggle" or s=="film" then
        if A.active then A.mode() else A.mode("Cinematic") end
    elseif s=="standard" or s=="restore" or s=="classic" then A.mode()
    elseif s=="back" then
        A.mode()
        if not A.call(InCombatLockdown) then UIParent:Show() else A.showLater=true end
    elseif s=="hud" or s=="pov" then m[s]=not m[s] A.update()
    elseif s=="wheel" then A.wheel("click")
    elseif s=="bags" then A.travel("bags")
    elseif s=="backup" then A.snapshot()
    elseif s=="recover" then
        if A.confirm and GetTime()<A.confirm then A.recover() A.confirm=nil
        else A.confirm=GetTime()+5 A.say(A.L("Repeat /joa recover within 5 seconds to overwrite settings.","Zum Überschreiben /joa recover binnen 5 Sekunden wiederholen.")) end
    elseif s=="debug" then A.report()
    elseif s=="cinematic" or s=="immersive" then A.mode("Cinematic")
    else A.settings() end
end
SLASH_JUSTONEMOREADVENTURE1="/joa"
SlashCmdList.JUSTONEMOREADVENTURE=A.command
JOACommand=A.command
function A.bindings()
    BINDING_HEADER_JOA="Just One More Adventure"
    BINDING_NAME_JOA_TOGGLE="Standard / Cinematic"
    BINDING_NAME_JOA_POV=A.L("First person in Cinematic","Egoansicht in Cinematic")
    BINDING_NAME_JOA_HUD="Cinematic HUD"
    BINDING_NAME_JOA_RESTORE="Standard"
    BINDING_NAME_JOA_WHEEL=A.L("Adventure Wheel (hold)","Adventure Wheel (halten)")
    BINDING_NAME_JOA_BAGS=A.L("Open or close bags","Taschen öffnen oder schließen")
    BINDING_NAME_JOA_BACK=A.L("Return and show interface","Zurück mit Interface")
end
A.bindings()
