# PO-Asinan Web Order System

Aplikasi web pemesanan makanan (*single-page food order system*) untuk bisnis **PO-Asinan**, lengkap dengan katalog menu, keranjang pesanan, integrasi checkout otomatis via WhatsApp API, serta **Panel Khusus Pemilik Toko (Admin)** yang terkunci dengan kata sandi.

---

## 📁 Struktur File

| File | Keterangan |
| :--- | :--- |
| **`index.html`** | Halaman utama untuk **Konsumen** (tampilan menu 2-kolom, sticky cart, mobile floating bottom bar, dan checkout WhatsApp). |
| **`admin.html`** | Halaman **Panel Pengelola Toko (Admin / Owner)** terkunci kata sandi untuk kelola menu, harga, foto, status buka/tutup order, dan nomor WhatsApp. |
| **`deploy-cloudflare-pages.bat`** | Script 1-klik untuk deploy website statis ke **Cloudflare Pages** (online 24/7 di cloud global CDN gratis). |
| **`deploy-cloudflare-tunnel.bat`** | Script interaktif untuk menjalankan website dari komputer/laptop lokal via **Cloudflare Tunnel** (`trycloudflare.com`). |

---

## 🚀 Fitur Utama

### 1. Tampilan Konsumen (`index.html`)
- **Desain Responsif Desktop & Mobile**:
  - **Desktop**: Layout split 2-kolom (kiri: katalog menu, kanan: keranjang & checkout *sticky*).
  - **Mobile**: Tombol ramah sentuhan, header ringkas, dan **Floating Bottom Bar** yang melayang saat ada pesanan untuk mempermudah checkout.
- **Logo Toko Dinamis**: Menampilkan logo toko custom yang diunggah oleh owner melalui panel admin (atau ikon bawaan jika belum ada logo).
- **Auto-Clear System (Anti Salah Pilih)**:
  - **Kosong Otomatis saat Refresh Web**: Setiap kali konsumen me-refresh (*reload / F5*) halaman web, rincian keranjang selalu kosong otomatis (`0 item`) sehingga tidak pernah ada pesanan sisa yang tertinggal.
  - **Kosong Otomatis saat Pesanan Dikirim**: Begitu tombol *Kirim Pesanan via WA* ditekan, seluruh rincian keranjang dan formulir langsung dikosongkan 100% seketika.
  - **Tombol Kosongkan Cepat 1-Klik**: Tombol `🗑️ Kosongkan` di header keranjang langsung mengosongkan keranjang kapan saja dalam 1 klik.
  - **Hitung Mundur Otomatis (*Live Countdown*)**: Keranjang juga dilengkapi timer otomatis 5 menit (`05:00`) jika didiamkan tanpa aktivitas checkout.
- **Katalog Menu Interaktif**: Kategori (*Semua, Asinan Buah, Asinan Sayur*), foto tajam, harga Rupiah, dan tombol `+ Keranjang`.
- **Integrasi WhatsApp**: Mengonversi isi keranjang dan data pengiriman menjadi format struk rapi dan langsung mengarahkan ke WhatsApp pemilik usaha.
- **Indikator Status Pre-Order**: Menampilkan status buka/tutup secara *real-time*.

### 2. Panel Admin Owner (`admin.html`)
- **Gerbang Keamanan (Auth Gate)**: Dilindungi kata sandi pemilik toko (kata sandi bawaan: `owner123` dan dapat diganti kapan saja di menu pengaturan).
- **Struktur 3 Tab Navigasi Terpisah**:
  - **Tab 1: 📋 Pesanan Masuk (WhatsApp Customer Logging)**:
    - **Pencatatan Otomatis**: Setiap kali konsumen menekan tombol *"Kirim Pesanan via WA"* di website, data pesanan (Kode Order `#ORD-XXXXXX`, nama pemesan, no. WhatsApp, alamat kirim, catatan, rincian menu, dan total harga) otomatis tercatat secara real-time.
    - **4 Kartu Metrik Pesanan**: Rekap status instan (*Menunggu Konfirmasi, Sedang Diproses, Selesai/Terkirim, Total Omzet Penjualan*).
    - **Filter & Pencarian Pintar**: Filter berdasarkan status pesanan atau cari berdasarkan nama, nomor telepon, alamat, maupun kode pesanan.
    - **1-Click WhatsApp Direct Chat**: Tombol hijau *"Hubungi Customer (WA)"* yang langsung membuka chat WhatsApp ke nomor konsumen dengan pesan konfirmasi yang sudah terisi otomatis (nama toko, kode order, rincian menu, total tagihan).
    - **Ubah Status Pesanan**: Selector dropdown untuk memperbarui status (*Menunggu Konfirmasi ⏳, Sedang Diproses 👨‍🍳, Selesai ✅, Dibatalkan ❌*).
    - **Salin Struk & Hapus**: Tombol 1-klik untuk menyalin format struk teks ke clipboard HP/PC dan menghapus riwayat pesanan.
    - **Input Pesanan Manual**: Modal form untuk mencatat pesanan yang masuk lewat telepon biasa, chat langsung, atau pembeli *offline/walk-in*.
  - **Tab 2: 🍽️ Katalog & Analisis Laba**:
    - **Share Link Produk ke Medsos (Khusus Admin)**: Tombol `📤 Share Link` pada setiap menu produk dan tabel rincian laba untuk membagikan tautan langsung menu tertentu ke WhatsApp, Facebook, Twitter, dan Telegram, lengkap dengan generator teks caption promosi siap salin.
    - **Analisis Keuntungan & Laba Bersih**: Kartu metrik margin keuntungan, rata-rata laba per porsi, menu paling menguntungkan, serta tabel rincian modal (HPP) vs harga jual.
    - **Simulator Target Penjualan**: Input target porsi harian dengan tombol preset cepat `10, 25, 50, 100`, tombol `Kosongkan`, serta tombol `🔄 Dari Pesanan Riil` untuk menghitung proyeksi omzet & laba.
    - **Manajemen Menu Produk**: Tambah menu baru, edit harga modal & harga jual (lengkap dengan kalkulator profit live), kompresi foto produk (600px JPEG), ubah deskripsi, dan hapus menu.
  - **Tab 3: ⚙️ Pengaturan Toko**:
    - **Promosi & Bagikan Link Toko ke Medsos**: Panel khusus owner untuk menyalin link toko online, tombol broadcast 1-klik ke status WhatsApp, Facebook, Twitter, Telegram, serta generator teks caption promosi toko siap salin.
    - **Kontrol Buka / Tutup Order**: Tombol toggle instan untuk membuka atau menutup Pre-Order beserta input kustomisasi pesan pengumuman.
    - **Profil Toko & Kontak WhatsApp**: Ganti nama toko dan nomor WhatsApp tujuan pesanan pembeli (otomatis normalisasi format `62...`).
    - **Upload Logo Toko**: Unggah foto logo toko dari HP/komputer dengan pemotongan simetris (*center-crop*) dan kompresi otomatis (256x256 px). Tersedia tombol reset ke logo default.
    - **Keamanan Owner**: Form ganti kata sandi/PIN akses admin.

---

## 🌐 Panduan Upload / Pasang Online (Deployment)

Karena aplikasi ini dibangun murni menggunakan **HTML5, Tailwind CSS via CDN, dan Vanilla JavaScript (Static Web)** tanpa backend rumit, Anda dapat meng-online-kannya secara **100% GRATIS** dalam 2 menit:

### Opsi A: Deploy via Vercel (Paling Cepat & Populer)
1. Buka [vercel.com](https://vercel.com) dan buat akun gratis.
2. Drag & drop folder `PO-makanan` ke dashboard Vercel, atau hubungkan dengan repository GitHub Anda.
3. Klik **Deploy**. Website Anda langsung aktif dengan domain online gratis (contoh: `po-asinan.vercel.app`) dan dapat dipasang domain kustom Anda sendiri (contoh: `poasinan.com`).

### Opsi B: Deploy via Netlify
1. Buka [netlify.com](https://netlify.com) dan login.
2. Tarik (*drag & drop*) folder `PO-makanan` ke area *"Deploy a new site"*.
3. Dalam 5 detik, link online Anda langsung aktif dan siap dibagikan ke pelanggan.

### Opsi C: Deploy via GitHub Pages
1. Buat repository baru di GitHub dan upload file `index.html` serta `admin.html`.
2. Masuk ke **Settings** > **Pages** > pilih branch `main` dan folder `root`.
3. Klik **Save**. Web Anda akan aktif di `https://username.github.io/PO-makanan`.

### Opsi D: Deploy ke Cloudflare Pages (Hosting Permanen 24/7 di Cloud Gratis)
Sangat direkomendasikan agar website selalu aktif di internet tanpa perlu komputer/laptop Anda menyala:
1. **Cara Cepat via Script**:
   - Klik ganda file **`deploy-cloudflare-pages.bat`**.
   - Pilih menu **[1] Deploy ke Cloudflare Pages**.
   - Jika belum login, browser otomatis terbuka untuk klik "Allow/Authorize".
   - Website langsung online di: `https://po-makanan.pages.dev`
2. **Cara via Terminal (Wrangler CLI)**:
   ```bash
   npx wrangler pages deploy . --project-name=po-makanan
   ```

### Opsi E: Deploy Langsung dari Komputer via Cloudflare Tunnel (1-Klik Bat File)
Jika Anda ingin menjalankan toko langsung dari komputer/laptop dan langsung mendapatkan link HTTPS publik tanpa upload ke hosting:
1. **Cara Cepat (1-Klik)**:
   - Cukup klik ganda (double-click) file **`start-tunnel.bat`**.
   - Server web lokal otomatis menyala di port `8080` dan Cloudflare Tunnel langsung memunculkan link publik:
     `https://[nama-acak].trycloudflare.com`
   - Salin link tersebut dan langsung bagikan ke WhatsApp pelanggan!
2. **Cara Lengkap (Menu Interaktif)**:
   - Klik ganda file **`deploy-cloudflare-tunnel.bat`** untuk memilih opsi:
     - **Pilihan 1**: Quick Tunnel (URL gratis instan tanpa login Cloudflare).
     - **Pilihan 2**: Named Tunnel dengan Token Cloudflare Zero Trust (domain pribadi).
     - **Pilihan 3**: Jalankan server lokal saja (`http://localhost:8080`).
     - **Pilihan 5**: Hentikan semua server dan tunnel.
3. **Untuk Menghentikan Server**:
   - Cukup klik ganda file **`stop-tunnel.bat`**.

---

## 💡 Kredensial Default Admin
- **URL Admin**: Buka `admin.html`
- **Kata Sandi Bawaan**: `owner123` *(bisa diubah di menu Pengaturan)*

