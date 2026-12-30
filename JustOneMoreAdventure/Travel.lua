local _,A=...
local L,call=A.L,A.call
local watch=CreateFrame("Frame",nil,WorldFrame or UIParent)
local phase,elapsed,quiet,age
local function shown(name)
    local f=_G[name]
    return f and call(f.IsShown,f)
end
local function openPanel()
    if shown("WorldMapFrame") or shown("QuestLogFrame") or shown("CharacterFrame")
        or shown("PlayerSpellsFrame") or shown("SpellBookFrame") or shown("JOATrailBook")
        or call(IsAnyBagOpen) or shown("ContainerFrameCombinedBags") then return true end
    for i=1,6 do if shown("ContainerFrame"..i) then return true end end
end
local function busy()
    if call(GetCurrentKeyBoardFocus) or call(IsCinematicPlaying) or call(UnitIsDeadOrGhost,"player") then return true end
    for _,k in ipairs({"GameMenuFrame","SettingsPanel","MerchantFrame","BankFrame","MailFrame",
        "TradeFrame","AuctionHouseFrame","AuctionFrame","GossipFrame","QuestFrame","LootFrame",
        "StaticPopup1","StaticPopup2","StaticPopup3","StaticPopup4","CinematicFrame","MovieFrame"}) do
        if shown(k) then return true end
    end
end
local function visibility(on)
    if call(InCombatLockdown) then return false end
    if SetUIVisibility then pcall(SetUIVisibility,on)
    else pcall(on and UIParent.Show or UIParent.Hide,UIParent) end
    return UIParent:IsShown()==on
end
function A.endWatch()
    watch:SetScript("OnUpdate",nil)
    phase=nil
end
local function update(_,dt)
    elapsed=elapsed+dt
    if elapsed<.065 then return end
    age=age+elapsed
    local step=elapsed
    elapsed=0
    if not A.active or not A.db.Cinematic.autoReturn or not UIParent:IsShown() then
        A.endWatch()
    elseif openPanel() then
        phase="open"
        quiet=0
    elseif phase=="probe" then
        -- A plain Toggle UI with no travel panel is a manual request. Leave it alone.
        if age>.45 then A.endWatch() end
    elseif busy() then
        A.endWatch()
    elseif not call(InCombatLockdown) then
        quiet=quiet+step
        if quiet>=.15 then
            A.endWatch()
            if not visibility(false) then A.say(L("Use Toggle UI to hide the interface.","Interface mit Alt+Y ausblenden.")) end
        end
    end
end
local function begin()
    if not A.active or not A.db.Cinematic.autoReturn then return end
    phase,elapsed,age,quiet="probe",0,0,0
    watch:SetScript("OnUpdate",update)
end
function A.uiVisibility()
    if UIParent:IsShown() then begin() else A.endWatch() end
end
local function afterToggle()
    if not A.active or not A.db.Cinematic.autoReturn then return end
    if not UIParent:IsShown() and openPanel() and not call(InCombatLockdown) then
        visibility(true)
    end
    if phase and openPanel() then phase="open" quiet=0 end
end
function A.watchPanels()
    UIParent:HookScript("OnShow",function() A.uiVisibility() A.refresh() end)
    UIParent:HookScript("OnHide",function() A.uiVisibility() A.refresh() end)
    if hooksecurefunc then
        for _,k in ipairs({"ToggleBackpack","ToggleAllBags","ToggleBag","ToggleWorldMap","ToggleCharacter","ToggleQuestLog"}) do
            if type(_G[k])=="function" then pcall(hooksecurefunc,k,afterToggle) end
        end
    end
end
local function petBook()
    local u=PlayerSpellsUtil
    if not call(UnitExists,"pet") then return false end
    if u and u.ToggleSpellBookFrame and u.SpellBookCategories and u.SpellBookCategories.Pet then
        u.ToggleSpellBookFrame(u.SpellBookCategories.Pet)
    elseif ToggleSpellBook and BOOKTYPE_PET then ToggleSpellBook(BOOKTYPE_PET)
    else return false end
end
function A.travel(which)
    if not A.db or call(InCombatLockdown) then
        A.say(L("Available outside combat.","Außerhalb des Kampfes verfügbar."))
        return
    end
    local fn,arg
    if which=="map" then fn=ToggleWorldMap
    elseif which=="bags" then fn=ToggleAllBags or ToggleBackpack
    elseif which=="quests" then fn=ToggleQuestLog
    elseif which=="character" then fn,arg=ToggleCharacter,"PaperDollFrame"
    elseif which=="pet" then fn=petBook
    elseif which=="settings" then fn=A.settings end
    local hidden=not UIParent:IsShown()
    if hidden and not visibility(true) then
        A.say(L("Show the interface first.","Bitte zuerst das Interface einblenden."))
        return
    end
    local ok,result
    if fn then
        if arg then ok,result=pcall(fn,arg) else ok,result=pcall(fn) end
    end
    if not ok or result==false then
        if hidden and not openPanel() then A.endWatch() visibility(false) end
        A.say(L("Panel unavailable: ","Fenster nicht verfügbar: ")..tostring(which))
    else afterToggle() end
end
