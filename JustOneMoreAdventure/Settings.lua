local _,A=...
local L=A.L
local pages
function A.localize()
pages={
    L("Adventure","Abenteuer"),L("Camera","Kamera"),"HUD",L("Symbols","Symbole"),
    L("Warnings","Warnungen"),L("Profiles","Profile"),L("Keys","Tasten"),
    L("Language","Sprachauswahl"),L("About","Über")
}
end
local expanded=false
local panel,page,pool,count=nil,1,{},{}
local function label(parent,text,x,y,size)
    local f=parent:CreateFontString(nil,"OVERLAY",size or "GameFontNormal")
    f:SetPoint("TOPLEFT",x,-y)
    f:SetText(text)
    return f
end
local function button(parent,text,x,y,w,fn)
    local b=CreateFrame("Button",nil,parent,"UIPanelButtonTemplate")
    b:SetSize(w,25)
    b:SetPoint("TOPLEFT",x,-y)
    b:SetText(text)
    b:SetScript("OnClick",fn)
    return b
end
local function build()
    panel=CreateFrame("Frame","JOATrailBook",UIParent)
    panel:SetSize(625,530)
    panel:SetPoint("CENTER",UIParent,"CENTER",-120,0)
    panel:SetFrameStrata("DIALOG")
    panel:SetMovable(true)
    panel:SetClampedToScreen(true)
    panel:EnableMouse(true)
    panel:RegisterForDrag("LeftButton")
    panel:SetScript("OnDragStart",panel.StartMoving)
    panel:SetScript("OnDragStop",panel.StopMovingOrSizing)
    if UISpecialFrames then table.insert(UISpecialFrames,"JOATrailBook") end
    local bg=panel:CreateTexture(nil,"BACKGROUND")
    bg:SetAllPoints()
    bg:SetColorTexture(.085,.044,.024,.98)
    local leather=panel:CreateTexture(nil,"BORDER")
    leather:SetAllPoints()
    leather:SetTexture("Interface\\DialogFrame\\UI-DialogBox-Background")
    leather:SetVertexColor(.83,.56,.27,.54)
    local function rule(x,y,w,h)
        local line=panel:CreateTexture(nil,"ARTWORK")
        line:SetColorTexture(.68,.46,.21,.65)
        line:SetPoint("TOPLEFT",x,-y)
        line:SetSize(w,h)
    end
    rule(0,0,625,2) rule(0,528,625,2) rule(155,76,1,435) rule(14,69,597,1)
    local logo=panel:CreateTexture(nil,"ARTWORK")
    logo:SetTexture(A.media.."Compass")
    logo:SetSize(54,54)
    logo:SetPoint("TOPLEFT",12,-8)
    label(panel,"Just One More Adventure",79,14,"GameFontNormalLarge")
    panel.status=label(panel,"",80,40,"GameFontHighlightSmall")
    label(panel,"v0.4.0",505,27,"GameFontHighlightSmall")
    local close=CreateFrame("Button",nil,panel,"UIPanelCloseButton")
    close:SetPoint("TOPRIGHT",-2,-3)
    panel.more=button(panel,L("Advanced","Erweitert"),15,185,126,function()
        expanded=not expanded
        if not expanded and page>3 then page=1 end
        A.draw()
    end)
    panel.nav={}
    for i,title in ipairs(pages) do
        local b=CreateFrame("Button",nil,panel)
        b:SetSize(137,31)
        b:SetPoint("TOPLEFT",10,-80-(i-1)*33-(i>3 and 42 or 0))
        b:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight")
        b.txt=label(b,title,10,8)
        b:SetScript("OnClick",function() page=i A.draw() end)
        panel.nav[i]=b
    end
end
local function take(kind,create,x,y)
    local i=(count[kind] or 0)+1
    count[kind]=i
    pool[kind]=pool[kind] or {}
    local w=pool[kind][i] or create(i)
    pool[kind][i]=w
    w:ClearAllPoints()
    w:SetPoint("TOPLEFT",panel,"TOPLEFT",x,-y)
    w:Show()
    return w
end
function A.draw()
    if not panel or not panel:IsShown() then return end
    for _,list in pairs(pool) do for _,w in ipairs(list) do w:Hide() end end
    count={}
    local d=A.db
    local m=d.Cinematic
    local function profileName(k)
        if k=="Classic" then return L("Original camera","Eigene Kamera") end
        if k=="Hunting" then return L("Hunting","Jagd") end
        if k=="Exploration" then return L("Exploration","Erkundung") end
        return k
    end
    local h,p=d.hud,d.profiles[m.profile]
    local y=90
    panel.status:SetText(A.statusText())
    panel.more:SetText(expanded and L("Less","Weniger") or L("Advanced","Erweitert"))
    for i,b in ipairs(panel.nav) do
        b:SetShown(i<=3 or expanded)
        if i==page then b.txt:SetTextColor(1,.83,.44) else b.txt:SetTextColor(.79,.70,.54) end
    end
    local function note(s,height)
        local f=take("note",function() return label(panel,"",0,0,"GameFontHighlight") end,177,y)
        f:SetWidth(430)
        f:SetJustifyH("LEFT")
        f:SetText(s)
        y=y+(height or 34)
    end
    local function btn(s,fn,x,w)
        local b=take("btn",function() return button(panel,"",0,0,100) end,x or 177,y,w)
        b:SetWidth(w or 420)
        b:SetText(s)
        b:SetScript("OnClick",function() fn() A.draw() end)
        if not x then y=y+36 end
    end
    local function changed(t)
        if A.compass then A.compass:SetShown(not d.noIcon) end
        if t==m or t==p then A.update() else A.refresh() end
    end
    local function check(t,k,s)
        local b=take("check",function()
            local f=CreateFrame("CheckButton",nil,panel,"UICheckButtonTemplate")
            f:SetSize(26,26)
            f.caption=label(f,"",30,6,"GameFontHighlight")
            f:SetHitRectInsets(0,-370,0,0)
            return f
        end,175,y)
        b.caption:SetText(s)
        b:SetChecked(t[k] or false)
        b:SetScript("OnClick",function(self) t[k]=self:GetChecked() and true or false changed(t) A.draw() end)
        y=y+31
    end
    local function slide(t,k,s,lo,hi,step)
        local b=take("slide",function(i)
            local f=CreateFrame("Slider","JOAValue"..i,panel,"OptionsSliderTemplate")
            f:SetSize(216,18)
            f.caption=label(f,"",-202,-2)
            for _,suffix in ipairs({"Low","High","Text"}) do
                local text=_G[f:GetName()..suffix]
                if text then text:Hide() end
            end
            return f
        end,383,y+5)
        b:SetScript("OnValueChanged",nil)
        b:SetMinMaxValues(lo,hi)
        b:SetValueStep(step)
        if b.SetObeyStepOnDrag then b:SetObeyStepOnDrag(true) end
        b:SetValue(t[k])
        local function caption() b.caption:SetText(s.."  |cffffefcc"..string.format(step<1 and "%.2f" or "%.0f",t[k]).."|r") end
        caption()
        b:SetScript("OnValueChanged",function(_,v)
            local n=math.floor(v/step+.5)*step
            if n~=t[k] then t[k]=n caption() changed(t) end
        end)
        y=y+36
    end
    local symbols={L("Health","Leben"),L("Mana","Mana"),L("Pet","Begleiter"),L("Ammo","Munition")}
    local keys={"hp","mana","pet","ammo"}
    if page==1 then
        note(L("Choose a mode","Modus wählen"),29)
        btn("Standard",function() A.mode() end,177,200)
        btn("Cinematic",function() A.mode("Cinematic") end,387,210)
        y=y+46
        note(L("Standard restores your own WoW settings.","Standard stellt deine eigenen WoW-Einstellungen wieder her."),42)
        note("|cffffce7dCinematic|r",28)
        check(m,"names",L("Hide all names and plates","Alle Namen und Plaketten ausblenden"))
        check(m,"numbers",L("Hide damage and healing numbers","Schadens- und Heilzahlen ausblenden"))
        check(m,"hud",L("Show mini HUD","Mini-HUD anzeigen"))
        check(m,"pov",L("Zoom into first person","In die Egoansicht zoomen"))
        check(m,"autoReturn",L("Hide UI again after closing windows","Interface nach Fensterschluss wieder ausblenden"))
        check(m,"wheel",L("Enable Adventure Wheel","Adventure Wheel aktivieren"))
        check(m,"loot",L("Show personal loot","Eigene Beute anzeigen"))
        y=y+6
        if m.wheel then
            local key=A.call(GetBindingKey,"JOA_WHEEL")
            note(key and (L("Hold to select  •  ","Zum Auswählen halten  •  ")..key) or L("Assign a key in Key Bindings → AddOns, or try /joa wheel.","Taste unter Tastaturbelegung → AddOns wählen oder /joa wheel testen."),48)
        else
            note(L("Alt+Y hides the game interface. Window return applies only if it was hidden first.","Alt+Y versteckt das Interface. Die Rückkehr greift nur bei zuvor verstecktem Interface."),48)
        end
        check(d,"noIcon",L("Hide minimap icon","Minimapsymbol ausblenden"))
    elseif page==2 then
        note(L("Camera profile  •  ","Kameraprofil  •  ")..profileName(m.profile))
        for i,k in ipairs({"yaw","pitch","zoom"}) do
            check(p,"use"..k,({L("Horizontal turn","Horizontal drehen"),L("Vertical turn","Vertikal drehen"),L("Zoom speed","Zoomtempo")})[i])
            slide(p,k,L("Speed","Tempo"),1,k=="zoom" and 50 or 200,1)
        end
        check(p,"follow",L("Disable automatic follow","Automatische Nachführung aus"))
        check(p,"shake",L("Reduce unexpected motion (experimental)","Unerwartete Bewegung reduzieren (Test)"))
        note(L("Client speed controls only. Direct mouse input is unchanged. Check /joa debug for unavailable CVars.","Client-Tempo ohne Glättung direkter Mausbewegungen. /joa debug zeigt fehlende CVars."))
    elseif page==3 then
        check(m,"hud",L("Show HUD","HUD anzeigen"))
        check(h,"hidden",L("Keep with hidden interface","Bei verstecktem Interface behalten"))
        check(h,"combat",L("Only in combat","Nur im Kampf"))
        check(h,"compact",L("Compact","Kompakt"))
        check(h,"cross",L("Crosshair","Fadenkreuz"))
        check(h,"unlock",L("Unlock position sliders","Positionsregler entsperren"))
        if h.unlock then slide(h,"x","X (%)",-49,49,.5) slide(h,"y","Y (%)",0,100,.5) end
        slide(h,"scale",L("Scale","Größe"),.5,2,.05)
        slide(h,"opacity",L("Opacity","Deckkraft"),0,1,.05)
        slide(h,"gap",L("Gap","Abstand"),0,50,1)
        slide(h,"font",L("Font","Schrift"),10,28,1)
    elseif page==4 then
        for i,k in ipairs(keys) do
            check(h,k,symbols[i])
            slide(h,k.."a",L("Opacity","Deckkraft"),0,1,.05)
            if i<4 then check(h,k.."full",L("Hide at 100%","Bei 100 % ausblenden")) end
        end
    elseif page==5 then
        for i,k in ipairs(keys) do
            check(h,k.."warn",symbols[i]..L(" • highlight"," • farbig warnen"))
            slide(h,k.."l",symbols[i]..(i<4 and " %" or ""),0,i==4 and 1000 or 100,1)
        end
        check(h,"pulse",L("Pulse at low health","Bei wenig Leben pulsieren"))
        check(h,"sound",L("Ammo sound","Munitionston"))
        note(L("Thresholds require readable values. Protected percentages are display only.","Schwellen benötigen lesbare Werte. Geschützte Prozentwerte sind reine Anzeigen."))
    elseif page==6 then
        local list={}
        for k in pairs(d.profiles) do list[#list+1]=k end
        table.sort(list)
        local function selectProfile(k)
            m.profile=k
            changed(m)
        end
        note(L("Click to assign a camera profile to ","Kameraprofil zuweisen für ").."Cinematic")
        for i,k in ipairs(list) do
            btn((k==m.profile and "• " or "")..profileName(k),function() selectProfile(k) end,177+215*((i-1)%2),205)
            if i%2==0 then y=y+34 end
        end
        if #list%2==1 then y=y+34 end
        if #list<15 then
            local edit=take("edit",function()
                local f=CreateFrame("EditBox",nil,panel,"InputBoxTemplate")
                f:SetSize(194,28) f:SetAutoFocus(false) f:SetMaxLetters(20)
                f:SetScript("OnEscapePressed",f.ClearFocus)
                return f
            end,185,y)
            btn(L("Copy under new name","Als Kopie anlegen"),function()
                local k=edit:GetText():match("^%s*(.-)%s*$")
                if k~="" and not k:find("|",1,true) and not d.profiles[k] then
                    d.profiles[k]=A.copy(p) selectProfile(k) edit:SetText("") edit:ClearFocus()
                end
            end,392,205)
        end
        y=y+40
        note(L("Only Cinematic uses the selected profile.","Das gewählte Profil gilt nur für Cinematic."))
    elseif page==7 then
        note(L("Key Bindings → AddOns → Just One More Adventure","Tastaturbelegung → AddOns → Just One More Adventure"),55)
        for _,k in ipairs({"TOGGLE","POV","HUD","RESTORE","BACK","WHEEL","BAGS"}) do
            note(_G["BINDING_NAME_JOA_"..k].."    |cffffcb76"..(A.call(GetBindingKey,"JOA_"..k) or "–").."|r")
        end
        note("/joa toggle   •   /joa pov   •   /joa hud\n/joa cinematic   •   /joa standard\n/joa restore   •   /joa back   •   /joa debug")
    elseif page==8 then
        A.languagePage(d,note,btn,function(dy) y=y+dy end)
    elseif page==9 then
        take("about",function() return A.about(panel) end,177,89)
    end
end
function A.settings()
    page=1
    expanded=false
    if not panel then build() elseif panel:IsShown() then panel:Hide() return end
    panel:Show()
    A.draw()
end
