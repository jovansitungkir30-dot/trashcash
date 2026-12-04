// TrashCash Data - Sample data untuk demonstrasi
const trashCashData = {
    // User profile data
    currentUser: {
        id: 1,
        name: "Lena",
        location: "Ciseeng, Kab. Bogor",
        avatar: "https://via.placeholder.com/80x80?text=L",
        rating: 4.8,
        totalTransactions: 12,
        totalEarnings: 350000,
        totalWasteSold: 45 // in kg
    },

    // Sample offers data
    offers: [
        {
            id: 1,
            type: 'Kardus',
            weight: 5,
            unit: 'kg',
            price: 'Buka Nego',
            estimatedPrice: 10000,
            location: 'Ciseeng',
            distance: 0.8,
            seller: {
                id: 2,
                name: 'Ibu Sari',
                rating: 4.8,
                avatar: 'https://via.placeholder.com/40x40?text=S'
            },
            images: ['https://via.placeholder.com/300x120?text=Kardus'],
            description: 'Kardus bekas dari online shop, masih bagus dan bersih',
            createdAt: '2024-01-15T10:30:00Z',
            status: 'available'
        },
        {
            id: 2,
            type: 'Botol Plastik',
            weight: 2,
            unit: 'karung',
            price: 'Rp 15.000',
            estimatedPrice: 15000,
            location: 'Parung',
            distance: 1.2,
            seller: {
                id: 3,
                name: 'Pak Budi',
                rating: 4.6,
                avatar: 'https://via.placeholder.com/40x40?text=B'
            },
            images: ['https://via.placeholder.com/300x120?text=Botol+Plastik'],
            description: 'Botol plastik air mineral berbagai ukuran, sudah dicuci',
            createdAt: '2024-01-15T09:15:00Z',
            status: 'available'
        },
        {
            id: 3,
            type: 'Kertas Bekas',
            weight: 3,
            unit: 'kg',
            price: 'Buka Nego',
            estimatedPrice: 6000,
            location: 'Bojonggede',
            distance: 2.1,
            seller: {
                id: 4,
                name: 'Ibu Rina',
                rating: 4.9,
                avatar: 'https://via.placeholder.com/40x40?text=R'
            },
            images: ['https://via.placeholder.com/300x120?text=Kertas+Bekas'],
            description: 'Kertas bekas kantor, buku, dan majalah. Kondisi kering',
            createdAt: '2024-01-15T08:45:00Z',
            status: 'available'
        },
        {
            id: 4,
            type: 'Kaleng Aluminium',
            weight: 1.5,
            unit: 'kg',
            price: 'Rp 12.000',
            estimatedPrice: 12000,
            location: 'Ciseeng',
            distance: 0.5,
            seller: {
                id: 5,
                name: 'Pak Anton',
                rating: 4.7,
                avatar: 'https://via.placeholder.com/40x40?text=A'
            },
            images: ['https://via.placeholder.com/300x120?text=Kaleng'],
            description: 'Kaleng minuman bekas, sudah dipisahkan dari sampah lain',
            createdAt: '2024-01-15T07:20:00Z',
            status: 'available'
        }
    ],

    // Chat conversations
    conversations: [
        {
            id: 1,
            participant: {
                id: 3,
                name: 'Pak Budi',
                rating: 4.6,
                avatar: 'https://via.placeholder.com/40x40?text=B'
            },
            lastMessage: 'Sampahnya masih ada?',
            lastMessageTime: '10:30',
            unreadCount: 2,
            messages: [
                {
                    id: 1,
                    senderId: 3,
                    text: 'Halo! Saya tertarik dengan kardus yang Anda jual. Masih tersedia?',
                    timestamp: '10:15',
                    type: 'received'
                },
                {
                    id: 2,
                    senderId: 1,
                    text: 'Halo! Masih tersedia kok. Kardusnya sekitar 5kg',
                    timestamp: '10:18',
                    type: 'sent'
                },
                {
                    id: 3,
                    senderId: 3,
                    text: 'Harga berapa ya?',
                    timestamp: '10:20',
                    type: 'received'
                },
                {
                    id: 4,
                    senderId: 1,
                    text: 'Buka nego aja. Biasanya kardus harga 2000-2500 per kg. Gimana kalau 10rb total?',
                    timestamp: '10:22',
                    type: 'sent'
                },
                {
                    id: 5,
                    senderId: 3,
                    text: 'Oke deal! Saya bisa ke sana jam 2 siang ini',
                    timestamp: '10:25',
                    type: 'received'
                },
                {
                    id: 6,
                    senderId: 1,
                    text: 'Siap! Alamatnya Jl. Raya Ciseeng No 45. Nanti WA aja kalau sudah sampai',
                    timestamp: '10:28',
                    type: 'sent'
                },
                {
                    id: 7,
                    senderId: 3,
                    text: 'Sampahnya masih ada?',
                    timestamp: '10:30',
                    type: 'received'
                }
            ]
        },
        {
            id: 2,
            participant: {
                id: 2,
                name: 'Ibu Sari',
                rating: 4.8,
                avatar: 'https://via.placeholder.com/40x40?text=S'
            },
            lastMessage: 'Oke, saya ke sana jam 2',
            lastMessageTime: '09:15',
            unreadCount: 0,
            messages: [
                {
                    id: 1,
                    senderId: 2,
                    text: 'Botol plastiknya bersih ya?',
                    timestamp: '09:00',
                    type: 'received'
                },
                {
                    id: 2,
                    senderId: 1,
                    text: 'Iya sudah dicuci semua',
                    timestamp: '09:05',
                    type: 'sent'
                },
                {
                    id: 3,
                    senderId: 2,
                    text: 'Oke, saya ke sana jam 2',
                    timestamp: '09:15',
                    type: 'received'
                }
            ]
        },
        {
            id: 3,
            participant: {
                id: 6,
                name: 'Pengepul Jaya',
                rating: 4.5,
                avatar: 'https://via.placeholder.com/40x40?text=PJ'
            },
            lastMessage: 'Harga bisa nego',
            lastMessageTime: 'Kemarin',
            unreadCount: 0,
            messages: [
                {
                    id: 1,
                    senderId: 6,
                    text: 'Kaleng aluminiumnya berapa kg?',
                    timestamp: 'Kemarin',
                    type: 'received'
                },
                {
                    id: 2,
                    senderId: 1,
                    text: 'Sekitar 1.5 kg',
                    timestamp: 'Kemarin',
                    type: 'sent'
                },
                {
                    id: 3,
                    senderId: 6,
                    text: 'Harga bisa nego',
                    timestamp: 'Kemarin',
                    type: 'received'
                }
            ]
        }
    ],

    // Waste categories with market prices
    wasteCategories: [
        {
            id: 1,
            name: 'Kardus',
            marketPrice: 2500, // per kg
            unit: 'kg',
            icon: '📦',
            description: 'Kardus bekas dalam kondisi baik'
        },
        {
            id: 2,
            name: 'Botol Plastik',
            marketPrice: 3000, // per kg
            unit: 'kg',
            icon: '🍼',
            description: 'Botol plastik PET bersih'
        },
        {
            id: 3,
            name: 'Kertas Bekas',
            marketPrice: 2000, // per kg
            unit: 'kg',
            icon: '📄',
            description: 'Kertas koran, buku, majalah'
        },
        {
            id: 4,
            name: 'Kaleng Aluminium',
            marketPrice: 8000, // per kg
            unit: 'kg',
            icon: '🥫',
            description: 'Kaleng minuman aluminium'
        },
        {
            id: 5,
            name: 'Besi/Logam',
            marketPrice: 5000, // per kg
            unit: 'kg',
            icon: '🔩',
            description: 'Besi tua, logam bekas'
        },
        {
            id: 6,
            name: 'Plastik Campur',
            marketPrice: 2000, // per kg
            unit: 'kg',
            icon: '♻️',
            description: 'Plastik bekas berbagai jenis'
        }
    ],

    // Transaction history
    transactions: [
        {
            id: 1,
            type: 'sale',
            wasteType: 'Kardus',
            weight: 3,
            unit: 'kg',
            finalPrice: 7500,
            buyer: 'Pak Joko',
            date: '2024-01-10',
            status: 'completed',
            rating: 5
        },
        {
            id: 2,
            type: 'sale',
            wasteType: 'Botol Plastik',
            weight: 2,
            unit: 'kg',
            finalPrice: 6000,
            buyer: 'Ibu Siti',
            date: '2024-01-08',
            status: 'completed',
            rating: 4
        },
        {
            id: 3,
            type: 'sale',
            wasteType: 'Kertas Bekas',
            weight: 5,
            unit: 'kg',
            finalPrice: 10000,
            buyer: 'CV Maju',
            date: '2024-01-05',
            status: 'completed',
            rating: 5
        }
    ],

    // Quick reply templates
    quickReplies: [
        'Masih tersedia?',
        'Bisa jemput sekarang?',
        'Harga berapa?',
        'Lokasi dimana?',
        'Sampahnya bersih?',
        'Bisa COD?',
        'Terima kasih',
        'Siap, deal!'
    ],

    // App settings
    settings: {
        notifications: true,
        location: true,
        autoDetectWaste: true,
        preferredRadius: 5, // km
        language: 'id'
    }
};

// Export for use in other files
if (typeof module !== 'undefined' && module.exports) {
    module.exports = trashCashData;
}
