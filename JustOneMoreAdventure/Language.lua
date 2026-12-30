local _,A=...
local L=A.L
A.languages={
    {"auto","Auto"},{"deDE","Deutsch"},{"enUS","English"},{"esES","Español (ES)"},
    {"esMX","Español (MX)"},{"frFR","Français"},{"itIT","Italiano"},{"ptBR","Português"},
    {"ruRU","Русский"},{"koKR","한국어"},{"zhCN","简体中文"},{"zhTW","繁體中文"}
}
local aliases={de="deDE",en="enUS",enGB="enUS",ptPT="ptBR"}
function A.resolve(code)
    code=aliases[code] or code
    for _,v in ipairs(A.languages) do
        if code==v[1] then return code end
    end
    return "auto"
end
function A.language()
    local choice=A.resolve(JOAOptions and JOAOptions.language)
    A.choice=choice
    local code=choice=="auto" and A.resolve(GetLocale()) or choice
    A.locale=code=="auto" and "enUS" or code
end
function A.languagePage(d,note,btn,advance)
    local choice=A.resolve(d.language)
    note(L("Language","Sprachauswahl").."    •    "..A.locale.."    /    "..GetLocale(),37)
    for i,entry in ipairs(A.languages) do
        local k=entry[1]
        local title=k=="auto" and L("Automatic (WoW)","Automatisch (WoW)") or entry[2]
        if k=="koKR" or k=="zhCN" or k=="zhTW" or k=="ruRU" then title=title.."  ("..k..")" end
        btn((choice==k and "• " or "")..title,function() d.language=k end,177+215*((i-1)%2),205)
        if i%2==0 then advance(38) end
    end
    note(L("Apply with /reload outside combat. Only the addon language changes.","Außerhalb des Kampfes mit /reload übernehmen. Nur die Addon-Sprache ändert sich."),58)
    if choice~=A.choice and not A.call(InCombatLockdown) then
        btn(L("Apply and reload UI","Übernehmen und UI neu laden"),function()
            if not A.call(InCombatLockdown) then
                A.mode()
                local reload=C_UI and C_UI.Reload or ReloadUI
                if reload then reload() end
            end
        end)
    end
end
