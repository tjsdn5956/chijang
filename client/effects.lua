Effects = {}

-- 활성화된 이펙트 배열 (최대 Config.MaxEffects개)
-- 각 원소: { itemName, type, effectInstance (참조 비교용) }
local activeEffects = {}

-- 시작 중인 이펙트 (연타 방지용 뮤텍스)
local startingEffects = {}

-- 본 인덱스 (GTA5)
local BONE_LEFT_HAND = 0x49D9   -- 18905
local BONE_RIGHT_HAND = 0xDEAD  -- 57005
local BONE_LEFT_FOOT = 0x3779   -- 14201
local BONE_RIGHT_FOOT = 0xCC4D  -- 52301
local BONE_HEAD = 0x796E        -- 31086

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

-- activeEffects 배열에서 특정 itemName의 인덱스 찾기
local function findEffectIndex(itemName)
    for i, effect in ipairs(activeEffects) do
        if effect.itemName == itemName then
            return i
        end
    end
    return nil
end

-- ============================================
-- 이펙트 파티클 루프 (타입별)
-- ============================================

-- 손 이펙트 루프
local function runHandEffectLoop(effectInstance, itemData)
    local ptfx = itemData.ptfx
    local ptfxGroups = itemData.ptfxGroups
    local assetName = ptfx and ptfx.asset or ptfxGroups.asset

    if ptfxGroups then
        -- 다중 파티클 그룹 모드 (리본 이펙트 등)
        local groups = ptfxGroups.groups
        local groupIndex = 1

        while effectInstance.alive do
            local group = groups[groupIndex]
            local ped = PlayerPedId()

            if DoesEntityExist(ped) and loadPtfxAsset(assetName) then
                for _, p in ipairs(group.particles) do
                    UseParticleFxAssetNextCall(assetName)
                    StartNetworkedParticleFxNonLoopedOnPedBone(
                        p.fxName, ped,
                        p.xPos or 0.0, p.yPos or 0.0, p.zPos or 0.0,
                        p.xRot or 0.0, p.yRot or 0.0, p.zRot or 0.0,
                        p.bone, p.scale or 1.0,
                        false, false, false
                    )
                end
            end

            Citizen.Wait(group.duration or 1000)
            groupIndex = (groupIndex % #groups) + 1
        end
    else
        -- 레거시 단일 파티클 모드
        local interval = ptfx.interval or 100

        while effectInstance.alive do
            local ped = PlayerPedId()
            if DoesEntityExist(ped) and loadPtfxAsset(ptfx.asset) then
                UseParticleFxAssetNextCall(ptfx.asset)

                -- 왼손 이펙트
                if ptfx.leftHand ~= false then
                    StartNetworkedParticleFxNonLoopedOnPedBone(
                        ptfx.fxName, ped,
                        ptfx.offsetX or 0.0, ptfx.offsetY or 0.0, ptfx.offsetZ or 0.0,
                        ptfx.rotX or 0.0, ptfx.rotY or 0.0, ptfx.rotZ or 0.0,
                        BONE_LEFT_HAND, ptfx.scale or 1.0,
                        false, false, false
                    )
                end

                -- 오른손 이펙트
                if ptfx.rightHand ~= false then
                    UseParticleFxAssetNextCall(ptfx.asset)
                    StartNetworkedParticleFxNonLoopedOnPedBone(
                        ptfx.fxName, ped,
                        ptfx.offsetX or 0.0, ptfx.offsetY or 0.0, ptfx.offsetZ or 0.0,
                        ptfx.rotX or 0.0, ptfx.rotY or 0.0, ptfx.rotZ or 0.0,
                        BONE_RIGHT_HAND, ptfx.scale or 1.0,
                        false, false, false
                    )
                end
            end

            Citizen.Wait(interval)
        end
    end
end

-- 발 이펙트 루프
local function runFootEffectLoop(effectInstance, itemData)
    local ptfx = itemData.ptfx
    local interval = ptfx.interval or 100

    while effectInstance.alive do
        local ped = PlayerPedId()
        if DoesEntityExist(ped) and loadPtfxAsset(ptfx.asset) then
            UseParticleFxAssetNextCall(ptfx.asset)

            -- 왼발 이펙트
            if ptfx.leftFoot ~= false then
                StartNetworkedParticleFxNonLoopedOnPedBone(
                    ptfx.fxName, ped,
                    ptfx.offsetX or 0.0, ptfx.offsetY or 0.0, ptfx.offsetZ or 0.0,
                    ptfx.rotX or 0.0, ptfx.rotY or 0.0, ptfx.rotZ or 0.0,
                    BONE_LEFT_FOOT, ptfx.scale or 1.0,
                    false, false, false
                )
            end

            -- 오른발 이펙트
            if ptfx.rightFoot ~= false then
                UseParticleFxAssetNextCall(ptfx.asset)
                StartNetworkedParticleFxNonLoopedOnPedBone(
                    ptfx.fxName, ped,
                    ptfx.offsetX or 0.0, ptfx.offsetY or 0.0, ptfx.offsetZ or 0.0,
                    ptfx.rotX or 0.0, ptfx.rotY or 0.0, ptfx.rotZ or 0.0,
                    BONE_RIGHT_FOOT, ptfx.scale or 1.0,
                    false, false, false
                )
            end
        end

        Citizen.Wait(interval)
    end
end

-- 머리 이펙트 루프
local function runHeadEffectLoop(effectInstance, itemData)
    local ptfx = itemData.ptfx
    local interval = ptfx.interval or 100

    while effectInstance.alive do
        local ped = PlayerPedId()
        if DoesEntityExist(ped) and loadPtfxAsset(ptfx.asset) then
            UseParticleFxAssetNextCall(ptfx.asset)
            StartNetworkedParticleFxNonLoopedOnPedBone(
                ptfx.fxName, ped,
                ptfx.offsetX or 0.0, ptfx.offsetY or 0.0, ptfx.offsetZ or 0.0,
                ptfx.rotX or 0.0, ptfx.rotY or 0.0, ptfx.rotZ or 0.0,
                BONE_HEAD, ptfx.scale or 1.0,
                false, false, false
            )
        end

        Citizen.Wait(interval)
    end
end

-- ============================================
-- 통합 이펙트 API
-- ============================================

-- 이펙트 시작 (통합)
-- effectData: { itemName, displayName, ptfx, ptfxGroups, level }
-- effectType: "hand_fx" / "foot_fx" / "head_fx"
-- 반환: true/false
function Effects.start(effectData, effectType)
    local itemName = effectData.itemName

    -- 연타 방지: 이미 시작 중이면 무시
    if startingEffects[itemName] then
        return false
    end
    startingEffects[itemName] = true

    -- 이미 활성화된 동일 아이템이면 무시
    if findEffectIndex(itemName) then
        startingEffects[itemName] = nil
        return false
    end

    -- 최대 개수 체크
    if #activeEffects >= (Config.MaxEffects or 8) then
        startingEffects[itemName] = nil
        return false
    end

    -- 에셋 로드 (비동기 구간 - 여기서 연타 문제 발생 가능하므로 뮤텍스 필요)
    local assetName
    if effectData.ptfx then
        assetName = effectData.ptfx.asset
    elseif effectData.ptfxGroups then
        assetName = effectData.ptfxGroups.asset
    end

    if assetName and not loadPtfxAsset(assetName) then
        startingEffects[itemName] = nil
        return false
    end

    -- 에셋 로드 후 다시 체크 (비동기 중에 상태 변경 가능)
    if findEffectIndex(itemName) then
        startingEffects[itemName] = nil
        return false
    end

    if #activeEffects >= (Config.MaxEffects or 8) then
        startingEffects[itemName] = nil
        return false
    end

    -- 이펙트 인스턴스 생성
    local effectInstance = {
        alive = true,  -- 스레드 종료 플래그
        itemName = itemName,
        displayName = effectData.displayName,
        type = effectType,
        level = effectData.level or 1,
    }

    -- 배열에 추가
    table.insert(activeEffects, effectInstance)

    -- 타입별 루프 스레드 시작
    Citizen.CreateThread(function()
        if effectType == "hand_fx" then
            runHandEffectLoop(effectInstance, effectData)
        elseif effectType == "foot_fx" then
            runFootEffectLoop(effectInstance, effectData)
        elseif effectType == "head_fx" then
            runHeadEffectLoop(effectInstance, effectData)
        end
    end)

    -- 뮤텍스 해제
    startingEffects[itemName] = nil

    return true
end

-- 특정 이펙트 중지 (itemName 기반)
function Effects.stop(itemName)
    local idx = findEffectIndex(itemName)
    if not idx then
        return false
    end

    -- alive 플래그 해제 → 스레드 자동 종료
    activeEffects[idx].alive = false
    table.remove(activeEffects, idx)

    return true
end

-- 모든 이펙트 중지
function Effects.stopAll()
    for _, effect in ipairs(activeEffects) do
        effect.alive = false
    end
    activeEffects = {}
end

-- 활성 이펙트 수
function Effects.getCount()
    return #activeEffects
end

-- 전체 활성 이펙트 배열 반환 (읽기용)
function Effects.getActive()
    return activeEffects
end

-- 특정 이펙트 활성 여부
function Effects.isActive(itemName)
    return findEffectIndex(itemName) ~= nil
end

-- 활성 이펙트 목록을 KVP 저장용 배열로 변환
function Effects.toKVPFormat()
    local result = {}
    for _, effect in ipairs(activeEffects) do
        table.insert(result, {
            itemName = effect.itemName,
            type = effect.type
        })
    end
    return result
end

-- ============================================
-- 하위 호환 래퍼 함수
-- ============================================

function Effects.startHand(data)
    return Effects.start(data, "hand_fx")
end

function Effects.startFoot(data)
    return Effects.start(data, "foot_fx")
end

function Effects.startHead(data)
    return Effects.start(data, "head_fx")
end

function Effects.stopHand()
    -- 첫 번째 hand_fx 타입 이펙트 중지
    for _, effect in ipairs(activeEffects) do
        if effect.type == "hand_fx" then
            return Effects.stop(effect.itemName)
        end
    end
    return false
end

function Effects.stopFoot()
    for _, effect in ipairs(activeEffects) do
        if effect.type == "foot_fx" then
            return Effects.stop(effect.itemName)
        end
    end
    return false
end

function Effects.stopHead()
    for _, effect in ipairs(activeEffects) do
        if effect.type == "head_fx" then
            return Effects.stop(effect.itemName)
        end
    end
    return false
end

function Effects.isHandActive()
    for _, effect in ipairs(activeEffects) do
        if effect.type == "hand_fx" then return true end
    end
    return false
end

function Effects.isFootActive()
    for _, effect in ipairs(activeEffects) do
        if effect.type == "foot_fx" then return true end
    end
    return false
end

function Effects.isHeadActive()
    for _, effect in ipairs(activeEffects) do
        if effect.type == "head_fx" then return true end
    end
    return false
end

function Effects.getActiveHand()
    for _, effect in ipairs(activeEffects) do
        if effect.type == "hand_fx" then return effect end
    end
    return nil
end

function Effects.getActiveFoot()
    for _, effect in ipairs(activeEffects) do
        if effect.type == "foot_fx" then return effect end
    end
    return nil
end

function Effects.getActiveHead()
    for _, effect in ipairs(activeEffects) do
        if effect.type == "head_fx" then return effect end
    end
    return nil
end

-- 리소스 종료 시 정리
AddEventHandler('onResourceStop', function(resourceName)
    if GetCurrentResourceName() == resourceName then
        Effects.stopAll()
    end
end)
