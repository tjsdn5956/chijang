KVP = {}

local KVP_PREFIX = "DolphinAdornment:"

-- 장착된 치장 로드
function KVP.loadEquipped()
    local raw = GetResourceKvpString(KVP_PREFIX .. "equipped")
    if raw and raw ~= "" then
        local success, result = pcall(json.decode, raw)
        if success and type(result) == "table" then
            return result
        end
    end
    return {}
end

-- 장착된 치장 저장
function KVP.saveEquipped(data)
    if type(data) ~= "table" then
        data = {}
    end
    SetResourceKvp(KVP_PREFIX .. "equipped", json.encode(data))
end

-- 즐겨찾기 로드
function KVP.loadFavorites()
    local raw = GetResourceKvpString(KVP_PREFIX .. "favorites")
    if raw and raw ~= "" then
        local success, result = pcall(json.decode, raw)
        if success and type(result) == "table" then
            return result
        end
    end
    return {}
end

-- 즐겨찾기 저장
function KVP.saveFavorites(data)
    if type(data) ~= "table" then
        data = {}
    end
    SetResourceKvp(KVP_PREFIX .. "favorites", json.encode(data))
end

-- 아이템별 커스텀 위치 로드
function KVP.loadPositions()
    local raw = GetResourceKvpString(KVP_PREFIX .. "positions")
    if raw and raw ~= "" then
        local success, result = pcall(json.decode, raw)
        if success and type(result) == "table" then
            return result
        end
    end
    return {}
end

-- 아이템별 커스텀 위치 저장
function KVP.savePositions(data)
    if type(data) ~= "table" then
        data = {}
    end
    SetResourceKvp(KVP_PREFIX .. "positions", json.encode(data))
end

-- 설정 로드
function KVP.loadSettings()
    local raw = GetResourceKvpString(KVP_PREFIX .. "settings")
    if raw and raw ~= "" then
        local success, result = pcall(json.decode, raw)
        if success and type(result) == "table" then
            return result
        end
    end
    -- 기본 설정값
    return {
        darkMode = false,
        quickRelease = false,
        quickDrop = false,
        removeMotion = false
    }
end

-- 설정 저장
function KVP.saveSettings(data)
    if type(data) ~= "table" then
        data = {}
    end
    SetResourceKvp(KVP_PREFIX .. "settings", json.encode(data))
end

-- 모든 데이터 초기화 (디버그/관리용)
function KVP.clearAll()
    DeleteResourceKvp(KVP_PREFIX .. "equipped")
    DeleteResourceKvp(KVP_PREFIX .. "favorites")
    DeleteResourceKvp(KVP_PREFIX .. "positions")
    DeleteResourceKvp(KVP_PREFIX .. "settings")
end

-- 특정 아이템의 즐겨찾기 토글
function KVP.toggleFavorite(itemName)
    local favorites = KVP.loadFavorites()
    local found = false

    for i, fav in ipairs(favorites) do
        if fav == itemName then
            table.remove(favorites, i)
            found = true
            break
        end
    end

    if not found then
        table.insert(favorites, itemName)
    end

    KVP.saveFavorites(favorites)
    return not found -- true면 추가됨, false면 제거됨
end

-- 아이템이 즐겨찾기인지 확인
function KVP.isFavorite(itemName)
    local favorites = KVP.loadFavorites()
    for _, fav in ipairs(favorites) do
        if fav == itemName then
            return true
        end
    end
    return false
end

-- 활성 이펙트 로드 (배열 형식: [ { itemName, type }, ... ])
function KVP.loadActiveEffects()
    local raw = GetResourceKvpString(KVP_PREFIX .. "activeEffects")
    if raw and raw ~= "" then
        local success, result = pcall(json.decode, raw)
        if success and type(result) == "table" then
            -- 기존 포맷 호환: { hand = "xxx", foot = "yyy" } → 배열로 변환
            if result.hand or result.foot or result.head then
                local converted = {}
                if result.hand then
                    table.insert(converted, { itemName = result.hand, type = "hand_fx" })
                end
                if result.foot then
                    table.insert(converted, { itemName = result.foot, type = "foot_fx" })
                end
                if result.head then
                    table.insert(converted, { itemName = result.head, type = "head_fx" })
                end
                return converted
            end
            return result
        end
    end
    return {}
end

-- 활성 이펙트 저장 (배열 형식)
function KVP.saveActiveEffects(data)
    if type(data) ~= "table" then
        data = {}
    end
    SetResourceKvp(KVP_PREFIX .. "activeEffects", json.encode(data))
end

-- 프리셋(세트) 로드
function KVP.loadPresets()
    local raw = GetResourceKvpString(KVP_PREFIX .. "presets")
    if raw and raw ~= "" then
        local success, result = pcall(json.decode, raw)
        if success and type(result) == "table" then
            return result
        end
    end
    return {}
end

-- 프리셋(세트) 저장
function KVP.savePresets(data)
    if type(data) ~= "table" then
        data = {}
    end
    SetResourceKvp(KVP_PREFIX .. "presets", json.encode(data))
end
