# TrashCash MVP Prototype

## Deskripsi
TrashCash adalah aplikasi marketplace sampah yang menghubungkan penjual sampah (rumah tangga) dengan pengepul. Prototype ini dibuat berdasarkan desain UI/UX yang telah dirancang dengan mengikuti sistem desain yang konsisten.

## Fitur Utama

### 🏠 Halaman Beranda
- **Welcome Section**: Sapaan personal untuk pengguna
- **Statistik**: Tampilan transaksi, total cuan, dan rating
- **Tawaran Terbaru**: Daftar tawaran sampah di sekitar
- **Floating Action Button**: Tombol "Jual Sampah" yang mudah diakses

### 📱 Alur Jual Sampah
1. **Ambil Foto**: Interface kamera untuk foto sampah
2. **Input Detail**: Form untuk jenis, berat, dan harga sampah
3. **Pratinjau**: Preview kartu tawaran sebelum publikasi
4. **Publikasi**: Konfirmasi dan notifikasi sukses

### 🔍 Halaman Pencarian
- **Dual View**: Tampilan peta dan daftar
- **Filter**: Pencarian berdasarkan jenis dan jarak
- **Map View**: Peta interaktif dengan pin lokasi
- **List View**: Daftar vertikal dengan kartu tawaran

### 💬 Sistem Chat
- **Daftar Chat**: List percakapan aktif
- **Chat Detail**: Interface percakapan lengkap dengan:
  - Quick replies untuk pesan cepat
  - Banner konfirmasi transaksi
  - Rating dan review setelah transaksi selesai

### 👤 Profil Pengguna
- **Info Personal**: Avatar, nama, lokasi, rating
- **Statistik**: Transaksi, penghasilan, sampah terjual
- **Menu**: Riwayat, ulasan, pengaturan, bantuan

## Teknologi yang Digunakan
- **HTML5**: Struktur aplikasi
- **CSS3**: Styling dengan sistem desain konsisten
- **Vanilla JavaScript**: Logika aplikasi dan interaksi
- **Google Fonts**: Plus Jakarta Sans untuk tipografi
- **SVG Icons**: Ikon vektor untuk performa optimal

## Sistem Desain

### Palet Warna
- **Primary (EcoGreen)**: #27AE60 - Tombol utama, elemen aktif
- **Secondary (CuanYellow)**: #F39C12 - Badge, highlight, rating
- **Neutral**: #FFFFFF, #F2F2F7, #8A8A8E, #1C1C1E
- **System**: #E74C3C (error), #007AFF (info)

### Tipografi
- **Font**: Plus Jakarta Sans
- **Heading 1**: 28px, Bold
- **Heading 2**: 22px, Bold  
- **Body**: 17px, Regular
- **Caption**: 14px, Regular

### Komponen
- **Buttons**: Primary (hijau), Secondary (outline), Tertiary (text only)
- **Cards**: Kartu lapak sampah dengan foto, info, dan penjual
- **Modals**: Pop-up untuk flow jual sampah dan rating
- **Navigation**: Bottom nav dengan 4 item utama

## Cara Menjalankan

1. **Download/Clone** repository ini
2. **Buka** file `index.html` di browser web
3. **Jelajahi** fitur-fitur aplikasi:
   - Klik "Jual Sampah" untuk flow publikasi
   - Navigasi ke "Cari" untuk melihat peta dan daftar
   - Buka "Chat" untuk melihat percakapan
   - Kunjungi "Profil" untuk info pengguna

## File Structure
```
trashcash-prototype/
├── index.html          # Halaman utama
├── chat.html           # Halaman detail chat
├── styles.css          # Stylesheet utama
├── script.js           # JavaScript utama
└── README.md           # Dokumentasi ini
```

## Alur Pengguna Utama

### 1. Penjual (Lena) - Menjual Sampah
1. Buka aplikasi → Lihat beranda
2. Klik "Jual Sampah" → Buka kamera
3. Ambil foto sampah → Isi detail (jenis, berat, harga)
4. Pratinjau tawaran → Publikasikan
5. Terima notifikasi sukses

### 2. Pembeli (Pengepul) - Mencari Sampah
1. Buka tab "Cari" → Lihat peta/daftar tawaran
2. Gunakan filter jika perlu
3. Pilih tawaran menarik → Lihat detail
4. Klik "Hubungi & Nego" → Mulai chat

### 3. Komunikasi & Transaksi
1. Chat dengan quick replies
2. Negosiasi harga dan waktu
3. Bertemu dan transaksi fisik
4. Klik "Tandai Transaksi Selesai"
5. Beri rating dan ulasan

## Fitur Demo
- ✅ Interface responsif mobile-first
- ✅ Flow lengkap jual sampah dengan modal
- ✅ Sistem navigasi bottom nav
- ✅ Tampilan peta dan daftar pencarian
- ✅ Chat interface dengan quick replies
- ✅ Rating dan review system
- ✅ Animasi dan transisi smooth
- ✅ Data sample untuk demonstrasi

## Pengembangan Selanjutnya

### Versi 1.1 (Next Release)
- [ ] Integrasi kamera device sebenarnya
- [ ] Geolocation dan maps API
- [ ] Real-time chat dengan WebSocket
- [ ] Upload foto ke cloud storage
- [ ] Push notifications

### Versi 1.2 (Advanced Features)
- [ ] AI detection untuk jenis sampah
- [ ] Payment gateway integration
- [ ] Advanced filtering dan search
- [ ] Analytics dashboard
- [ ] Multi-language support

### Backend Requirements
- [ ] User authentication & authorization
- [ ] Database design (Users, Offers, Chats, Transactions)
- [ ] REST API untuk semua operasi
- [ ] File upload handling
- [ ] Real-time messaging service

## Kontribusi
Untuk pengembangan lebih lanjut:
1. Fork repository
2. Create feature branch
3. Implement fitur baru
4. Test dengan skenario pengguna
5. Submit pull request

## License
Prototype ini dibuat untuk hackathon/demo purposes.

---
**TrashCash Team** - Mengubah Sampah Jadi Cuan! 🌱💰
