local Tunnel = module("vrp", "lib/Tunnel")
local Proxy = module("vrp", "lib/Proxy")

vRP = Proxy.getInterface("vRP")
vRPclient = Tunnel.getInterface("vRP", "bubleAdornment")

-- Tunnel 인터페이스
DAclient = Tunnel.getInterface("bubleAdornment", "bubleAdornment")
DAserver = {}
Tunnel.bindInterface("bubleAdornment", DAserver)

-- 플레이어별 등록된 오브젝트 (디스커넥트 시 정리용)
local playerObjects = {}

-- ============================================
-- 플레이어가 소유한 치장 아이템 목록 반환
-- ============================================
function DAserver.getOwnedItems(args)
    local source = source
    local user_id = vRP.getUserId({source})

    if not user_id then
        return {}
    end

    local ownedItems = {}
    local data = vRP.getUserDataTable({user_id})
    local inventory = (data and data.inventory) or {}
    if type(inventory) ~= "table" then
        inventory = {}
    end

    -- Only include items the player actually has
    for _, itemData in ipairs(Config.AllItems) do
        local itemName = itemData.itemName
        local amount = 0
        local entry = inventory[itemName]

        if entry ~= nil then
            if type(entry) == "table" then
                amount = entry.amount or entry[1] or entry.count or 0
            elseif type(entry) == "number" then
                amount = entry
            end
        end

        if amount > 0 then
            table.insert(ownedItems, {
                itemName = itemName,
                amount = amount
            })
        end
    end

    return ownedItems
end

-- ============================================
-- 오브젝트 등록 (디스커넥트 시 정리용)
-- ============================================
function DAserver.registerObject(args)
    local source = source
    local networkId = type(args) == "table" and args[1] or args
    
    if not networkId then
        return
    end
    
    if not playerObjects[source] then
        playerObjects[source] = {}
    end
    
    table.insert(playerObjects[source], networkId)
end

-- ============================================
-- 오브젝트 등록 해제
-- ============================================
function DAserver.unregisterObject(args)
    local source = source
    local networkId = type(args) == "table" and args[1] or args
    
    if not networkId or not playerObjects[source] then
        return
    end
    
    for i, objNetId in ipairs(playerObjects[source]) do
        if objNetId == networkId then
            table.remove(playerObjects[source], i)
            break
        end
    end
end

-- ============================================
-- 플레이어 준비 완료 이벤트
-- ============================================
AddEventHandler("vRP:playerSpawn", function(user_id, source, first_spawn)
    if first_spawn then
        -- 약간의 딜레이 후 클라이언트에 준비 완료 알림
        SetTimeout(1000, function()
            TriggerClientEvent("bubleAdornment:playerReady", source)
        end)
    end
end)

-- ============================================
-- 플레이어 디스커넥트 시 치장 정리
-- ============================================
AddEventHandler("playerDropped", function(reason)
    local source = source
    local user_id = vRP.getUserId({source})
    
    if not user_id then
        return
    end
    
    -- 해당 플레이어의 등록된 오브젝트 목록
    local objectNetIds = playerObjects[source]
    
    if objectNetIds and #objectNetIds > 0 then
        -- 모든 클라이언트에게 정리 요청 (비동기)
        TriggerClientEvent("bubleAdornment:cleanupDisconnectedPlayer", -1, source, objectNetIds)
        
        -- 로그
        print("[bubleAdornment] Player " .. user_id .. " (source: " .. source .. ") disconnected - cleaning " .. #objectNetIds .. " objects")
    end
    
    -- 메모리에서 제거
    playerObjects[source] = nil
end)

-- ============================================
-- 의자 상태 동기화 (survival 시스템 연동용)
-- ============================================
-- 의자에 앉아있는 플레이어 추적
local playersOnChair = {}

RegisterServerEvent("bubleAdornment:chairState")
AddEventHandler("bubleAdornment:chairState", function(isSitting)
    local source = source
    local user_id = vRP.getUserId({source})
    
    if not user_id then
        return
    end
    
    playersOnChair[user_id] = isSitting
end)

-- Export: 다른 리소스(예: survival)에서 플레이어가 의자에 앉아있는지 확인
exports("isPlayerOnChair", function(user_id)
    return playersOnChair[user_id] == true
end)

-- ============================================
-- 리소스 종료 시 정리
-- ============================================
AddEventHandler("onResourceStop", function(resourceName)
    if GetCurrentResourceName() == resourceName then
        -- 모든 플레이어의 치장 정리 요청
        for source, objectNetIds in pairs(playerObjects) do
            if objectNetIds and #objectNetIds > 0 then
                TriggerClientEvent("bubleAdornment:cleanupDisconnectedPlayer", -1, source, objectNetIds)
            end
        end
        
        playerObjects = {}
        playersOnChair = {}
        
        print("[bubleAdornment] Resource stopped - all adornments cleaned")
    end
end)

-- ============================================
-- 관리자 명령어 (디버그용)
-- ============================================
RegisterCommand("da_reload", function(source, args, rawCommand)
    local user_id = vRP.getUserId({source})
    
    if not user_id then
        return
    end
    
    -- 관리자 체크 (vRP admin 권한)
    if vRP.hasPermission({user_id, "admin.tickets"}) then
        -- 모든 플레이어의 치장 재로드 요청
        TriggerClientEvent("bubleAdornment:playerReady", -1)
        
        TriggerClientEvent("chatMessage", source, "[bubleAdornment]", {255, 200, 0}, "모든 플레이어의 치장을 재로드했습니다.")
    end
end, false)

RegisterCommand("da_cleanup", function(source, args, rawCommand)
    local user_id = vRP.getUserId({source})
    
    if not user_id then
        return
    end
    
    -- 관리자 체크
    if vRP.hasPermission({user_id, "admin.tickets"}) then
        local targetId = tonumber(args[1])
        
        if targetId then
            local targetSource = vRP.getUserSource({targetId})
            
            if targetSource then
                local objectNetIds = playerObjects[targetSource]
                
                if objectNetIds and #objectNetIds > 0 then
                    TriggerClientEvent("bubleAdornment:cleanupDisconnectedPlayer", -1, targetSource, objectNetIds)
                    playerObjects[targetSource] = {}
                    
                    TriggerClientEvent("chatMessage", source, "[bubleAdornment]", {255, 200, 0}, 
                        "플레이어 " .. targetId .. "의 치장 " .. #objectNetIds .. "개를 정리했습니다.")
                else
                    TriggerClientEvent("chatMessage", source, "[bubleAdornment]", {255, 100, 100}, 
                        "플레이어 " .. targetId .. "의 등록된 치장이 없습니다.")
                end
            else
                TriggerClientEvent("chatMessage", source, "[bubleAdornment]", {255, 100, 100}, 
                    "플레이어를 찾을 수 없습니다.")
            end
        else
            TriggerClientEvent("chatMessage", source, "[bubleAdornment]", {255, 100, 100}, 
                "사용법: /da_cleanup [user_id]")
        end
    end
end, false)

-- ============================================
-- 시작 메시지
-- ============================================
local function registerAdornmentInventoryItems()
    local registered = {}
    for _, item in ipairs(Config.AllItems) do
        local itemName = item.itemName
        if itemName and not registered[itemName] then
            local display = item.displayName or itemName
            local desc = "Adornment item."
            if item.type == "hand_fx" then
                desc = "Hand effect adornment."
            elseif item.type == "foot_fx" then
                desc = "Foot effect adornment."
            elseif item.type == "chair" then
                desc = "Chair adornment."
            end
            vRP.defInventoryItem({itemName, display, desc, function(args) end, 0.0})
            registered[itemName] = true
        end
    end
end

Citizen.CreateThread(function()
    registerAdornmentInventoryItems()
end)

print("^2[bubleAdornment]^7 Server initialized successfully")
print("^2[bubleAdornment]^7 Total items: " .. #Config.AllItems)
print("^2[bubleAdornment]^7 - Props: " .. #Config.Items)
print("^2[bubleAdornment]^7 - Chairs: " .. #Config.Chairs)
print("^2[bubleAdornment]^7 - Hand Effects: " .. #Config.HandEffects)
print("^2[bubleAdornment]^7 - Foot Effects: " .. #Config.FootEffects)
