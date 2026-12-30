local name,A=...
local f=CreateFrame("Frame",nil,WorldFrame or UIParent)
local registered={}
local function register(e)
    local ok,result=pcall(f.RegisterEvent,f,e)
    if ok and result~=false then registered[e]=true end
end
register("PLAYER_LOGIN")
local listening=false
function A.listenLoot()
    local enabled=A.active=="Cinematic" and A.db.Cinematic.loot or false
    if enabled==listening then return end
    listening=enabled
    for _,key in ipairs({"CHAT_MSG_LOOT","CHAT_MSG_MONEY"}) do
        if enabled then register(key)
        elseif registered[key] then
            f:UnregisterEvent(key)
            registered[key]=nil
        end
    end
end
local queued
local function flush()
    queued=nil
    if A.active then A.refresh() end
end
local function schedule()
    if queued then return end
    if C_Timer and C_Timer.After then queued=true C_Timer.After(0,flush) else flush() end
end
local function uiChanged()
    if A.active then A.refresh() end
end
f:SetScript("OnEvent",function(_,event,unit,...)
    if event=="PLAYER_LOGIN" then
        A.language() A.bindings() A.localize()
        A.init()
        A.minimap()
        A.call(A.native)
        for e in string.gmatch([[
            PLAYER_LOGOUT PLAYER_REGEN_ENABLED PLAYER_REGEN_DISABLED PLAYER_ENTERING_WORLD
            UNIT_HEALTH UNIT_HEALTH_FREQUENT UNIT_MAXHEALTH UNIT_POWER_UPDATE UNIT_MAXPOWER
            UNIT_DISPLAYPOWER UNIT_PET PLAYER_EQUIPMENT_CHANGED BAG_UPDATE_DELAYED BAG_UPDATE
            UNIT_INVENTORY_CHANGED DISPLAY_SIZE_CHANGED UI_SCALE_CHANGED
        ]],"%S+") do register(e) end
        A.watchPanels()
    elseif event=="PLAYER_LOGOUT" then A.closeWheel() A.endWatch() A.active=nil A.listenLoot() A.clearLoot() A.stopOverlay() A.restore()
    elseif event=="PLAYER_REGEN_ENABLED" then
        if A.pending then A.update() end
        if A.showLater then A.showLater=nil UIParent:Show() end
        uiChanged()
    elseif event=="PLAYER_REGEN_DISABLED" then A.closeWheel() uiChanged()
    elseif event=="CHAT_MSG_LOOT" or event=="CHAT_MSG_MONEY" then
        if A.active and A.db.Cinematic.loot then A.lootMessage(event,unit) end
    elseif A.active then
        if event:find("^UNIT_") and unit~="player" and unit~="pet" then return end
        schedule()
    end
end)
