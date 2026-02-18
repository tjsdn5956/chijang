Chair = {}

-- Tunnel 인터페이스
local DAserver = Tunnel.getInterface("DolphinAdornment", "DolphinAdornment")

-- 현재 앉아있는 의자 정보
local currentChair = nil
local chairTickThread = nil

-- 애니메이션 딕셔너리 로드
local function loadAnimDict(dict)
    if not HasAnimDictLoaded(dict) then
        RequestAnimDict(dict)
        local timeout = 0
        while not HasAnimDictLoaded(dict) do
            Citizen.Wait(10)
            timeout = timeout + 10
            if timeout > 5000 then
                return false
            end
        end
    end
    return true
end

-- 파티클 에셋 로드
local function loadPtfxAsset(asset)
    if not HasNamedPtfxAssetLoaded(asset) then
        RequestNamedPtfxAsset(asset)
        local timeout = 0
        while not HasNamedPtfxAssetLoaded(asset) do
            Citizen.Wait(10)
            timeout = timeout + 10
            if timeout > 5000 then
                return false
            end
        end
    end
    return true
end

-- 의자에 앉기 (원본 domiCustom_chairProps 방식)
function Chair.sit(itemData)
    -- 이미 앉아있으면 기존 의자 정리 후 새로 앉기 (사망 후 재앉기 등 대비)
    if currentChair then
        Chair.stand()
    end

    local ped = PlayerPedId()
    if not DoesEntityExist(ped) then
        return false
    end

    -- 모델 로드
    local modelHash = GetHashKey(itemData.object.model)
    if not IsModelValid(modelHash) then
        return false
    end

    RequestModel(modelHash)
    local timeout = 0
    while not HasModelLoaded(modelHash) do
        Citizen.Wait(10)
        timeout = timeout + 10
        if timeout > 5000 then
            return false
        end
    end

    -- 플레이어 현재 위치/방향 저장
    local playerCoords = GetEntityCoords(ped)
    local playerHeading = GetEntityHeading(ped)

    -- 의자 오브젝트 생성 (원본 방식: GetOffsetFromEntityInWorldCoords 사용)
    local objectData = itemData.object
    local chairCoords = GetOffsetFromEntityInWorldCoords(
        ped,
        objectData.x or 0.0,
        objectData.y or 0.0,
        objectData.z or 0.0
    )

    local chairObject = CreateObject(modelHash, 0, 0, 0, true, false, false)
    SetEntityCoords(chairObject, chairCoords.x, chairCoords.y, chairCoords.z, false, false, false, false)
    SetModelAsNoLongerNeeded(modelHash)
    SetEntityCollision(chairObject, false, false)
    SetEntityHeading(chairObject, playerHeading + (objectData.heading or 0.0))

    -- 네트워크 동기화 대기
    local networkTimeout = 1000
    while not NetworkGetEntityIsNetworked(chairObject) and networkTimeout > 0 do
        Citizen.Wait(1)
        networkTimeout = networkTimeout - 1
    end

    local networkId = ObjToNet(chairObject)

    -- 서버에 오브젝트 등록 (디스커넥트 시 정리용)
    DAserver.registerObject({networkId})

    -- 플레이어 위치 조정 (player.z 오프셋 적용)
    local playerData = itemData.player
    if playerData and playerData.z then
        SetEntityCoords(ped, playerCoords.x, playerCoords.y, playerCoords.z + playerData.z, false, false, false, false)
    end

    -- 파티클 이펙트
    local ptfxHandle = nil
    if itemData.ptfx then
        local ptfx = itemData.ptfx
        if loadPtfxAsset(ptfx.asset) then
            UseParticleFxAssetNextCall(ptfx.asset)

            local ptfxX = chairCoords.x + (ptfx.x or 0.0)
            local ptfxY = chairCoords.y + (ptfx.y or 0.0)
            local ptfxZ = chairCoords.z

            if ptfx.loop then
                ptfxHandle = StartParticleFxLoopedAtCoord(
                    ptfx.fxName,
                    ptfxX, ptfxY, ptfxZ,
                    0.0, 0.0, 0.0,
                    ptfx.scale or 1.0,
                    false, false, false, false
                )

                if ptfx.color and ptfxHandle then
                    SetParticleFxLoopedColour(ptfxHandle, ptfx.color[1], ptfx.color[2], ptfx.color[3], false)
                end
            else
                StartParticleFxNonLoopedAtCoord(
                    ptfx.fxName,
                    ptfxX, ptfxY, ptfxZ,
                    0.0, 0.0, 0.0,
                    ptfx.scale or 1.0,
                    false, false, false
                )
            end
        end
    end

    -- 배고픔/목마름 보호 여부 결정 (개별 의자 설정 > 전역 설정)
    local protectHungerThirst = itemData.protectHungerThirst
    if protectHungerThirst == nil then
        protectHungerThirst = Config.Chair and Config.Chair.ProtectHungerThirst
    end

    -- 현재 의자 정보 저장 (스레드보다 먼저!)
    local animData = itemData.anim
    currentChair = {
        itemName = itemData.itemName,
        object = chairObject,
        networkId = networkId,
        ptfxHandle = ptfxHandle,
        level = itemData.level or 1,
        animData = animData,
        protectHungerThirst = protectHungerThirst
    }

    -- 애니메이션 처리
    if animData then
        if animData.type == "scenario" then
            -- 시나리오 애니메이션
            TaskStartScenarioInPlace(ped, animData.name, -1, false)
        elseif animData.dict and animData.name then
            -- 일반 애니메이션 (루프)
            if loadAnimDict(animData.dict) then
                -- 애니메이션 유지 스레드
                chairTickThread = Citizen.CreateThread(function()
                    while currentChair do
                        if IsPedDeadOrDying(ped, true) then break end
                        if not IsEntityPlayingAnim(ped, animData.dict, animData.name, 3) then
                            TaskPlayAnim(ped, animData.dict, animData.name, 8.0, -8.0, -1, 1, 0, false, false, false)
                        end
                        Citizen.Wait(500)
                    end
                end)
            end
        end
    end

    -- 체력 보호 여부 결정 (개별 의자 설정 > 전역 설정)
    local protectHealth = itemData.protectHealth
    if protectHealth == nil then
        protectHealth = Config.Chair and Config.Chair.ProtectHealth
    end

    -- 플레이어 freeze + 체력 유지 + 사망 감지 스레드
    local savedHealth = GetEntityHealth(ped)
    Citizen.CreateThread(function()
        while currentChair do
            -- 사망 감지: 의자에 앉은 상태로 죽으면 정리
            if IsPedDeadOrDying(ped, true) then
                Chair.stand()
                break
            end

            FreezeEntityPosition(ped, true)
            -- 체력 유지 (protectHealth가 true일 때만)
            if protectHealth then
                local currentHealth = GetEntityHealth(ped)
                if currentHealth < savedHealth then
                    SetEntityHealth(ped, savedHealth)
                elseif currentHealth > savedHealth then
                    savedHealth = currentHealth -- 회복된 경우 업데이트
                end
            end
            Citizen.Wait(100)
        end
        FreezeEntityPosition(ped, false)
    end)

    return true
end

-- 의자에서 일어나기 (즉시)
function Chair.stand()
    if not currentChair then
        return false
    end

    local ped = PlayerPedId()

    -- 애니메이션 딕셔너리 해제
    if currentChair.animData and currentChair.animData.dict then
        RemoveAnimDict(currentChair.animData.dict)
    end

    -- 애니메이션 중지
    ClearPedTasks(ped)

    -- 파티클 이펙트 중지
    if currentChair.ptfxHandle then
        StopParticleFxLooped(currentChair.ptfxHandle, false)
        currentChair.ptfxHandle = nil
    end

    -- 서버에서 오브젝트 등록 해제
    if currentChair.networkId then
        DAserver.unregisterObject({currentChair.networkId})
    end

    -- 의자 오브젝트 삭제
    if currentChair.object and DoesEntityExist(currentChair.object) then
        DeleteEntity(currentChair.object)
    end

    currentChair = nil

    -- freeze 해제는 위 스레드에서 자동으로 처리됨
    FreezeEntityPosition(ped, false)

    return true
end

-- 현재 의자에 앉아있는지 확인
function Chair.isSitting()
    return currentChair ~= nil
end

-- 현재 의자 정보 반환
function Chair.getCurrent()
    return currentChair
end

-- 리소스 종료 시 정리
AddEventHandler('onResourceStop', function(resourceName)
    if GetCurrentResourceName() == resourceName then
        if currentChair then
            Chair.stand()
        end
    end
end)

-- Export: 다른 리소스에서 의자 상태 확인용 (배고픔/목마름 보호되는 경우만 true)
exports('isSittingOnChair', function()
    if currentChair and currentChair.protectHungerThirst then
        return true
    end
    return false
end)

-- Export: 의자에 앉아있는지만 확인 (보호 여부 무관)
exports('isOnChair', function()
    return currentChair ~= nil
end)

-- 서버에 의자 상태 동기화 (survival 서버에서 사용)
-- 해당 의자의 protectHungerThirst가 true일 때만 전송
Citizen.CreateThread(function()
    local lastState = false
    while true do
        Citizen.Wait(1000)
        local sitting = currentChair ~= nil and currentChair.protectHungerThirst
        if sitting ~= lastState then
            lastState = sitting
            TriggerServerEvent('DolphinAdornment:chairState', sitting)
        end
    end
end)
