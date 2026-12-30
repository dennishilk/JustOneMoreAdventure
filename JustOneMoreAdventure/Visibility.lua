local _,A=...
local L=A.L
-- The misspelling in UnitNameHostleNPC is used by Blizzard's Forever UI.
A.vars.numbers={
    "floatingCombatTextCombatDamage_v2",
    "floatingCombatTextCombatDamage",
    "floatingCombatTextPetMeleeDamage_v2",
    "floatingCombatTextPetMeleeDamage",
    "floatingCombatTextPetSpellDamage_v2",
    "floatingCombatTextPetSpellDamage",
    "floatingCombatTextCombatDamagePet_v2",
    "floatingCombatTextCombatDamagePet",
    "floatingCombatTextCombatHealing_v2",
    "floatingCombatTextCombatHealing",
    "floatingCombatTextCombatLogPeriodicHealing_v2",
    "floatingCombatTextCombatLogPeriodicHealing",
    "enableFloatingCombatText_v2",
    "enableFloatingCombatText",
    "floatingCombatTextCombatDamageAllAutos_v2",
    "floatingCombatTextCombatLogPeriodicDamage_v2",
}
A.vars.names={
    "UnitNameOwn",
    "UnitSurnameOwn",
    "UnitNameFriendlyPetName",
    "UnitNameFriendlyMinionName",
    "UnitNameFriendlyPlayerName",
    "UnitNameEnemyPlayerName",
    "UnitNameEnemyPetName",
    "UnitNameEnemyMinionName",
    "UnitNamePlayerGuild",
    "UnitNamePlayerPVPTitle",
    "UnitNameFriendlyGuardianName",
    "UnitNameEnemyGuardianName",
    "UnitNameFriendlyTotemName",
    "UnitNameEnemyTotemName",
    "UnitNameNPC",
    "UnitNameHostleNPC",
    "UnitNameHostileNPC",
    "UnitNameInteractiveNPC",
    "UnitNameFriendlySpecialNPCName",
    "UnitNameNonCombatCreatureName",
    "nameplateShowFriends",
    "nameplateShowFriendlyPlayers",
    "nameplateShowFriendlyNpcs",
    "nameplateShowFriendlyPlayerMinions",
    "nameplateShowFriendlyPlayerPets",
    "nameplateShowFriendlyPlayerGuardians",
    "nameplateShowFriendlyPlayerTotems",
    "nameplateShowEnemies",
    "nameplateShowEnemyMinions",
    "nameplateShowEnemyMinus",
    "nameplateShowAll",
    "nameplateShowSelf",
}
function A.native()
    if not Settings or not Settings.RegisterCanvasLayoutCategory then return end
    local f=CreateFrame("Frame",nil,UIParent)
    f:Hide()
    local function label(s,y,style)
        local l=f:CreateFontString(nil,"OVERLAY",style or "GameFontHighlight")
        l:SetPoint("TOPLEFT",20,-y)
        l:SetText(s)
        return l
    end
    label("Just One More Adventure",24,"GameFontNormalLarge")
    local status=label("",61)
    local function button(s,x,mode)
        local b=CreateFrame("Button",nil,f,"UIPanelButtonTemplate")
        b:SetSize(190,28)
        b:SetPoint("TOPLEFT",x,-94)
        b:SetText(s)
        b:SetScript("OnClick",function() A.mode(mode) end)
    end
    button("Standard",20,nil)
    button("Cinematic",220,"Cinematic")
    label(L("Standard restores your WoW settings.","Standard stellt deine WoW-Einstellungen wieder her."),145)
    label("Cinematic",205,"GameFontNormalLarge")
    local checks={}
    local m=A.db.Cinematic
    local function option(k,title,y)
        local b=CreateFrame("CheckButton",nil,f,"UICheckButtonTemplate")
        b:SetSize(26,26)
        b:SetPoint("TOPLEFT",20,-y)
        b:SetHitRectInsets(0,-325,0,0)
        local l=b:CreateFontString(nil,"OVERLAY","GameFontHighlight")
        l:SetPoint("LEFT",b,"RIGHT",6,0)
        l:SetText(title)
        b:SetScript("OnClick",function() m[k]=b:GetChecked() and true or false A.update() end)
        checks[k]=b
    end
    option("names",L("Hide all names and plates","Alle Namen und Plaketten ausblenden"),242)
    option("numbers",L("Hide damage and healing numbers","Schadens- und Heilzahlen ausblenden"),277)
    option("hud",L("Show mini HUD","Mini-HUD anzeigen"),312)
    option("pov",L("Zoom into first person","In die Egoansicht zoomen"),347)
    option("loot",L("Show personal loot","Eigene Beute anzeigen"),382)
    label(L("More settings via the minimap compass or /joa.","Weitere Einstellungen am Minimap-Kompass oder mit /joa."),430)
    A.nativeRefresh=function()
        status:SetText(A.statusText())
        for k,b in pairs(checks) do b:SetChecked(m[k] or false) end
    end
    f:SetScript("OnShow",A.nativeRefresh)
    local category=Settings.RegisterCanvasLayoutCategory(f,"Just One More Adventure")
    Settings.RegisterAddOnCategory(category)
end
