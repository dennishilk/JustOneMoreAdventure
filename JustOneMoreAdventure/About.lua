local _,A=...
local L=A.L
local links={
    {"Website","https://www.dennishilk.com"},
    {"GitHub","https://github.com/dennishilk"},
    {"YouTube","https://www.youtube.com/@dennis_hilk"},
    {"Support","https://buymeacoffee.com/dennishilk"}
}
function A.about(parent)
    local f=CreateFrame("Frame",nil,parent)
    f:SetSize(428,388)
    local function text(s,x,y,font)
        local t=f:CreateFontString(nil,"OVERLAY",font or "GameFontHighlightSmall")
        t:SetPoint("TOPLEFT",x,-y)
        t:SetJustifyH("LEFT")
        t:SetText(s)
        return t
    end
    local function box(parent,x,y,w,h,r,g,b)
        local t=parent:CreateTexture(nil,"BACKGROUND")
        t:SetPoint("TOPLEFT",x,-y)
        t:SetSize(w,h)
        t:SetColorTexture(r,g,b,1)
    end
    text("Just One More Adventure",0,0,"GameFontNormalLarge")
    text(L("Less interface. More world.","Weniger Interface. Mehr Spielwelt."),1,24)
    box(f,0,50,98,98,.62,.44,.21)
    local portrait=f:CreateTexture(nil,"ARTWORK")
    portrait:SetTexture(A.media.."Author")
    portrait:SetSize(94,94)
    portrait:SetPoint("TOPLEFT",2,-52)
    text("Dennis Hilk (nebu)",114,50,"GameFontNormalLarge")
    text(L("Open-source developer from East Frisia","Open-Source-Entwickler aus Ostfriesland"),114,76)
    text("WoW Forever  •  EU Normal PvE",114,91)
    text(L("Character","Charakter").."  Dennis Hilk",114,106)
    text(L("Guild","Gilde").."  Ostfriesen Raid",114,121)
    text(L("For the Horde!","Für die Horde!"),114,137,"GameFontNormal"):SetTextColor(.97,.41,.25)
    local copy=CreateFrame("EditBox",nil,f,"InputBoxTemplate")
    copy:SetAutoFocus(false)
    copy:SetSize(406,23)
    copy:SetPoint("TOPLEFT",9,-295)
    copy:SetScript("OnEscapePressed",function(self) self:ClearFocus() self:Hide() end)
    copy:SetScript("OnEnterPressed",function(self) self:ClearFocus() self:Hide() end)
    copy:Hide()
    local hint=text(L("Select a link to copy it with Ctrl+C.","Link auswählen und mit Strg+C kopieren."),2,301)
    copy:SetScript("OnShow",function() hint:Hide() end)
    copy:SetScript("OnHide",function() hint:Show() end)
    f:SetScript("OnHide",function() copy:ClearFocus() copy:Hide() end)
    for i,link in ipairs(links) do
        local url=link[2]
        local b=CreateFrame("Button",nil,f)
        b:SetPoint("TOPLEFT",0,-162-32*(i-1))
        b:SetSize(425,28)
        box(b,0,0,425,28,.16,.098,.049)
        box(b,0,0,2,28,.66,.45,.21)
        b:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight")
        local title=b:CreateFontString(nil,"OVERLAY","GameFontNormalSmall")
        title:SetPoint("LEFT",10,0)
        title:SetText(i==4 and L("Support","Support") or link[1])
        local value=b:CreateFontString(nil,"OVERLAY","GameFontHighlightSmall")
        value:SetPoint("LEFT",84,0)
        value:SetText(url)
        b:SetScript("OnClick",function()
            copy:SetText(url) copy:Show() copy:SetFocus() copy:HighlightText()
        end)
    end
    text(L("Made for quiet journeys with Hinnerk and Kluntje.","Für ruhige Streifzüge mit Hinnerk und Kluntje."),1,331,"GameFontHighlight")
    text(L("Local only  •  No telemetry  •  MIT","Rein lokal  •  Keine Telemetrie  •  MIT"),1,354)
    return f
end
