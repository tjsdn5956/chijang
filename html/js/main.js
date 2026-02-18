/**
 * DolphinAdornment - 치장 저장소 UI
 */

(function() {
    'use strict';

    // ========================================
    // 상태 변수
    // ========================================
    var isVisible = false;
    var currentFilter = 'all'; // all, equipped, favorites
    var currentCategory = 'all';

    // 데이터
    var equipped = [];
    var favorites = [];
    var positions = {};
    var settings = {};
    var ownedItems = [];
    var items = [];
    var boneSlots = {};
    var boneSlotOrder = [];
    var rotationOrders = [];
    var categories = [];
    var maxEquipped = 5;
    var maxEffects = 8;

    // 편집 상태
    var editingItem = null;
    var editingSlotIndex = null;

    // 쓰로틀링 상태 (ytyp 모델 안정화)
    var updatePreviewTimer = null;
    var lastUpdateTime = 0;
    var UPDATE_THROTTLE_MS = 100; // 100ms 간격으로 제한
    var originalPosition = null; // 편집 시작 시 원래 위치 저장

    // 프리셋(세트)
    var presets = [];

    // 검색
    var searchQuery = '';

    // 카메라 드래그
    var isDragging = false;
    var lastMouseX = 0;

    // ========================================
    // DOM 요소
    // ========================================
    var container = document.getElementById('container');
    var editPanel = document.getElementById('editPanel');
    var settingsModal = document.getElementById('settingsModal');
    var itemList = document.getElementById('itemList');
    var searchInput = document.getElementById('searchInput');
    var filterTabs = document.getElementById('filterTabs');
    var categoryDropdown = document.getElementById('categoryDropdown');
    var categoryToggle = document.getElementById('categoryToggle');
    var categoryMenu = document.getElementById('categoryMenu');

    // ========================================
    // 초기화
    // ========================================
    function init() {
        setupNUIListeners();
        setupEventListeners();
        setupCameraControls();
        setupCustomSelects();
    }

    // ========================================
    // NUI 메시지 리스너
    // ========================================
    function setupNUIListeners() {
        window.addEventListener('message', function(event) {
            var data = event.data;
            if (!data || !data.action) return;

            switch (data.action) {
                case 'open':
                    handleOpen(data);
                    break;
                case 'close':
                    handleClose();
                    break;
            }
        });
    }

    // ========================================
    // DOM 이벤트 리스너
    // ========================================
    function setupEventListeners() {
        // 닫기 버튼
        document.getElementById('btnClose').addEventListener('click', close);
        document.getElementById('editCloseBtn').addEventListener('click', closeAll);
        document.getElementById('editBackBtn').addEventListener('click', closeEditPanel);

        // 설정 버튼
        document.getElementById('btnSettings').addEventListener('click', openSettingsModal);
        document.getElementById('settingsCloseBtn').addEventListener('click', closeSettingsModal);
        document.querySelector('.modal-backdrop').addEventListener('click', closeSettingsModal);

        // 필터 탭 클릭
        filterTabs.addEventListener('click', function(e) {
            var tab = e.target.closest('.filter-tab');
            if (tab) {
                switchFilter(tab.dataset.filter);
            }
        });

        // 카테고리 드롭다운 토글
        categoryToggle.addEventListener('click', function(e) {
            e.stopPropagation();
            categoryToggle.classList.toggle('active');
            categoryMenu.classList.toggle('show');
        });

        // 카테고리 메뉴 아이템 클릭
        categoryMenu.addEventListener('click', function(e) {
            var item = e.target.closest('.category-item');
            if (item) {
                switchCategory(item.dataset.category);
                categoryToggle.classList.remove('active');
                categoryMenu.classList.remove('show');
            }
        });

        // 외부 클릭 시 드롭다운 닫기
        document.addEventListener('click', function() {
            categoryToggle.classList.remove('active');
            categoryMenu.classList.remove('show');
        });

        // 검색
        searchInput.addEventListener('input', function(e) {
            searchQuery = e.target.value.toLowerCase();
            renderItems();
        });

        // 슬라이더 이벤트
        var sliderIds = ['xPos', 'yPos', 'zPos', 'xRot', 'yRot', 'zRot'];
        sliderIds.forEach(function(id) {
            var slider = document.getElementById(id + 'Slider');
            var valueInput = document.getElementById(id + 'Value');

            slider.addEventListener('input', function() {
                var isRot = id.indexOf('Rot') !== -1;
                var val = parseFloat(slider.value);
                valueInput.value = val.toFixed(isRot ? 1 : 3);
                // data 속성도 업데이트
                slider.dataset.currentValue = val;
                updatePreview();
            });

            valueInput.addEventListener('change', function() {
                var val = parseFloat(valueInput.value) || 0;
                var min = parseFloat(slider.min);
                var max = parseFloat(slider.max);
                val = Math.max(min, Math.min(max, val));
                slider.value = val;
                // data 속성도 업데이트
                slider.dataset.currentValue = val;
                var isRot = id.indexOf('Rot') !== -1;
                valueInput.value = val.toFixed(isRot ? 1 : 3);
                updatePreview();
            });
        });

        // 저장/초기화 버튼
        document.getElementById('saveBtn').addEventListener('click', savePosition);
        document.getElementById('resetBtn').addEventListener('click', resetPosition);

        // 설정 토글
        setupSettingToggle('quickReleaseToggle', 'quickRelease');
        setupSettingToggle('quickDropToggle', 'quickDrop');
        setupSettingToggle('removeMotionToggle', 'removeMotion');

        // 전체 해제 버튼
        document.getElementById('btnClearAll').addEventListener('click', clearAllEquipped);

        // 설정 액션 버튼
        document.getElementById('clearEquippedBtn').addEventListener('click', clearAllEquipped);
        document.getElementById('clearPositionsBtn').addEventListener('click', clearAllPositions);
        document.getElementById('clearFavoritesBtn').addEventListener('click', clearAllFavorites);

        // 프리셋 저장 모달 버튼
        document.getElementById('presetSaveCancelBtn').addEventListener('click', closePresetSaveModal);
        document.getElementById('presetSaveCancelBtn2').addEventListener('click', closePresetSaveModal);
        document.getElementById('presetSaveBackdrop').addEventListener('click', closePresetSaveModal);
        document.getElementById('presetSaveConfirmBtn').addEventListener('click', confirmSavePreset);

        // 프리셋 이름 입력 엔터키
        document.getElementById('presetNameInput').addEventListener('keydown', function(e) {
            if (e.key === 'Enter') {
                confirmSavePreset();
            }
        });

        // ESC 키
        document.addEventListener('keydown', function(e) {
            if (e.key === 'Escape' && isVisible) {
                var presetModal = document.getElementById('presetSaveModal');
                if (presetModal.classList.contains('visible')) {
                    closePresetSaveModal();
                } else if (settingsModal.classList.contains('visible')) {
                    closeSettingsModal();
                } else if (editPanel.classList.contains('visible')) {
                    closeEditPanel();
                } else {
                    close();
                }
            }
        });

        // 문서 클릭 시 커스텀 셀렉트 닫기
        document.addEventListener('click', function(e) {
            if (!e.target.closest('.custom-select')) {
                closeAllCustomSelects();
            }
        });
    }

    // ========================================
    // 카메라 컨트롤
    // ========================================
    function setupCameraControls() {
        document.addEventListener('mousedown', function(e) {
            if (!isVisible) return;
            if (e.target.closest('#container') || e.target.closest('#editPanel') || e.target.closest('.modal')) return;
            isDragging = true;
            lastMouseX = e.clientX;
        });

        document.addEventListener('mousemove', function(e) {
            if (!isDragging || !isVisible) return;
            var deltaX = e.clientX - lastMouseX;
            lastMouseX = e.clientX;
            var rotateAmount = deltaX * 0.3;
            postNUI('rotateCamera', { amount: rotateAmount });
        });

        document.addEventListener('mouseup', function() {
            isDragging = false;
        });

        document.addEventListener('wheel', function(e) {
            if (!isVisible) return;
            if (e.target.closest('#container') || e.target.closest('#editPanel') || e.target.closest('.modal')) return;
            if (e.shiftKey) {
                var moveAmount = e.deltaY > 0 ? -0.05 : 0.05;
                postNUI('moveCameraHeight', { amount: moveAmount });
            } else {
                var zoomAmount = e.deltaY > 0 ? 0.05 : -0.05;
                postNUI('zoomCamera', { amount: zoomAmount });
            }
        });
    }

    // ========================================
    // 커스텀 셀렉트
    // ========================================
    function setupCustomSelects() {
        // 부착 위치 셀렉트
        var slotWrapper = document.getElementById('slotSelectWrapper');
        var slotTrigger = document.getElementById('slotSelectTrigger');

        slotTrigger.addEventListener('click', function(e) {
            e.stopPropagation();
            toggleCustomSelect(slotWrapper);
        });

        // 회전 순서 셀렉트
        var rotOrderWrapper = document.getElementById('rotOrderSelectWrapper');
        var rotOrderTrigger = document.getElementById('rotOrderSelectTrigger');

        rotOrderTrigger.addEventListener('click', function(e) {
            e.stopPropagation();
            toggleCustomSelect(rotOrderWrapper);
        });
    }

    function toggleCustomSelect(wrapper) {
        var isOpen = wrapper.classList.contains('open');
        closeAllCustomSelects();
        if (!isOpen) {
            wrapper.classList.add('open');
        }
    }

    function closeAllCustomSelects() {
        document.querySelectorAll('.custom-select.open').forEach(function(el) {
            el.classList.remove('open');
        });
    }

    function populateSlotSelect(value) {
        var options = document.getElementById('slotSelectOptions');
        var trigger = document.getElementById('slotSelectTrigger').querySelector('span');
        var hidden = document.getElementById('slotSelect');

        options.innerHTML = '';

        // value가 없거나 빈 문자열이면 기본값 사용
        var defaultSlot = boneSlotOrder[0] || '머리#1';
        var selectedValue = (value && value !== '') ? value : defaultSlot;

        // selectedValue가 유효한 슬롯인지 확인
        if (!boneSlots[selectedValue]) {
            selectedValue = defaultSlot;
        }

        boneSlotOrder.forEach(function(slotKey) {
            if (boneSlots[slotKey]) {
                var option = document.createElement('div');
                option.className = 'custom-select-option' + (slotKey === selectedValue ? ' selected' : '');
                option.textContent = slotKey;
                option.dataset.value = slotKey;
                option.addEventListener('click', function() {
                    selectOption('slot', slotKey, slotKey);
                });
                options.appendChild(option);
            }
        });

        trigger.textContent = selectedValue;
        hidden.value = selectedValue;
    }

    function populateRotOrderSelect(value) {
        var options = document.getElementById('rotOrderSelectOptions');
        var trigger = document.getElementById('rotOrderSelectTrigger').querySelector('span');
        var hidden = document.getElementById('rotOrderSelect');

        options.innerHTML = '';

        // value가 없거나 빈 문자열이면 기본값 사용
        var defaultRotOrder = rotationOrders[0] ? rotationOrders[0].id : 'Y→Z→X';
        var selectedValue = (value && value !== '') ? value : defaultRotOrder;

        // selectedValue가 유효한 rotOrder인지 확인
        var isValid = false;
        for (var i = 0; i < rotationOrders.length; i++) {
            if (rotationOrders[i].id === selectedValue) {
                isValid = true;
                break;
            }
        }
        if (!isValid) {
            selectedValue = defaultRotOrder;
        }

        rotationOrders.forEach(function(ro) {
            var option = document.createElement('div');
            option.className = 'custom-select-option' + (ro.id === selectedValue ? ' selected' : '');
            option.textContent = ro.label;
            option.dataset.value = ro.id;
            option.addEventListener('click', function() {
                selectOption('rotOrder', ro.id, ro.label);
            });
            options.appendChild(option);
        });

        var displayLabel = selectedValue;
        for (var i = 0; i < rotationOrders.length; i++) {
            if (rotationOrders[i].id === selectedValue) {
                displayLabel = rotationOrders[i].label;
                break;
            }
        }
        trigger.textContent = displayLabel;
        hidden.value = selectedValue;
    }

    function selectOption(type, value, label) {
        if (type === 'slot') {
            document.getElementById('slotSelectTrigger').querySelector('span').textContent = label;
            document.getElementById('slotSelect').value = value;

            document.querySelectorAll('#slotSelectOptions .custom-select-option').forEach(function(opt) {
                opt.classList.toggle('selected', opt.dataset.value === value);
            });
        } else if (type === 'rotOrder') {
            document.getElementById('rotOrderSelectTrigger').querySelector('span').textContent = label;
            document.getElementById('rotOrderSelect').value = value;

            document.querySelectorAll('#rotOrderSelectOptions .custom-select-option').forEach(function(opt) {
                opt.classList.toggle('selected', opt.dataset.value === value);
            });
        }

        closeAllCustomSelects();
        updatePreview();
    }

    // ========================================
    // 설정 토글
    // ========================================
    function setupSettingToggle(elementId, settingKey) {
        var toggle = document.getElementById(elementId);
        if (toggle) {
            toggle.addEventListener('change', function() {
                settings[settingKey] = toggle.checked;
                saveSettings();
            });
        }
    }

    // ========================================
    // 메뉴 열기/닫기
    // ========================================
    // 활성 이펙트 상태 (배열: [ { itemName, type }, ... ])
    var activeEffects = [];
    var activeChair = null;

    function handleOpen(data) {
        equipped = data.equipped || [];
        favorites = data.favorites || [];
        positions = data.positions || {};
        settings = data.settings || {};
        ownedItems = data.ownedItems || [];
        items = data.items || [];
        boneSlots = data.boneSlots || {};
        boneSlotOrder = data.boneSlotOrder || [];
        rotationOrders = data.rotationOrders || [];
        categories = data.categories || [];
        maxEquipped = data.maxEquipped || 5;
        maxEffects = data.maxEffects || 8;
        activeEffects = data.activeEffects || [];
        // 기존 포맷 호환: { hand, foot, head } → 배열 변환
        if (activeEffects && !Array.isArray(activeEffects)) {
            var converted = [];
            if (activeEffects.hand) converted.push({ itemName: activeEffects.hand, type: 'hand_fx' });
            if (activeEffects.foot) converted.push({ itemName: activeEffects.foot, type: 'foot_fx' });
            if (activeEffects.head) converted.push({ itemName: activeEffects.head, type: 'head_fx' });
            activeEffects = converted;
        }
        activeChair = data.activeChair || null;
        presets = data.presets || [];

        isVisible = true;
        currentFilter = 'all';
        currentCategory = 'all';
        searchQuery = '';

        container.classList.add('visible');
        editPanel.classList.remove('visible');
        settingsModal.classList.remove('visible');
        searchInput.value = '';

        buildCategoryTabs();
        applySettings();
        updateTabUI();
        renderItems();
        updateEquipCount();

        postNUI('initCamera', {});
    }

    function handleClose() {
        // 편집 중이었다면 아웃라인 효과 제거
        if (editingSlotIndex) {
            postNUI('endEdit', { slotIndex: editingSlotIndex });
        }

        isVisible = false;
        editingItem = null;
        editingSlotIndex = null;
        container.classList.remove('visible');
        editPanel.classList.remove('visible');
        settingsModal.classList.remove('visible');
        postNUI('resetCamera', {});
    }

    function close() {
        // 편집 중이었다면 아웃라인 효과 제거
        if (editingSlotIndex) {
            postNUI('endEdit', { slotIndex: editingSlotIndex });
        }
        postNUI('close', {});
    }

    function closeAll() {
        // 편집 중이었다면 아웃라인 효과 제거
        if (editingSlotIndex) {
            postNUI('endEdit', { slotIndex: editingSlotIndex });
        }
        postNUI('close', {});
    }

    // ========================================
    // 카테고리 탭 생성
    // ========================================
    function buildCategoryTabs() {
        var existingItems = categoryMenu.querySelectorAll('.category-item:not([data-category="all"])');
        existingItems.forEach(function(item) {
            item.remove();
        });

        categories.forEach(function(cat) {
            var item = document.createElement('div');
            item.className = 'category-item';
            item.dataset.category = cat.id;
            item.textContent = cat.label;
            categoryMenu.appendChild(item);
        });
    }

    // ========================================
    // 필터/카테고리 전환
    // ========================================
    function switchFilter(filter) {
        currentFilter = filter;
        updateTabUI();

        // 세트 탭이면 검색행/결과 숨기고 프리셋 렌더
        var searchRowEl = document.getElementById('searchRow');
        var resultEl = document.querySelector('.result-info');

        if (filter === 'presets') {
            searchRowEl.style.display = 'none';
            resultEl.style.display = 'none';
            renderPresets();
        } else {
            searchRowEl.style.display = '';
            resultEl.style.display = '';
            renderItems();
        }
    }

    function switchCategory(category) {
        currentCategory = category;
        updateTabUI();
        renderItems();
    }

    function updateTabUI() {
        // 필터 탭 업데이트
        filterTabs.querySelectorAll('.filter-tab').forEach(function(tab) {
            tab.classList.toggle('active', tab.dataset.filter === currentFilter);
        });

        // 카테고리 드롭다운 업데이트
        categoryMenu.querySelectorAll('.category-item').forEach(function(item) {
            item.classList.toggle('active', item.dataset.category === currentCategory);
        });

        // 드롭다운 토글 라벨 업데이트
        var label = '전체';
        if (currentCategory !== 'all') {
            for (var i = 0; i < categories.length; i++) {
                if (categories[i].id === currentCategory) {
                    label = categories[i].label;
                    break;
                }
            }
        }
        categoryToggle.querySelector('span').textContent = label;

        // 착용중 뱃지 업데이트
        var badge = document.getElementById('equippedBadge');
        if (badge) {
            badge.textContent = equipped.length;
        }
    }

    // ========================================
    // 아이템 렌더링
    // ========================================
    function renderItems() {
        itemList.innerHTML = '';

        var itemsToShow = [];

        // 필터링
        if (currentFilter === 'equipped') {
            equipped.forEach(function(eq, index) {
                var itemData = findItem(eq.itemName);
                if (itemData) {
                    itemsToShow.push({
                        itemName: itemData.itemName,
                        displayName: itemData.displayName,
                        category: itemData.category,
                        equipped: true,
                        slotIndex: index + 1,
                        equipData: eq
                    });
                }
            });

            // 활성화된 이펙트도 "착용중" 목록에 포함
            activeEffects.forEach(function(effect) {
                var itemData = findItem(effect.itemName);
                if (itemData) {
                    itemsToShow.push({
                        itemName: itemData.itemName,
                        displayName: itemData.displayName,
                        category: itemData.category,
                        equipped: false,
                        slotIndex: null
                    });
                }
            });
        } else if (currentFilter === 'favorites') {
            items.forEach(function(item) {
                if (isFavorite(item.itemName) && isOwned(item.itemName)) {
                    itemsToShow.push({
                        itemName: item.itemName,
                        displayName: item.displayName,
                        category: item.category,
                        equipped: isEquipped(item.itemName),
                        slotIndex: getEquippedSlotIndex(item.itemName)
                    });
                }
            });
        } else {
            items.forEach(function(item) {
                if (isOwned(item.itemName)) {
                    itemsToShow.push({
                        itemName: item.itemName,
                        displayName: item.displayName,
                        category: item.category,
                        equipped: isEquipped(item.itemName),
                        slotIndex: getEquippedSlotIndex(item.itemName)
                    });
                }
            });
        }

        // 카테고리 필터링
        if (currentCategory !== 'all') {
            itemsToShow = itemsToShow.filter(function(item) {
                return item.category === currentCategory;
            });
        }

        // 검색 필터
        if (searchQuery) {
            itemsToShow = itemsToShow.filter(function(item) {
                return item.displayName.toLowerCase().indexOf(searchQuery) !== -1 ||
                       item.category.toLowerCase().indexOf(searchQuery) !== -1;
            });
        }

        // 결과 카운트 업데이트
        document.getElementById('resultCount').textContent = itemsToShow.length + '개 항목';

        // 빈 상태
        if (itemsToShow.length === 0) {
            var emptyMsg = getEmptyMessage();
            itemList.innerHTML = '<div class="empty-message">' + emptyMsg + '</div>';
            return;
        }

        // 아이템 렌더링
        itemsToShow.forEach(function(item) {
            var card = createItemCard(item);
            itemList.appendChild(card);
        });
    }

    function getEmptyMessage() {
        if (currentFilter === 'equipped') return '장착된 치장이 없습니다.';
        if (currentFilter === 'favorites') return '즐겨찾기한 치장이 없습니다.';
        if (currentCategory !== 'all') return '해당 카테고리에 소유한 치장이 없습니다.';
        return '소유한 치장이 없습니다.';
    }

    function createItemCard(item) {
        var card = document.createElement('div');
        var itemData = findItem(item.itemName);
        var itemType = itemData ? (itemData.type || 'prop') : 'prop';

        // 이펙트/의자 활성화 상태 확인
        var isActive = false;
        if (itemType === 'hand_fx' || itemType === 'foot_fx' || itemType === 'head_fx') {
            isActive = isEffectActive(item.itemName);
        } else if (itemType === 'chair') {
            isActive = activeChair === item.itemName;
        } else {
            isActive = item.equipped;
        }

        card.className = 'item-card' + (isActive ? ' equipped' : '');

        var categoryLabel = getCategoryLabel(item.category);
        var isFav = isFavorite(item.itemName);

        var html = '<div class="item-info">';
        html += '<span class="item-name">' + escapeHtml(item.displayName) + '</span>';
        html += '<div class="item-meta">';
        html += '<span class="item-category">' + escapeHtml(categoryLabel) + '</span>';
        if (isActive) {
            var statusText = '착용중';
            if (itemType === 'hand_fx' || itemType === 'foot_fx' || itemType === 'head_fx') statusText = '활성화';
            else if (itemType === 'chair') statusText = '앉는중';
            html += '<span class="item-status">' + statusText + '</span>';
        }
        html += '</div>';
        html += '</div>';

        html += '<div class="item-buttons">';
        html += '<button class="item-btn favorite-btn' + (isFav ? ' active' : '') + '" data-action="favorite">' + (isFav ? '★' : '☆') + '</button>';

        if (isActive) {
            // 일반 치장만 설정 버튼 표시
            if (itemType === 'prop') {
                html += '<button class="item-btn" data-action="edit">설정</button>';
            }
            // 타입별 해제 버튼
            if (itemType === 'hand_fx' || itemType === 'foot_fx' || itemType === 'head_fx') {
                html += '<button class="item-btn" data-action="stopEffect">해제</button>';
            } else if (itemType === 'chair') {
                html += '<button class="item-btn" data-action="standChair">일어나기</button>';
            } else {
                html += '<button class="item-btn" data-action="unequip">해제</button>';
            }
        } else {
            html += '<button class="item-btn" data-action="equip">착용</button>';
        }
        html += '</div>';

        card.innerHTML = html;

        // 버튼 이벤트
        card.addEventListener('click', function(e) {
            var btn = e.target.closest('[data-action]');
            if (!btn) return;

            var action = btn.dataset.action;
            if (action === 'favorite') {
                toggleFavorite(item.itemName);
            } else if (action === 'edit') {
                openEditPanel(item);
            } else if (action === 'equip') {
                equipItem(item.itemName, itemType);
            } else if (action === 'unequip') {
                unequipItem(item.slotIndex);
            } else if (action === 'stopEffect') {
                stopEffect(item.itemName);
            } else if (action === 'standChair') {
                standFromChair();
            }
        });

        return card;
    }

    // ========================================
    // 유틸리티
    // ========================================
    function findItem(itemName) {
        for (var i = 0; i < items.length; i++) {
            if (items[i].itemName === itemName) return items[i];
        }
        return null;
    }

    function isOwned(itemName) {
        for (var i = 0; i < ownedItems.length; i++) {
            var owned = ownedItems[i];
            if (typeof owned === 'string' && owned === itemName) return true;
            if (owned && typeof owned === 'object' && owned.itemName === itemName) return true;
        }
        return false;
    }

    function isFavorite(itemName) {
        return favorites.indexOf(itemName) !== -1;
    }

    function isEffectActive(itemName) {
        for (var i = 0; i < activeEffects.length; i++) {
            if (activeEffects[i].itemName === itemName) return true;
        }
        return false;
    }

    function isEquipped(itemName) {
        for (var i = 0; i < equipped.length; i++) {
            if (equipped[i].itemName === itemName) return true;
        }
        return false;
    }

    function getEquippedSlotIndex(itemName) {
        for (var i = 0; i < equipped.length; i++) {
            if (equipped[i].itemName === itemName) return i + 1;
        }
        return null;
    }

    function getCategoryLabel(categoryId) {
        for (var i = 0; i < categories.length; i++) {
            if (categories[i].id === categoryId) return categories[i].label;
        }
        return categoryId;
    }

    function escapeHtml(text) {
        var div = document.createElement('div');
        div.textContent = text;
        return div.innerHTML;
    }

    function updateEquipCount() {
        document.getElementById('equipCount').textContent = equipped.length;
        document.getElementById('maxEquipCount').textContent = maxEquipped;
        document.getElementById('equippedBadge').textContent = equipped.length;

        // 장착된 치장 또는 활성 이펙트가 있으면 전체 해제 버튼 표시
        var hasAnything = equipped.length > 0 || activeEffects.length > 0;
        var clearBtn = document.getElementById('btnClearAll');
        if (hasAnything) {
            clearBtn.classList.add('visible');
        } else {
            clearBtn.classList.remove('visible');
        }
    }

    // ========================================
    // 장착/해제
    // ========================================
    function equipItem(itemName, itemType) {
        // 일반 치장: 최대 개수 체크
        if (itemType === 'prop' && equipped.length >= maxEquipped) {
            return;
        }
        // 이펙트: 최대 개수 체크 + 중복 체크
        if ((itemType === 'hand_fx' || itemType === 'foot_fx' || itemType === 'head_fx')) {
            if (activeEffects.length >= maxEffects) return;
            if (isEffectActive(itemName)) return;
        }
        postNUI('equip', { itemName: itemName }, function(response) {
            if (response && response.success) {
                // 프롭 상태 업데이트
                if (response.equipped) {
                    equipped = response.equipped;
                }
                // 이펙트 상태 업데이트 (통합)
                if (response.effectActive && response.itemName && response.effectType) {
                    activeEffects.push({ itemName: response.itemName, type: response.effectType });
                }
                // 의자 상태 업데이트
                if (response.chairActive) {
                    activeChair = response.itemName;
                }
                renderItems();
                updateEquipCount();
            }
        });
    }

    function unequipItem(slotIndex) {
        postNUI('unequip', { slotIndex: slotIndex }, function(response) {
            if (response && response.success && response.equipped) {
                equipped = response.equipped;
                renderItems();
                updateEquipCount();
            }
        });
    }

    function stopEffect(itemName) {
        postNUI('stopEffect', { itemName: itemName }, function(response) {
            if (response && response.success) {
                // 배열에서 해당 이펙트 제거
                activeEffects = activeEffects.filter(function(e) {
                    return e.itemName !== itemName;
                });
                renderItems();
                updateEquipCount();
            }
        });
    }

    function standFromChair() {
        postNUI('standFromChair', {}, function(response) {
            if (response && response.success) {
                activeChair = null;
                renderItems();
            }
        });
    }

    // ========================================
    // 즐겨찾기
    // ========================================
    function toggleFavorite(itemName) {
        postNUI('toggleFavorite', { itemName: itemName });

        var idx = favorites.indexOf(itemName);
        if (idx === -1) {
            favorites.push(itemName);
        } else {
            favorites.splice(idx, 1);
        }
        renderItems();
    }

    // ========================================
    // 편집 패널
    // ========================================
    function openEditPanel(item) {
        var itemData = findItem(item.itemName);
        if (!itemData) return;

        editingItem = itemData;
        editingSlotIndex = item.slotIndex;

        container.classList.remove('visible');
        editPanel.classList.add('visible');

        document.getElementById('editTitle').textContent = itemData.displayName;

        // 현재 데이터 로드
        var data = null;
        if (editingSlotIndex && equipped[editingSlotIndex - 1]) {
            data = equipped[editingSlotIndex - 1];
        } else if (positions[itemData.itemName]) {
            data = positions[itemData.itemName];
        }

        if (!data) {
            data = {
                slot: itemData.defaultSlot,
                rotOrder: itemData.defaultRotOrder,
                xPos: itemData.defaultPos ? itemData.defaultPos.x : 0,
                yPos: itemData.defaultPos ? itemData.defaultPos.y : 0,
                zPos: itemData.defaultPos ? itemData.defaultPos.z : 0,
                xRot: itemData.defaultRot ? itemData.defaultRot.x : 0,
                yRot: itemData.defaultRot ? itemData.defaultRot.y : 0,
                zRot: itemData.defaultRot ? itemData.defaultRot.z : 0
            };
        }

        // 원래 위치 저장 (취소 시 복원용)
        originalPosition = {
            slot: data.slot,
            rotOrder: data.rotOrder,
            xPos: data.xPos,
            yPos: data.yPos,
            zPos: data.zPos,
            xRot: data.xRot,
            yRot: data.yRot,
            zRot: data.zRot
        };

        // 커스텀 셀렉트 채우기
        populateSlotSelect(data.slot || itemData.defaultSlot);
        populateRotOrderSelect(data.rotOrder || itemData.defaultRotOrder);

        // 슬라이더 값 설정
        setSliderValue('xPos', data.xPos);
        setSliderValue('yPos', data.yPos);
        setSliderValue('zPos', data.zPos);
        setSliderValue('xRot', data.xRot);
        setSliderValue('yRot', data.yRot);
        setSliderValue('zRot', data.zRot);

        // 디버그: 설정 후 값 확인
        console.log('[DolphinAdornment] openEditPanel - data:', JSON.stringify(data));
        console.log('[DolphinAdornment] openEditPanel - after setSliderValue:',
            'xRot=' + getSliderValue('xRot'),
            'yRot=' + getSliderValue('yRot'),
            'zRot=' + getSliderValue('zRot'));

        // 편집 중인 치장에 아웃라인 효과 활성화
        if (editingSlotIndex) {
            postNUI('startEdit', { slotIndex: editingSlotIndex });
        }

        // 초기 상태 동기화 - 제거 (편집 패널 열 때 불필요한 update 호출 방지)
        // 슬라이더를 조작할 때만 updatePreview()가 호출됨
        console.log('[DolphinAdornment] openEditPanel complete - waiting for user input');
    }

    function closeEditPanel() {
        // 저장하지 않고 닫으면 원래 위치로 복원
        if (editingSlotIndex && originalPosition) {
            postNUI('updatePosition', {
                slotIndex: editingSlotIndex,
                position: originalPosition
            });
        }

        // 아웃라인 효과 비활성화
        if (editingSlotIndex) {
            postNUI('endEdit', { slotIndex: editingSlotIndex });
        }

        editingItem = null;
        editingSlotIndex = null;
        originalPosition = null;
        editPanel.classList.remove('visible');
        container.classList.add('visible');
    }

    function setSliderValue(id, value) {
        var slider = document.getElementById(id + 'Slider');
        var input = document.getElementById(id + 'Value');
        var val = parseFloat(value);
        // NaN 체크 - 값이 유효하지 않으면 0으로 설정하지 않고 현재 값 유지
        if (isNaN(val)) {
            val = 0;
        }
        // slider의 value 속성을 강제로 설정
        slider.value = val;
        slider.setAttribute('value', val);
        var isRot = id.indexOf('Rot') !== -1;
        input.value = isRot ? val.toFixed(1) : val.toFixed(3);

        // 슬라이더에 현재 값을 data 속성으로도 저장 (백업용)
        slider.dataset.currentValue = val;
    }

    function getSliderValue(id) {
        var slider = document.getElementById(id + 'Slider');
        var val = parseFloat(slider.value);
        // slider.value가 NaN이면 data 속성에서 가져오기
        if (isNaN(val)) {
            val = parseFloat(slider.dataset.currentValue) || 0;
        }
        return val;
    }

    function updatePreview() {
        if (!editingItem || !editingSlotIndex) {
            return;
        }

        // 쓰로틀링: 이전 타이머 취소
        if (updatePreviewTimer) {
            clearTimeout(updatePreviewTimer);
            updatePreviewTimer = null;
        }

        var now = Date.now();
        var timeSinceLastUpdate = now - lastUpdateTime;

        // 마지막 업데이트로부터 충분한 시간이 지났으면 즉시 실행
        if (timeSinceLastUpdate >= UPDATE_THROTTLE_MS) {
            doUpdatePreview();
        } else {
            // 아직 시간이 안 됐으면 남은 시간 후에 실행 예약
            updatePreviewTimer = setTimeout(function() {
                updatePreviewTimer = null;
                doUpdatePreview();
            }, UPDATE_THROTTLE_MS - timeSinceLastUpdate);
        }
    }

    function doUpdatePreview() {
        if (!editingItem || !editingSlotIndex) {
            return;
        }

        lastUpdateTime = Date.now();

        var slotValue = document.getElementById('slotSelect').value;
        var rotOrderValue = document.getElementById('rotOrderSelect').value;

        // 빈 값 방지 - 기본값 사용
        if (!slotValue || slotValue === '') {
            slotValue = editingItem.defaultSlot || '머리#1';
        }
        if (!rotOrderValue || rotOrderValue === '') {
            rotOrderValue = editingItem.defaultRotOrder || 'Y→Z→X';
        }

        var position = {
            slot: slotValue,
            rotOrder: rotOrderValue,
            xPos: getSliderValue('xPos'),
            yPos: getSliderValue('yPos'),
            zPos: getSliderValue('zPos'),
            xRot: getSliderValue('xRot'),
            yRot: getSliderValue('yRot'),
            zRot: getSliderValue('zRot')
        };

        // 디버그 로그
        console.log('[DolphinAdornment] updatePreview: slotIndex=' + editingSlotIndex +
            ', slot=' + position.slot +
            ', rot=(' + position.xRot + ', ' + position.yRot + ', ' + position.zRot + ')' +
            ', pos=(' + position.xPos + ', ' + position.yPos + ', ' + position.zPos + ')');

        postNUI('updatePosition', {
            slotIndex: editingSlotIndex,
            position: position
        });
    }

    function savePosition() {
        if (!editingItem) return;

        var position = {
            slot: document.getElementById('slotSelect').value,
            rotOrder: document.getElementById('rotOrderSelect').value,
            xPos: getSliderValue('xPos'),
            yPos: getSliderValue('yPos'),
            zPos: getSliderValue('zPos'),
            xRot: getSliderValue('xRot'),
            yRot: getSliderValue('yRot'),
            zRot: getSliderValue('zRot')
        };

        postNUI('savePosition', {
            itemName: editingItem.itemName,
            slotIndex: editingSlotIndex,
            position: position
        });

        positions[editingItem.itemName] = position;
        if (editingSlotIndex && equipped[editingSlotIndex - 1]) {
            var eq = equipped[editingSlotIndex - 1];
            eq.slot = position.slot;
            eq.rotOrder = position.rotOrder;
            eq.xPos = position.xPos;
            eq.yPos = position.yPos;
            eq.zPos = position.zPos;
            eq.xRot = position.xRot;
            eq.yRot = position.yRot;
            eq.zRot = position.zRot;
        }

        // 저장했으므로 원래 위치 복원 안함
        originalPosition = null;
        closeEditPanel();
    }

    function resetPosition() {
        if (!editingItem) return;

        populateSlotSelect(editingItem.defaultSlot);
        populateRotOrderSelect(editingItem.defaultRotOrder);
        setSliderValue('xPos', editingItem.defaultPos ? editingItem.defaultPos.x : 0);
        setSliderValue('yPos', editingItem.defaultPos ? editingItem.defaultPos.y : 0);
        setSliderValue('zPos', editingItem.defaultPos ? editingItem.defaultPos.z : 0);
        setSliderValue('xRot', editingItem.defaultRot ? editingItem.defaultRot.x : 0);
        setSliderValue('yRot', editingItem.defaultRot ? editingItem.defaultRot.y : 0);
        setSliderValue('zRot', editingItem.defaultRot ? editingItem.defaultRot.z : 0);

        updatePreview();
        postNUI('resetPosition', { itemName: editingItem.itemName });
    }

    // ========================================
    // 설정 모달
    // ========================================
    function openSettingsModal() {
        settingsModal.classList.add('visible');
    }

    function closeSettingsModal() {
        settingsModal.classList.remove('visible');
    }

    function applySettings() {
        document.getElementById('quickReleaseToggle').checked = settings.quickRelease || false;
        document.getElementById('quickDropToggle').checked = settings.quickDrop || false;
        document.getElementById('removeMotionToggle').checked = settings.removeMotion || false;
    }

    function saveSettings() {
        postNUI('saveSettings', { settings: settings });
    }

    function clearAllEquipped() {
        postNUI('clearAllEquipped', {});
        equipped = [];
        activeEffects = [];
        renderItems();
        updateEquipCount();
        closeSettingsModal();
    }

    function clearAllPositions() {
        postNUI('clearAllPositions', {});
        positions = {};
        closeSettingsModal();
    }

    function clearAllFavorites() {
        postNUI('clearAllFavorites', {});
        favorites = [];
        renderItems();
        closeSettingsModal();
    }

    // ========================================
    // 프리셋(세트) 기능
    // ========================================

    function renderPresets() {
        itemList.innerHTML = '';

        // 상단: 현재 상태 저장 버튼
        var saveBtn = document.createElement('div');
        saveBtn.className = 'preset-save-btn';
        saveBtn.innerHTML = '<span class="preset-save-icon">+</span><span>현재 상태 저장</span>';
        saveBtn.addEventListener('click', openPresetSaveModal);
        itemList.appendChild(saveBtn);

        // 프리셋이 없으면 빈 상태
        if (presets.length === 0) {
            var emptyDiv = document.createElement('div');
            emptyDiv.className = 'empty-message';
            emptyDiv.textContent = '저장된 세트가 없습니다.';
            itemList.appendChild(emptyDiv);
            return;
        }

        // 프리셋 카드 렌더
        presets.forEach(function(preset) {
            var card = createPresetCard(preset);
            itemList.appendChild(card);
        });
    }

    function createPresetCard(preset) {
        var card = document.createElement('div');
        card.className = 'preset-card';

        var propCount = preset.equipped ? preset.equipped.length : 0;
        var effects = preset.effects || [];
        // 기존 포맷 호환
        if (effects && !Array.isArray(effects)) {
            var conv = [];
            if (effects.hand) conv.push({ itemName: effects.hand, type: 'hand_fx' });
            if (effects.foot) conv.push({ itemName: effects.foot, type: 'foot_fx' });
            if (effects.head) conv.push({ itemName: effects.head, type: 'head_fx' });
            effects = conv;
        }
        var effectCount = effects.length;

        var metaText = propCount + '개 치장';
        if (effectCount > 0) {
            metaText += ' · 이펙트 ' + effectCount + '개';
        }

        var html = '<div class="preset-card-info">';
        html += '<div class="preset-card-name">' + escapeHtml(preset.name) + '</div>';
        html += '<div class="preset-card-meta">' + metaText + '</div>';
        html += '</div>';
        html += '<div class="preset-card-actions">';
        html += '<button class="item-btn" data-action="loadPreset">불러오기</button>';
        html += '<button class="item-btn" data-action="deletePreset">삭제</button>';
        html += '</div>';

        card.innerHTML = html;

        card.addEventListener('click', function(e) {
            var btn = e.target.closest('[data-action]');
            if (!btn) return;

            var action = btn.dataset.action;
            if (action === 'loadPreset') {
                loadPreset(preset.id);
            } else if (action === 'deletePreset') {
                deletePreset(preset.id);
            }
        });

        return card;
    }

    function openPresetSaveModal() {
        var modal = document.getElementById('presetSaveModal');
        var nameInput = document.getElementById('presetNameInput');
        var summary = document.getElementById('presetSaveSummary');

        // 현재 상태 요약
        var propCount = equipped.length;
        var effectCount = activeEffects.length;

        var summaryText = '치장 ' + propCount + '개';
        if (effectCount > 0) {
            summaryText += ' / 이펙트 ' + effectCount + '개';
        }
        if (propCount === 0 && effectCount === 0) {
            summaryText = '장착된 치장이 없습니다.';
        }
        summary.textContent = summaryText;

        nameInput.value = '';
        modal.classList.add('visible');

        setTimeout(function() {
            nameInput.focus();
        }, 100);
    }

    function closePresetSaveModal() {
        document.getElementById('presetSaveModal').classList.remove('visible');
    }

    function confirmSavePreset() {
        var nameInput = document.getElementById('presetNameInput');
        var name = nameInput.value.trim();

        if (!name) {
            nameInput.focus();
            return;
        }

        postNUI('savePreset', { name: name }, function(response) {
            if (response && response.success) {
                presets = response.presets;
                closePresetSaveModal();
                renderPresets();
            }
        });
    }

    function loadPreset(presetId) {
        postNUI('loadPreset', { presetId: presetId }, function(response) {
            if (response && response.success) {
                if (response.equipped) {
                    equipped = response.equipped;
                }
                if (response.activeEffects) {
                    var ae = response.activeEffects;
                    // 기존 포맷 호환
                    if (ae && !Array.isArray(ae)) {
                        var conv = [];
                        if (ae.hand) conv.push({ itemName: ae.hand, type: 'hand_fx' });
                        if (ae.foot) conv.push({ itemName: ae.foot, type: 'foot_fx' });
                        if (ae.head) conv.push({ itemName: ae.head, type: 'head_fx' });
                        ae = conv;
                    }
                    activeEffects = ae;
                }
                updateEquipCount();
                renderPresets();
            }
        });
    }

    function deletePreset(presetId) {
        postNUI('deletePreset', { presetId: presetId }, function(response) {
            if (response && response.success) {
                presets = response.presets;
                renderPresets();
            }
        });
    }

    // ========================================
    // NUI 통신
    // ========================================
    function postNUI(action, data, callback) {
        var resourceName = 'DolphinAdornment';
        if (typeof GetParentResourceName === 'function') {
            resourceName = GetParentResourceName();
        }

        fetch('https://' + resourceName + '/' + action, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify(data)
        }).then(function(response) {
            return response.json();
        }).then(function(responseData) {
            if (callback && typeof callback === 'function') {
                callback(responseData);
            }
        }).catch(function(err) {
            console.error('NUI Post Error:', err);
            if (callback && typeof callback === 'function') {
                callback(null);
            }
        });
    }

    // ========================================
    // 시작
    // ========================================
    init();
})();
