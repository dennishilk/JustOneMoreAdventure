local _,A=...
local L=A.L
function A.minimap()
    if not Minimap then return end
    local b=CreateFrame("Button","JOACompassButton",Minimap)
    b:SetSize(32,32)
    b:SetFrameStrata("MEDIUM")
    b:SetFrameLevel(Minimap:GetFrameLevel()+8)
    b:RegisterForClicks("LeftButtonUp","RightButtonUp")
    b:RegisterForDrag("LeftButton")
    local icon=b:CreateTexture(nil,"ARTWORK")
    icon:SetSize(26,26)
    icon:SetPoint("CENTER")
    icon:SetTexture(A.media.."Compass")
    local border=b:CreateTexture(nil,"OVERLAY")
    border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
    border:SetSize(54,54)
    border:SetPoint("TOPLEFT",-1,1)
    b:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
    local function place()
        local a=A.db.angle or 3.85
        b:ClearAllPoints()
        b:SetPoint("CENTER",Minimap,"CENTER",math.cos(a)*(Minimap:GetWidth()/2+4),math.sin(a)*(Minimap:GetHeight()/2+4))
    end
    local function drag()
        local x,y=GetCursorPosition()
        local cx,cy=Minimap:GetCenter()
        if not cx then return end
        local s=Minimap:GetEffectiveScale()
        local dx,dy=x/s-cx,y/s-cy
        if math.atan2 then A.db.angle=math.atan2(dy,dx)
        elseif dx~=0 then A.db.angle=math.atan(dy/dx)+(dx<0 and math.pi or 0) end
        place()
    end
    b:SetScript("OnDragStart",function() b:SetScript("OnUpdate",drag) end)
    b:SetScript("OnDragStop",function() b:SetScript("OnUpdate",nil) end)
    b:SetScript("OnHide",function() b:SetScript("OnUpdate",nil) end)
    b:SetScript("OnClick",function(_,key)
        if key=="RightButton" then A.command("toggle") else A.settings() end
    end)
    b:SetScript("OnEnter",function()
        GameTooltip:SetOwner(b,"ANCHOR_LEFT")
        GameTooltip:SetText("Just One More Adventure")
        GameTooltip:AddLine(A.statusText(),1,.8,.4)
        GameTooltip:AddLine(L("Left click • Settings","Linksklick • Einstellungen"),1,1,1)
        GameTooltip:AddLine(L("Right click • Switch mode","Rechtsklick • Modus wechseln"),1,1,1)
        GameTooltip:AddLine(L("Drag • Move","Ziehen • Verschieben"),1,1,1)
        GameTooltip:Show()
    end)
    b:SetScript("OnLeave",function() GameTooltip:Hide() end)
    place()
    A.compass=b
    b:SetShown(not A.db.noIcon)
end
