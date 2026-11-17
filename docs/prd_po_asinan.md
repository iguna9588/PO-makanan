# Product Requirements Document (PRD)

**Nama Proyek:** PO-Asinan Web Order System  
**Platform:** Web Application (Mobile-Responsive)  
**Versi:** 1.0  

---

## 1. Ringkasan Eksekutif (Executive Summary)
PO-Asinan membutuhkan sebuah platform pemesanan makanan berbasis web (single-page application) yang memungkinkan pelanggan untuk melihat menu, memilih pesanan, dan melakukan *checkout*. Sistem ini tidak memerlukan *backend* atau *database* kompleks. Transaksi diselesaikan dengan mengirimkan detail keranjang belanja dan informasi pengiriman pelanggan secara otomatis ke WhatsApp pemilik usaha menggunakan format pesan terstruktur.

## 2. Tujuan Proyek (Goals)
* Mempermudah pelanggan dalam melihat katalog produk dan melakukan pemesanan tanpa perlu mengunduh aplikasi tambahan.
* Mengurangi kesalahan pencatatan manual (*human error*) bagi pemilik usaha karena format pesanan sudah diotomatisasi oleh sistem.
* Mempercepat proses transaksi melalui aplikasi pengiriman pesan yang sudah familier (WhatsApp).

## 3. Target Pengguna (User Personas)
* **Pelanggan (Customer):** Orang yang ingin memesan asinan secara online dengan proses yang cepat, antarmuka yang mudah dipahami, dan konfirmasi langsung ke nomor WhatsApp penjual.
* **Pemilik Usaha (Owner):** Pihak yang menerima, mengonfirmasi stok, dan memproses pesanan langsung dari obrolan WhatsApp mereka tanpa perlu login ke sistem admin yang rumit.

## 4. Alur Pengguna (User Flow)
1. **Landing & Browse:** Pelanggan membuka tautan web PO-Asinan dan melihat daftar menu beserta harganya.
2. **Add to Cart:** Pelanggan menambahkan item ke dalam keranjang belanja.
3. **Cart Review:** Pelanggan menekan ikon keranjang, melihat ringkasan pesanan, dan memodifikasi jumlah item (tambah/kurang/hapus) jika diperlukan. Sistem secara otomatis menghitung total harga.
4. **Checkout Form:** Pelanggan mengisi data pengiriman (Nama, No. WhatsApp, Alamat Lengkap, dan Catatan Tambahan).
5. **WhatsApp Redirection:** Pelanggan menekan tombol "Kirim Pesanan". Web akan merangkum data pesanan dan form, mengubahnya menjadi URL WhatsApp API, lalu mengarahkan pelanggan ke aplikasi WhatsApp dengan draf pesan otomatis.
6. **Order Confirmation:** Owner PO-Asinan menerima pesan WhatsApp, mengecek pesanan, dan melanjutkan percakapan untuk konfirmasi ongkos kirim serta metode pembayaran.

## 5. Kebutuhan Fitur Utama (Functional Requirements)

### 5.1 Katalog Produk
* Menampilkan daftar menu (Grid layout).
* Elemen setiap menu: Foto produk, Nama Produk, Harga, dan Tombol "Tambah ke Keranjang".
* **Data Source:** *Hardcoded* JSON/Array di *frontend* (mudah diperbarui secara manual).

### 5.2 Keranjang Belanja (Cart)
* Indikator (Badge) jumlah item pada ikon keranjang di header.
* Sidebar / Modal keranjang yang menampilkan rincian item (nama, harga satuan, subtotal).
* Fungsi kontrol kuantitas: Tombol `+` (tambah) dan `-` (kurang/hapus jika mencapai 0).
* Total kalkulasi harga ter-update secara *real-time*.

### 5.3 Formulir Checkout
* Input Nama Lengkap (Wajib).
* Input Nomor WhatsApp Pembeli (Wajib).
* Input Alamat Pengiriman (Wajib).
* Input Catatan Tambahan (Opsional).

### 5.4 WhatsApp Order Generator (Core Logic)
* Fungsi untuk mengonversi array keranjang dan data form menjadi format *String* (Teks).
* Format struk pesan:
  ```text
  Halo PO-Asinan, saya ingin memesan:
  
  [Jumlah]x [Nama Item] - [Subtotal]
  [Jumlah]x [Nama Item] - [Subtotal]
  
  Total Pesanan: Rp [Total Harga]
  
  Data Pengiriman:
  Nama: [Nama]
  No. WA: [No WA]
  Alamat: [Alamat]
  Catatan: [Catatan]
  ```
* Eksekusi URL menggunakan `window.open` ke `https://wa.me/[NomorOwner]?text=[EncodedString]`

## 6. Kebutuhan Non-Fungsional (Non-Functional Requirements)
* **Responsivitas:** Desain harus *mobile-first* (optimal di layar HP) karena mayoritas pengguna akan membuka web melalui *smartphone* dan dilanjutkan ke aplikasi WhatsApp.
* **Performa:** Aplikasi harus memuat dalam waktu kurang dari 3 detik (ringan, menggunakan Vanilla JS atau *framework frontend* yang dioptimalkan).
* **UI/UX:** Desain bersih, modern, dan menggunakan palet warna yang menggugah selera (contoh: nuansa hijau segar khas buah/sayur).

## 7. Rekomendasi Teknologi (Tech Stack)
* **Markup & Styling:** HTML5, CSS3, Tailwind CSS (via CDN untuk pengembangan cepat).
* **Interaktivitas:** Vanilla JavaScript (ES6) atau Alpine.js/React.js (Single File Component).
* **Hosting:** Vercel, Netlify, atau GitHub Pages (Gratis dan mendukung situs statis).
* **Database:** Tidak ada (Data menu bersifat statis di *frontend*).