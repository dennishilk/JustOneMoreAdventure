local _,A=...
-- Receipts only. Never open a loot window, toggle UI visibility or take loot.
local patterns,rows={},{}
local layer
local function escape(s)
    return (s:gsub("([%^%$%(%)%%%.%[%]%*%+%-%?])","%%%1"))
end
local function plain(s)
    return (s:gsub("|c%x%x%x%x%x%x%x%x",""):gsub("|cn[%w_]+:",""):gsub("|r",""))
end
local function formatPattern(fmt)
    if patterns[fmt] then return patterns[fmt] end
    local tokens,at={},1
    local original=fmt
    fmt=plain(fmt)
    while at<=#fmt do
        local first,last,kind=fmt:find("%%%d*%$?([sd])",at)
        if not first then tokens[#tokens+1]=escape(fmt:sub(at)) break end
        tokens[#tokens+1]=escape(fmt:sub(at,first-1))
        tokens[#tokens+1]=kind=="s" and "(.+)" or "(%d+)"
        at=last+1
    end
    local p="^"..table.concat(tokens).."$"
    patterns[original]=p
    return p
end
local function match(s,key)
    local fmt=_G[key]
    if type(fmt)=="string" and fmt~="" then return s:match(formatPattern(fmt)) end
end
local function receipt(event,s)
    if issecretvalue and issecretvalue(s) then return end
    if type(s)~="string" or #s>4096 then return end
    s=plain(s)
    if event=="CHAT_MSG_MONEY" then
        local money=match(s,"YOU_LOOT_MONEY") or match(s,"YOU_LOOT_MONEY_GUILD") or match(s,"LOOT_MONEY_SPLIT")
        if money then return money,"Interface\\Icons\\INV_Misc_Coin_01" end
        return
    end
    if event~="CHAT_MSG_LOOT" then return end
    local a,b=match(s,"LOOT_ITEM_SELF_MULTIPLE")
    local count=1
    if a and b then
        count=tonumber(b) or tonumber(a)
        if not count or count<1 then return end
    elseif not match(s,"LOOT_ITEM_SELF") then return end
    local id,title=s:match("|Hitem:(%d+)[^|]*|h%[([^|]+)%]|h")
    if not id then return end
    local texture=A.call(C_Item and C_Item.GetItemIconByID or GetItemIcon,tonumber(id))
    return title..(count>1 and "  ×"..count or ""),texture or "Interface\\Icons\\INV_Misc_Bag_08"
end
local function layout()
    local visible=0
    for _,row in ipairs(rows) do
        if row.life>0 then
            row:ClearAllPoints()
            row:SetPoint("RIGHT",layer,"RIGHT",0,visible*32)
            row:Show()
            visible=visible+1
        else row:Hide() end
    end
    if visible==0 then layer:SetScript("OnUpdate",nil) layer:Hide() end
end
function A.clearLoot()
    if not layer then return end
    for _,row in ipairs(rows) do row.life=0 end
    layout()
end
local function tick(_,dt)
    local expired=false
    for _,row in ipairs(rows) do
        if row.life>0 then
            row.life=row.life-dt
            if row.life<=0 then expired=true
            elseif row.life<.8 then row:SetAlpha(row.life) end
        end
    end
    if expired then layout() end
end
local function build()
    layer=CreateFrame("Frame",nil,WorldFrame)
    layer:SetFrameStrata("HIGH")
    layer:EnableMouse(false)
    layer:SetSize(320,30)
    layer:SetPoint("RIGHT",WorldFrame,"RIGHT",-38,-WorldFrame:GetHeight()*.25)
    for i=1,3 do
        local row=CreateFrame("Frame",nil,layer)
        row:EnableMouse(false)
        row:SetSize(320,30)
        row.life=0
        row.icon=row:CreateTexture(nil,"ARTWORK")
        row.icon:SetSize(24,24)
        row.icon:SetPoint("RIGHT")
        row.icon:SetTexCoord(.07,.93,.07,.93)
        row.label=row:CreateFontString(nil,"OVERLAY","GameFontHighlight")
        row.label:SetPoint("RIGHT",row.icon,"LEFT",-8,0)
        row.label:SetWidth(286)
        row.label:SetJustifyH("RIGHT")
        row.label:SetWordWrap(false)
        row.label:SetShadowOffset(1,-2)
        row.label:SetShadowColor(0,0,0,1)
        row.label:SetTextColor(1,.92,.72)
        rows[i]=row
    end
end
function A.lootMessage(event,message)
    if not WorldFrame or A.active~="Cinematic" or not A.db.Cinematic.loot then return end
    local ok,text,icon=pcall(receipt,event,message)
    if not ok or not text then return end
    if not layer then build() end
    local row=table.remove(rows)
    table.insert(rows,1,row)
    row.label:SetText(text)
    row.icon:SetTexture(icon)
    row.life=4
    row:SetAlpha(.8)
    layer:Show()
    layout()
    layer:SetScript("OnUpdate",tick)
end
