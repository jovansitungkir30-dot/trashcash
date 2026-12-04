// TrashCash JavaScript - Application Logic

// Use data from data.js if available, otherwise fallback to sample data
const sampleOffers = typeof trashCashData !== 'undefined' ? 
    trashCashData.offers.map(offer => ({
        id: offer.id,
        type: offer.type,
        weight: `${offer.weight} ${offer.unit}`,
        price: offer.price,
        location: `${offer.location}, ${offer.distance} km`,
        seller: offer.seller.name,
        rating: `${offer.seller.rating} ⭐`,
        image: offer.images[0]
    })) : [
    {
        id: 1,
        type: 'Kardus',
        weight: '5 kg',
        price: 'Buka Nego',
        location: 'Ciseeng, 0.8 km',
        seller: 'Ibu Sari',
        rating: '4.8 ⭐',
        image: 'https://via.placeholder.com/300x120?text=Kardus'
    },
    {
        id: 2,
        type: 'Botol Plastik',
        weight: '2 karung',
        price: 'Rp 15.000',
        location: 'Parung, 1.2 km',
        seller: 'Pak Budi',
        rating: '4.6 ⭐',
        image: 'https://via.placeholder.com/300x120?text=Botol+Plastik'
    },
    {
        id: 3,
        type: 'Kertas Bekas',
        weight: '3 kg',
        price: 'Buka Nego',
        location: 'Bojonggede, 2.1 km',
        seller: 'Ibu Rina',
        rating: '4.9 ⭐',
        image: 'https://via.placeholder.com/300x120?text=Kertas+Bekas'
    }
];

// Application state
let currentPhoto = null;
let currentOfferData = null;

// DOM Elements
const overlay = document.getElementById('overlay');
const cameraModal = document.getElementById('cameraModal');
const photoPreviewModal = document.getElementById('photoPreviewModal');
const publishPreviewModal = document.getElementById('publishPreviewModal');
const successModal = document.getElementById('successModal');
const sellButton = document.getElementById('sellButton');
const offersGrid = document.getElementById('offersGrid');

// Initialize app
document.addEventListener('DOMContentLoaded', function() {
    loadOffers();
    setupEventListeners();
    enhanceSearchPage();
    initializeEnhancedFeatures();
});

// Setup event listeners
function setupEventListeners() {
    // Sell button
    sellButton.addEventListener('click', openCameraModal);
    
    // Price option buttons
    document.addEventListener('click', function(e) {
        if (e.target.classList.contains('price-option')) {
            handlePriceOptionClick(e.target);
        }
    });
    
    // Close modal when clicking overlay
    overlay.addEventListener('click', closeAllModals);
    
    // Header search button
    document.querySelector('.header-actions .btn-icon').addEventListener('click', () => {
        showSearch();
    });
    
    // Stats cards interactions
    document.addEventListener('click', function(e) {
        if (e.target.closest('.stat-card')) {
            const card = e.target.closest('.stat-card');
            const label = card.querySelector('.stat-label').textContent;
            showStatDetail(label);
        }
    });
    
    // Welcome card interaction
    document.addEventListener('click', function(e) {
        if (e.target.closest('.welcome-card')) {
            showWelcomeDetail();
        }
    });
}

// Load sample offers
function loadOffers() {
    offersGrid.innerHTML = '';
    sampleOffers.forEach(offer => {
        const offerElement = createOfferCard(offer);
        offersGrid.appendChild(offerElement);
    });
}

// Create offer card element
function createOfferCard(offer) {
    const card = document.createElement('div');
    card.className = 'offer-card';
    card.innerHTML = `
        <div class="offer-image">
            📦 ${offer.type}
        </div>
        <div class="offer-content">
            <div class="offer-title">${offer.type}</div>
            <div class="offer-weight">${offer.weight}</div>
            <div class="offer-price">${offer.price}</div>
            <div class="offer-location">📍 ${offer.location}</div>
            <div class="offer-seller">
                <div class="seller-avatar"></div>
                <div class="seller-info">
                    <div class="seller-name">${offer.seller}</div>
                    <div class="seller-rating">${offer.rating}</div>
                </div>
            </div>
        </div>
    `;
    
    card.addEventListener('click', () => showOfferDetail(offer));
    return card;
}

// Modal functions
function showModal(modal) {
    overlay.classList.remove('hidden');
    modal.classList.remove('hidden');
    document.body.style.overflow = 'hidden';
}

function hideModal(modal) {
    overlay.classList.add('hidden');
    modal.classList.add('hidden');
    document.body.style.overflow = 'auto';
}

function closeAllModals() {
    const modals = document.querySelectorAll('.modal');
    modals.forEach(modal => {
        modal.classList.add('hidden');
    });
    overlay.classList.add('hidden');
    document.body.style.overflow = 'auto';
}

// Camera modal functions
function openCameraModal() {
    showModal(cameraModal);
}

function closeCameraModal() {
    hideModal(cameraModal);
}

function takePicture() {
    // Simulate taking a picture
    currentPhoto = 'https://via.placeholder.com/300x200?text=Foto+Kardus';
    closeCameraModal();
    setTimeout(() => {
        showPhotoPreview();
    }, 300);
}

// Photo preview functions
function showPhotoPreview() {
    const previewImage = document.getElementById('previewImage');
    previewImage.src = currentPhoto || 'https://via.placeholder.com/300x200?text=Foto+Sampah';
    showModal(photoPreviewModal);
}

function closePhotoPreview() {
    hideModal(photoPreviewModal);
}

// Price option handling
function handlePriceOptionClick(button) {
    // Remove active class from all price options
    document.querySelectorAll('.price-option').forEach(btn => {
        btn.classList.remove('active');
    });
    
    // Add active class to clicked button
    button.classList.add('active');
    
    // Show/hide custom price input
    const customPriceInput = document.getElementById('customPrice');
    if (button.dataset.price === 'custom') {
        customPriceInput.classList.remove('hidden');
        customPriceInput.focus();
    } else {
        customPriceInput.classList.add('hidden');
    }
}

// Preview and publish functions
function showPreview() {
    // Collect form data
    const trashType = document.getElementById('trashType').value;
    const trashWeight = document.getElementById('trashWeight').value;
    const weightUnit = document.getElementById('weightUnit').value;
    const activePrice = document.querySelector('.price-option.active');
    const customPrice = document.getElementById('customPrice').value;
    
    // Validate form
    if (!trashWeight) {
        alert('Harap masukkan estimasi berat sampah');
        return;
    }
    
    // Determine price display
    let priceDisplay = 'Buka Nego';
    if (activePrice.dataset.price === 'market') {
        priceDisplay = 'Rp 8.000/kg';
    } else if (activePrice.dataset.price === 'custom' && customPrice) {
        priceDisplay = `Rp ${parseInt(customPrice).toLocaleString()}`;
    }
    
    // Store offer data
    currentOfferData = {
        type: trashType,
        weight: `${trashWeight} ${weightUnit}`,
        price: priceDisplay,
        location: 'Ciseeng, Kab. Bogor',
        seller: 'Lena',
        rating: '4.8 ⭐',
        image: currentPhoto
    };
    
    // Generate preview card
    const previewCard = document.getElementById('previewCard');
    previewCard.innerHTML = `
        <div class="offer-image">
            📦 ${currentOfferData.type}
        </div>
        <div class="offer-content">
            <div class="offer-title">${currentOfferData.type}</div>
            <div class="offer-weight">${currentOfferData.weight}</div>
            <div class="offer-price">${currentOfferData.price}</div>
            <div class="offer-location">📍 ${currentOfferData.location}</div>
            <div class="offer-seller">
                <div class="seller-avatar"></div>
                <div class="seller-info">
                    <div class="seller-name">${currentOfferData.seller}</div>
                    <div class="seller-rating">${currentOfferData.rating}</div>
                </div>
            </div>
        </div>
    `;
    
    closePhotoPreview();
    setTimeout(() => {
        showModal(publishPreviewModal);
    }, 300);
}

function closePublishPreview() {
    hideModal(publishPreviewModal);
}

function publishOffer() {
    // Add the new offer to the list
    const newOffer = {
        id: sampleOffers.length + 1,
        ...currentOfferData
    };
    sampleOffers.unshift(newOffer);
    
    // Close preview modal
    closePublishPreview();
    
    // Show success modal
    setTimeout(() => {
        showModal(successModal);
    }, 300);
    
    // Reload offers
    loadOffers();
}

function closeSuccessModal() {
    hideModal(successModal);
    
    // Reset form and data
    currentPhoto = null;
    currentOfferData = null;
    document.getElementById('trashType').value = 'Kardus';
    document.getElementById('trashWeight').value = '';
    document.getElementById('customPrice').value = '';
    document.querySelector('.price-option[data-price="nego"]').classList.add('active');
    document.querySelectorAll('.price-option:not([data-price="nego"])').forEach(btn => {
        btn.classList.remove('active');
    });
    document.getElementById('customPrice').classList.add('hidden');
}

// Offer detail function
function showOfferDetail(offer) {
    const content = `
        <div class="offer-detail-container">
            <div class="offer-detail-image">
                <div class="image-placeholder">📦 ${offer.type}</div>
            </div>
            
            <div class="offer-detail-info">
                <h3>${offer.type}</h3>
                <div class="detail-row">
                    <span class="detail-label">Berat:</span>
                    <span class="detail-value">${offer.weight}</span>
                </div>
                <div class="detail-row">
                    <span class="detail-label">Harga:</span>
                    <span class="detail-value price-tag">${offer.price}</span>
                </div>
                <div class="detail-row">
                    <span class="detail-label">Lokasi:</span>
                    <span class="detail-value">📍 ${offer.location}</span>
                </div>
                <div class="detail-row">
                    <span class="detail-label">Kondisi:</span>
                    <span class="detail-value">Baik, bersih</span>
                </div>
            </div>
            
            <div class="seller-detail">
                <h4>Informasi Penjual</h4>
                <div class="seller-profile">
                    <div class="seller-avatar-large"></div>
                    <div class="seller-info-detail">
                        <div class="seller-name">${offer.seller}</div>
                        <div class="seller-rating">${offer.rating}</div>
                        <div class="seller-stats">12 transaksi berhasil</div>
                    </div>
                </div>
            </div>
            
            <div class="offer-actions">
                <button class="btn-secondary" onclick="addToWishlist('${offer.type}')">💖 Simpan</button>
                <button class="btn-primary" onclick="startChat('${offer.seller}', '${offer.type}')">💬 Hubungi & Nego</button>
            </div>
        </div>
    `;
    
    showInfoModal(`Detail Tawaran: ${offer.type}`, content);
}

// Navigation functions
function showSearch() {
    updateActiveNav(1);
    // Create search page
    const mainContent = document.querySelector('.main-content');
    mainContent.innerHTML = `
        <div class="search-container">
            <div class="search-header">
                <div class="search-bar">
                    <input type="text" placeholder="Cari jenis sampah..." class="search-input">
                    <button class="btn-icon">
                        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <circle cx="11" cy="11" r="8"/>
                            <path d="m21 21-4.35-4.35"/>
                        </svg>
                    </button>
                </div>
                <button class="filter-btn">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                        <polygon points="22,3 2,3 10,12.46 10,19 14,21 14,12.46"/>
                    </svg>
                    Filter
                </button>
            </div>
            
            <div class="view-toggle">
                <button class="view-btn active" onclick="toggleView('map')">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                        <path d="M14.5 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V7.5L14.5 2z"/>
                        <polyline points="14,2 14,8 20,8"/>
                    </svg>
                    Peta
                </button>
                <button class="view-btn" onclick="toggleView('list')">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                        <line x1="8" y1="6" x2="21" y2="6"/>
                        <line x1="8" y1="12" x2="21" y2="12"/>
                        <line x1="8" y1="18" x2="21" y2="18"/>
                        <line x1="3" y1="6" x2="3.01" y2="6"/>
                        <line x1="3" y1="12" x2="3.01" y2="12"/>
                        <line x1="3" y1="18" x2="3.01" y2="18"/>
                    </svg>
                    Daftar
                </button>
            </div>
            
            <div class="map-view" id="mapView">
                <div class="map-placeholder">
                    <svg width="64" height="64" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1">
                        <path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/>
                        <circle cx="12" cy="10" r="3"/>
                    </svg>
                    <h3>Peta Tawaran Sampah</h3>
                    <p>Ditemukan ${sampleOffers.length} tawaran di sekitar Anda</p>
                    <div class="map-pins">
                        ${sampleOffers.map((offer, index) => `
                            <div class="map-pin" style="left: ${30 + index * 20}%; top: ${40 + index * 10}%">
                                <div class="pin-marker">📍</div>
                                <div class="pin-popup">
                                    <strong>${offer.type}</strong><br>
                                    ${offer.weight} - ${offer.price}
                                </div>
                            </div>
                        `).join('')}
                    </div>
                </div>
            </div>
            
            <div class="list-view hidden" id="listView">
                <div class="offers-grid">
                    ${sampleOffers.map(offer => `
                        <div class="offer-card" onclick="showOfferDetail(${JSON.stringify(offer).replace(/"/g, '&quot;')})">
                            <div class="offer-image">📦 ${offer.type}</div>
                            <div class="offer-content">
                                <div class="offer-title">${offer.type}</div>
                                <div class="offer-weight">${offer.weight}</div>
                                <div class="offer-price">${offer.price}</div>
                                <div class="offer-location">📍 ${offer.location}</div>
                                <div class="offer-seller">
                                    <div class="seller-avatar"></div>
                                    <div class="seller-info">
                                        <div class="seller-name">${offer.seller}</div>
                                        <div class="seller-rating">${offer.rating}</div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    `).join('')}
                </div>
            </div>
        </div>
    `;
    
    // Add CSS for search page
    addSearchPageStyles();
    
    // Update header
    document.querySelector('.header-title').textContent = 'Cari Sampah';
}

function showChat() {
    updateActiveNav(2);
    const mainContent = document.querySelector('.main-content');
    
    // Get conversations from data
    const conversations = typeof trashCashData !== 'undefined' ? trashCashData.conversations : [
        {
            participant: { name: 'Pak Budi', rating: 4.6 },
            lastMessage: 'Sampahnya masih ada?',
            lastMessageTime: '10:30',
            unreadCount: 2
        },
        {
            participant: { name: 'Ibu Sari', rating: 4.8 },
            lastMessage: 'Oke, saya ke sana jam 2',
            lastMessageTime: '09:15',
            unreadCount: 0
        },
        {
            participant: { name: 'Pengepul Jaya', rating: 4.5 },
            lastMessage: 'Harga bisa nego',
            lastMessageTime: 'Kemarin',
            unreadCount: 0
        }
    ];
    
    mainContent.innerHTML = `
        <div class="chat-container">
            <div class="chat-list">
                ${conversations.map(conv => `
                    <div class="chat-item" onclick="openChatDetail('${conv.participant.name}')">
                        <div class="chat-avatar"></div>
                        <div class="chat-info">
                            <div class="chat-name">${conv.participant.name}</div>
                            <div class="chat-last-message">${conv.lastMessage}</div>
                            <div class="chat-time">${conv.lastMessageTime}</div>
                        </div>
                        ${conv.unreadCount > 0 ? `<div class="chat-badge">${conv.unreadCount}</div>` : ''}
                    </div>
                `).join('')}
            </div>
            <div class="empty-state">
                <svg width="64" height="64" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1">
                    <path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"/>
                </svg>
                <h3>Mulai Percakapan</h3>
                <p>Chat dengan pembeli atau penjual untuk negosiasi harga</p>
            </div>
        </div>
    `;
    
    addChatPageStyles();
    document.querySelector('.header-title').textContent = 'Chat';
}

function openChatDetail(contactName) {
    alert(`Membuka chat dengan ${contactName}.\n\nUntuk demo lengkap, buka file chat.html`);
}

function showProfile() {
    updateActiveNav(3);
    const mainContent = document.querySelector('.main-content');
    mainContent.innerHTML = `
        <div class="profile-container">
            <div class="profile-header">
                <div class="profile-avatar"></div>
                <div class="profile-info">
                    <h2>Lena</h2>
                    <p>Ciseeng, Kab. Bogor</p>
                    <div class="profile-rating">
                        <span class="rating-stars">⭐⭐⭐⭐⭐</span>
                        <span class="rating-text">4.8 (12 ulasan)</span>
                    </div>
                </div>
                <button class="btn-secondary" onclick="editProfile()">Edit Profil</button>
            </div>
            
            <div class="profile-stats">
                <div class="stat-item">
                    <span class="stat-number">12</span>
                    <span class="stat-label">Transaksi</span>
                </div>
                <div class="stat-item">
                    <span class="stat-number">350K</span>
                    <span class="stat-label">Total Cuan</span>
                </div>
                <div class="stat-item">
                    <span class="stat-number">45kg</span>
                    <span class="stat-label">Sampah Terjual</span>
                </div>
            </div>
            
            <div class="profile-menu">
                <div class="menu-item" onclick="showTransactionHistory()">
                    <div class="menu-icon">📊</div>
                    <div class="menu-text">Riwayat Transaksi</div>
                    <div class="menu-arrow">›</div>
                </div>
                <div class="menu-item" onclick="showRatingsReviews()">
                    <div class="menu-icon">⭐</div>
                    <div class="menu-text">Ulasan & Rating</div>
                    <div class="menu-arrow">›</div>
                </div>
                <div class="menu-item" onclick="showEarnings()">
                    <div class="menu-icon">💰</div>
                    <div class="menu-text">Penghasilan</div>
                    <div class="menu-arrow">›</div>
                </div>
                <div class="menu-item" onclick="showSettings()">
                    <div class="menu-icon">⚙️</div>
                    <div class="menu-text">Pengaturan</div>
                    <div class="menu-arrow">›</div>
                </div>
                <div class="menu-item" onclick="showHelp()">
                    <div class="menu-icon">❓</div>
                    <div class="menu-text">Bantuan</div>
                    <div class="menu-arrow">›</div>
                </div>
            </div>
        </div>
    `;
    
    addProfilePageStyles();
    document.querySelector('.header-title').textContent = 'Profil';
}

function updateActiveNav(index) {
    document.querySelectorAll('.nav-item').forEach((item, i) => {
        if (i === index) {
            item.classList.add('active');
        } else {
            item.classList.remove('active');
        }
    });
}

function toggleView(viewType) {
    const mapView = document.getElementById('mapView');
    const listView = document.getElementById('listView');
    const viewBtns = document.querySelectorAll('.view-btn');
    
    viewBtns.forEach(btn => btn.classList.remove('active'));
    
    if (viewType === 'map') {
        mapView.classList.remove('hidden');
        listView.classList.add('hidden');
        document.querySelector('.view-btn[onclick="toggleView(\'map\')"]').classList.add('active');
    } else {
        mapView.classList.add('hidden');
        listView.classList.remove('hidden');
        document.querySelector('.view-btn[onclick="toggleView(\'list\')"]').classList.add('active');
    }
}

// Dynamic CSS addition functions
function addSearchPageStyles() {
    const style = document.createElement('style');
    style.textContent = `
        .search-container { margin-top: -16px; }
        .search-header { margin-bottom: 24px; }
        .search-bar { display: flex; align-items: center; gap: 12px; margin-bottom: 16px; }
        .search-input { flex: 1; padding: 12px 16px; border: 1px solid var(--neutral-gray-light); border-radius: 12px; font-size: 16px; }
        .filter-btn { display: flex; align-items: center; gap: 8px; padding: 12px 16px; border: 1px solid var(--eco-green); color: var(--eco-green); background: none; border-radius: 12px; cursor: pointer; }
        .view-toggle { display: flex; gap: 8px; margin-bottom: 24px; }
        .view-btn { flex: 1; display: flex; align-items: center; justify-content: center; gap: 8px; padding: 12px; border: 1px solid var(--neutral-gray-light); background: white; border-radius: 12px; cursor: pointer; }
        .view-btn.active { background: var(--eco-green); color: white; border-color: var(--eco-green); }
        .map-view { background: var(--neutral-gray-light); border-radius: 16px; padding: 32px; text-align: center; min-height: 400px; position: relative; }
        .map-placeholder h3 { margin: 16px 0 8px; }
        .map-placeholder p { color: var(--neutral-gray-medium); }
        .map-pins { position: absolute; top: 0; left: 0; right: 0; bottom: 0; }
        .map-pin { position: absolute; cursor: pointer; }
        .pin-marker { font-size: 20px; }
        .pin-popup { position: absolute; bottom: 100%; left: 50%; transform: translateX(-50%); background: white; padding: 8px; border-radius: 8px; box-shadow: var(--shadow-sm); font-size: 12px; white-space: nowrap; opacity: 0; transition: opacity 0.2s; }
        .map-pin:hover .pin-popup { opacity: 1; }
    `;
    document.head.appendChild(style);
}

function addChatPageStyles() {
    const style = document.createElement('style');
    style.textContent = `
        .chat-container { margin-top: -16px; }
        .chat-list { margin-bottom: 32px; }
        .chat-item { display: flex; align-items: center; gap: 12px; padding: 16px; border-bottom: 1px solid var(--neutral-gray-light); cursor: pointer; }
        .chat-item:hover { background: var(--neutral-gray-light); }
        .chat-avatar { width: 48px; height: 48px; border-radius: 50%; background: var(--neutral-gray-light); }
        .chat-info { flex: 1; }
        .chat-name { font-weight: 600; margin-bottom: 4px; }
        .chat-last-message { color: var(--neutral-gray-medium); font-size: 14px; }
        .chat-time { font-size: 12px; color: var(--neutral-gray-medium); }
        .chat-badge { background: var(--eco-green); color: white; border-radius: 50%; width: 20px; height: 20px; display: flex; align-items: center; justify-content: center; font-size: 12px; font-weight: 600; }
        .empty-state { text-align: center; padding: 32px; }
        .empty-state h3 { margin: 16px 0 8px; }
        .empty-state p { color: var(--neutral-gray-medium); }
    `;
    document.head.appendChild(style);
}

function addProfilePageStyles() {
    const style = document.createElement('style');
    style.textContent = `
        .profile-container { margin-top: -16px; }
        .profile-header { display: flex; flex-direction: column; align-items: center; text-align: center; padding: 24px; background: linear-gradient(135deg, var(--eco-green), #2ECC71); color: white; border-radius: 16px; margin-bottom: 24px; }
        .profile-avatar { width: 80px; height: 80px; border-radius: 50%; background: rgba(255,255,255,0.3); margin-bottom: 16px; }
        .profile-info h2 { margin-bottom: 4px; }
        .profile-info p { opacity: 0.9; margin-bottom: 8px; }
        .profile-rating { margin-bottom: 16px; }
        .rating-stars { margin-right: 8px; }
        .profile-stats { display: grid; grid-template-columns: repeat(3, 1fr); gap: 16px; margin-bottom: 24px; }
        .stat-item { text-align: center; padding: 16px; background: white; border: 1px solid var(--neutral-gray-light); border-radius: 12px; }
        .stat-number { display: block; font-size: 20px; font-weight: 700; color: var(--eco-green); }
        .stat-label { font-size: 14px; color: var(--neutral-gray-medium); }
        .profile-menu { background: white; border-radius: 16px; }
        .menu-item { display: flex; align-items: center; gap: 16px; padding: 16px; border-bottom: 1px solid var(--neutral-gray-light); cursor: pointer; }
        .menu-item:last-child { border-bottom: none; }
        .menu-item:hover { background: var(--neutral-gray-light); }
        .menu-icon { font-size: 20px; }
        .menu-text { flex: 1; font-weight: 500; }
        .menu-arrow { color: var(--neutral-gray-medium); font-size: 20px; }
    `;
    document.head.appendChild(style);
}

// Reset to home
function showHome() {
    updateActiveNav(0);
    location.reload();
}

// New interactive functions for buttons and cards
function showStatDetail(statType) {
    let title, content;
    
    switch(statType) {
        case 'Transaksi':
            title = 'Riwayat Transaksi';
            content = `
                <div class="transaction-list">
                    <div class="transaction-item">
                        <div class="transaction-icon">📦</div>
                        <div class="transaction-info">
                            <h4>Kardus - 3 kg</h4>
                            <p>Dijual ke Pak Joko • 10 Jan 2024</p>
                            <span class="transaction-amount">+Rp 7.500</span>
                        </div>
                        <div class="transaction-status success">Selesai</div>
                    </div>
                    <div class="transaction-item">
                        <div class="transaction-icon">🍼</div>
                        <div class="transaction-info">
                            <h4>Botol Plastik - 2 kg</h4>
                            <p>Dijual ke Ibu Siti • 8 Jan 2024</p>
                            <span class="transaction-amount">+Rp 6.000</span>
                        </div>
                        <div class="transaction-status success">Selesai</div>
                    </div>
                    <div class="transaction-item">
                        <div class="transaction-icon">📄</div>
                        <div class="transaction-info">
                            <h4>Kertas Bekas - 5 kg</h4>
                            <p>Dijual ke CV Maju • 5 Jan 2024</p>
                            <span class="transaction-amount">+Rp 10.000</span>
                        </div>
                        <div class="transaction-status success">Selesai</div>
                    </div>
                </div>
            `;
            break;
        case 'Total Cuan':
            title = 'Rincian Penghasilan';
            content = `
                <div class="earnings-breakdown">
                    <div class="earnings-item">
                        <span class="earnings-period">Bulan ini</span>
                        <span class="earnings-amount">Rp 85.000</span>
                    </div>
                    <div class="earnings-item">
                        <span class="earnings-period">Bulan lalu</span>
                        <span class="earnings-amount">Rp 125.000</span>
                    </div>
                    <div class="earnings-item">
                        <span class="earnings-period">3 bulan terakhir</span>
                        <span class="earnings-amount">Rp 350.000</span>
                    </div>
                    <div class="earnings-chart">
                        <div class="chart-bar" style="height: 60%">Jan</div>
                        <div class="chart-bar" style="height: 80%">Feb</div>
                        <div class="chart-bar" style="height: 45%">Mar</div>
                        <div class="chart-bar" style="height: 90%">Apr</div>
                        <div class="chart-bar" style="height: 70%">Mei</div>
                        <div class="chart-bar" style="height: 65%">Jun</div>
                    </div>
                </div>
            `;
            break;
        case 'Rating':
            title = 'Rating & Ulasan';
            content = `
                <div class="rating-breakdown">
                    <div class="rating-overview">
                        <div class="rating-score">4.8</div>
                        <div class="rating-stars">⭐⭐⭐⭐⭐</div>
                        <div class="rating-count">Dari 12 ulasan</div>
                    </div>
                    <div class="reviews-list">
                        <div class="review-item">
                            <div class="review-header">
                                <strong>Pak Joko</strong>
                                <span class="review-rating">⭐⭐⭐⭐⭐</span>
                            </div>
                            <p>"Sampahnya rapi dan bersih. Penjual ramah!"</p>
                            <small>10 Jan 2024</small>
                        </div>
                        <div class="review-item">
                            <div class="review-header">
                                <strong>Ibu Siti</strong>
                                <span class="review-rating">⭐⭐⭐⭐</span>
                            </div>
                            <p>"Botol plastiknya sudah dicuci bersih. Recommended!"</p>
                            <small>8 Jan 2024</small>
                        </div>
                    </div>
                </div>
            `;
            break;
        default:
            title = 'Detail Statistik';
            content = '<p>Informasi detail akan ditampilkan di sini</p>';
    }
    
    showInfoModal(title, content);
}

function showWelcomeDetail() {
    const tips = [
        "💡 Foto sampah dengan pencahayaan yang baik",
        "🧹 Bersihkan sampah sebelum difoto",
        "📏 Pisahkan sampah berdasarkan jenisnya",
        "💰 Cek harga pasar untuk negosiasi terbaik",
        "⭐ Jaga rating dengan memberikan pelayanan terbaik"
    ];
    
    const content = `
        <div class="tips-container">
            <h4>Tips Sukses di TrashCash:</h4>
            <ul class="tips-list">
                ${tips.map(tip => `<li>${tip}</li>`).join('')}
            </ul>
            <div class="achievement-badge">
                <div class="badge-icon">🏆</div>
                <div class="badge-text">
                    <strong>Penjual Terpercaya</strong>
                    <p>Anda telah menyelesaikan 12 transaksi!</p>
                </div>
            </div>
        </div>
    `;
    
    showInfoModal('Selamat Datang, Lena! 👋', content);
}

function showInfoModal(title, content) {
    const modal = document.createElement('div');
    modal.className = 'modal';
    modal.innerHTML = `
        <div class="modal-content">
            <div class="modal-header">
                <button class="btn-icon" onclick="this.closest('.modal').remove(); hideOverlay()">
                    <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                        <line x1="18" y1="6" x2="6" y2="18"/>
                        <line x1="6" y1="6" x2="18" y2="18"/>
                    </svg>
                </button>
                <h3>${title}</h3>
            </div>
            <div class="modal-body" style="padding: 20px;">
                ${content}
            </div>
        </div>
    `;
    
    document.body.appendChild(modal);
    overlay.classList.remove('hidden');
    modal.classList.add('fade-in');
}

function hideOverlay() {
    overlay.classList.add('hidden');
}

// Make "Lihat Semua" button work
function showAllOffers() {
    const allOffers = [...sampleOffers, ...generateMoreOffers()];
    
    const content = `
        <div class="all-offers-container">
            <div class="offers-grid">
                ${allOffers.map(offer => `
                    <div class="offer-card" onclick="showOfferDetail(${JSON.stringify(offer).replace(/"/g, '&quot;')})">
                        <div class="offer-image">📦 ${offer.type}</div>
                        <div class="offer-content">
                            <div class="offer-title">${offer.type}</div>
                            <div class="offer-weight">${offer.weight}</div>
                            <div class="offer-price">${offer.price}</div>
                            <div class="offer-location">📍 ${offer.location}</div>
                            <div class="offer-seller">
                                <div class="seller-avatar"></div>
                                <div class="seller-info">
                                    <div class="seller-name">${offer.seller}</div>
                                    <div class="seller-rating">${offer.rating}</div>
                                </div>
                            </div>
                        </div>
                    </div>
                `).join('')}
            </div>
        </div>
    `;
    
    showInfoModal('Semua Tawaran Sampah', content);
}

function generateMoreOffers() {
    return [
        {
            id: 5,
            type: 'Besi Tua',
            weight: '2 kg',
            price: 'Rp 10.000',
            location: 'Depok, 3.2 km',
            seller: 'Pak Hasan',
            rating: '4.5 ⭐'
        },
        {
            id: 6,
            type: 'Botol Kaca',
            weight: '1.5 kg',
            price: 'Buka Nego',
            location: 'Citayam, 2.8 km',
            seller: 'Ibu Maya',
            rating: '4.7 ⭐'
        },
        {
            id: 7,
            type: 'Elektronik Bekas',
            weight: '3 kg',
            price: 'Rp 25.000',
            location: 'Cibinong, 4.1 km',
            seller: 'Toko Elektronik',
            rating: '4.9 ⭐'
        }
    ];
}

// Additional interactive functions
function addToWishlist(itemType) {
    showToast(`${itemType} ditambahkan ke wishlist! ❤️`);
}

function startChat(sellerName, itemType) {
    showToast(`Memulai chat dengan ${sellerName} tentang ${itemType}...`);
    setTimeout(() => {
        window.open('chat.html', '_blank');
    }, 1500);
}

function showToast(message) {
    const toast = document.createElement('div');
    toast.className = 'toast';
    toast.innerHTML = `
        <div class="toast-content">
            ${message}
        </div>
    `;
    
    document.body.appendChild(toast);
    
    setTimeout(() => {
        toast.classList.add('show');
    }, 100);
    
    setTimeout(() => {
        toast.classList.remove('show');
        setTimeout(() => {
            document.body.removeChild(toast);
        }, 300);
    }, 3000);
}

// Enhanced search functionality
function performSearch(query) {
    const filteredOffers = sampleOffers.filter(offer => 
        offer.type.toLowerCase().includes(query.toLowerCase()) ||
        offer.location.toLowerCase().includes(query.toLowerCase())
    );
    
    return filteredOffers;
}

// Enhanced search page with working filters
function enhanceSearchPage() {
    // Add filter functionality to search page
    document.addEventListener('click', function(e) {
        if (e.target.classList.contains('filter-btn') && e.target.textContent === 'Filter') {
            showFilterModal();
        }
    });
    
    // Setup search input when page loads
    setupSearchInput();
}

// Add search input functionality  
function setupSearchInput() {
    document.addEventListener('input', function(e) {
        if (e.target.classList.contains('search-input')) {
            const query = e.target.value.trim();
            if (query.length >= 2) {
                const results = performSearch(query);
                updateSearchResults(results);
                showToast(`Ditemukan ${results.length} hasil untuk "${query}"`);
            } else if (query.length === 0) {
                const allOffers = [...sampleOffers, ...generateMoreOffers()];
                updateSearchResults(allOffers);
            }
        }
    });
}

// Enhanced filter functions
function applyFilters(filters) {
    let filtered = [...sampleOffers, ...generateMoreOffers()];
    
    if (filters.type && filters.type !== 'all') {
        filtered = filtered.filter(offer => 
            offer.type.toLowerCase().includes(filters.type.toLowerCase())
        );
    }
    
    if (filters.maxDistance) {
        filtered = filtered.filter(offer => {
            const distance = parseFloat(offer.location.match(/(\d+\.?\d*)/)?.[1] || '0');
            return distance <= filters.maxDistance;
        });
    }
    
    if (filters.priceRange) {
        if (filters.priceRange === 'nego') {
            filtered = filtered.filter(offer => 
                offer.price.toLowerCase().includes('nego')
            );
        } else if (filters.priceRange === 'fixed') {
            filtered = filtered.filter(offer => 
                offer.price.toLowerCase().includes('rp')
            );
        }
    }
    
    return filtered;
}

// Transaction filter functionality
function filterTransactions(type) {
    // Update active filter button
    document.querySelectorAll('.transaction-filters .filter-btn').forEach(btn => {
        btn.classList.remove('active');
    });
    event.target.classList.add('active');
    
    // Show toast for feedback
    switch(type) {
        case 'all':
            showToast('Menampilkan semua transaksi');
            break;
        case 'completed':
            showToast('Menampilkan transaksi selesai');
            break;
        case 'pending':
            showToast('Menampilkan transaksi dalam proses');
            break;
    }
}

// Enhanced camera functionality with gallery and flash
function setupCameraControls() {
    document.addEventListener('click', function(e) {
        // Gallery button
        if (e.target.textContent === 'Galeri') {
            showToast('Membuka galeri foto...');
            setTimeout(() => {
                // Simulate choosing from gallery
                currentPhoto = 'https://via.placeholder.com/300x200?text=Foto+dari+Galeri';
                closeCameraModal();
                setTimeout(() => {
                    showPhotoPreview();
                }, 300);
            }, 1000);
        }
        
        // Flash button
        if (e.target.textContent === 'Flash') {
            const isFlashOn = e.target.dataset.flashOn === 'true';
            e.target.dataset.flashOn = !isFlashOn;
            e.target.textContent = !isFlashOn ? 'Flash On' : 'Flash';
            showToast(!isFlashOn ? 'Flash dinyalakan' : 'Flash dimatikan');
        }
    });
}

// Enhanced weight and price calculations
function calculateEstimatedPrice() {
    const trashType = document.getElementById('trashType').value;
    const weight = parseFloat(document.getElementById('trashWeight').value) || 0;
    const unit = document.getElementById('weightUnit').value;
    
    // Price per kg for different trash types
    const pricePerKg = {
        'Kardus': 2500,
        'Botol Plastik': 3000,
        'Kertas Bekas': 2000,
        'Kaleng': 5000,
        'Besi Tua': 8000,
        'Botol Kaca': 1500
    };
    
    const basePrice = pricePerKg[trashType] || 2000;
    let totalWeight = weight;
    
    // Convert karung to kg (assuming 1 karung = 5kg average)
    if (unit === 'karung') {
        totalWeight = weight * 5;
    }
    
    const estimatedPrice = Math.round(totalWeight * basePrice);
    
    if (weight > 0) {
        showToast(`💡 Estimasi harga: Rp ${estimatedPrice.toLocaleString()}`);
    }
}

// Auto-calculate price when weight changes
function setupPriceCalculation() {
    document.addEventListener('input', function(e) {
        if (e.target.id === 'trashWeight' || e.target.id === 'weightUnit') {
            calculateEstimatedPrice();
        }
    });
}

// Enhanced map pin interactions
function setupMapInteractions() {
    document.addEventListener('click', function(e) {
        if (e.target.classList.contains('map-pin') || e.target.closest('.map-pin')) {
            const pin = e.target.closest('.map-pin') || e.target;
            const popup = pin.querySelector('.pin-popup');
            if (popup) {
                // Show offer detail from map pin
                const titleElement = popup.querySelector('strong');
                if (titleElement) {
                    const offerType = titleElement.textContent;
                    const offer = sampleOffers.find(o => o.type === offerType);
                    if (offer) {
                        showOfferDetail(offer);
                    }
                }
            }
        }
    });
}

// Enhanced navigation with proper page state
function setupNavigationState() {
    const navItems = document.querySelectorAll('.nav-item');
    navItems.forEach((item, index) => {
        item.addEventListener('click', () => {
            // Remove active from all
            navItems.forEach(nav => nav.classList.remove('active'));
            // Add active to clicked
            item.classList.add('active');
            
            // Update page content based on navigation
            switch(index) {
                case 0: // Home
                    showHome();
                    break;
                case 1: // Search
                    showSearch();
                    break;
                case 2: // Chat
                    showChat();
                    break;
                case 3: // Profile
                    showProfile();
                    break;
            }
        });
    });
}

// Loading states for better UX
function showLoadingState(element, text = 'Memuat...') {
    const originalContent = element.innerHTML;
    element.innerHTML = `
        <div class="loading-spinner">
            <div class="spinner"></div>
            <span>${text}</span>
        </div>
    `;
    
    // Return function to restore original content
    return () => {
        element.innerHTML = originalContent;
    };
}

// Chat functionality enhancement
function enhanceChatFeatures() {
    // Add typing indicator
    window.showTypingIndicator = function(contactName) {
        showToast(`${contactName} sedang mengetik...`);
    };
    
    // Add online status
    window.showOnlineStatus = function(contactName, isOnline) {
        const status = isOnline ? 'Online' : 'Terakhir dilihat 5 menit lalu';
        showToast(`${contactName}: ${status}`);
    };
}

// AI Detection simulation
function simulateAIDetection() {
    const trashTypes = [
        'Kardus', 'Botol Plastik', 'Kertas Bekas', 
        'Kaleng', 'Besi Tua', 'Botol Kaca'
    ];
    
    // Simulate AI processing
    showToast('🤖 AI sedang menganalisis foto...');
    
    setTimeout(() => {
        const detectedType = trashTypes[Math.floor(Math.random() * trashTypes.length)];
        const confidence = Math.floor(Math.random() * 20) + 80; // 80-100%
        
        document.getElementById('trashType').value = detectedType;
        showToast(`✅ Terdeteksi: ${detectedType} (${confidence}% yakin)`);
        
        // Auto-suggest weight based on type
        const suggestedWeight = Math.floor(Math.random() * 5) + 1;
        document.getElementById('trashWeight').placeholder = `Saran: ${suggestedWeight} kg`;
    }, 2000);
}

// Location detection simulation
function simulateLocationDetection() {
    const locations = [
        'Ciseeng, Kab. Bogor',
        'Parung, Kab. Bogor', 
        'Bojonggede, Kab. Bogor',
        'Depok, Kota Depok',
        'Citayam, Kab. Bogor'
    ];
    
    showToast('📍 Mendeteksi lokasi...');
    
    setTimeout(() => {
        const detectedLocation = locations[Math.floor(Math.random() * locations.length)];
        showToast(`📍 Lokasi: ${detectedLocation}`);
    }, 1500);
}

// Initialize all enhanced features
function initializeEnhancedFeatures() {
    setupPriceCalculation();
    setupCameraControls();
    setupMapInteractions();
    setupNavigationState();
    enhanceChatFeatures();
    
    // Add click handlers for AI and location simulation
    document.addEventListener('click', function(e) {
        if (e.target.closest('.fab')) {
            simulateLocationDetection();
        }
    });
    
    // Trigger AI detection when photo is taken
    const originalTakePicture = window.takePicture;
    window.takePicture = function() {
        originalTakePicture();
        setTimeout(() => {
            simulateAIDetection();
        }, 1000);
    };
}
