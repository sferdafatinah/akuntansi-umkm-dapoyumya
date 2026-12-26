# Sistem Informasi Akuntansi & Penjualan UMKM Dimsum Dapoyumya

Aplikasi berbasis web untuk membantu digitalisasi operasional penjualan, manajemen persediaan, dan otomatisasi siklus akuntansi (_Accounting Cycle_) pada **UMKM Dimsum Dapoyumya** (Batam).

Proyek ini merupakan **proyek kolaborasi Semester 3** Program Studi Sistem Informasi, Universitas Internasional Batam (UIB), yang mengintegrasikan tiga mata kuliah:

- **Pemrograman Web**
- **Pemrograman Basis Data**
- **Aplikasi Komputer Akuntansi**

---

## Fitur Utama

### 1. Hak Akses Pengguna (Role-Based Access)

- **Owner:** Akses penuh ke seluruh fitur, termasuk manajemen pengguna, seluruh laporan keuangan, dan laporan utang usaha.
- **Admin:** Akses operasional harian untuk mengelola master data, transaksi penjualan/pembelian, stok produk, dan pengeluaran.

### 2. Dashboard Monitoring

- Ikhtisar keuangan bulanan (Pendapatan, Pengeluaran, Estimasi Laba, dan Total Transaksi Hari Ini).
- Grafik tren pendapatan 7 hari terakhir.
- Indikator **Stok Menipis** secara _real-time_.

### 3. Manajemen Master Data

- **Akun (Chart of Accounts / COA)** sebagai dasar penjurnalan otomatis.
- **Produk** (dilengkapi harga jual, HPP, dan stok otomatis).
- **Pelanggan & Reseller**, **Pemasok**, **Aset Tetap**, dan **Pegawai**.

### 4. Modul Transaksi & Point of Sales (POS)

- **Penjualan (POS):** Pencatatan transaksi tunai/transfer, cetak invoice/nota otomatis, dan pengurangan stok secara _real-time_.
- **Pembelian Stok:** Pencatatan pembelian bahan baku (tunai maupun kredit) yang otomatis menambah stok dan mencatat utang usaha jika kredit.
- **Pengeluaran Operasional**, **Setor Modal**, dan **Penggajian Pegawai**.

### 5. Otomatisasi Siklus Akuntansi & Laporan Keuangan

Setiap transaksi operasional yang diinput akan otomatis menghasilkan pencatatan akuntansi tanpa input ulang:

- **Jurnal Umum** & **Buku Besar**
- **Laporan Laba Rugi**
- **Laporan Posisi Keuangan (Neraca)**
- **Laporan Penjualan**, **Laporan Pembelian**, dan **Laporan Utang Usaha**
- Mendukung filter periode dan ekspor laporan ke **PDF** serta **Excel**.

### 6. Integrasi Arsitektur Microservice

Aplikasi utama (CodeIgniter 4) terhubung dengan layanan pendukung berbasis **C# ASP.NET Core Web API** menggunakan pertukaran data JSON untuk:

- **Microservice Data Pelanggan** (Port `7244`)
- **Microservice Laporan Utang** (Port `7122`)

---

## Teknologi yang Digunakan

- **Backend Utama:** PHP 8.1+, CodeIgniter 4
- **Microservice Pendukung:** C# ASP.NET Core Web API _(opsional/terpisah)_
- **Frontend:** HTML, CSS, JavaScript, Bootstrap, AdminLTE
- **Database:** MySQL (via XAMPP / phpMyAdmin)
- **Desain & Pemodelan:** Figma, MySQL Workbench, Draw.io

---

## Cara Menjalankan di Lokal (XAMPP)

1. **Clone repository ini** ke dalam folder `htdocs` XAMPP:

   ```bash
   cd C:\xampp\htdocs
   git clone [https://github.com/sferdafatinah/akuntansi-umkm-dapoyumya.git](https://github.com/sferdafatinah/akuntansi-umkm-dapoyumya.git)
   cd akuntansi-umkm-dapoyumya
   ```

2. **Install dependensi PHP** menggunakan Composer:

   ```bash
   composer install
   ```

3. **Konfigurasi file environment:**
   - Salin file `env` menjadi `.env`.
   - Sesuaikan pengaturan `app.baseURL` dan koneksi database MySQL di dalam `.env`:

     ```env
     CI_ENVIRONMENT = development
     app.baseURL = 'http://localhost/akuntansi-umkm-dapoyumya/public/'

     database.default.hostname = localhost
     database.default.database = db_umkm
     database.default.username = root
     database.default.password =
     database.default.DBDriver = MySQLi
     database.default.port = 3306
     ```

4. **Siapkan Database:**
   - Nyalakan **Apache** dan **MySQL** di XAMPP Control Panel.
   - Buka phpMyAdmin (`http://localhost/phpmyadmin`), buat database baru dengan nama **`db_umkm`**.
   - Import file **`database/db_umkm.sql`** yang tersedia di repository ini ke dalam database tersebut.

5. **Jalankan Aplikasi:**
   - Buka browser dan akses:
     ```text
     http://localhost/akuntansi-umkm-dapoyumya/public/login
     ```
   - _(Catatan: Untuk fitur Master Data Pelanggan dan Laporan Utang yang terhubung ke Microservice, pastikan service ASP.NET Core Web API sedang berjalan di lokal)._

---

## Tim Pengembang

Proyek ini dikembangkan secara kolaboratif dengan pembagian tugas per modul sebagai berikut:

| Nama                         | Peran & Kontribusi                                                                                                                          |
| :--------------------------- | :------------------------------------------------------------------------------------------------------------------------------------------ |
| **Siti Ferda Fatinah Sessu** | Project Lead, UI/UX Design & Styling, System Integration & Refinement, Modul Akuntansi (Jurnal Umum & Buku Besar), serta modul inti lainnya |
| **Tanri Indra**              | Pengembangan Modul Laporan Keuangan                                                                                                         |
| **Andhika Youngki Pratama**  | Modul Autentikasi (Login), Manajemen Profil, & Pengembangan Sistem                                                                          |
| **Raja Nabila Putri**        | Modul Master Data Produk & Transaksi Pembelian                                                                                              |
| **Rienda Syifa Amelia**      | Modul Data Pelanggan & Transaksi Penjualan                                                                                                  |
