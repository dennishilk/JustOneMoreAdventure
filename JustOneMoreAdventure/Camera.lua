local _,A=...
local call=A.call
local get=(C_CVar and C_CVar.GetCVar) or GetCVar
local set=(C_CVar and C_CVar.SetCVar) or SetCVar
A.vars={
    yaw={"cameraYawMoveSpeed"},pitch={"cameraPitchMoveSpeed"},zoom={"cameraZoomSpeed"},
    follow={"cameraSmoothStyle"},shake={"CameraReduceUnexpectedMovement"},

}
A.status={}
local function same(a,b)
    return a==b or (tonumber(a)~=nil and tonumber(a)==tonumber(b))
end
local function write(k,v)
    if type(set)~="function" then return false end
    return pcall(set,k,tostring(v))
end
local function sync(want)
    local j=A.journal
    j.vars=j.vars or {}
    for k,r in pairs(j.vars) do
        local now=call(get,k)
        if now==nil then A.status[k]="?"
        elseif not same(now,r.last) then
            A.status[k]="!"
            j.vars[k]=nil
        elseif not want[k] then
            write(k,r.old)
            if same(call(get,k),r.old) then j.vars[k]=nil A.status[k]="-" else A.status[k]="?" end
        end
    end
    for k,v in pairs(want) do
        local now=call(get,k)
        if now==nil or now=="" then A.status[k]="?"
        elseif A.status[k]~="!" and not same(now,v) then
            local r=j.vars[k] or {old=now}
            j.vars[k]=r
            r.last=tostring(v)
            write(k,v)
            local read=call(get,k)
            if read~=nil then r.last=read end
            A.status[k]=same(read,v) and "+" or "?"
        end
    end
end
local function zoom(enabled)
    local j=A.journal
    local z=call(GetCameraZoom)
    if type(z)~="number" or not CameraZoomIn or not CameraZoomOut then return end
    if enabled and not A.zooming then
        A.zooming=true
        if z>0 then
            j.distance=z
            pcall(CameraZoomIn,z)
        end
    elseif not enabled then
        A.zooming=nil
        if j.distance then
            local d=j.distance-z
            if math.abs(d)<0.01 or pcall(d>0 and CameraZoomOut or CameraZoomIn,math.abs(d)) then
                j.distance=nil
            end
        end
    end
end
function A.apply()
    if call(InCombatLockdown) then A.pending=true return end
    A.pending=nil
    local m=A.active and A.db[A.active]
    local want={}
    if m then
        local p=A.db.profiles[m.profile]
        for key,names in pairs(A.vars) do
            local v
            if key=="yaw" or key=="pitch" or key=="zoom" then
                if p["use"..key] then v=p[key] end
            elseif key=="follow" or key=="shake" then
                if p[key] then v=key=="shake" and 1 or 0 end
            elseif m[key] then v=0 end
            if v then for _,k in ipairs(names) do want[k]=v end end
        end
    end
    sync(want)
    zoom(m and m.pov)
end
function A.restore()
    A.apply()
end
function A.snapshot()
    if A.active or call(InCombatLockdown) or next(A.journal.vars or {}) then return end
    local t={}
    for _,names in pairs(A.vars) do for _,k in ipairs(names) do t[k]=call(get,k) end end
    A.db.backup=t
    A.db.distance=call(GetCameraZoom)
    A.say(A.L("Baseline saved. Use /reload to flush to disk.","Stand gesichert. Mit /reload auf Platte schreiben."))
end
function A.recover()
    if A.active or call(InCombatLockdown) or not A.db.backup then return end
    for k,v in pairs(A.db.backup) do
        if call(get,k)~=nil then write(k,v) end
    end
    A.journal.distance=A.db.distance
    zoom(false)
    A.say(A.L("Baseline requested. Verify with /joa debug.","Wiederherstellung angefordert. Mit /joa debug prüfen."))
end
function A.report()
    A.say(A.statusText().." • Zoom "..tostring(call(GetCameraZoom) or "?").." • HUD "..tostring(A.db.Cinematic.hud))
    for _,k in ipairs({"hp","mana","pet","ammo"}) do A.say(k.."  "..(A.hudState[k] or "-")) end
    for _,key in ipairs({"numbers","names","zoom","yaw","pitch","shake","follow"}) do
        for _,k in ipairs(A.vars[key]) do
            local v=call(get,k)
            if v~=nil or k=="floatingCombatTextCombatDamage_v2" then
                A.say(k.."  "..tostring(v or "?").."  "..(A.status[k] or ""))
            end
        end
    end
end
