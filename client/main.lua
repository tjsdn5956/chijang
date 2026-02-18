vRP = Proxy.getInterface("vRP")
DAserver = Tunnel.getInterface("DolphinAdornment", "DolphinAdornment")

-- 상태 변수
local isMenuOpen = false
local isReady = false

-- 카메라 상태
local previewCam = nil
local camHeading = 0.0
local camDistance = 1.8
local camHeight = 0.5
local originalHeading = 0.0

-- NUI 메뉴 열기
function openAdornmentMenu()
    if isMenuOpen then return end

    -- 차량 탑승 중이면 메뉴 열지 않음
    local ped = PlayerPedId()
    if IsPedInAnyVehicle(ped, false) then
        return
    end

    isMenuOpen = true

    -- KVP 데이터 로드
    local equipped = KVP.loadEquipped()
    local favorites = KVP.loadFavorites()
    local positions = KVP.loadPositions()
    local settings = KVP.loadSettings()

    -- 현재 이펙트 상태 (배열)
    local activeEffects = Effects and Effects.toKVPFormat() or {}

    -- 서버에서 인벤토리 아이템 목록 가져오기 (콜백 방식)
    DAserver.getOwnedItems({}, function(ownedItems)
        if not ownedItems then
            ownedItems = {}
        end

        -- 프리셋 데이터 로드
        local presets = KVP.loadPresets()

        -- NUI에 데이터 전송
        SendNUIMessage({
            action = "open",
            equipped = equipped,
            favorites = favorites,
            positions = positions,
            settings = settings,
            ownedItems = ownedItems,
            items = Config.AllItems,  -- 모든 아이템 목록 (일반 치장 + 의자 + 이펙트)
            boneSlots = Config.BoneSlots,
            boneSlotOrder = Config.BoneSlotOrder,
            rotationOrders = Config.RotationOrders,
            categories = Config.Categories,
            maxEquipped = Config.MaxEquipped,
            maxEffects = Config.MaxEffects or 8,
            activeEffects = activeEffects,  -- 현재 활성화된 이펙트 배열
            presets = presets  -- 프리셋(세트) 목록
        })

        SetNuiFocus(true, true)
    end)
end

-- NUI 메뉴 닫기
function closeAdornmentMenu()
    if not isMenuOpen then return end
    isMenuOpen = false

    SendNUIMessage({ action = "close" })
    SetNuiFocus(false, false)

    -- 카메라 복원
    destroyPreviewCamera()
end

-- ============================================
-- NUI 콜백 등록
-- ============================================

-- 메뉴 닫기
RegisterNUICallback("close", function(data, cb)
    closeAdornmentMenu()
    cb("ok")
end)

-- 아이템 장착 (타입별 분기 처리)
RegisterNUICallback("equip", function(data, cb)
    local itemName = data.itemName

    -- 아이템 데이터 찾기
    local itemData = Config.ItemsByName[itemName]

    if not itemData then
        cb({ success = false, error = "아이템을 찾을 수 없습니다." })
        return
    end

    local itemType = itemData.type or "prop"

    -- 타입별 처리
    if itemType == "chair" then
        -- 의자 치장: 의자에 앉기
        equipChair(itemData, cb)
    elseif itemType == "hand_fx" then
        -- 손 이펙트: 이펙트 시작
        equipHandEffect(itemData, cb)
    elseif itemType == "foot_fx" then
        -- 발 이펙트: 이펙트 시작
        equipFootEffect(itemData, cb)
    elseif itemType == "head_fx" then
        -- 머리 이펙트: 이펙트 시작
        equipHeadEffect(itemData, cb)
    else
        -- 일반 치장 (prop): 프롭 부착
        equipProp(itemData, cb)
    end
end)

-- 일반 치장 장착
function equipProp(itemData, cb)
    local itemName = itemData.itemName
    local equipped = KVP.loadEquipped()

    -- 최대 개수 체크
    if #equipped >= Config.MaxEquipped then
        cb({ success = false, error = "최대 " .. Config.MaxEquipped .. "개까지만 장착할 수 있습니다." })
        return
    end

    -- 이미 장착 중인지 체크
    for _, eq in ipairs(equipped) do
        if eq.itemName == itemName then
            cb({ success = false, error = "이미 장착 중인 아이템입니다." })
            return
        end
    end

    -- 커스텀 위치 확인
    local positions = KVP.loadPositions()
    local customPos = positions[itemName]

    -- KVP 먼저 저장
    local newEquipData = {
        itemName = itemName,
        type = "prop",
        slot = customPos and customPos.slot or itemData.defaultSlot,
        rotOrder = customPos and customPos.rotOrder or itemData.defaultRotOrder,
        xPos = customPos and customPos.xPos or itemData.defaultPos.x,
        yPos = customPos and customPos.yPos or itemData.defaultPos.y,
        zPos = customPos and customPos.zPos or itemData.defaultPos.z,
        xRot = customPos and customPos.xRot or itemData.defaultRot.x,
        yRot = customPos and customPos.yRot or itemData.defaultRot.y,
        zRot = customPos and customPos.zRot or itemData.defaultRot.z
    }

    table.insert(equipped, newEquipData)
    KVP.saveEquipped(equipped)

    -- 비동기로 프롭 생성
    local slotIndex = #equipped

    -- 먼저 콜백 반환
    cb({ success = true, equipped = equipped })

    -- 그 다음 프롭 생성
    Citizen.CreateThread(function()
        Citizen.Wait(0)
        Attachment.spawn(slotIndex, itemData, customPos)
    end)
end

-- 의자 치장 장착
function equipChair(itemData, cb)
    -- Chair 모듈 확인
    if not Chair then
        cb({ success = false, error = "의자 모듈을 찾을 수 없습니다." })
        return
    end

    -- 이미 의자에 앉아있으면 불가
    if Chair.isSitting() then
        cb({ success = false, error = "이미 의자에 앉아있습니다." })
        return
    end

    -- 메뉴 닫기 (의자에 앉으면 메뉴 사용 불가)
    closeAdornmentMenu()

    -- 의자에 앉기
    Citizen.CreateThread(function()
        Citizen.Wait(100)  -- 메뉴 닫힘 대기

        local success = Chair.sit(itemData)

        if success then
            cb({ success = true, chairActive = true, itemName = itemData.itemName })
        else
            cb({ success = false, error = "의자에 앉을 수 없습니다." })
        end
    end)
end

-- 이펙트 장착 (통합 - 손/발/머리 공통)
function equipEffect(itemData, effectType, cb)
    -- 이미 활성화된 동일 아이템이면 무시
    if Effects.isActive(itemData.itemName) then
        cb({ success = false, error = "이미 활성화된 이펙트입니다." })
        return
    end

    -- 총 이펙트 수량 체크
    if Effects.getCount() >= (Config.MaxEffects or 8) then
        cb({ success = false, error = "최대 " .. (Config.MaxEffects or 8) .. "개까지만 이펙트를 활성화할 수 있습니다." })
        return
    end

    -- 이펙트 데이터 변환 (타입별)
    local effectData = {
        itemName = itemData.itemName,
        displayName = itemData.displayName,
        level = itemData.level or 1,
    }

    if effectType == "hand_fx" then
        if itemData.ptfxGroups then
            effectData.ptfxGroups = {
                asset = itemData.effectAsset,
                groups = itemData.ptfxGroups
            }
        else
            effectData.ptfx = {
                asset = itemData.effectAsset,
                fxName = itemData.effectName,
                offsetX = itemData.leftHand and itemData.leftHand.xPos or 0.0,
                offsetY = itemData.leftHand and itemData.leftHand.yPos or 0.0,
                offsetZ = itemData.leftHand and itemData.leftHand.zPos or 0.0,
                rotX = itemData.leftHand and itemData.leftHand.xRot or 0.0,
                rotY = itemData.leftHand and itemData.leftHand.yRot or 0.0,
                rotZ = itemData.leftHand and itemData.leftHand.zRot or 0.0,
                scale = itemData.scale or 1.0,
                interval = itemData.cooldown or 100,
                leftHand = itemData.leftHand ~= false,
                rightHand = itemData.rightHand ~= false
            }
        end
    elseif effectType == "foot_fx" then
        effectData.ptfx = {
            asset = itemData.effectAsset,
            fxName = itemData.effectName,
            offsetX = 0.0, offsetY = 0.0, offsetZ = 0.0,
            rotX = 0.0, rotY = 0.0, rotZ = 0.0,
            scale = itemData.scale or 1.0,
            interval = itemData.cooldown or 100,
            leftFoot = itemData.leftFoot and itemData.leftFoot.enabled ~= false,
            rightFoot = itemData.rightFoot and itemData.rightFoot.enabled ~= false
        }
    elseif effectType == "head_fx" then
        effectData.ptfx = {
            asset = itemData.effectAsset,
            fxName = itemData.effectName,
            offsetX = itemData.head and itemData.head.xPos or 0.0,
            offsetY = itemData.head and itemData.head.yPos or 0.0,
            offsetZ = itemData.head and itemData.head.zPos or 0.0,
            rotX = itemData.head and itemData.head.xRot or 0.0,
            rotY = itemData.head and itemData.head.yRot or 0.0,
            rotZ = itemData.head and itemData.head.zRot or 0.0,
            scale = itemData.scale or 1.0,
            interval = itemData.cooldown or 100
        }
    end

    Citizen.CreateThread(function()
        local success = Effects.start(effectData, effectType)
        if success then
            KVP.saveActiveEffects(Effects.toKVPFormat())
            cb({ success = true, effectActive = true, itemName = itemData.itemName, effectType = effectType })
        else
            cb({ success = false, error = "이펙트를 시작할 수 없습니다." })
        end
    end)
end

-- 하위 호환 래퍼
function equipHandEffect(itemData, cb)
    equipEffect(itemData, "hand_fx", cb)
end

function equipFootEffect(itemData, cb)
    equipEffect(itemData, "foot_fx", cb)
end

function equipHeadEffect(itemData, cb)
    equipEffect(itemData, "head_fx", cb)
end

-- 아이템 해제 (일반 치장 전용)
RegisterNUICallback("unequip", function(data, cb)
    local slotIndex = data.slotIndex

    local equipped = KVP.loadEquipped()

    if slotIndex < 1 or slotIndex > #equipped then
        cb({ success = false, error = "잘못된 슬롯입니다." })
        return
    end

    -- 목록에서 제거
    table.remove(equipped, slotIndex)
    KVP.saveEquipped(equipped)

    -- 먼저 콜백 반환
    cb({ success = true, equipped = equipped })

    -- 비동기로 프롭 재생성
    Citizen.CreateThread(function()
        Citizen.Wait(0)  -- 다음 프레임까지 대기

        -- 모든 프롭 제거
        Attachment.removeAll()

        -- 남은 프롭들 재생성
        for idx, eq in ipairs(equipped) do
            local itemData = Config.ItemsByName[eq.itemName]
            if itemData then
                Attachment.spawn(idx, itemData, eq)
            end
        end
    end)
end)

-- 의자에서 일어나기
RegisterNUICallback("standFromChair", function(data, cb)
    if not Chair or not Chair.isSitting() then
        cb({ success = false, error = "의자에 앉아있지 않습니다." })
        return
    end

    Citizen.CreateThread(function()
        local success = Chair.stand()
        if success then
            cb({ success = true })
        else
            cb({ success = false, error = "일어날 수 없습니다." })
        end
    end)
end)

-- 이펙트 중지 (통합 - itemName 기반)
RegisterNUICallback("stopEffect", function(data, cb)
    local itemName = data.itemName
    if not itemName or not Effects or not Effects.isActive(itemName) then
        cb({ success = false, error = "해당 이펙트가 활성화되어 있지 않습니다." })
        return
    end

    local success = Effects.stop(itemName)
    if success then
        KVP.saveActiveEffects(Effects.toKVPFormat())
        cb({ success = true })
    else
        cb({ success = false, error = "이펙트를 중지할 수 없습니다." })
    end
end)

-- 하위 호환 (기존 NUI에서 개별 타입 중지 호출 시)
RegisterNUICallback("stopHandEffect", function(data, cb)
    if data.itemName and Effects.isActive(data.itemName) then
        Effects.stop(data.itemName)
    else
        Effects.stopHand()
    end
    KVP.saveActiveEffects(Effects.toKVPFormat())
    cb({ success = true })
end)

RegisterNUICallback("stopFootEffect", function(data, cb)
    if data.itemName and Effects.isActive(data.itemName) then
        Effects.stop(data.itemName)
    else
        Effects.stopFoot()
    end
    KVP.saveActiveEffects(Effects.toKVPFormat())
    cb({ success = true })
end)

RegisterNUICallback("stopHeadEffect", function(data, cb)
    if data.itemName and Effects.isActive(data.itemName) then
        Effects.stop(data.itemName)
    else
        Effects.stopHead()
    end
    KVP.saveActiveEffects(Effects.toKVPFormat())
    cb({ success = true })
end)

-- 실시간 위치 업데이트 (프리뷰)
-- Citizen.CreateThread로 래핑하여 게임 스레드에서 실행
RegisterNUICallback("updatePosition", function(data, cb)
    local slotIndex = data.slotIndex
    local newData = data.position

    cb({ success = true })

    if slotIndex and newData then
        Citizen.CreateThread(function()
            Attachment.update(slotIndex, newData)
        end)
    end
end)

-- 편집 모드 시작 (아웃라인 효과 활성화)
RegisterNUICallback("startEdit", function(data, cb)
    local slotIndex = data.slotIndex
    if slotIndex then
        -- 편집 중인 치장에 아웃라인 효과 적용 (노란색)
        Attachment.setOutline(slotIndex, true, 255, 200, 0, 255)
    end
    cb({ success = true })
end)

-- 편집 모드 종료 (아웃라인 효과 비활성화)
RegisterNUICallback("endEdit", function(data, cb)
    local slotIndex = data.slotIndex
    if slotIndex then
        Attachment.setOutline(slotIndex, false)
    end
    cb({ success = true })
end)

-- 위치 저장
RegisterNUICallback("savePosition", function(data, cb)
    local itemName = data.itemName
    local positionData = data.position
    local slotIndex = data.slotIndex

    if not itemName or not positionData then
        cb({ success = false, error = "데이터가 없습니다." })
        return
    end

    -- 아이템별 커스텀 위치 저장
    local positions = KVP.loadPositions()
    positions[itemName] = {
        slot = positionData.slot,
        rotOrder = positionData.rotOrder,
        xPos = positionData.xPos,
        yPos = positionData.yPos,
        zPos = positionData.zPos,
        xRot = positionData.xRot,
        yRot = positionData.yRot,
        zRot = positionData.zRot
    }
    KVP.savePositions(positions)

    -- 장착 목록도 업데이트
    local equipped = KVP.loadEquipped()
    for idx, eq in ipairs(equipped) do
        if eq.itemName == itemName then
            equipped[idx] = {
                itemName = itemName,
                slot = positionData.slot,
                rotOrder = positionData.rotOrder,
                xPos = positionData.xPos,
                yPos = positionData.yPos,
                zPos = positionData.zPos,
                xRot = positionData.xRot,
                yRot = positionData.yRot,
                zRot = positionData.zRot
            }
        end
    end
    KVP.saveEquipped(equipped)

    cb({ success = true })
end)

-- 위치 초기화
RegisterNUICallback("resetPosition", function(data, cb)
    local itemName = data.itemName

    if not itemName then
        cb({ success = false })
        return
    end

    -- 커스텀 위치 삭제
    local positions = KVP.loadPositions()
    positions[itemName] = nil
    KVP.savePositions(positions)

    cb({ success = true })
end)

-- 즐겨찾기 토글
RegisterNUICallback("toggleFavorite", function(data, cb)
    local itemName = data.itemName

    if not itemName then
        cb({ success = false })
        return
    end

    local isNowFavorite = KVP.toggleFavorite(itemName)
    local favorites = KVP.loadFavorites()

    cb({ success = true, favorites = favorites, isFavorite = isNowFavorite })
end)

-- 설정 저장
RegisterNUICallback("saveSettings", function(data, cb)
    local settings = data.settings

    if settings then
        KVP.saveSettings(settings)
    end

    cb({ success = true })
end)

-- 모든 장착 해제
RegisterNUICallback("clearAllEquipped", function(data, cb)
    Attachment.removeAll()
    Effects.stopAll()
    KVP.saveEquipped({})
    KVP.saveActiveEffects({})

    cb({ success = true, activeEffects = {} })
end)

-- 모든 위치 초기화
RegisterNUICallback("clearAllPositions", function(data, cb)
    KVP.savePositions({})

    cb({ success = true })
end)

-- 모든 즐겨찾기 삭제
RegisterNUICallback("clearAllFavorites", function(data, cb)
    KVP.saveFavorites({})

    cb({ success = true })
end)

-- ============================================
-- 프리셋(세트) 관련 콜백
-- ============================================

-- 프리셋 저장 (현재 장착 상태를 세트로 저장)
RegisterNUICallback("savePreset", function(data, cb)
    local presetName = data.name
    if not presetName or presetName == "" then
        cb({ success = false, error = "세트 이름을 입력해주세요." })
        return
    end

    -- 현재 장착 상태
    local currentEquipped = KVP.loadEquipped()

    -- 현재 이펙트 상태 (배열)
    local currentEffects = Effects and Effects.toKVPFormat() or {}

    -- 프리셋 데이터 생성
    local preset = {
        id = "preset_" .. tostring(GetGameTimer()),
        name = presetName,
        equipped = currentEquipped,
        effects = currentEffects,
        createdAt = GetGameTimer()
    }

    -- 기존 프리셋 목록에 추가
    local presets = KVP.loadPresets()
    table.insert(presets, preset)
    KVP.savePresets(presets)

    cb({ success = true, presets = presets })
end)

-- 프리셋 불러오기 (세트 적용)
RegisterNUICallback("loadPreset", function(data, cb)
    local presetId = data.presetId
    if not presetId then
        cb({ success = false, error = "프리셋 ID가 없습니다." })
        return
    end

    local presets = KVP.loadPresets()
    local targetPreset = nil

    for _, preset in ipairs(presets) do
        if preset.id == presetId then
            targetPreset = preset
            break
        end
    end

    if not targetPreset then
        cb({ success = false, error = "해당 세트를 찾을 수 없습니다." })
        return
    end

    -- 비동기로 처리
    Citizen.CreateThread(function()
        -- 1. 기존 프롭 전부 제거
        Attachment.removeAll()

        -- 2. 기존 이펙트 전부 중지
        Effects.stopAll()

        -- 3. 프리셋의 장착 데이터로 복원
        local newEquipped = targetPreset.equipped or {}
        KVP.saveEquipped(newEquipped)

        for idx, eq in ipairs(newEquipped) do
            local itemData = Config.ItemsByName[eq.itemName]
            if itemData then
                Attachment.spawn(idx, itemData, eq)
            end
        end

        -- 4. 프리셋의 이펙트 복원
        local effects = targetPreset.effects or {}

        -- 기존 포맷 호환: { hand, foot, head } → 배열 변환
        if effects.hand or effects.foot or effects.head then
            local converted = {}
            if effects.hand then table.insert(converted, { itemName = effects.hand, type = "hand_fx" }) end
            if effects.foot then table.insert(converted, { itemName = effects.foot, type = "foot_fx" }) end
            if effects.head then table.insert(converted, { itemName = effects.head, type = "head_fx" }) end
            effects = converted
        end

        for _, effectEntry in ipairs(effects) do
            local itemData = Config.ItemsByName[effectEntry.itemName]
            if itemData then
                equipEffect(itemData, effectEntry.type, function() end)
            end
        end

        -- 복원 완료 후 현재 상태 반환
        local restoredEffects = Effects.toKVPFormat()
        cb({ success = true, equipped = newEquipped, activeEffects = restoredEffects })
    end)
end)

-- 프리셋 삭제
RegisterNUICallback("deletePreset", function(data, cb)
    local presetId = data.presetId
    if not presetId then
        cb({ success = false })
        return
    end

    local presets = KVP.loadPresets()
    for i, preset in ipairs(presets) do
        if preset.id == presetId then
            table.remove(presets, i)
            break
        end
    end

    KVP.savePresets(presets)
    cb({ success = true, presets = presets })
end)

-- 프리셋 이름 변경
RegisterNUICallback("renamePreset", function(data, cb)
    local presetId = data.presetId
    local newName = data.newName

    if not presetId or not newName or newName == "" then
        cb({ success = false })
        return
    end

    local presets = KVP.loadPresets()
    for _, preset in ipairs(presets) do
        if preset.id == presetId then
            preset.name = newName
            break
        end
    end

    KVP.savePresets(presets)
    cb({ success = true, presets = presets })
end)

-- ============================================
-- 카메라 컨트롤
-- ============================================

-- 카메라 초기화 (정면 보기)
RegisterNUICallback("initCamera", function(data, cb)
    local ped = PlayerPedId()
    originalHeading = GetEntityHeading(ped)
    camHeading = 0.0
    camDistance = 1.8
    camHeight = 0.5

    createPreviewCamera()
    cb({ success = true })
end)

-- 카메라 회전
RegisterNUICallback("rotateCamera", function(data, cb)
    local amount = data.amount or 0
    camHeading = camHeading + amount

    if previewCam and DoesCamExist(previewCam) then
        updateCameraPosition()
    end

    cb({ success = true })
end)

-- 카메라 줌
RegisterNUICallback("zoomCamera", function(data, cb)
    local amount = data.amount or 0
    camDistance = camDistance + amount

    -- 거리 제한 (0.8 ~ 3.0)
    if camDistance < 0.8 then camDistance = 0.8 end
    if camDistance > 3.0 then camDistance = 3.0 end

    if previewCam and DoesCamExist(previewCam) then
        updateCameraPosition()
    end

    cb({ success = true })
end)

-- 카메라 높이 이동 (Shift + 스크롤)
RegisterNUICallback("moveCameraHeight", function(data, cb)
    local amount = data.amount or 0
    camHeight = camHeight + amount

    -- 높이 제한 (-0.5 ~ 1.5)
    if camHeight < -0.5 then camHeight = -0.5 end
    if camHeight > 1.5 then camHeight = 1.5 end

    if previewCam and DoesCamExist(previewCam) then
        updateCameraPosition()
    end

    cb({ success = true })
end)

-- 카메라 복원
RegisterNUICallback("resetCamera", function(data, cb)
    destroyPreviewCamera()
    cb({ success = true })
end)

-- 프리뷰 카메라 생성
function createPreviewCamera()
    if previewCam and DoesCamExist(previewCam) then
        destroyPreviewCamera()
    end

    local ped = PlayerPedId()
    local pedCoords = GetEntityCoords(ped)

    previewCam = CreateCam("DEFAULT_SCRIPTED_CAMERA", true)
    SetCamActive(previewCam, true)
    RenderScriptCams(true, true, 500, true, false)

    updateCameraPosition()
end

-- 카메라 위치 업데이트
function updateCameraPosition()
    if not previewCam or not DoesCamExist(previewCam) then return end

    local ped = PlayerPedId()
    local pedCoords = GetEntityCoords(ped)

    -- 캐릭터 정면 기준으로 카메라 위치 계산
    local baseHeading = originalHeading + 180.0 + camHeading
    local rad = math.rad(baseHeading)

    local camX = pedCoords.x + (math.sin(rad) * camDistance)
    local camY = pedCoords.y + (math.cos(rad) * camDistance)
    local camZ = pedCoords.z + camHeight

    SetCamCoord(previewCam, camX, camY, camZ)
    PointCamAtCoord(previewCam, pedCoords.x, pedCoords.y, pedCoords.z + camHeight)
end

-- 프리뷰 카메라 제거
function destroyPreviewCamera()
    if previewCam and DoesCamExist(previewCam) then
        RenderScriptCams(false, true, 500, true, false)
        DestroyCam(previewCam, false)
        previewCam = nil
    end
end

-- ============================================
-- 커맨드 및 이벤트
-- ============================================

-- 커맨드로 메뉴 열기
RegisterCommand("치장", function()
    openAdornmentMenu()
end, false)

-- 영문 커맨드 (대체)
RegisterCommand("adornment", function()
    openAdornmentMenu()
end, false)

-- O 키로 치장 메뉴 열기
RegisterKeyMapping("치장", "치장 메뉴 열기", "keyboard", "o")

-- 서버에서 플레이어 준비 완료 이벤트
RegisterNetEvent("DolphinAdornment:playerReady")
AddEventHandler("DolphinAdornment:playerReady", function()
    if isReady then return end
    isReady = true

    -- 약간의 딜레이 후 치장 복원
    Citizen.Wait(2000)
    restoreAdornments()
end)

-- 플레이어 스폰 시 치장 복원
AddEventHandler("playerSpawned", function()
    Citizen.Wait(3000)  -- 캐릭터 완전히 로드될 때까지 대기
    restoreAdornments()
end)

-- 치장 복원 함수
function restoreAdornments()
    -- 기존 프롭 정리
    Attachment.removeAll()
    Effects.stopAll()

    -- KVP에서 장착 데이터 로드
    local equipped = KVP.loadEquipped()

    for idx, eq in ipairs(equipped) do
        local itemData = Config.ItemsByName[eq.itemName]
        if itemData then
            Attachment.spawn(idx, itemData, eq)
        end
    end

    -- KVP에서 이펙트 데이터 로드 및 복원 (배열 형식)
    local ae = KVP.loadActiveEffects()

    for _, effectEntry in ipairs(ae) do
        local itemData = Config.ItemsByName[effectEntry.itemName]
        if itemData then
            equipEffect(itemData, effectEntry.type, function() end)
        end
    end
end

-- 리소스 시작 시
AddEventHandler("onClientResourceStart", function(resourceName)
    if resourceName == GetCurrentResourceName() then
        Citizen.Wait(1000)

        -- 이미 스폰된 상태라면 복원
        if NetworkIsPlayerActive(PlayerId()) then
            Citizen.Wait(2000)
            restoreAdornments()
        end
    end
end)

-- 리소스 종료 시 정리
AddEventHandler("onClientResourceStop", function(resourceName)
    if resourceName == GetCurrentResourceName() then
        Attachment.removeAll()
        if isMenuOpen then
            SetNuiFocus(false, false)
        end
    end
end)

-- 빠른 해제 기능 (Ctrl + 클릭) - KVP 캐싱 최적화
Citizen.CreateThread(function()
    local cachedSettings = KVP.loadSettings()

    while true do
        -- 빠른 해제 (Ctrl)
        if cachedSettings.quickRelease and IsControlPressed(0, 36) then  -- Ctrl
            -- 추가 구현 필요시 여기에
        end

        -- 빠른 잃기 (DELETE)
        if cachedSettings.quickDrop and IsControlJustPressed(0, 178) then  -- DELETE
            -- 추가 구현 필요시 여기에
        end

        Citizen.Wait(0)
    end
end)

-- 의자에서 일어나기 커맨드
RegisterCommand("일어나기", function()
    if Chair and Chair.isSitting() then
        Chair.stand()
    end
end, false)

RegisterCommand("stand", function()
    if Chair and Chair.isSitting() then
        Chair.stand()
    end
end, false)

-- 의자에서 일어나기 (X키 또는 WASD 이동키) - 미착석시 대기 최적화
Citizen.CreateThread(function()
    while true do
        if Chair and Chair.isSitting() then
            -- 착석 중: 키감지 필요 (Wait(0))
            if IsControlJustPressed(0, 73) or  -- X 키
               IsControlPressed(0, 32) or      -- W (앞으로)
               IsControlPressed(0, 33) or      -- S (뒤로)
               IsControlPressed(0, 34) or      -- A (왼쪽)
               IsControlPressed(0, 35) then    -- D (오른쪽)
                Chair.stand()
            end
            Citizen.Wait(0)
        else
            Citizen.Wait(500) -- 미착석: 대기
        end
    end
end)

-- 아이템 장착 여부 export (다른 리소스에서 사용 가능)
exports('IsItemEquipped', function(itemName)
    return Attachment.isEquipped(itemName)
end)

-- 디버그 커맨드
RegisterCommand("da_restore", function()
    restoreAdornments()
end, false)

RegisterCommand("da_clear", function()
    Attachment.removeAll()
end, false)

-- 퀵슬롯 연동: 아이템 토글 장착/해제 (event 기반)
-- export는 cross-runtime(lua53↔lua54)에서 Citizen.CreateThread가 스케줄링 안 되는 이슈 있음
-- event는 각 리소스의 자체 런타임에서 핸들러가 실행되므로 Citizen.Wait 정상 동작
AddEventHandler('DolphinAdornment:toggleEquip', function(itemName)
    -- AddEventHandler 콜백은 coroutine이 아니므로 Citizen.Wait 사용 불가
    -- Citizen.CreateThread로 감싸서 yield 가능하게 처리
    Citizen.CreateThread(function()
        local itemData = Config.ItemsByName[itemName]
        if not itemData then
            return
        end

        local itemType = itemData.type or "prop"

        if itemType == "chair" then
            if Chair and Chair.isSitting() then
                local current = Chair.getCurrent()
                if current and current.itemName == itemName then
                    Chair.stand()
                else
                    Chair.stand()
                    Citizen.Wait(200)
                    Chair.sit(itemData)
                end
            else
                local ped = PlayerPedId()
                if IsPedInAnyVehicle(ped, false) then
                    return
                end
                Chair.sit(itemData)
            end
        elseif itemType == "hand_fx" or itemType == "foot_fx" or itemType == "head_fx" then
            if Effects.isActive(itemName) then
                Effects.stop(itemName)
                KVP.saveActiveEffects(Effects.toKVPFormat())
            else
                equipEffect(itemData, itemType, function() end)
            end
        elseif itemType == "prop" then
            local isEquipped = Attachment.isEquipped(itemName)

            if isEquipped then
                local removed = Attachment.removeByItemName(itemName)
                if removed then
                    local equipped = KVP.loadEquipped()
                    for idx, eq in ipairs(equipped) do
                        if eq.itemName == itemName then
                            table.remove(equipped, idx)
                            break
                        end
                    end
                    KVP.saveEquipped(equipped)

                    Attachment.removeAll()
                    for idx, eq in ipairs(equipped) do
                        local eqData = Config.ItemsByName[eq.itemName]
                        if eqData then
                            Attachment.spawn(idx, eqData, eq)
                        end
                    end
                end
            else
                local equipped = KVP.loadEquipped()
                if #equipped >= Config.MaxEquipped then
                    return
                end

                local positions = KVP.loadPositions()
                local customPos = positions[itemName]

                local newEquipData = {
                    itemName = itemName,
                    type = "prop",
                    slot = customPos and customPos.slot or itemData.defaultSlot,
                    rotOrder = customPos and customPos.rotOrder or itemData.defaultRotOrder,
                    xPos = customPos and customPos.xPos or itemData.defaultPos.x,
                    yPos = customPos and customPos.yPos or itemData.defaultPos.y,
                    zPos = customPos and customPos.zPos or itemData.defaultPos.z,
                    xRot = customPos and customPos.xRot or itemData.defaultRot.x,
                    yRot = customPos and customPos.yRot or itemData.defaultRot.y,
                    zRot = customPos and customPos.zRot or itemData.defaultRot.z
                }

                table.insert(equipped, newEquipData)
                KVP.saveEquipped(equipped)

                local slotIndex = #equipped
                Attachment.spawn(slotIndex, itemData, customPos)
            end
        end
    end)
end)

-- 아이템이 치장 아이템인지 확인하는 export (퀵슬롯에서 분기 처리용)
-- FiveM export는 단일 반환값만 지원하므로 bool만 반환
exports('IsAdornmentItem', function(itemName)
    local itemData = Config.ItemsByName[itemName]
    if not itemData then
        return false
    end
    local itemType = itemData.type or "prop"
    -- prop과 chair만 퀵슬롯 연동 지원
    if itemType == "prop" or itemType == "chair" then
        return true
    end
    return false
end)
