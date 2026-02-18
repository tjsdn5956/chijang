Config = {}

-- 최대 장착 가능 개수
Config.MaxEquipped = 5

-- 이펙트 최대 동시 활성화 개수 (손/발/머리 통합)
Config.MaxEffects = 8

-- 의자 기본 설정 (개별 의자에서 재정의 가능)
Config.Chair = {
    -- 의자에 앉아있을 때 체력 유지 (데미지 무시) - 기본값
    ProtectHealth = true,
    -- 의자에 앉아있을 때 배고픔/목마름 안 닳음 - 기본값
    ProtectHungerThirst = true,
}
-- 개별 의자에서 protectHealth, protectHungerThirst 옵션으로 재정의 가능

-- 부착 본 슬롯 정의
Config.BoneSlots = {
    ["머리#1"] = { bone = 31086, label = "머리 상단" },
    ["머리#2"] = { bone = 65068, label = "머리 액세서리" },
    ["머리#3"] = { bone = 12844, label = "머리 측면" },
    ["머리#4"] = { bone = 64729, label = "머리 후면" },
    ["등"] = { bone = 24818, label = "등/백팩" },
    ["손"] = { bone = 18905, label = "손/지팡이" },
    ["오른손"] = { bone = 57005, label = "오른손" },
    ["어깨"] = { bone = 10706, label = "어깨" },
    ["왼발"] = { bone = 14201, label = "왼발" },
    ["오른발"] = { bone = 52301, label = "오른발" },
    ["몸통"] = { bone = 11816, label = "몸통 중심" },  -- SKEL_Spine_Root
    ["바닥"] = { bone = 11816, label = "바닥 (캐릭터 기준)" },  -- SKEL_Spine_Root (캐릭터 기준점)
}

-- 본 슬롯 순서 (드롭다운 표시용)
Config.BoneSlotOrder = {
    "머리#1", "머리#2", "머리#3", "머리#4",
    "등", "손", "오른손", "어깨", "왼발", "오른발", "몸통", "바닥"
}

-- 회전 순서 정의
Config.RotationOrders = {
    { id = "Y→Z→X", label = "Y→Z→X", desc = "Y축을 중심으로 회전한 다음 Z축, 마지막으로 X축을 중심으로 회전합니다." },
    { id = "Z→Y→X", label = "Z→Y→X", desc = "Z축을 중심으로 회전한 다음 Y축, 마지막으로 X축을 중심으로 회전합니다." },
    { id = "Z→X→Y", label = "Z→X→Y", desc = "Z축을 중심으로 회전한 다음 X축, 마지막으로 Y축을 중심으로 회전합니다." },
    { id = "X→Z→Y", label = "X→Z→Y", desc = "X축을 중심으로 회전한 다음 Z축, 마지막으로 Y축을 중심으로 회전합니다." },
    { id = "Y→X→Z", label = "Y→X→Z", desc = "Y축을 중심으로 회전한 다음 X축, 마지막으로 Z축을 중심으로 회전합니다." },
    { id = "X→Y→Z", label = "X→Y→Z", desc = "X축을 중심으로 회전한 다음 Y축, 마지막으로 Z축을 중심으로 회전합니다." },
}

-- 카테고리 정의
Config.Categories = {
    -- 일반 치장
    { id = "펫", label = "펫", icon = "🐕" },
    { id = "모자", label = "모자", icon = "🎩" },
    { id = "가방", label = "가방", icon = "🎒" },
    { id = "악세서리", label = "악세서리", icon = "💎" },
    { id = "물놀이", label = "물놀이", icon = "🏖️" },
    { id = "날개", label = "날개", icon = "🦋" },
    { id = "치장", label = "치장", icon = "🎭" },
    -- 의자 치장
    { id = "의자", label = "의자", icon = "🪑" },
    -- 이펙트
    { id = "손이펙트", label = "손 이펙트", icon = "✨" },
    { id = "발이펙트", label = "발 이펙트", icon = "👟" },
    { id = "머리이펙트", label = "머리 이펙트", icon = "👑" },
}

-- 아이템 타입 정의
Config.ItemTypes = {
    PROP = "prop",           -- 일반 치장 (프롭 부착)
    CHAIR = "chair",         -- 의자 치장 (애니메이션 + 프롭)
    HAND_EFFECT = "hand_fx", -- 손 이펙트 (파티클)
    FOOT_EFFECT = "foot_fx", -- 발 이펙트 (파티클)
    HEAD_EFFECT = "head_fx", -- 머리 이펙트 (파티클)
}

--[[
    치장 아이템 데이터

    itemName: VRP 인벤토리 아이템명 (고유 식별자)
    displayName: UI에 표시되는 이름
    model: GTA 프롭 모델명
    category: 카테고리 ID
    defaultSlot: 기본 부착 위치
    defaultRotOrder: 기본 회전 순서
    defaultPos: 기본 위치 오프셋 { x, y, z }
    defaultRot: 기본 회전값 { x, y, z }
]]
Config.Items = {
    -- ============================================
    -- G-fashion 아이템들
    -- ============================================

    -- 시바견 펫
    {
        itemName = "shiba_red",
        displayName = "시바견 (빨강)",
        model = "shiba_red",
        category = "펫",
        defaultSlot = "바닥",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = -0.6, y = 0.0, z = -0.75 },
        defaultRot = { x = 180.0, y = 180.0, z = 0.0 }
    },
    {
        itemName = "shiba_pink",
        displayName = "시바견 (핑크)",
        model = "shiba_pink",
        category = "펫",
        defaultSlot = "바닥",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = -0.6, y = 0.0, z = -0.75 },
        defaultRot = { x = 180.0, y = 180.0, z = 0.0 }
    },
    {
        itemName = "shiba_orange",
        displayName = "시바견 (오렌지)",
        model = "shiba_orange",
        category = "펫",
        defaultSlot = "바닥",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = -0.6, y = 0.0, z = -0.75 },
        defaultRot = { x = 180.0, y = 180.0, z = 0.0 }
    },
    {
        itemName = "shiba_green",
        displayName = "시바견 (초록)",
        model = "shiba_green",
        category = "펫",
        defaultSlot = "바닥",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = -0.6, y = 0.0, z = -0.75 },
        defaultRot = { x = 180.0, y = 180.0, z = 0.0 }
    },
    {
        itemName = "shiba_blue",
        displayName = "시바견 (파랑)",
        model = "shiba_blue",
        category = "펫",
        defaultSlot = "바닥",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = -0.6, y = 0.0, z = -0.75 },
        defaultRot = { x = 180.0, y = 180.0, z = 0.0 }
    },

    -- 타코다치
    {
        itemName = "2702takodachi",
        displayName = "타코다치",
        model = "2702takodachi",
        category = "펫",
        defaultSlot = "바닥",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = -0.6, y = 0.0, z = -0.75 },
        defaultRot = { x = -180.0, y = 180.0, z = 180.0 }
    },

    -- 돼지
    {
        itemName = "Pigcute",
        displayName = "귀여운 돼지",
        model = "Pigcute",
        category = "펫",
        defaultSlot = "머리#4",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.12, y = -0.12, z = 0.39 },
        defaultRot = { x = 0.0, y = -183.0, z = 200.0 }
    },

    -- 골드 오리
    {
        itemName = "gold_bag_duck",
        displayName = "골드 오리 가방",
        model = "gold_bag_duck",
        category = "가방",
        defaultSlot = "등",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = -0.16, y = 0.075, z = -0.012 },
        defaultRot = { x = -180.0, y = -90.0, z = 0.0 }
    },
    {
        itemName = "gold_hat_duck",
        displayName = "골드 오리 모자",
        model = "gold_hat_duck",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.07, y = -0.01, z = 0.0 },
        defaultRot = { x = -180.0, y = -88.0, z = 0.0 }
    },

    -- 고양이 귀
    {
        itemName = "catear",
        displayName = "[머리]고양이 귀",
        model = "catear",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.0, y = 0.0, z = 0.0 },
        defaultRot = { x = 0.0, y = 0.0, z = 0.0 }
    },

    -- ============================================
    -- dolphin_allvRP 치장 (cocoa_model)
    -- ============================================
    -- 머리 치장
    {
        itemName = "fashion_angelring",
        displayName = "[머리]천사 링",
        model = "h_wheel",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.25, y = 0.0, z = 0.0 },
        defaultRot = { x = 0.0, y = 90.0, z = 200.0 }
    },
    {
        itemName = "fashion_pcube2",
        displayName = "[머리]큐브 후광 (노랑)",
        model = "pCube2",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.06, y = 0.0, z = 0.0 },
        defaultRot = { x = 0.0, y = 90.0, z = 270.0 }
    },
    {
        itemName = "fashion_sunglasses",
        displayName = "[얼굴]선글라스",
        model = "sunglasses",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.06, y = 0.1, z = 0.0 },
        defaultRot = { x = 0.0, y = 90.0, z = 182.0 }
    },
    {
        itemName = "fashion_pcube22",
        displayName = "[머리]큐브 후광 (파랑)",
        model = "pCube22",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.06, y = 0.0, z = 0.0 },
        defaultRot = { x = 0.0, y = 90.0, z = 270.0 }
    },
    {
        itemName = "fashion_pcube222",
        displayName = "[머리]큐브 후광 (빨강)",
        model = "pCube222",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.06, y = 0.0, z = 0.0 },
        defaultRot = { x = 0.0, y = 90.0, z = 270.0 }
    },
    {
        itemName = "fashion_pcube2222",
        displayName = "[머리]큐브 후광 (보라)",
        model = "pCube2222",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.06, y = 0.0, z = 0.0 },
        defaultRot = { x = 0.0, y = 90.0, z = 270.0 }
    },
    {
        itemName = "fashion_arcadeahri",
        displayName = "[머리]아케이드 아리",
        model = "arcadeahri",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.13, y = 0.0, z = 0.0 },
        defaultRot = { x = 0.0, y = 90.0, z = 182.0 }
    },
    {
        itemName = "fashion_bearhat",
        displayName = "[머리]곰 모자",
        model = "BearHat",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.1, y = 0.01, z = 0.0 },
        defaultRot = { x = 0.0, y = 90.0, z = 182.0 }
    },
    {
        itemName = "fashion_mousehat",
        displayName = "[머리]마우스 모자",
        model = "Mousehat",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = -1.69, y = 0.02, z = 0.0 },
        defaultRot = { x = 0.0, y = 90.0, z = 182.0 }
    },
    {
        itemName = "fashion_devilhorns",
        displayName = "[머리]악마 뿔",
        model = "DevilHorns",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.13, y = 0.1, z = 0.0 },
        defaultRot = { x = 0.0, y = 90.0, z = 182.0 }
    },
    {
        itemName = "fashion_devilhorns2",
        displayName = "[머리]악마 뿔 2",
        model = "DevilHorns2",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.13, y = 0.1, z = 0.0 },
        defaultRot = { x = 0.0, y = 90.0, z = 182.0 }
    },
    {
        itemName = "fashion_catears1",
        displayName = "[머리]고양이 귀 (검정)",
        model = "CatEars1",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.08, y = 0.05, z = 0.0 },
        defaultRot = { x = 0.0, y = 90.0, z = 182.0 }
    },
    {
        itemName = "fashion_cyclops",
        displayName = "[머리]사이클롭스",
        model = "cyclops",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.06, y = 0.05, z = 0.0 },
        defaultRot = { x = 0.0, y = 90.0, z = 182.0 }
    },
    {
        itemName = "fashion_mrak1",
        displayName = "[머리]구름 마크 1",
        model = "mrak1",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = -0.65, y = 0.01, z = 0.0 },
        defaultRot = { x = 0.0, y = 90.0, z = 182.0 }
    },
    {
        itemName = "fashion_highsupreme",
        displayName = "[머리]슈프림 모자",
        model = "highsupreme",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = -0.65, y = 0.01, z = 0.0 },
        defaultRot = { x = 0.0, y = 90.0, z = 182.0 }
    },
    {
        itemName = "fashion_mask3",
        displayName = "[얼굴]마스크 3",
        model = "mask3",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = -0.01, y = 0.12, z = 0.0 },
        defaultRot = { x = 0.0, y = 90.0, z = 182.0 }
    },
    {
        itemName = "fashion_mask2",
        displayName = "[얼굴]마스크 2",
        model = "mask2",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = -0.01, y = 0.12, z = 0.0 },
        defaultRot = { x = 0.0, y = 90.0, z = 182.0 }
    },
    {
        itemName = "fashion_mask4",
        displayName = "[얼굴]마스크 4",
        model = "mask4",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = -0.05, y = 0.01, z = 0.0 },
        defaultRot = { x = 0.0, y = 90.0, z = 182.0 }
    },
    {
        itemName = "fashion_mask5",
        displayName = "[얼굴]마스크 5",
        model = "mask5",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.03, y = 0.08, z = 0.0 },
        defaultRot = { x = 0.0, y = 90.0, z = 182.0 }
    },
    {
        itemName = "fashion_mask6",
        displayName = "[얼굴]마스크 6",
        model = "mask6",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.03, y = 0.08, z = 0.0 },
        defaultRot = { x = 0.0, y = 90.0, z = 182.0 }
    },
    {
        itemName = "fashion_diamond1",
        displayName = "[머리]다이아몬드 1",
        model = "diamond1",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.4, y = 0.01, z = 0.0 },
        defaultRot = { x = 0.0, y = 90.0, z = 182.0 }
    },
    {
        itemName = "fashion_diamond2",
        displayName = "[머리]다이아몬드 2",
        model = "diamond2",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.4, y = 0.01, z = 0.0 },
        defaultRot = { x = 0.0, y = 90.0, z = 182.0 }
    },
    {
        itemName = "fashion_ufohead",
        displayName = "[머리]UFO 헤드",
        model = "ufohead",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.3, y = 0.0, z = 0.0 },
        defaultRot = { x = 0.0, y = 90.0, z = 200.0 }
    },
    {
        itemName = "fashion_prop_hat-magic",
        displayName = "[머리]마법사 모자",
        model = "prop_hat-magic",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.17, y = 0.2, z = 0.07 },
        defaultRot = { x = 0.0, y = 90.0, z = 200.0 }
    },
    {
        itemName = "fashion_one1",
        displayName = "[머리]원 1",
        model = "one1",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.0, y = 0.0, z = 0.0 },
        defaultRot = { x = 0.0, y = 90.0, z = 182.0 }
    },
    {
        itemName = "fashion_one2",
        displayName = "[머리]원 2",
        model = "one2",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.0, y = 0.0, z = 0.0 },
        defaultRot = { x = 0.0, y = 90.0, z = 182.0 }
    },
    {
        itemName = "fashion_mrak7",
        displayName = "[머리]구름 마크 7",
        model = "mrak7",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.0, y = 0.0, z = 0.0 },
        defaultRot = { x = 0.0, y = 90.0, z = 182.0 }
    },
    {
        itemName = "fashion_bearhatoakker1",
        displayName = "[머리]곰 모자 (오커)",
        model = "bearhatoakker1",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.08, y = 0.05, z = 0.0 },
        defaultRot = { x = 0.0, y = 90.0, z = 182.0 }
    },
    {
        itemName = "fashion_hat1",
        displayName = "[머리]모자 1",
        model = "hat1",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.09, y = 0.06, z = 0.01 },
        defaultRot = { x = 0.0, y = 90.0, z = 200.0 }
    },
    {
        itemName = "fashion_hat2",
        displayName = "[머리]모자 2",
        model = "hat2",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.09, y = 0.06, z = 0.01 },
        defaultRot = { x = 0.0, y = 90.0, z = 200.0 }
    },
    {
        itemName = "fashion_predatoroakker",
        displayName = "[머리]프레데터 마스크",
        model = "predatoroakker",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.0, y = 0.04, z = 0.0 },
        defaultRot = { x = 0.0, y = 90.0, z = 190.0 }
    },
    {
        itemName = "fashion_chii",
        displayName = "[머리]치이 귀",
        model = "Chii",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = -0.19, y = 0.02, z = 0.0 },
        defaultRot = { x = -0.1, y = 90.0, z = 179.0 }
    },
    {
        itemName = "fashion_heartpink",
        displayName = "[머리]핑크 하트",
        model = "heartpink",
        category = "모자",
        defaultSlot = "머리#1",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.37, y = 0.0, z = 0.0 },
        defaultRot = { x = 0.0, y = 90.0, z = 182.0 }
    },
    -- 등 치장 (날개류)
    {
        itemName = "fashion_angelwing",
        displayName = "[등]천사 날개",
        model = "angel_wing",
        category = "날개",
        defaultSlot = "등",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.0, y = 0.0, z = 0.0 },
        defaultRot = { x = 0.0, y = 270.0, z = 182.0 }
    },
    {
        itemName = "fashion_angelwing2",
        displayName = "[등]천사 날개 2",
        model = "angel_wing2",
        category = "날개",
        defaultSlot = "등",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.0, y = 0.0, z = 0.0 },
        defaultRot = { x = 0.0, y = 270.0, z = 182.0 }
    },
    {
        itemName = "fashion_angelwing3",
        displayName = "[등]천사 날개 3",
        model = "angel_wing3",
        category = "날개",
        defaultSlot = "등",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.0, y = 0.0, z = 0.0 },
        defaultRot = { x = 0.0, y = 270.0, z = 182.0 }
    },
    {
        itemName = "fashion_angelwing19",
        displayName = "[등]천사 날개 19",
        model = "angel_wing19",
        category = "날개",
        defaultSlot = "등",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.0, y = 0.0, z = 0.0 },
        defaultRot = { x = 0.0, y = 270.0, z = 182.0 }
    },
    {
        itemName = "fashion_anglewing",
        displayName = "[등]앵글 윙",
        model = "anglewing",
        category = "날개",
        defaultSlot = "등",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = -0.4, y = -0.2, z = 0.0 },
        defaultRot = { x = 0.0, y = 270.0, z = 182.0 }
    },
    {
        itemName = "fashion_hellwing",
        displayName = "[등]지옥 날개",
        model = "hellwing",
        category = "날개",
        defaultSlot = "등",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = -0.5, y = -0.04, z = 0.0 },
        defaultRot = { x = 0.0, y = 270.0, z = 182.0 }
    },
    {
        itemName = "fashion_wingsrender",
        displayName = "[등]렌더 날개",
        model = "WINGSrENDER",
        category = "날개",
        defaultSlot = "등",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = -0.4, y = -0.2, z = 0.0 },
        defaultRot = { x = 0.0, y = 270.0, z = 182.0 }
    },
    {
        itemName = "fashion_demonwing",
        displayName = "[등]악마 날개",
        model = "wingshalloween",
        category = "날개",
        defaultSlot = "등",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = -0.38, y = -0.24, z = 0.0 },
        defaultRot = { x = 0.0, y = 270.0, z = 182.0 }
    },
    {
        itemName = "fashion_wingoakker1",
        displayName = "[등]오커 날개",
        model = "wingoakker1",
        category = "날개",
        defaultSlot = "등",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = -0.4, y = -0.2, z = 0.0 },
        defaultRot = { x = 0.0, y = 270.0, z = 182.0 }
    },
    {
        itemName = "fashion_blackoakker1",
        displayName = "[등]블랙 오커 날개",
        model = "blackoakker1",
        category = "날개",
        defaultSlot = "등",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.1, y = 0.0, z = 0.0 },
        defaultRot = { x = 0.0, y = 270.0, z = 182.0 }
    },
    {
        itemName = "fashion_redoakker1",
        displayName = "[등]레드 오커 날개",
        model = "redoakker1",
        category = "날개",
        defaultSlot = "등",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.1, y = 0.0, z = 0.0 },
        defaultRot = { x = 0.0, y = 270.0, z = 182.0 }
    },
    {
        itemName = "Seal",
        displayName = "[등]물개",
        model = "Seal",
        category = "가방",
        defaultSlot = "등",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.0, y = 0.0, z = 0.0 },
        defaultRot = { x = 0.0, y = 270.0, z = 182.0 }
    },
    {
        itemName = "wing_gb_blue",
        displayName = "[등]GB 날개 (파랑)",
        model = "wing_gb_blue",
        category = "날개",
        defaultSlot = "등",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = -0.4, y = 0.0, z = 0.0 },
        defaultRot = { x = 0.0, y = 270.0, z = 182.0 }
    },
    {
        itemName = "wing_gb_green",
        displayName = "[등]GB 날개 (초록)",
        model = "wing_gb_green",
        category = "날개",
        defaultSlot = "등",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = -0.4, y = 0.0, z = 0.0 },
        defaultRot = { x = 0.0, y = 270.0, z = 182.0 }
    },
    {
        itemName = "wing_gb_pink",
        displayName = "[등]GB 날개 (핑크)",
        model = "wing_gb_pink",
        category = "날개",
        defaultSlot = "등",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = -0.4, y = 0.0, z = 0.0 },
        defaultRot = { x = 0.0, y = 270.0, z = 182.0 }
    },
    -- 손 치장 (오른손/왼손)
    {
        itemName = "flagcooper",
        displayName = "[오른손]깃발",
        model = "woodcooper",
        category = "손",
        defaultSlot = "오른손",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = -0.1, y = 0.0, z = 0.0 },
        defaultRot = { x = 0.0, y = 20.0, z = 150.0 }
    },
    {
        itemName = "fashion_wood1oakker",
        displayName = "[오른손]나무 지팡이",
        model = "wood1oakker",
        category = "손",
        defaultSlot = "오른손",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = -0.1, y = 0.0, z = 0.0 },
        defaultRot = { x = 0.0, y = 20.0, z = 150.0 }
    },
    {
        itemName = "fashion_star1",
        displayName = "[왼손검지]스타",
        model = "star1",
        category = "손",
        defaultSlot = "왼손검지",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.05, y = 0.0, z = 0.05 },
        defaultRot = { x = 0.0, y = 260.0, z = 90.0 }
    },
    {
        itemName = "fashion_birdcooper",
        displayName = "[왼손]새",
        model = "birdcooper",
        category = "손",
        defaultSlot = "왼손",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.13, y = -0.08, z = 0.05 },
        defaultRot = { x = 0.0, y = -5.0, z = 182.0 }
    },
    {
        itemName = "Digger",
        displayName = "[왼손]두더지",
        model = "Digger",
        category = "손",
        defaultSlot = "왼손",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.15, y = -0.01, z = 0.05 },
        defaultRot = { x = 0.0, y = -5.0, z = 182.0 }
    },
    {
        itemName = "dragon",
        displayName = "[왼손]드래곤",
        model = "dragon",
        category = "손",
        defaultSlot = "왼손",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.15, y = -0.01, z = 0.05 },
        defaultRot = { x = 0.0, y = -5.0, z = 182.0 }
    },

    -- ============================================
    -- PikaBoo 삐진오리 시리즈
    -- ============================================
    {
        itemName = "upsetduck_missyou",
        displayName = "삐진오리 가방 (보고싶어)",
        model = "upsetduck_missyou",
        category = "가방",
        defaultSlot = "등",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = -0.245, y = -0.205, z = 0.0 },
        defaultRot = { x = 0.0, y = -90.0, z = 180.0 }
    },
    {
        itemName = "upsetduck_egg",
        displayName = "삐진오리 (계란놀이)",
        model = "upsetduck_egg",
        category = "펫",
        defaultSlot = "바닥",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.3, y = 0.0, z = 0.55 },
        defaultRot = { x = 0.0, y = 0.0, z = 0.0 }
    },
    {
        itemName = "upsetduck_froggo",
        displayName = "삐진오리 (개구리빵)",
        model = "upsetduck_froggo",
        category = "펫",
        defaultSlot = "바닥",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = -0.3, y = 0.0, z = 0.55 },
        defaultRot = { x = 0.0, y = 0.0, z = 0.0 }
    },
    {
        itemName = "upsetduck_flower",
        displayName = "삐진오리 (꽃)",
        model = "upsetduck_flower",
        category = "펫",
        defaultSlot = "바닥",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.0, y = 0.0, z = 0.9 },
        defaultRot = { x = 0.0, y = 0.0, z = 0.0 }
    },
    {
        itemName = "upsetduck_swimmer",
        displayName = "삐진오리 (수영)",
        model = "upsetduck_swimmer",
        category = "펫",
        defaultSlot = "바닥",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = 0.7, y = 0.0, z = -1.0 },
        defaultRot = { x = 0.0, y = 0.0, z = 0.0 }
    },
    {
        itemName = "upsetduck_ballet",
        displayName = "삐진오리 (발레)",
        model = "upsetduck_ballet",
        category = "펫",
        defaultSlot = "바닥",
        defaultRotOrder = "Y→Z→X",
        defaultPos = { x = -0.7, y = 0.0, z = -1.0 },
        defaultRot = { x = 0.0, y = 0.0, z = 0.0 }
    },

    -- ============================================
    -- elysium_aidenta 치장 아이템들 (스트림 있는 것만)
    -- ============================================

    -- 유니콘 세트
    { itemName = "aidenta_unicorn_bag", displayName = "유니콘(가방)", model = "aidenta_unicorn_bag", category = "가방", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.11, y = -0.15, z = 0.0 }, defaultRot = { x = 90.0, y = 360.0, z = 90.0 } },
    { itemName = "aidenta_unicorn_effect", displayName = "유니콘(배경)", model = "aidenta_unicorn_effect", category = "치장", defaultSlot = "머리#3", defaultRotOrder = "Y→Z→X", defaultPos = { x = -0.035, y = -0.200, z = 0.0 }, defaultRot = { x = 0.0, y = 87.6, z = 0.0 } },
    { itemName = "aidenta_unicorn_horn", displayName = "유니콘(뿔)", model = "aidenta_unicorn_horn", category = "모자", defaultSlot = "머리#1", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.085, y = 0.0, z = 0.180 }, defaultRot = { x = 0.0, y = 0.0, z = 0.0 } },
    { itemName = "aidenta_unicorn_icecream", displayName = "유니콘(아이스크림)", model = "aidenta_unicorn_icecream", category = "치장", defaultSlot = "손", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.270, y = 0.040, z = 0.025 }, defaultRot = { x = 201.0, y = -3.1, z = 38.8 } },
    { itemName = "aidenta_unicorn_tails", displayName = "유니콘(꼬리)", model = "aidenta_unicorn_tails", category = "치장", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = -0.310, y = -0.005, z = 0.020 }, defaultRot = { x = 181.815, y = -89.254, z = 0.0 } },
    { itemName = "aidenta_unicorn_wings", displayName = "유니콘(날개)", model = "aidenta_unicorn_wings", category = "날개", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.239, y = -0.1, z = 0.0 }, defaultRot = { x = 90.0, y = 360.0, z = 90.0 } },

    -- 천사/악마 시리즈
    { itemName = "aidenta_angle_birds", displayName = "천사 새", model = "aidenta_angle_birds", category = "치장", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.28, y = -0.02, z = 0.18 }, defaultRot = { x = 0.0, y = 71.0, z = -185.0 } },
    { itemName = "aidenta_angle_bears", displayName = "천사 곰", model = "aidenta_angle_bears", category = "치장", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.34, y = 0.0, z = -0.19 }, defaultRot = { x = 0.0, y = 108.0, z = -175.0 } },
    { itemName = "aidenta_angle_staff", displayName = "천사 지팡이", model = "aidenta_angle_staff", category = "치장", defaultSlot = "손", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.13, y = 0.12, z = 0.05 }, defaultRot = { x = -61.0, y = 14.0, z = 1.0 } },
    { itemName = "aidenta_angle_crown", displayName = "천사 왕관", model = "aidenta_angle_crown", category = "모자", defaultSlot = "머리#1", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.18, y = 0.01, z = -0.03 }, defaultRot = { x = 0.0, y = -255.0, z = -177.0 } },
    { itemName = "aidenta_angle_wings", displayName = "천사 날개", model = "aidenta_angle_wings", category = "날개", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.08, y = -0.10, z = 0.0 }, defaultRot = { x = 89.0, y = -5.0, z = 87.0 } },
    { itemName = "aidenta_angle_rose", displayName = "천사 장미", model = "aidenta_angle_rose", category = "치장", defaultSlot = "머리#1", defaultRotOrder = "Y→Z→X", defaultPos = { x = -0.02, y = 0.11, z = -0.01 }, defaultRot = { x = 86.0, y = 3.0, z = 94.0 } },
    { itemName = "aidenta_demon_wings", displayName = "악마 날개", model = "aidenta_demon_wings", category = "날개", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.08, y = -0.10, z = 0.0 }, defaultRot = { x = 89.0, y = -5.0, z = 87.0 } },
    { itemName = "aidenta_demon_rose", displayName = "악마 장미", model = "aidenta_demon_rose", category = "치장", defaultSlot = "머리#1", defaultRotOrder = "Y→Z→X", defaultPos = { x = -0.02, y = 0.11, z = -0.01 }, defaultRot = { x = 86.0, y = 3.0, z = 94.0 } },
    { itemName = "aidenta_demon_crown", displayName = "악마 왕관", model = "aidenta_demon_crown", category = "모자", defaultSlot = "머리#1", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.17, y = 0.05, z = -0.05 }, defaultRot = { x = 0.0, y = 127.0, z = 0.0 } },
    { itemName = "aidenta_demon_clock", displayName = "악마 시계", model = "aidenta_demon_clock", category = "치장", defaultSlot = "손", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.07, y = 0.0, z = -0.03 }, defaultRot = { x = -90.0, y = -359.0, z = 71.0 } },
    { itemName = "aidenta_demon_arm", displayName = "악마 팔", model = "aidenta_demon_arm", category = "치장", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.37, y = -0.03, z = 0.22 }, defaultRot = { x = 73.0, y = 22.0, z = 86.0 } },
    { itemName = "aidenta_demon_tails", displayName = "악마 꼬리", model = "aidenta_demon_tails", category = "치장", defaultSlot = "몸통", defaultRotOrder = "Y→Z→X", defaultPos = { x = -0.02, y = -0.05, z = 0.0 }, defaultRot = { x = -81.0, y = -3.0, z = 114.0 } },

    -- 아리엘 세트
    { itemName = "aidenta_arielsetcrap", displayName = "아리엘 게", model = "aidenta_arielsetcrap", category = "치장", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.31, y = 0.04, z = 0.23 }, defaultRot = { x = 0.0, y = 66.0, z = -190.0 } },
    { itemName = "aidenta_arielsetfork", displayName = "아리엘 포크", model = "aidenta_arielsetfork", category = "치장", defaultSlot = "손", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.17, y = 0.03, z = 0.02 }, defaultRot = { x = 70.0, y = 66.0, z = -61.0 } },
    { itemName = "aidenta_arielsetcrossbag", displayName = "아리엘 크로스백", model = "aidenta_arielsetcrossbag", category = "가방", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = -0.05, y = 0.08, z = 0.0 }, defaultRot = { x = 0.0, y = 102.0, z = -181.0 } },
    { itemName = "aidenta_arielsetcrown", displayName = "아리엘 왕관", model = "aidenta_arielsetcrown", category = "모자", defaultSlot = "머리#1", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.21, y = 0.07, z = 0.0 }, defaultRot = { x = 0.0, y = 92.0, z = -178.0 } },

    -- 케이크 포크
    { itemName = "aidenta_cakeforkyx1", displayName = "케이크 포크1", model = "aidenta_cakeforkyx1", category = "치장", defaultSlot = "손", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.12, y = 0.17, z = -0.02 }, defaultRot = { x = -110.0, y = -5.0, z = -7.0 } },
    { itemName = "aidenta_cakeforkyx2", displayName = "케이크 포크2", model = "aidenta_cakeforkyx2", category = "치장", defaultSlot = "손", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.12, y = 0.17, z = -0.02 }, defaultRot = { x = -110.0, y = -5.0, z = -7.0 } },
    { itemName = "aidenta_cakeforkyx3", displayName = "케이크 포크3", model = "aidenta_cakeforkyx3", category = "치장", defaultSlot = "손", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.12, y = 0.17, z = -0.02 }, defaultRot = { x = -110.0, y = -5.0, z = -7.0 } },

    -- 카피바라
    { itemName = "aidenta_capybara_left", displayName = "카피바라 왼쪽", model = "aidenta_capybara_left", category = "치장", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.34, y = 0.04, z = 0.18 }, defaultRot = { x = 0.0, y = 80.0, z = -191.0 } },
    { itemName = "aidenta_capybara_head", displayName = "카피바라 머리", model = "aidenta_capybara_head", category = "모자", defaultSlot = "머리#1", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.18, y = 0.04, z = 0.0 }, defaultRot = { x = 0.0, y = 90.0, z = -184.0 } },
    { itemName = "aidenta_capybara_right", displayName = "카피바라 오른쪽", model = "aidenta_capybara_right", category = "치장", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.32, y = 0.0, z = -0.18 }, defaultRot = { x = 0.0, y = 103.0, z = -181.0 } },

    -- 케어베어
    { itemName = "aidenta_carebears_blue", displayName = "케어베어 블루", model = "aidenta_carebears_blue", category = "치장", defaultSlot = "머리#1", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.31, y = 0.05, z = 0.0 }, defaultRot = { x = 0.0, y = 87.0, z = 183.0 } },
    { itemName = "aidenta_carebears_pink", displayName = "케어베어 핑크", model = "aidenta_carebears_pink", category = "치장", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.23, y = 0.04, z = -0.32 }, defaultRot = { x = 0.0, y = 89.0, z = -185.0 } },
    { itemName = "aidenta_carebears_lightpurple", displayName = "케어베어 라이트퍼플", model = "aidenta_carebears_lightpurple", category = "치장", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.35, y = -0.01, z = -0.18 }, defaultRot = { x = 0.0, y = 104.0, z = 184.0 } },
    { itemName = "aidenta_carebears_yellow", displayName = "케어베어 옐로우", model = "aidenta_carebears_yellow", category = "치장", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.23, y = 0.0, z = 0.35 }, defaultRot = { x = 0.0, y = 79.0, z = -187.0 } },
    { itemName = "aidenta_carebears_purple", displayName = "케어베어 퍼플", model = "aidenta_carebears_purple", category = "치장", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.36, y = 0.0, z = 0.20 }, defaultRot = { x = 0.0, y = 65.0, z = -185.0 } },

    -- 구데타마
    { itemName = "aidenta_gudetamax1_fashion", displayName = "구데타마 패션1", model = "aidenta_gudetamax1_fashion", category = "모자", defaultSlot = "머리#1", defaultRotOrder = "Y→Z→X", defaultPos = { x = -0.06, y = 0.12, z = 0.0 }, defaultRot = { x = 0.0, y = -111.0, z = 159.0 } },
    { itemName = "aidenta_gudetamax2_fashion", displayName = "구데타마 패션2", model = "aidenta_gudetamax2_fashion", category = "치장", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.27, y = -0.02, z = 0.17 }, defaultRot = { x = 23.0, y = -67.0, z = 172.0 } },
    { itemName = "aidenta_gudetamax3_fashion", displayName = "구데타마 패션3", model = "aidenta_gudetamax3_fashion", category = "치장", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.29, y = 0.0, z = -0.18 }, defaultRot = { x = -7.0, y = -113.0, z = 192.0 } },

    -- 할로윈 v1
    { itemName = "aidenta_halloweenv1_cat", displayName = "할로윈 고양이", model = "aidenta_halloweenv1_cat", category = "치장", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.23, y = 0.0, z = 0.16 }, defaultRot = { x = 0.0, y = 68.0, z = -172.0 } },
    { itemName = "aidenta_halloweenv1_bat", displayName = "할로윈 박쥐", model = "aidenta_halloweenv1_bat", category = "치장", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.48, y = 0.10, z = 0.05 }, defaultRot = { x = 0.0, y = 90.0, z = -181.0 } },
    { itemName = "aidenta_halloweenv1_candy", displayName = "할로윈 캔디", model = "aidenta_halloweenv1_candy", category = "치장", defaultSlot = "손", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.11, y = 0.0, z = 0.0 }, defaultRot = { x = -38.0, y = 103.0, z = -66.0 } },
    { itemName = "aidenta_halloweenv1_ghost", displayName = "할로윈 유령", model = "aidenta_halloweenv1_ghost", category = "치장", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.26, y = -0.01, z = -0.17 }, defaultRot = { x = -5.0, y = 95.0, z = -174.0 } },
    { itemName = "aidenta_halloweenv1_hat", displayName = "할로윈 모자", model = "aidenta_halloweenv1_hat", category = "모자", defaultSlot = "머리#1", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.11, y = 0.01, z = 0.0 }, defaultRot = { x = 0.0, y = 89.0, z = -187.0 } },

    -- 해피 퍼피
    { itemName = "aidenta_happypuppyx1_fashion", displayName = "해피 퍼피1", model = "aidenta_happypuppyx1_fashion", category = "치장", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.05, y = -0.09, z = 0.0 }, defaultRot = { x = 0.0, y = 90.0, z = 0.0 } },
    { itemName = "aidenta_happypuppyx2_fashion", displayName = "해피 퍼피2", model = "aidenta_happypuppyx2_fashion", category = "치장", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.05, y = -0.09, z = 0.0 }, defaultRot = { x = 0.0, y = 90.0, z = 0.0 } },
    { itemName = "aidenta_happypuppyx3_fashion", displayName = "해피 퍼피3", model = "aidenta_happypuppyx3_fashion", category = "치장", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.05, y = -0.09, z = 0.0 }, defaultRot = { x = 0.0, y = 90.0, z = 0.0 } },
    { itemName = "aidenta_happypuppyx4_fashion", displayName = "해피 퍼피4", model = "aidenta_happypuppyx4_fashion", category = "치장", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.05, y = -0.09, z = 0.0 }, defaultRot = { x = 0.0, y = 90.0, z = 0.0 } },

    -- 작은 몬스터
    { itemName = "aidenta_littlemonster_blue", displayName = "작은 몬스터 블루", model = "aidenta_littlemonster_blue", category = "치장", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.25, y = -0.01, z = -0.17 }, defaultRot = { x = 0.0, y = -99.0, z = -174.0 } },
    { itemName = "aidenta_littlemonster_purple", displayName = "작은 몬스터 퍼플", model = "aidenta_littlemonster_purple", category = "치장", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.25, y = -0.01, z = 0.18 }, defaultRot = { x = 0.0, y = -81.0, z = -182.0 } },
    { itemName = "aidenta_littlemonster_red", displayName = "작은 몬스터 레드", model = "aidenta_littlemonster_red", category = "치장", defaultSlot = "머리#1", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.19, y = 0.03, z = 0.0 }, defaultRot = { x = 0.0, y = -90.0, z = -172.0 } },

    -- 마리아
    { itemName = "aidenta_mariax1_fashion", displayName = "마리아 패션1", model = "aidenta_mariax1_fashion", category = "치장", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.27, y = -0.04, z = 0.19 }, defaultRot = { x = -7.0, y = -70.0, z = -178.0 } },
    { itemName = "aidenta_mariax2_fashion", displayName = "마리아 패션2", model = "aidenta_mariax2_fashion", category = "치장", defaultSlot = "손", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.15, y = 0.05, z = 0.08 }, defaultRot = { x = 0.0, y = 61.0, z = 180.0 } },
    { itemName = "aidenta_mariax3_fashion", displayName = "마리아 패션3", model = "aidenta_mariax3_fashion", category = "가방", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = -0.03, y = 0.08, z = 0.05 }, defaultRot = { x = -1.0, y = -96.0, z = 179.0 } },
    { itemName = "aidenta_mariax4_fashion", displayName = "마리아 패션4", model = "aidenta_mariax4_fashion", category = "모자", defaultSlot = "머리#1", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.17, y = 0.11, z = 0.0 }, defaultRot = { x = -169.0, y = -88.0, z = 0.0 } },

    -- 펫
    { itemName = "aidenta_pet_khomloy", displayName = "펫 쏨찻", model = "aidenta_pet_khomloy", category = "펫", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = -0.40, y = -0.02, z = 0.60 }, defaultRot = { x = 0.0, y = 0.0, z = -188.0 } },

    -- 폼폼푸린
    { itemName = "aidenta_pompompurin_hand", displayName = "폼폼푸린 손", model = "aidenta_pompompurin_hand", category = "치장", defaultSlot = "손", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.20, y = 0.02, z = -0.09 }, defaultRot = { x = 0.0, y = 138.0, z = -177.0 } },
    { itemName = "aidenta_pompompurin_head", displayName = "폼폼푸린 머리", model = "aidenta_pompompurin_head", category = "모자", defaultSlot = "머리#1", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.23, y = 0.03, z = 0.0 }, defaultRot = { x = 0.0, y = -89.0, z = -178.0 } },
    { itemName = "aidenta_pompompurin_bag", displayName = "폼폼푸린 가방", model = "aidenta_pompompurin_bag", category = "가방", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = -0.03, y = -0.13, z = 0.01 }, defaultRot = { x = 18.0, y = -91.0, z = -181.0 } },
    { itemName = "aidenta_pompompurin_arm", displayName = "폼폼푸린 팔", model = "aidenta_pompompurin_arm", category = "치장", defaultSlot = "손", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.07, y = 0.01, z = 0.07 }, defaultRot = { x = 0.0, y = 73.0, z = -185.0 } },

    -- 중국 설날 S1
    { itemName = "aidenta_s1_cnymask_fashion", displayName = "중국 설날 가면", model = "aidenta_s1_cnymask_fashion", category = "모자", defaultSlot = "머리#1", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.081, y = 0.024, z = -0.156 }, defaultRot = { x = 49.147, y = -2.006, z = -258.774 } },
    { itemName = "aidenta_s1_cnybasket_fashion", displayName = "중국 설날 바구니", model = "aidenta_s1_cnybasket_fashion", category = "치장", defaultSlot = "손", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.321, y = 0.015, z = -0.069 }, defaultRot = { x = -178.534, y = 108.324, z = -2.006 } },
    { itemName = "aidenta_s1_cnyflowerlantern_fashion", displayName = "중국 설날 꽃등", model = "aidenta_s1_cnyflowerlantern_fashion", category = "치장", defaultSlot = "손", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.291, y = 0.126, z = -0.021 }, defaultRot = { x = -259.777, y = -232.696, z = -98.294 } },
    { itemName = "aidenta_s1_cnylionshoulder_fashion", displayName = "중국 설날 사자 어깨", model = "aidenta_s1_cnylionshoulder_fashion", category = "치장", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.243, y = 0.021, z = 0.165 }, defaultRot = { x = 5.015, y = -73.219, z = -179.537 } },

    -- 할로윈 S1
    { itemName = "aidenta_s1_halloween_devilwing", displayName = "할로윈 악마 날개", model = "aidenta_s1_halloween_devilwing", category = "날개", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = -0.22, y = -0.24, z = 0.0 }, defaultRot = { x = 0.0, y = -90.0, z = -181.0 } },
    { itemName = "aidenta_s1_halloween_devilhorn", displayName = "할로윈 악마 뿔", model = "aidenta_s1_halloween_devilhorn", category = "모자", defaultSlot = "머리#1", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.16, y = 0.10, z = -0.01 }, defaultRot = { x = 0.0, y = -91.0, z = -164.0 } },
    { itemName = "aidenta_s1_halloween_deviltrident", displayName = "할로윈 악마 삼지창", model = "aidenta_s1_halloween_deviltrident", category = "치장", defaultSlot = "손", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.12, y = 0.22, z = 0.07 }, defaultRot = { x = -65.0, y = 8.0, z = 4.0 } },
    { itemName = "aidenta_s1_halloween_devilcat", displayName = "할로윈 악마 고양이", model = "aidenta_s1_halloween_devilcat", category = "치장", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 1.20, y = 0.21, z = 0.28 }, defaultRot = { x = 7.0, y = -85.0, z = -178.0 } },

    -- 중국 설날 S2
    { itemName = "aidenta_s2_cnylionhat_fashion", displayName = "중국 설날 사자 모자", model = "aidenta_s2_cnylionhat_fashion", category = "모자", defaultSlot = "머리#1", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.14, y = 0.009, z = 0.001 }, defaultRot = { x = -183.32, y = -93.0, z = 352.0 } },
    { itemName = "aidenta_s2_cnylionshoulder_fashion", displayName = "중국 설날 사자 어깨2", model = "aidenta_s2_cnylionshoulder_fashion", category = "치장", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.246, y = 0.033, z = -0.162 }, defaultRot = { x = 0.0, y = -108.324, z = 185.555 } },
    { itemName = "aidenta_s2_cnyfan_fashion", displayName = "중국 설날 부채", model = "aidenta_s2_cnyfan_fashion", category = "치장", defaultSlot = "손", defaultRotOrder = "Y→Z→X", defaultPos = { x = -0.057, y = -0.06, z = 0.042 }, defaultRot = { x = -80.24, y = 170.51, z = -71.213 } },
    { itemName = "aidenta_s2_cnyhanging_fashion", displayName = "중국 설날 장식", model = "aidenta_s2_cnyhanging_fashion", category = "치장", defaultSlot = "손", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.552, y = 0.324, z = -0.018 }, defaultRot = { x = -1.003, y = 77.231, z = -207.621 } },

    -- 스폰지밥
    { itemName = "aidenta_spongebobspatula", displayName = "스폰지밥 스패출라", model = "aidenta_spongebobspatula", category = "치장", defaultSlot = "손", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.16, y = 0.13, z = -0.02 }, defaultRot = { x = -104.0, y = -11.0, z = -18.0 } },

    -- 여름
    { itemName = "aidenta_summer_flower", displayName = "여름 꽃", model = "aidenta_summer_flower", category = "치장", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.26, y = 0.04, z = 0.0 }, defaultRot = { x = 64.0, y = -458.0, z = 114.0 } },
    { itemName = "aidenta_summer_mascot", displayName = "여름 마스코트", model = "aidenta_summer_mascot", category = "치장", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.32, y = 0.03, z = -0.17 }, defaultRot = { x = 2.0, y = -98.0, z = 202.0 } },
    { itemName = "aidenta_summer_duck", displayName = "여름 오리", model = "aidenta_summer_duck", category = "모자", defaultSlot = "머리#1", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.23, y = 0.02, z = 0.0 }, defaultRot = { x = 0.0, y = -91.0, z = -177.0 } },
    { itemName = "aidenta_summer_shoes_r", displayName = "여름 신발 오른쪽", model = "aidenta_summer_shoes_r", category = "치장", defaultSlot = "오른발", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.07, y = -0.02, z = 0.0 }, defaultRot = { x = 0.0, y = 92.0, z = 108.0 } },
    { itemName = "aidenta_summer_float", displayName = "여름 플로트", model = "aidenta_summer_float", category = "물놀이", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = -0.23, y = 0.03, z = 0.0 }, defaultRot = { x = 0.0, y = -91.0, z = 0.0 } },
    { itemName = "aidenta_summer_shoes_l", displayName = "여름 신발 왼쪽", model = "aidenta_summer_shoes_l", category = "치장", defaultSlot = "왼발", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.08, y = -0.03, z = 0.0 }, defaultRot = { x = 0.0, y = 95.0, z = 105.0 } },

    -- 슈퍼 퍼피
    { itemName = "aidenta_superpuppyx1", displayName = "슈퍼 퍼피1", model = "aidenta_superpuppyx1", category = "치장", defaultSlot = "머리#1", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.05, y = -0.32, z = 0.05 }, defaultRot = { x = 1.0, y = -92.0, z = -174.0 } },
    { itemName = "aidenta_superpuppyx2", displayName = "슈퍼 퍼피2", model = "aidenta_superpuppyx2", category = "치장", defaultSlot = "머리#1", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.05, y = -0.32, z = 0.05 }, defaultRot = { x = 1.0, y = -92.0, z = -174.0 } },
    { itemName = "aidenta_superpuppyx3", displayName = "슈퍼 퍼피3", model = "aidenta_superpuppyx3", category = "치장", defaultSlot = "머리#1", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.05, y = -0.32, z = 0.05 }, defaultRot = { x = 1.0, y = -92.0, z = -174.0 } },

    -- 발렌타인
    { itemName = "aidenta_vl_s1balloon_fashion", displayName = "발렌타인 풍선", model = "aidenta_vl_s1balloon_fashion", category = "치장", defaultSlot = "손", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.12, y = 0.31, z = 0.07 }, defaultRot = { x = -74.0, y = 2.0, z = 0.0 } },
    { itemName = "aidenta_vl_s1heartboxx1_fashion", displayName = "발렌타인 하트박스1", model = "aidenta_vl_s1heartboxx1_fashion", category = "치장", defaultSlot = "손", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.20, y = 0.05, z = 0.01 }, defaultRot = { x = 94.0, y = -24.0, z = -87.0 } },
    { itemName = "aidenta_vl_s1lovehead_fashion", displayName = "발렌타인 사랑머리", model = "aidenta_vl_s1lovehead_fashion", category = "모자", defaultSlot = "머리#1", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.23, y = 0.04, z = -0.01 }, defaultRot = { x = -4.0, y = -90.0, z = -177.0 } },
    { itemName = "aidenta_vl_s1teddyluvx1_fashion", displayName = "발렌타인 테디1", model = "aidenta_vl_s1teddyluvx1_fashion", category = "치장", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.31, y = -0.01, z = 0.20 }, defaultRot = { x = 21.0, y = -71.0, z = -188.0 } },
    { itemName = "aidenta_vl_s1chocobar_fashion", displayName = "발렌타인 초코바", model = "aidenta_vl_s1chocobar_fashion", category = "가방", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = -0.01, y = -0.17, z = -0.03 }, defaultRot = { x = 0.0, y = 22.0, z = 2.0 } },
    { itemName = "aidenta_vl_s2teddy_fashion", displayName = "발렌타인 테디2", model = "aidenta_vl_s2teddy_fashion", category = "치장", defaultSlot = "손", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.28, y = 0.05, z = -0.05 }, defaultRot = { x = 21.0, y = 121.0, z = -175.0 } },
    { itemName = "aidenta_vl_s2envelope_fashion", displayName = "발렌타인 편지봉투", model = "aidenta_vl_s2envelope_fashion", category = "치장", defaultSlot = "머리#1", defaultRotOrder = "Y→Z→X", defaultPos = { x = -0.07, y = 0.12, z = 0.02 }, defaultRot = { x = 63.0, y = -54.0, z = -158.0 } },
    { itemName = "aidenta_vl_s2rose_fashion", displayName = "발렌타인 장미", model = "aidenta_vl_s2rose_fashion", category = "치장", defaultSlot = "손", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.14, y = 0.08, z = 0.02 }, defaultRot = { x = -35.0, y = 294.0, z = -77.0 } },
    { itemName = "aidenta_vl_s2wing_fashion", displayName = "발렌타인 날개", model = "aidenta_vl_s2wing_fashion", category = "날개", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.198, y = -0.240, z = 0.0 }, defaultRot = { x = -191.573, y = -92.276, z = 0.0 } },
    { itemName = "aidenta_vl_s2hearthead_fashion", displayName = "발렌타인 하트머리", model = "aidenta_vl_s2hearthead_fashion", category = "모자", defaultSlot = "머리#1", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.06, y = 0.0, z = 0.0 }, defaultRot = { x = 0.0, y = 91.0, z = 0.0 } },
    { itemName = "aidenta_vl_s2teddyluvx2_fashion", displayName = "발렌타인 테디3", model = "aidenta_vl_s2teddyluvx2_fashion", category = "치장", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.32, y = 0.0, z = -0.20 }, defaultRot = { x = 22.0, y = -114.0, z = -186.0 } },
    { itemName = "aidenta_vl_s3cookie_fashion", displayName = "발렌타인 쿠키", model = "aidenta_vl_s3cookie_fashion", category = "치장", defaultSlot = "머리#1", defaultRotOrder = "Y→Z→X", defaultPos = { x = -0.04, y = 0.12, z = 0.01 }, defaultRot = { x = 0.0, y = -69.0, z = 182.0 } },
    { itemName = "aidenta_vl_s3lovepotion_fashion", displayName = "발렌타인 사랑물약", model = "aidenta_vl_s3lovepotion_fashion", category = "치장", defaultSlot = "손", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.15, y = 0.02, z = 0.03 }, defaultRot = { x = 109.0, y = -1.0, z = -141.0 } },
    { itemName = "aidenta_vl_s3sunglasses_fashion", displayName = "발렌타인 선글라스", model = "aidenta_vl_s3sunglasses_fashion", category = "모자", defaultSlot = "머리#2", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.074, y = 0.046, z = 0.004 }, defaultRot = { x = 0.0, y = -270.0, z = 180.0 } },
    { itemName = "aidenta_vl_s3ribbon_fashion", displayName = "발렌타인 리본", model = "aidenta_vl_s3ribbon_fashion", category = "가방", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = -0.275, y = -0.131, z = 0.006 }, defaultRot = { x = 179.0, y = -90.0, z = 182.0 } },
    { itemName = "aidenta_vl_s3heartboxx2_fashion", displayName = "발렌타인 하트박스2", model = "aidenta_vl_s3heartboxx2_fashion", category = "치장", defaultSlot = "손", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.18, y = 0.01, z = -0.05 }, defaultRot = { x = 90.0, y = 182.0, z = 76.0 } },
    { itemName = "aidenta_vl_s4heartbagx2_fashion", displayName = "발렌타인 하트가방2", model = "aidenta_vl_s4heartbagx2_fashion", category = "가방", defaultSlot = "등", defaultRotOrder = "Y→Z→X", defaultPos = { x = -0.03, y = 0.12, z = -0.04 }, defaultRot = { x = 4.0, y = -82.0, z = -185.0 } },
    { itemName = "aidenta_vl_s4heartmarble_fashion", displayName = "발렌타인 하트대리석", model = "aidenta_vl_s4heartmarble_fashion", category = "모자", defaultSlot = "머리#1", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.34, y = 0.02, z = 0.0 }, defaultRot = { x = 0.0, y = 91.0, z = 0.0 } },
    { itemName = "aidenta_vl_s5heartbagx1_fashion", displayName = "발렌타인 하트가방1", model = "aidenta_vl_s5heartbagx1_fashion", category = "치장", defaultSlot = "손", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.25, y = 0.0, z = -0.02 }, defaultRot = { x = 85.0, y = -7.0, z = -99.0 } },
    { itemName = "aidenta_vl_s5heartwand_fashion", displayName = "발렌타인 하트지팡이", model = "aidenta_vl_s5heartwand_fashion", category = "치장", defaultSlot = "손", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.14, y = 0.10, z = 0.03 }, defaultRot = { x = -58.0, y = 4.0, z = -14.0 } },

    -- ============================================
    -- 블랙냥 치장
    -- ============================================
    { itemName = "ace_catprop_hand", displayName = "블랙캣 왼손", model = "ace_catprop_hand", category = "치장", defaultSlot = "손", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.01, y = -0.01, z = 0.0 }, defaultRot = { x = 164.27, y = 89.85, z = 10.43 } },
    { itemName = "ace_catprop_hand2", displayName = "블랙캣 오른손", model = "ace_catprop_hand2", category = "치장", defaultSlot = "오른손", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.01, y = 0.0, z = 0.01 }, defaultRot = { x = 12.12, y = -84.69, z = -0.91 } },
    { itemName = "ace_catprop_ear", displayName = "블랙캣 귀", model = "ace_catprop_ear", category = "치장", defaultSlot = "머리#1", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.0, y = 0.0, z = 0.0 }, defaultRot = { x = 180.0, y = -90.0, z = 0.0 } },
    { itemName = "ace_catprop_tail", displayName = "블랙캣 꼬리", model = "ace_catprop_tail", category = "치장", defaultSlot = "몸통", defaultRotOrder = "Y→Z→X", defaultPos = { x = 0.0, y = -0.07, z = 0.002 }, defaultRot = { x = 180.0, y = 90.0, z = 0.0 } },
}

--[[
    의자 치장 아이템 데이터

    itemName: VRP 인벤토리 아이템명
    displayName: UI에 표시되는 이름
    model: 의자 모델명
    category: "의자"
    type: "chair"
    level: 의자 등급 (1~10, 체력 회복량 결정)
    object: { model, heading, x, y, z } - 의자 위치 오프셋
    player: { z } - 플레이어 상대 위치
    anim: { type, dict, name } - 애니메이션 (scenario 또는 anim)
    ptfx: { asset, fxName, loop, x, y, scale, color } - 파티클 이펙트 (선택)
]]
Config.Chairs = {
    -- guen_chair 시리즈
    {
        itemName = "guen_chair_1",
        displayName = "별빛 의자",
        model = "guen_chair_1",
        category = "의자",
        type = "chair",
        level = 8,
        object = {
            model = "guen_chair_1",
            heading = 0.0,
            x = -0.05, y = -0.5, z = -0.2
        },
        player = { z = -0.76 },
        anim = {
            type = "scenario",
            name = "WORLD_HUMAN_SEAT_STEPS"
        },
        ptfx = {
            asset = "scr_as_trap",
            fxName = "scr_as_trap_zone_circle",
            loop = true,
            x = -0.1, y = -0.5,
            scale = 0.45,
            color = { 0.96, 0.3, 0.71 }
        }
    },
    {
        itemName = "guen_chair_2",
        displayName = "캐주얼 의자",
        model = "guen_chair_2",
        category = "의자",
        type = "chair",
        level = 1,
        object = {
            model = "guen_chair_2",
            heading = 180.0,
            x = 0.1, y = 0.0, z = 2.15
        },
        player = { z = -1.5 },
        anim = {
            dict = "amb@prop_human_seat_chair@male@generic@idle_a",
            name = "idle_a"
        }
    },
    {
        itemName = "guen_chair_3",
        displayName = "편안한 의자",
        model = "guen_chair_3",
        category = "의자",
        type = "chair",
        level = 1,
        object = {
            model = "guen_chair_3",
            heading = 180.0,
            x = 0.1, y = 0.0, z = 2.15
        },
        player = { z = -1.0 },
        anim = {
            dict = "amb@prop_human_seat_chair@male@generic@idle_a",
            name = "idle_a"
        }
    },
    {
        itemName = "guen_chair_4",
        displayName = "그네 의자",
        model = "guen_chair_4",
        category = "의자",
        type = "chair",
        level = 1,
        object = {
            model = "guen_chair_4",
            heading = 180.0,
            x = 0.0, y = 0.0, z = 1.0
        },
        player = { z = -1.3 },
        anim = {
            dict = "amb@prop_human_seat_chair@male@generic@idle_a",
            name = "idle_a"
        }
    },
    {
        itemName = "guen_chair_5",
        displayName = "클래식 의자",
        model = "guen_chair_5",
        category = "의자",
        type = "chair",
        level = 1,
        object = {
            model = "guen_chair_5",
            heading = 180.0,
            x = 0.0, y = 0.0, z = 1.15
        },
        player = { z = -1.5 },
        anim = {
            dict = "amb@prop_human_seat_chair@male@generic@idle_a",
            name = "idle_a"
        }
    },

    -- ============================================
    -- vrp_chair 의자 시리즈
    -- ============================================
    {
        itemName = "moon_chair",
        displayName = "초승달 의자",
        model = "moon_chair",
        category = "의자",
        type = "chair",
        level = 1,
        object = {
            model = "moon_chair",
            heading = 180.0,
            x = 0.0, y = -0.2, z = 0.5
        },
        player = { z = -1.5 },
        anim = {
            type = "scenario",
            name = "PROP_HUMAN_SEAT_CHAIR"
        }
    },
    {
        itemName = "legend_bunny_2",
        displayName = "토끼 의자",
        model = "legend_bunny_2",
        category = "의자",
        type = "chair",
        level = 2,
        object = {
            model = "legend_bunny_2",
            heading = 180.0,
            x = 0.0, y = 0.0, z = -1.0
        },
        player = { z = -1.35 },
        anim = {
            type = "scenario",
            name = "PROP_HUMAN_SEAT_CHAIR"
        }
    },
    {
        itemName = "gamingchair1",
        displayName = "게이밍 의자",
        model = "gamingchair1",
        category = "의자",
        type = "chair",
        level = 2,
        object = {
            model = "gamingchair1",
            heading = 180.0,
            x = 0.0, y = 0.0, z = -1.0
        },
        player = { z = -1.43 },
        anim = {
            type = "scenario",
            name = "PROP_HUMAN_SEAT_CHAIR"
        }
    },
    {
        itemName = "chair",
        displayName = "킹 의자",
        model = "chair",
        category = "의자",
        type = "chair",
        level = 2,
        object = {
            model = "chair",
            heading = 180.0,
            x = 0.0, y = 0.0, z = 0.5
        },
        player = { z = -0.5 },
        anim = {
            type = "scenario",
            name = "PROP_HUMAN_SEAT_CHAIR"
        }
    },
    {
        itemName = "lep_gudeta",
        displayName = "구데타마 의자",
        model = "lep_gudeta",
        category = "의자",
        type = "chair",
        level = 2,
        object = {
            model = "lep_gudeta",
            heading = 180.0,
            x = 0.0, y = 0.0, z = 0.7
        },
        player = { z = -0.7 },
        anim = {
            type = "scenario",
            name = "PROP_HUMAN_SEAT_CHAIR"
        }
    },
    {
        itemName = "lep_cloud",
        displayName = "구름 의자",
        model = "lep_cloud",
        category = "의자",
        type = "chair",
        level = 2,
        object = {
            model = "lep_cloud",
            heading = 180.0,
            x = 0.0, y = 0.0, z = 0.0
        },
        player = { z = -0.7 },
        anim = {
            type = "scenario",
            name = "PROP_HUMAN_SEAT_CHAIR"
        }
    },
    {
        itemName = "dinosaur_eir",
        displayName = "공룡 의자",
        model = "dinosaur_eir",
        category = "의자",
        type = "chair",
        level = 2,
        object = {
            model = "dinosaur_eir",
            heading = 180.0,
            x = 0.0, y = 0.0, z = 1.7
        },
        player = { z = -1.7 },
        anim = {
            type = "scenario",
            name = "PROP_HUMAN_SEAT_CHAIR"
        }
    },
    {
        itemName = "lilith_broom",
        displayName = "마녀 빗자루",
        model = "lilith_broom",
        category = "의자",
        type = "chair",
        level = 2,
        object = {
            model = "lilith_broom",
            heading = 180.0,
            x = 0.0, y = 0.0, z = 1.5
        },
        player = { z = -1.5 },
        anim = {
            type = "scenario",
            name = "PROP_HUMAN_SEAT_CHAIR"
        }
    },
    {
        itemName = "chuseok_chair",
        displayName = "송편 의자",
        model = "chuseok_chair",
        category = "의자",
        type = "chair",
        level = 2,
        object = {
            model = "chuseok_chair",
            heading = 180.0,
            x = 0.0, y = 0.0, z = 0.5
        },
        player = { z = -0.5 },
        anim = {
            type = "scenario",
            name = "PROP_HUMAN_SEAT_CHAIR"
        }
    },
    {
        itemName = "christmas_item2",
        displayName = "루돌프 의자",
        model = "christmas_item2",
        category = "의자",
        type = "chair",
        level = 2,
        object = {
            model = "christmas_item2",
            heading = 180.0,
            x = 0.0, y = 0.0, z = 0.87
        },
        player = { z = -0.87 },
        anim = {
            type = "scenario",
            name = "PROP_HUMAN_SEAT_STRIP_WATCH"
        }
    },
    {
        itemName = "bs_white",
        displayName = "화이트 의자",
        model = "bs_white",
        category = "의자",
        type = "chair",
        level = 1,
        object = {
            model = "bs_white",
            heading = 180.0,
            x = 0.0, y = -0.36, z = -0.45
        },
        player = { z = -1.3 },
        anim = {
            type = "scenario",
            name = "PROP_HUMAN_SEAT_CHAIR"
        }
    },
    {
        itemName = "bs_cage",
        displayName = "드림 의자",
        model = "bs_cage",
        category = "의자",
        type = "chair",
        level = 1,
        object = {
            model = "bs_cage",
            heading = 180.0,
            x = 0.0, y = -0.45, z = 1.0
        },
        player = { z = -1.1 },
        anim = {
            dict = "amb@prop_human_seat_chair@male@generic@idle_a",
            name = "idle_a"
        }
    },
    {
        itemName = "bs_yello",
        displayName = "노란색 쿠션의자",
        model = "bs_yello",
        category = "의자",
        type = "chair",
        level = 1,
        object = {
            model = "bs_yello",
            heading = 180.0,
            x = 0.0, y = 0.05, z = -0.45
        },
        player = { z = -1.45 },
        anim = {
            type = "scenario",
            name = "PROP_HUMAN_SEAT_CHAIR"
        }
    },
    {
        itemName = "toilet",
        displayName = "변기의자",
        model = "toilet",
        category = "의자",
        type = "chair",
        level = 1,
        object = {
            model = "toilet",
            heading = 180.0,
            x = 0.0, y = -0.15, z = -0.42
        },
        player = { z = -1.4 },
        anim = {
            type = "scenario",
            name = "PROP_HUMAN_SEAT_CHAIR"
        }
    },
}

--[[
    손 이펙트 아이템 데이터

    itemName: VRP 인벤토리 아이템명
    displayName: UI에 표시되는 이름
    category: "손이펙트"
    type: "hand_fx"
    effectAsset: 파티클 에셋 이름
    effectName: 파티클 이펙트 이름
    leftHand: { bone, xPos, yPos, zPos, xRot, yRot, zRot } - 왼손 설정
    rightHand: { bone, xPos, yPos, zPos, xRot, yRot, zRot } - 오른손 설정
    scale: 이펙트 크기
    cooldown: 재생 간격 (밀리초)
]]
Config.HandEffects = {
    {
        itemName = "feeling_effect_h",
        displayName = "[손] 감정표현",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "scr_rcbarry2",
        effectName = "muz_clown",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 180.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 180.0, zRot = 0.0 },
        scale = 0.5,
        cooldown = 1000
    },
    {
        itemName = "STARPINKEF",
        displayName = "[손] 별 핑크구름",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "scr_rcbarry2",
        effectName = "scr_exp_clown",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 0.1,
        cooldown = 1900
    },
    {
        itemName = "STAREF",
        displayName = "[손] 별",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "scr_indep_fireworks",
        effectName = "scr_indep_firework_trail_spawn",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 0.4,
        cooldown = 1900
    },
    {
        itemName = "star_effect_h",
        displayName = "[손] 트윙클",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "scr_gr_def",
        effectName = "scr_gr_warp_in",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.15 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.15 },
        scale = 0.2,
        cooldown = 1900
    },
    {
        itemName = "star_effect_head",
        displayName = "[머리] 트윙클",
        category = "머리이펙트",
        type = "head_fx",
        effectAsset = "scr_gr_def",
        effectName = "scr_gr_warp_in",
        head = { xPos = 0.4, yPos = 0.0, zPos = 0.1, xRot = 0.0, yRot = 0.0, zRot = 0.0 },
        scale = 0.3,
        cooldown = 1900
    },
    {
        itemName = "BUBBLEEF",
        displayName = "[손] 버블",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "cut_fbi5a",
        effectName = "ped_talk_water",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 0.9,
        cooldown = 800
    },
    {
        itemName = "SPARKEF",
        displayName = "[손] 스파크",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "core",
        effectName = "ent_sht_telegraph_pole",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 0.2,
        cooldown = 2000
    },
    {
        itemName = "thunder_effect_h",
        displayName = "[손] 번개",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "core",
        effectName = "ent_dst_elec_fire_sp",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 0.6,
        cooldown = 1000
    },
    {
        itemName = "FIREEF",
        displayName = "[손] 불꽃튀기기",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "core",
        effectName = "exp_grd_sticky_sp",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 0.2,
        cooldown = 2000
    },
    {
        itemName = "PINKEF",
        displayName = "[손] 핑크",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "scr_rcbarry2",
        effectName = "scr_clown_death",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 0.15,
        cooldown = 1000
    },
    {
        itemName = "BLUEEF",
        displayName = "[손] 플라즈마",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "scr_xs_props",
        effectName = "scr_xs_exp_mine_sf",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 0.15,
        cooldown = 1000
    },
    {
        itemName = "notz_dm4",
        displayName = "[손] 달러",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "scr_ornate_heist",
        effectName = "scr_heist_ornate_banknotes",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 1.2,
        cooldown = 1000
    },
    -- 추가된 손 이펙트들
    {
        itemName = "ZONEEF",
        displayName = "[손] 워프",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "scr_ie_tw",
        effectName = "scr_impexp_tw_take_zone",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.15 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.15 },
        scale = 0.4,
        cooldown = 1900
    },
    {
        itemName = "LEAVESEF",
        displayName = "[손] 낙엽",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "core",
        effectName = "ent_dst_inflate_ball_clr",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 0.7,
        cooldown = 1700
    },
    {
        itemName = "DUSTEF",
        displayName = "[손] 흙 뿌리기",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "core",
        effectName = "ent_dst_chick_carcass",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 1.03,
        cooldown = 1300
    },
    {
        itemName = "PAPEREF",
        displayName = "[손] 종이",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "core",
        effectName = "ent_dst_inflatable",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 0.03,
        cooldown = 2400
    },
    {
        itemName = "LAVAEF",
        displayName = "[손] 용암튀기기",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "core",
        effectName = "exp_grd_rpg_sp",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 0.2,
        cooldown = 1400
    },
    {
        itemName = "BLOODEF",
        displayName = "[손] 블러드",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "core",
        effectName = "blood_entry_shotgun",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 1.2,
        cooldown = 1400
    },
    {
        itemName = "SOUNDEF",
        displayName = "[손] 사운드 벨",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "scr_rcbarry2",
        effectName = "scr_clown_bul",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 0.8,
        cooldown = 1000
    },
    {
        itemName = "PINKTEF",
        displayName = "[손] 핑크 구름",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "scr_rcbarry2",
        effectName = "scr_clown_appears",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 0.15,
        cooldown = 1000
    },
    {
        itemName = "REDEF",
        displayName = "[손] 독구름",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "scr_sm_trans",
        effectName = "scr_sm_con_trans",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 0.15,
        cooldown = 1000
    },
    {
        itemName = "LEAFEF",
        displayName = "[손] 반짝이(빨간색)",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "scr_rcbarry1",
        effectName = "scr_alien_disintegrate",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 0.15,
        cooldown = 1000
    },
    -- 불꽃 주먹 시리즈
    {
        itemName = "flame_effect_h1",
        displayName = "[손] 불꽃 주먹 1",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "alertxeffect1",
        effectName = "scr_effectalert1",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 2.0,
        cooldown = 800
    },
    {
        itemName = "flame_effect_h2",
        displayName = "[손] 불꽃 주먹 2",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "alertxeffect2",
        effectName = "scr_effectalert2",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 2.0,
        cooldown = 800
    },
    {
        itemName = "flame_effect_h3",
        displayName = "[손] 불꽃 주먹 3",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "alertxeffect3",
        effectName = "scr_effectalert3",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 2.0,
        cooldown = 800
    },
    {
        itemName = "flame_effect_h4",
        displayName = "[손] 불꽃 주먹 4",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "alertxeffect4",
        effectName = "scr_effectalert4",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 2.0,
        cooldown = 800
    },
    {
        itemName = "flame_effect_h5",
        displayName = "[손] 불꽃 주먹 5",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "alertxeffect5",
        effectName = "scr_effectalert5",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 2.0,
        cooldown = 800
    },
    {
        itemName = "flame_effect_h6",
        displayName = "[손] 불꽃 주먹 6",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "alertxeffect6",
        effectName = "scr_effectalert6",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 2.0,
        cooldown = 800
    },
    {
        itemName = "flame_effect_h7",
        displayName = "[손] 불꽃 주먹 7",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "alertxeffect7",
        effectName = "scr_effectalert7",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 0.9,
        cooldown = 800
    },
    -- 번개 시리즈
    {
        itemName = "thunderx_effect_h",
        displayName = "[손] 번개 1",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "spakeffect1",
        effectName = "spakeffect1",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 0.9,
        cooldown = 800
    },
    {
        itemName = "thunderxx_effect_h",
        displayName = "[손] 번개 2",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "spakeffect2",
        effectName = "spakeffect2",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 0.9,
        cooldown = 800
    },
    {
        itemName = "thunderxxx_effect_h",
        displayName = "[손] 번개 3",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "spakeffect3",
        effectName = "spakeffect3",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 0.9,
        cooldown = 800
    },
    {
        itemName = "thunderxxxx_effect_h",
        displayName = "[손] 번개 4",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "spakeffect4",
        effectName = "spakeffect4",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 0.9,
        cooldown = 800
    },
    {
        itemName = "thunderxxxxx_effect_h",
        displayName = "[손] 번개 5",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "spakeffect5",
        effectName = "spakeffect5",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 0.9,
        cooldown = 800
    },
    {
        itemName = "thunderxxxxxx_effect_h",
        displayName = "[손] 번개 6",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "spakeffect6",
        effectName = "spakeffect6",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 0.9,
        cooldown = 800
    },
    {
        itemName = "thunderxxxxxxx_effect_h",
        displayName = "[손] 번개 7",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "spakeffect9",
        effectName = "spakeffect9",
        leftHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        rightHand = { xPos = 0.10, yPos = 0.02, zPos = 0.0, xRot = 100.0, yRot = 0.0, zRot = 0.0 },
        scale = 0.9,
        cooldown = 800
    },

    -- 리본 이펙트 (notz_set_ribbon_effects 파티클 에셋 사용)
    {
        itemName = "hh_rb_rb",
        displayName = "[손] 레인보우 리본",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "notz_set_ribbon_effects",
        ptfxGroups = {
            { duration = 1000, particles = {
                { fxName = "ribbon_rainbow",     bone = 0x49D9, scale = 0.6, xPos = 0.15, yPos = 0.0,   zPos = 0.0 },
                { fxName = "ribbon_rainbow",     bone = 0xDEAD, scale = 0.6, xPos = 0.15, yPos = 0.0,   zPos = 0.0 },
                { fxName = "torch_fire_rainbow", bone = 0x49D9, scale = 0.6, xPos = 0.15, yPos = -0.02, zPos = 0.0 },
                { fxName = "torch_fire_rainbow", bone = 0xDEAD, scale = 0.6, xPos = 0.15, yPos = -0.02, zPos = 0.0 },
                { fxName = "torch_glow_rainbow", bone = 0x49D9, scale = 0.1, xPos = 0.10, yPos = -0.01, zPos = 0.0 },
                { fxName = "torch_glow_rainbow", bone = 0xDEAD, scale = 0.1, xPos = 0.10, yPos = 0.0,   zPos = 0.0 },
            }}
        }
    },
    {
        itemName = "hh_rb_rb_two",
        displayName = "[손] 레인보우 리본2",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "notz_set_ribbon_effects",
        ptfxGroups = {
            { duration = 1000, particles = {
                { fxName = "ribbon_purple",      bone = 0x49D9, scale = 0.3, xPos = 0.15 },
                { fxName = "ribbon_purple",      bone = 0xDEAD, scale = 0.3, xPos = 0.15 },
                { fxName = "ribbon_blue",        bone = 0x49D9, scale = 0.3, xPos = 0.15 },
                { fxName = "ribbon_blue",        bone = 0xDEAD, scale = 0.3, xPos = 0.15 },
                { fxName = "ribbon_green",       bone = 0x49D9, scale = 0.3, xPos = 0.15 },
                { fxName = "ribbon_green",       bone = 0xDEAD, scale = 0.3, xPos = 0.15 },
                { fxName = "ribbon_yellow",      bone = 0x49D9, scale = 0.3, xPos = 0.15 },
                { fxName = "ribbon_yellow",      bone = 0xDEAD, scale = 0.3, xPos = 0.15 },
                { fxName = "ribbon_orange",      bone = 0x49D9, scale = 0.3, xPos = 0.15 },
                { fxName = "ribbon_orange",      bone = 0xDEAD, scale = 0.3, xPos = 0.15 },
                { fxName = "ribbon_red",         bone = 0x49D9, scale = 0.3, xPos = 0.15 },
                { fxName = "ribbon_red",         bone = 0xDEAD, scale = 0.3, xPos = 0.15 },
                { fxName = "torch_fire_rainbow", bone = 0x49D9, scale = 0.6, xPos = 0.15, yPos = -0.02 },
                { fxName = "torch_fire_rainbow", bone = 0xDEAD, scale = 0.6, xPos = 0.15, yPos = -0.02 },
                { fxName = "torch_glow_rainbow", bone = 0x49D9, scale = 0.1, xPos = 0.10, yPos = -0.01 },
                { fxName = "torch_glow_rainbow", bone = 0xDEAD, scale = 0.1, xPos = 0.10 },
            }}
        }
    },
    {
        itemName = "hh_rb_rgb",
        displayName = "[손] RGB 리본",
        category = "손이펙트",
        type = "hand_fx",
        effectAsset = "notz_set_ribbon_effects",
        ptfxGroups = {
            -- 보라
            { duration = 1000, particles = {
                { fxName = "ribbon_purple",      bone = 0x49D9, scale = 0.6, xPos = 0.15 },
                { fxName = "ribbon_purple",      bone = 0xDEAD, scale = 0.6, xPos = 0.15 },
                { fxName = "torch_fire_purple",  bone = 0x49D9, scale = 0.6, xPos = 0.15, yPos = -0.02 },
                { fxName = "torch_fire_purple",  bone = 0xDEAD, scale = 0.6, xPos = 0.15, yPos = -0.02 },
                { fxName = "torch_glow_purple",  bone = 0x49D9, scale = 0.1, xPos = 0.10, yPos = -0.01 },
                { fxName = "torch_glow_purple",  bone = 0xDEAD, scale = 0.1, xPos = 0.10 },
            }},
            -- 파랑
            { duration = 1000, particles = {
                { fxName = "ribbon_blue",        bone = 0x49D9, scale = 0.6, xPos = 0.15 },
                { fxName = "ribbon_blue",        bone = 0xDEAD, scale = 0.6, xPos = 0.15 },
                { fxName = "torch_fire_blue",    bone = 0x49D9, scale = 0.6, xPos = 0.15, yPos = -0.02 },
                { fxName = "torch_fire_blue",    bone = 0xDEAD, scale = 0.6, xPos = 0.15, yPos = -0.02 },
                { fxName = "torch_glow_blue",    bone = 0x49D9, scale = 0.1, xPos = 0.10, yPos = -0.01 },
                { fxName = "torch_glow_blue",    bone = 0xDEAD, scale = 0.1, xPos = 0.10 },
            }},
            -- 하늘
            { duration = 1000, particles = {
                { fxName = "ribbon_sky",         bone = 0x49D9, scale = 0.6, xPos = 0.15 },
                { fxName = "ribbon_sky",         bone = 0xDEAD, scale = 0.6, xPos = 0.15 },
                { fxName = "torch_fire_sky",     bone = 0x49D9, scale = 0.6, xPos = 0.15, yPos = -0.02 },
                { fxName = "torch_fire_sky",     bone = 0xDEAD, scale = 0.6, xPos = 0.15, yPos = -0.02 },
                { fxName = "torch_glow_sky",     bone = 0x49D9, scale = 0.1, xPos = 0.10, yPos = -0.01 },
                { fxName = "torch_glow_sky",     bone = 0xDEAD, scale = 0.1, xPos = 0.10 },
            }},
            -- 초록
            { duration = 1000, particles = {
                { fxName = "ribbon_green",       bone = 0x49D9, scale = 0.6, xPos = 0.15 },
                { fxName = "ribbon_green",       bone = 0xDEAD, scale = 0.6, xPos = 0.15 },
                { fxName = "torch_fire_green",   bone = 0x49D9, scale = 0.6, xPos = 0.15, yPos = -0.02 },
                { fxName = "torch_fire_green",   bone = 0xDEAD, scale = 0.6, xPos = 0.15, yPos = -0.02 },
                { fxName = "torch_glow_green",   bone = 0x49D9, scale = 0.1, xPos = 0.10, yPos = -0.01 },
                { fxName = "torch_glow_green",   bone = 0xDEAD, scale = 0.1, xPos = 0.10 },
            }},
            -- 노랑
            { duration = 1000, particles = {
                { fxName = "ribbon_yellow",      bone = 0x49D9, scale = 0.6, xPos = 0.15 },
                { fxName = "ribbon_yellow",      bone = 0xDEAD, scale = 0.6, xPos = 0.15 },
                { fxName = "torch_fire_yellow",  bone = 0x49D9, scale = 0.6, xPos = 0.15, yPos = -0.02 },
                { fxName = "torch_fire_yellow",  bone = 0xDEAD, scale = 0.6, xPos = 0.15, yPos = -0.02 },
                { fxName = "torch_glow_yellow",  bone = 0x49D9, scale = 0.1, xPos = 0.10, yPos = -0.01 },
                { fxName = "torch_glow_yellow",  bone = 0xDEAD, scale = 0.1, xPos = 0.10 },
            }},
            -- 주황
            { duration = 1000, particles = {
                { fxName = "ribbon_orange",      bone = 0x49D9, scale = 0.6, xPos = 0.15 },
                { fxName = "ribbon_orange",      bone = 0xDEAD, scale = 0.6, xPos = 0.15 },
                { fxName = "torch_fire_orange",  bone = 0x49D9, scale = 0.6, xPos = 0.15, yPos = -0.02 },
                { fxName = "torch_fire_orange",  bone = 0xDEAD, scale = 0.6, xPos = 0.15, yPos = -0.02 },
                { fxName = "torch_glow_orange",  bone = 0x49D9, scale = 0.1, xPos = 0.10, yPos = -0.01 },
                { fxName = "torch_glow_orange",  bone = 0xDEAD, scale = 0.1, xPos = 0.10 },
            }},
            -- 빨강
            { duration = 1000, particles = {
                { fxName = "ribbon_red",         bone = 0x49D9, scale = 0.6, xPos = 0.15 },
                { fxName = "ribbon_red",         bone = 0xDEAD, scale = 0.6, xPos = 0.15 },
                { fxName = "torch_fire_red",     bone = 0x49D9, scale = 0.6, xPos = 0.15, yPos = -0.02 },
                { fxName = "torch_fire_red",     bone = 0xDEAD, scale = 0.6, xPos = 0.15, yPos = -0.02 },
                { fxName = "torch_glow_red",     bone = 0x49D9, scale = 0.1, xPos = 0.10, yPos = -0.01 },
                { fxName = "torch_glow_red",     bone = 0xDEAD, scale = 0.1, xPos = 0.10 },
            }},
            -- 핑크
            { duration = 1000, particles = {
                { fxName = "ribbon_pink",        bone = 0x49D9, scale = 0.6, xPos = 0.15 },
                { fxName = "ribbon_pink",        bone = 0xDEAD, scale = 0.6, xPos = 0.15 },
                { fxName = "torch_fire_pink",    bone = 0x49D9, scale = 0.6, xPos = 0.15, yPos = -0.02 },
                { fxName = "torch_fire_pink",    bone = 0xDEAD, scale = 0.6, xPos = 0.15, yPos = -0.02 },
                { fxName = "torch_glow_pink",    bone = 0x49D9, scale = 0.1, xPos = 0.10, yPos = -0.01 },
                { fxName = "torch_glow_pink",    bone = 0xDEAD, scale = 0.1, xPos = 0.10 },
            }},
            -- 화이트
            { duration = 1000, particles = {
                { fxName = "ribbon_white",       bone = 0x49D9, scale = 0.6, xPos = 0.15 },
                { fxName = "ribbon_white",       bone = 0xDEAD, scale = 0.6, xPos = 0.15 },
                { fxName = "torch_fire_white",   bone = 0x49D9, scale = 0.6, xPos = 0.15, yPos = -0.02 },
                { fxName = "torch_fire_white",   bone = 0xDEAD, scale = 0.6, xPos = 0.15, yPos = -0.02 },
                { fxName = "torch_glow_white",   bone = 0x49D9, scale = 0.1, xPos = 0.10, yPos = -0.01 },
                { fxName = "torch_glow_white",   bone = 0xDEAD, scale = 0.1, xPos = 0.10 },
            }},
            -- 블랙
            { duration = 1000, particles = {
                { fxName = "ribbon_black",       bone = 0x49D9, scale = 0.6, xPos = 0.15 },
                { fxName = "ribbon_black",       bone = 0xDEAD, scale = 0.6, xPos = 0.15 },
                { fxName = "torch_fire_black",   bone = 0x49D9, scale = 0.6, xPos = 0.15, yPos = -0.02 },
                { fxName = "torch_fire_black",   bone = 0xDEAD, scale = 0.6, xPos = 0.15, yPos = -0.02 },
                { fxName = "torch_glow_black",   bone = 0x49D9, scale = 0.1, xPos = 0.10, yPos = -0.01 },
                { fxName = "torch_glow_black",   bone = 0xDEAD, scale = 0.1, xPos = 0.10 },
            }},
        }
    },
}

--[[
    발 이펙트 아이템 데이터

    itemName: VRP 인벤토리 아이템명
    displayName: UI에 표시되는 이름
    category: "발이펙트"
    type: "foot_fx"
    effectAsset: 파티클 에셋 이름
    effectName: 파티클 이펙트 이름
    leftFoot: { bone, enabled } - 왼발 설정
    rightFoot: { bone, enabled } - 오른발 설정
    scale: 이펙트 크기
    cooldown: 재생 간격 (밀리초)
]]
Config.FootEffects = {
    {
        itemName = "notzf_dm1",
        displayName = "[발] 번개",
        category = "발이펙트",
        type = "foot_fx",
        effectAsset = "core",
        effectName = "exp_grd_bzgas_smoke",
        leftFoot = { enabled = true },
        rightFoot = { enabled = true },
        scale = 0.4,
        cooldown = 100
    },
    {
        itemName = "notzf_dm2",
        displayName = "[발] 리프",
        category = "발이펙트",
        type = "foot_fx",
        effectAsset = "core",
        effectName = "ent_dst_inflate_ball_clr",
        leftFoot = { enabled = true },
        rightFoot = { enabled = true },
        scale = 0.1,
        cooldown = 100
    },
    {
        itemName = "notzf_dm3",
        displayName = "[발] 원형",
        category = "발이펙트",
        type = "foot_fx",
        effectAsset = "scr_rcbarry2",
        effectName = "scr_exp_clown",
        leftFoot = { enabled = true },
        rightFoot = { enabled = true },
        scale = 0.05,
        cooldown = 100
    },
    {
        itemName = "notzf_dm4_f",
        displayName = "[발] 돈",
        category = "발이펙트",
        type = "foot_fx",
        effectAsset = "scr_ornate_heist",
        effectName = "scr_heist_ornate_banknotes",
        leftFoot = { enabled = true },
        rightFoot = { enabled = true },
        scale = 1.6,
        cooldown = 100
    },
    {
        itemName = "notzf_dm5",
        displayName = "[발] 붉은 구름",
        category = "발이펙트",
        type = "foot_fx",
        effectAsset = "scr_rcbarry2",
        effectName = "scr_clown_death",
        leftFoot = { enabled = true },
        rightFoot = { enabled = true },
        scale = 0.15,
        cooldown = 100
    },
    {
        itemName = "notzf_dm6",
        displayName = "[발] 파란 폭죽",
        category = "발이펙트",
        type = "foot_fx",
        effectAsset = "scr_xs_props",
        effectName = "scr_xs_exp_mine_sf",
        leftFoot = { enabled = true },
        rightFoot = { enabled = true },
        scale = 0.1,
        cooldown = 100
    },
    {
        itemName = "notzf_dm7",
        displayName = "[발] 독구름",
        category = "발이펙트",
        type = "foot_fx",
        effectAsset = "scr_sm_trans",
        effectName = "scr_sm_con_trans",
        leftFoot = { enabled = true },
        rightFoot = { enabled = true },
        scale = 0.15,
        cooldown = 100
    },
    {
        itemName = "notzf_dm9",
        displayName = "[발] 별꽃",
        category = "발이펙트",
        type = "foot_fx",
        effectAsset = "scr_indep_fireworks",
        effectName = "scr_indep_firework_trail_spawn",
        leftFoot = { enabled = true },
        rightFoot = { enabled = true },
        scale = 0.4,
        cooldown = 100
    },
    {
        itemName = "feeling_effect_f",
        displayName = "[발] 감정표현",
        category = "발이펙트",
        type = "foot_fx",
        effectAsset = "scr_rcbarry2",
        effectName = "muz_clown",
        leftFoot = { enabled = true },
        rightFoot = { enabled = true },
        scale = 0.5,
        cooldown = 1000
    },
    {
        itemName = "star_effect_f",
        displayName = "[발] 트윙클",
        category = "발이펙트",
        type = "foot_fx",
        effectAsset = "scr_gr_def",
        effectName = "scr_gr_warp_in",
        leftFoot = { enabled = true },
        rightFoot = { enabled = true },
        scale = 0.2,
        cooldown = 1500
    },
    {
        itemName = "thunder_effect_f",
        displayName = "[발] 번개(전기)",
        category = "발이펙트",
        type = "foot_fx",
        effectAsset = "core",
        effectName = "ent_dst_elec_fire_sp",
        leftFoot = { enabled = true },
        rightFoot = { enabled = true },
        scale = 0.8,
        cooldown = 1000
    },
    -- 추가된 발 이펙트들
    {
        itemName = "TFSTARPINKEF",
        displayName = "[발] 별 핑크구름",
        category = "발이펙트",
        type = "foot_fx",
        effectAsset = "scr_rcbarry2",
        effectName = "scr_exp_clown",
        leftFoot = { enabled = true },
        rightFoot = { enabled = true },
        scale = 0.1,
        cooldown = 1900
    },
    {
        itemName = "TFSTAREF",
        displayName = "[발] 별",
        category = "발이펙트",
        type = "foot_fx",
        effectAsset = "scr_indep_fireworks",
        effectName = "scr_indep_firework_trail_spawn",
        leftFoot = { enabled = true },
        rightFoot = { enabled = true },
        scale = 0.4,
        cooldown = 1900
    },
    {
        itemName = "TFZONEEF",
        displayName = "[발] 워프",
        category = "발이펙트",
        type = "foot_fx",
        effectAsset = "scr_ie_tw",
        effectName = "scr_impexp_tw_take_zone",
        leftFoot = { enabled = true },
        rightFoot = { enabled = true },
        scale = 0.4,
        cooldown = 1900
    },
    {
        itemName = "FTBUBBLEEF",
        displayName = "[발] 버블",
        category = "발이펙트",
        type = "foot_fx",
        effectAsset = "cut_fbi5a",
        effectName = "ped_talk_water",
        leftFoot = { enabled = true },
        rightFoot = { enabled = true },
        scale = 0.7,
        cooldown = 1000
    },
    {
        itemName = "FTSPARKEF",
        displayName = "[발] 스파크",
        category = "발이펙트",
        type = "foot_fx",
        effectAsset = "core",
        effectName = "ent_sht_telegraph_pole",
        leftFoot = { enabled = true },
        rightFoot = { enabled = true },
        scale = 0.5,
        cooldown = 2000
    },
    {
        itemName = "FTLEAVESEF",
        displayName = "[발] 낙엽",
        category = "발이펙트",
        type = "foot_fx",
        effectAsset = "core",
        effectName = "ent_dst_inflate_ball_clr",
        leftFoot = { enabled = true },
        rightFoot = { enabled = true },
        scale = 0.7,
        cooldown = 1700
    },
    {
        itemName = "FTDUSTEF",
        displayName = "[발] 흙 뿌리기",
        category = "발이펙트",
        type = "foot_fx",
        effectAsset = "core",
        effectName = "ent_dst_chick_carcass",
        leftFoot = { enabled = true },
        rightFoot = { enabled = true },
        scale = 1.03,
        cooldown = 1300
    },
    {
        itemName = "FTPAPEREF",
        displayName = "[발] 종이",
        category = "발이펙트",
        type = "foot_fx",
        effectAsset = "core",
        effectName = "ent_dst_inflatable",
        leftFoot = { enabled = true },
        rightFoot = { enabled = true },
        scale = 0.03,
        cooldown = 2400
    },
    {
        itemName = "FTLAVAEF",
        displayName = "[발] 용암튀기기",
        category = "발이펙트",
        type = "foot_fx",
        effectAsset = "core",
        effectName = "exp_grd_rpg_sp",
        leftFoot = { enabled = true },
        rightFoot = { enabled = true },
        scale = 0.3,
        cooldown = 1400
    },
    {
        itemName = "FTBLOODEF",
        displayName = "[발] 블러드",
        category = "발이펙트",
        type = "foot_fx",
        effectAsset = "core",
        effectName = "blood_entry_shotgun",
        leftFoot = { enabled = true },
        rightFoot = { enabled = true },
        scale = 1.2,
        cooldown = 1400
    },
    {
        itemName = "FTFIREEF",
        displayName = "[발] 불꽃튀기기",
        category = "발이펙트",
        type = "foot_fx",
        effectAsset = "core",
        effectName = "exp_grd_sticky_sp",
        leftFoot = { enabled = true },
        rightFoot = { enabled = true },
        scale = 0.2,
        cooldown = 2000
    },
    {
        itemName = "FTSOUNDEF",
        displayName = "[발] 사운드 벨",
        category = "발이펙트",
        type = "foot_fx",
        effectAsset = "scr_rcbarry2",
        effectName = "scr_clown_bul",
        leftFoot = { enabled = true },
        rightFoot = { enabled = true },
        scale = 0.8,
        cooldown = 1000
    },
    {
        itemName = "FTPINKTEF",
        displayName = "[발] 핑크 구름",
        category = "발이펙트",
        type = "foot_fx",
        effectAsset = "scr_rcbarry2",
        effectName = "scr_clown_appears",
        leftFoot = { enabled = true },
        rightFoot = { enabled = true },
        scale = 0.15,
        cooldown = 1000
    },
    {
        itemName = "FTPINKEF",
        displayName = "[발] 핑크",
        category = "발이펙트",
        type = "foot_fx",
        effectAsset = "scr_rcbarry2",
        effectName = "scr_clown_death",
        leftFoot = { enabled = true },
        rightFoot = { enabled = true },
        scale = 0.15,
        cooldown = 1000
    },
    {
        itemName = "FTBLUEEF",
        displayName = "[발] 플라즈마",
        category = "발이펙트",
        type = "foot_fx",
        effectAsset = "scr_xs_props",
        effectName = "scr_xs_exp_mine_sf",
        leftFoot = { enabled = true },
        rightFoot = { enabled = true },
        scale = 0.15,
        cooldown = 1000
    },
    {
        itemName = "FTREDEF",
        displayName = "[발] 독구름(빨강)",
        category = "발이펙트",
        type = "foot_fx",
        effectAsset = "scr_sm_trans",
        effectName = "scr_sm_con_trans",
        leftFoot = { enabled = true },
        rightFoot = { enabled = true },
        scale = 0.15,
        cooldown = 1000
    },
    {
        itemName = "FTDollar",
        displayName = "[발] 달러",
        category = "발이펙트",
        type = "foot_fx",
        effectAsset = "scr_ornate_heist",
        effectName = "scr_heist_ornate_banknotes",
        leftFoot = { enabled = true },
        rightFoot = { enabled = true },
        scale = 1.2,
        cooldown = 1000
    },
    {
        itemName = "FTLEAFEF",
        displayName = "[발] 반짝이(빨간색)",
        category = "발이펙트",
        type = "foot_fx",
        effectAsset = "scr_rcbarry1",
        effectName = "scr_alien_disintegrate",
        leftFoot = { enabled = true },
        rightFoot = { enabled = true },
        scale = 0.15,
        cooldown = 1000
    },
}

-- ============================================
-- 아이템 빠른 검색용 테이블 (런타임에 생성)
-- ============================================
Config.ItemsByName = {}

-- 일반 치장 아이템
for _, item in ipairs(Config.Items) do
    item.type = item.type or "prop"  -- 기본 타입은 prop
    Config.ItemsByName[item.itemName] = item
end

-- 의자 치장
for _, item in ipairs(Config.Chairs) do
    Config.ItemsByName[item.itemName] = item
end

-- 손 이펙트
for _, item in ipairs(Config.HandEffects) do
    Config.ItemsByName[item.itemName] = item
end

-- 발 이펙트
for _, item in ipairs(Config.FootEffects) do
    Config.ItemsByName[item.itemName] = item
end

-- 전체 아이템 목록 (UI 표시용)
Config.AllItems = {}
for _, item in ipairs(Config.Items) do
    table.insert(Config.AllItems, item)
end
for _, item in ipairs(Config.Chairs) do
    table.insert(Config.AllItems, item)
end
for _, item in ipairs(Config.HandEffects) do
    table.insert(Config.AllItems, item)
end
for _, item in ipairs(Config.FootEffects) do
    table.insert(Config.AllItems, item)
end
