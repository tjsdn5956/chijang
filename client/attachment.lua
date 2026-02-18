Attachment = {}

-- Tunnel 인터페이스
local DAserver = Tunnel.getInterface("DolphinAdornment", "DolphinAdornment")

-- 현재 부착된 프롭들 { [slotIndex] = { object, networkId, itemName, ... } }
local attachedProps = {}

-- 업데이트 중인 슬롯 (중복 호출 방지)
local updatingSlots = {}

-- NUI JSON 역직렬화 시 정수(89)로 변환되는 문제 방지
-- Lua 5.4에서 integer와 float는 다른 타입이며, 네이티브 함수에 integer를 전달하면
-- 오브젝트가 투명해지거나 사라지는 현상 발생 (예: -90도, 89.0도 등 소수점 .0 값)
local function toFloat(val)
    if val == nil then return 0.0 end
    return val + 0.0
end

-- 회전 순서별 변환 함수
-- GTA5의 AttachEntityToEntity는 회전값을 특정 순서로 적용함
-- 이 함수들은 사용자가 선택한 회전 순서에 맞게 값을 재배열
local rotationOrderFuncs = {
    ["Y→Z→X"] = function(x, y, z) return x, y, z end,  -- 기본
    ["Z→Y→X"] = function(x, y, z) return x, z, y end,
    ["Z→X→Y"] = function(x, y, z) return y, z, x end,
    ["X→Z→Y"] = function(x, y, z) return y, x, z end,
    ["Y→X→Z"] = function(x, y, z) return z, y, x end,
    ["X→Y→Z"] = function(x, y, z) return z, x, y end,
}

-- 프롭 생성 및 부착
function Attachment.spawn(slotIndex, itemData, customPos)
    if not itemData then
        return nil
    end

    local ped = PlayerPedId()
    if not DoesEntityExist(ped) then
        return nil
    end

    -- 위치/회전 데이터 설정
    local pos, rot, slot, rotOrder

    if customPos then
        pos = {
            x = toFloat(customPos.xPos or customPos.x or 0.0),
            y = toFloat(customPos.yPos or customPos.y or 0.0),
            z = toFloat(customPos.zPos or customPos.z or 0.0)
        }
        rot = {
            x = toFloat(customPos.xRot or 0.0),
            y = toFloat(customPos.yRot or 0.0),
            z = toFloat(customPos.zRot or 0.0)
        }
        slot = customPos.slot or itemData.defaultSlot
        rotOrder = customPos.rotOrder or itemData.defaultRotOrder
    else
        pos = {
            x = toFloat(itemData.defaultPos.x or 0.0),
            y = toFloat(itemData.defaultPos.y or 0.0),
            z = toFloat(itemData.defaultPos.z or 0.0)
        }
        rot = {
            x = toFloat(itemData.defaultRot.x or 0.0),
            y = toFloat(itemData.defaultRot.y or 0.0),
            z = toFloat(itemData.defaultRot.z or 0.0)
        }
        slot = itemData.defaultSlot
        rotOrder = itemData.defaultRotOrder
    end

    -- 회전값 정규화 (-180 -> 180)
    if rot.x == -180.0 then rot.x = 180.0 end
    if rot.y == -180.0 then rot.y = 180.0 end
    if rot.z == -180.0 then rot.z = 180.0 end

    -- 본 슬롯 확인 (nil이거나 유효하지 않으면 기본값 사용)
    local boneData = Config.BoneSlots[slot]
    if not boneData then
        slot = itemData.defaultSlot
        boneData = Config.BoneSlots[slot]

        -- 기본값도 유효하지 않으면 "머리#1" 사용
        if not boneData then
            slot = "머리#1"
            boneData = Config.BoneSlots[slot]

            if not boneData then
                return nil
            end
        end
    end

    -- 모델 로드
    local modelHash = GetHashKey(itemData.model)

    if not IsModelValid(modelHash) then
        return nil
    end

    RequestModel(modelHash)

    local timeout = 0
    while not HasModelLoaded(modelHash) do
        Citizen.Wait(10)
        timeout = timeout + 10
        if timeout > 5000 then
            return nil
        end
    end

    -- 오브젝트 생성
    local playerCoords = GetEntityCoords(ped)

    local object = CreateObject(modelHash, playerCoords.x, playerCoords.y, playerCoords.z, true, true, true)

    if not DoesEntityExist(object) then
        SetModelAsNoLongerNeeded(modelHash)
        return nil
    end

    -- 네트워크 동기화 설정
    local networkId = NetworkGetNetworkIdFromEntity(object)
    SetNetworkIdCanMigrate(networkId, true)
    SetNetworkIdExistsOnAllMachines(networkId, true)
    NetworkRegisterEntityAsNetworked(object)

    -- 서버에 오브젝트 등록 (디스커넥트 시 정리용)
    DAserver.registerObject({networkId})

    -- 본에 부착 (elysium 방식: 회전 순서 변환 없이 그대로 전달)
    local boneIndex = GetPedBoneIndex(ped, boneData.bone)

    AttachEntityToEntity(
        object,           -- 부착할 오브젝트
        ped,              -- 대상 엔티티 (플레이어)
        boneIndex,        -- 본 인덱스
        pos.x, pos.y, pos.z,  -- 위치 오프셋
        rot.x, rot.y, rot.z,  -- 회전값 (변환 없이 그대로)
        true,             -- p9
        true,             -- p10
        false,            -- p11
        true,             -- p12: 본에 부착
        1,                -- p13
        true              -- p14
    )

    -- 모델 메모리 해제
    SetModelAsNoLongerNeeded(modelHash)

    -- 부착 정보 저장
    attachedProps[slotIndex] = {
        object = object,
        networkId = networkId,
        itemName = itemData.itemName,
        displayName = itemData.displayName,
        model = itemData.model,
        slot = slot,
        rotOrder = rotOrder,
        xPos = pos.x,
        yPos = pos.y,
        zPos = pos.z,
        xRot = rot.x,
        yRot = rot.y,
        zRot = rot.z
    }

    return slotIndex
end

-- 특정 슬롯의 프롭 제거
function Attachment.remove(slotIndex)
    local prop = attachedProps[slotIndex]
    if prop then
        -- 서버에서 오브젝트 등록 해제
        if prop.networkId then
            DAserver.unregisterObject({prop.networkId})
        end
        if DoesEntityExist(prop.object) then
            DetachEntity(prop.object, true, true)
            DeleteEntity(prop.object)
        end
        attachedProps[slotIndex] = nil
        return true
    end
    return false
end

-- 모든 프롭 제거
function Attachment.removeAll()
    for idx, _ in pairs(attachedProps) do
        Attachment.remove(idx)
    end
    attachedProps = {}
end

-- 프롭 위치/회전 실시간 업데이트 (편집 모드용)
-- 일부 모델(특히 ytyp 기반 모델)은 재부착 시 렌더링 문제가 발생하므로
-- 프롭을 삭제하고 다시 생성하는 방식 사용
function Attachment.update(slotIndex, newData)
    -- 이미 업데이트 중이면 무시 (중복 호출 방지)
    if updatingSlots[slotIndex] then
        return false
    end
    updatingSlots[slotIndex] = true

    local prop = attachedProps[slotIndex]
    if not prop then
        updatingSlots[slotIndex] = nil
        return false
    end

    local ped = PlayerPedId()
    if not DoesEntityExist(ped) then
        updatingSlots[slotIndex] = nil
        return false
    end

    -- 아이템 데이터 찾기
    local itemData = Config.ItemsByName[prop.itemName]
    if not itemData then
        updatingSlots[slotIndex] = nil
        return false
    end

    -- 새 데이터 적용 (빈 문자열도 체크)
    local slot = (newData.slot and newData.slot ~= "") and newData.slot or prop.slot or itemData.defaultSlot
    local rotOrder = (newData.rotOrder and newData.rotOrder ~= "") and newData.rotOrder or prop.rotOrder or itemData.defaultRotOrder

    -- 위치/회전 값 처리 - newData 값 우선 사용 (toFloat로 정수→실수 변환)
    local xPos = toFloat(newData.xPos ~= nil and newData.xPos or prop.xPos)
    local yPos = toFloat(newData.yPos ~= nil and newData.yPos or prop.yPos)
    local zPos = toFloat(newData.zPos ~= nil and newData.zPos or prop.zPos)
    local xRot = toFloat(newData.xRot ~= nil and newData.xRot or prop.xRot)
    local yRot = toFloat(newData.yRot ~= nil and newData.yRot or prop.yRot)
    local zRot = toFloat(newData.zRot ~= nil and newData.zRot or prop.zRot)

    -- 회전값 정규화 (-180 -> 180 변환하지 않고, 아주 작은 값 추가로 -180 정확히 피하기)
    if xRot == -180.0 then xRot = 180.0 end
    if yRot == -180.0 then yRot = 180.0 end
    if zRot == -180.0 then zRot = 180.0 end

    -- 본 슬롯 확인
    local boneData = Config.BoneSlots[slot]
    if not boneData then
        slot = itemData.defaultSlot
        boneData = Config.BoneSlots[slot]
        if not boneData then
            slot = "머리#1"
            boneData = Config.BoneSlots[slot]
        end
    end

    if not boneData then
        updatingSlots[slotIndex] = nil
        return false
    end

    -- 기존 프롭 삭제 (서버에서도 등록 해제)
    local oldObject = prop.object
    if prop.networkId then
        DAserver.unregisterObject({prop.networkId})
    end
    if DoesEntityExist(oldObject) then
        DetachEntity(oldObject, true, true)
        SetEntityAsMissionEntity(oldObject, true, true)
        DeleteEntity(oldObject)
        -- 삭제 완료 대기
        local delTimeout = 0
        while DoesEntityExist(oldObject) and delTimeout < 500 do
            Citizen.Wait(10)
            delTimeout = delTimeout + 10
        end
    end

    -- 모델 다시 로드
    local modelHash = GetHashKey(itemData.model)
    if not IsModelValid(modelHash) then
        updatingSlots[slotIndex] = nil
        return false
    end

    RequestModel(modelHash)
    local timeout = 0
    while not HasModelLoaded(modelHash) do
        Citizen.Wait(10)
        timeout = timeout + 10
        if timeout > 5000 then
            updatingSlots[slotIndex] = nil
            return false
        end
    end

    -- 새 오브젝트 생성
    local playerCoords = GetEntityCoords(ped)
    local object = CreateObject(modelHash, playerCoords.x, playerCoords.y, playerCoords.z, true, true, true)

    -- print("[DEBUG] CreateObject result: " .. tostring(object) .. " model: " .. itemData.model)

    -- ytyp 모델 안정화를 위한 프레임 양보
    Citizen.Wait(0)

    -- print("[DEBUG] After Wait(0), DoesEntityExist: " .. tostring(DoesEntityExist(object)))

    if not DoesEntityExist(object) then
        print("[DEBUG] Object disappeared after creation! model: " .. itemData.model)
        SetModelAsNoLongerNeeded(modelHash)
        updatingSlots[slotIndex] = nil
        return false
    end

    -- 네트워크 동기화 설정
    local networkId = NetworkGetNetworkIdFromEntity(object)
    SetNetworkIdCanMigrate(networkId, true)
    SetNetworkIdExistsOnAllMachines(networkId, true)
    NetworkRegisterEntityAsNetworked(object)

    -- 서버에 새 오브젝트 등록
    DAserver.registerObject({networkId})

    -- 본에 부착
    local boneIndex = GetPedBoneIndex(ped, boneData.bone)
    AttachEntityToEntity(object, ped, boneIndex, xPos, yPos, zPos, xRot, yRot, zRot, true, true, false, true, 1, true)

    -- 모델 메모리 해제
    SetModelAsNoLongerNeeded(modelHash)

    -- 정보 업데이트
    prop.object = object
    prop.networkId = networkId
    prop.slot = slot
    prop.rotOrder = rotOrder
    prop.xPos = xPos
    prop.yPos = yPos
    prop.zPos = zPos
    prop.xRot = xRot
    prop.yRot = yRot
    prop.zRot = zRot

    -- 업데이트 완료
    updatingSlots[slotIndex] = nil
    return true
end

-- 특정 아이템명으로 프롭 제거
function Attachment.removeByItemName(itemName)
    for idx, prop in pairs(attachedProps) do
        if prop.itemName == itemName then
            Attachment.remove(idx)
            return true, idx
        end
    end
    return false, nil
end

-- 현재 부착된 프롭 목록 반환
function Attachment.getAttached()
    return attachedProps
end

-- 부착된 프롭 개수 반환
function Attachment.getCount()
    local count = 0
    for _ in pairs(attachedProps) do
        count = count + 1
    end
    return count
end

-- 특정 슬롯의 프롭 정보 반환
function Attachment.getBySlot(slotIndex)
    return attachedProps[slotIndex]
end

-- 특정 아이템이 장착되어 있는지 확인
function Attachment.isEquipped(itemName)
    for _, prop in pairs(attachedProps) do
        if prop.itemName == itemName then
            return true
        end
    end
    return false
end

-- 특정 아이템의 슬롯 인덱스 반환
function Attachment.getSlotByItemName(itemName)
    for idx, prop in pairs(attachedProps) do
        if prop.itemName == itemName then
            return idx
        end
    end
    return nil
end

-- 프롭 아웃라인 효과 설정 (편집 모드용)
function Attachment.setOutline(slotIndex, enabled, r, g, b, a)
    local prop = attachedProps[slotIndex]
    if prop and DoesEntityExist(prop.object) then
        if enabled then
            -- 아웃라인 색상 먼저 설정 (전역 설정)
            SetEntityDrawOutlineColor(r or 255, g or 200, b or 0, a or 255)
            -- 아웃라인 쉐이더 설정
            SetEntityDrawOutlineShader(1)
        end
        -- 엔티티 아웃라인 활성화/비활성화
        SetEntityDrawOutline(prop.object, enabled)
    end
end

-- KVP에서 장착 데이터 로드 후 프롭 복원
function Attachment.restoreFromKVP()
    local equipped = KVP.loadEquipped()

    for idx, eq in ipairs(equipped) do
        local itemData = Config.ItemsByName[eq.itemName]
        if itemData then
            Attachment.spawn(idx, itemData, eq)
        end
    end

    return #equipped
end

-- 현재 부착 상태를 KVP 저장 형식으로 변환
function Attachment.toKVPFormat()
    local result = {}

    for idx, prop in pairs(attachedProps) do
        result[idx] = {
            itemName = prop.itemName,
            slot = prop.slot,
            rotOrder = prop.rotOrder,
            xPos = prop.xPos,
            yPos = prop.yPos,
            zPos = prop.zPos,
            xRot = prop.xRot,
            yRot = prop.yRot,
            zRot = prop.zRot
        }
    end

    return result
end

-- 인덱스 재정렬 (중간 슬롯 제거 후 사용)
function Attachment.reindex()
    local newProps = {}
    local newIdx = 1

    -- 기존 데이터를 순서대로 새 인덱스로 복사
    local sortedIndices = {}
    for idx in pairs(attachedProps) do
        table.insert(sortedIndices, idx)
    end
    table.sort(sortedIndices)

    for _, oldIdx in ipairs(sortedIndices) do
        newProps[newIdx] = attachedProps[oldIdx]
        newIdx = newIdx + 1
    end

    attachedProps = newProps
    return attachedProps
end

-- ============================================
-- 디스커넥트 플레이어 치장 정리 시스템
-- ============================================

-- 디스커넥트한 플레이어의 치장 즉시 정리
RegisterNetEvent("DolphinAdornment:cleanupDisconnectedPlayer")
AddEventHandler("DolphinAdornment:cleanupDisconnectedPlayer", function(disconnectedServerId, objectNetIds)
    -- 비동기로 처리하여 메인 스레드 블로킹 방지
    Citizen.CreateThread(function()
        if not disconnectedServerId or disconnectedServerId == 0 then
            return
        end

        local cleaned = 0

        -- 1. 서버에서 받은 networkId 목록으로 오브젝트 삭제 (의자 포함)
        if objectNetIds and #objectNetIds > 0 then
            for _, netId in ipairs(objectNetIds) do
                if NetworkDoesNetworkIdExist(netId) then
                    local obj = NetworkGetEntityFromNetworkId(netId)
                    if DoesEntityExist(obj) then
                        -- 네트워크 제어권 요청
                        NetworkRequestControlOfEntity(obj)
                        local timeout = 500
                        while timeout > 0 and not NetworkHasControlOfEntity(obj) do
                            Citizen.Wait(50)
                            timeout = timeout - 50
                        end

                        -- 삭제 처리
                        DetachEntity(obj, true, true)
                        SetEntityAsMissionEntity(obj, true, true)
                        DeleteEntity(obj)
                        cleaned = cleaned + 1
                    end
                end
                Citizen.Wait(0)  -- 프레임 양보
            end
        end

        -- 2. 추가로 부착 대상이 없는 고아 오브젝트도 정리
        Citizen.Wait(500)  -- 약간의 딜레이

        local myPed = PlayerPedId()
        for obj in Enumerator.EnumerateObjects() do
            if DoesEntityExist(obj) then
                local attachedTo = GetEntityAttachedTo(obj)
                local shouldClean = false

                if attachedTo ~= 0 then
                    -- 부착된 대상이 존재하지 않거나 비활성 플레이어의 ped인 경우
                    if not DoesEntityExist(attachedTo) then
                        shouldClean = true
                    elseif IsEntityAPed(attachedTo) and attachedTo ~= myPed then
                        local pedOwner = NetworkGetPlayerIndexFromPed(attachedTo)
                        if pedOwner == -1 or not NetworkIsPlayerActive(pedOwner) then
                            shouldClean = true
                        end
                    end
                else
                    -- 부착 대상 없이 떠다니는 네트워크 mission entity (ped 사라진 후 분리된 치장)
                    if NetworkGetEntityIsNetworked(obj) and IsEntityAMissionEntity(obj) then
                        local objOwner = NetworkGetEntityOwner(obj)
                        if objOwner == -1 or not NetworkIsPlayerActive(objOwner) then
                            shouldClean = true
                        end
                    end
                end

                if shouldClean then
                    NetworkRequestControlOfEntity(obj)
                    local timeout = 500
                    while timeout > 0 and not NetworkHasControlOfEntity(obj) do
                        Citizen.Wait(50)
                        timeout = timeout - 50
                    end

                    DetachEntity(obj, true, true)
                    SetEntityAsMissionEntity(obj, true, true)
                    DeleteEntity(obj)
                    cleaned = cleaned + 1

                    Citizen.Wait(0)
                end
            end
        end

        -- 디버그 로그
        -- print("[DolphinAdornment] Cleaned " .. cleaned .. " adornments from disconnected player " .. disconnectedServerId)
    end)
end)

-- 고아 오브젝트 주기적 정리 (백업 안전장치)
-- 네트워크 지연이나 오류로 인해 즉시 정리되지 않은 오브젝트를 자동으로 정리
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(60000)  -- 1분마다 검사

        local ped = PlayerPedId()
        if not DoesEntityExist(ped) then
            goto continue
        end

        local pedCoords = GetEntityCoords(ped)
        local cleaned = 0
        local checked = 0

        -- 주변 50m 이내의 오브젝트만 검사 (성능 최적화)
        for obj in Enumerator.EnumerateObjects() do
            if DoesEntityExist(obj) then
                local objCoords = GetEntityCoords(obj)

                -- 거리 체크 (50m 이내만)
                if #(objCoords - pedCoords) < 50.0 then
                    checked = checked + 1
                    local attachedTo = GetEntityAttachedTo(obj)

                    -- 부착 대상이 존재하지 않는 오브젝트 발견
                    if attachedTo ~= 0 and not DoesEntityExist(attachedTo) then
                        -- 네트워크 제어권 요청
                        NetworkRequestControlOfEntity(obj)
                        local timeout = 500
                        while timeout > 0 and not NetworkHasControlOfEntity(obj) do
                            Citizen.Wait(50)
                            timeout = timeout - 50
                        end

                        -- 삭제 처리
                        DetachEntity(obj, true, true)
                        SetEntityAsMissionEntity(obj, true, true)
                        DeleteEntity(obj)
                        cleaned = cleaned + 1

                        Citizen.Wait(0)  -- 프레임 양보
                    end
                end
            end

            -- 10개 체크마다 프레임 양보 (성능 최적화)
            if checked % 10 == 0 then
                Citizen.Wait(0)
            end
        end

        -- 디버그 로그 (개발용, 필요시 주석 해제)
        -- if cleaned > 0 then
        --     print("[DolphinAdornment] Auto-cleanup: " .. cleaned .. " orphaned objects removed (checked " .. checked .. " objects)")
        -- end

        ::continue::
    end
end)
