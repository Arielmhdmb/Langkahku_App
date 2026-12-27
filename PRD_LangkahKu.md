# Product Requirements Document

## LangkahKu

**Versi:** 1.0 (draf implementasi)  
**Platform utama:** Android (Flutter)  
**Platform tambahan:** Web, bila waktu memungkinkan  
**Pemilik produk:** Kelompok 5 TIF RP 24E CNS  
**Peran frontend:** M. Fachri

## 1. Ringkasan Produk

LangkahKu adalah aplikasi panduan praktis untuk membantu pengguna melakukan aktivitas sehari-hari yang belum familiar. Aplikasi mengumpulkan tutorial singkat dalam satu tempat dan memandu pengguna melalui langkah bernomor, ilustrasi, estimasi waktu, persiapan, tips, serta peringatan kesalahan umum.

Pengguna dapat menjelajah dan membaca tutorial tanpa membuat akun. Akun diperlukan untuk menyimpan favorit, progres, dan penilaian. Aplikasi dirancang mobile-first: target implementasi dan pengujian utama adalah Android melalui perangkat fisik. Web menjadi target tambahan jika kapasitas kelompok mencukupi.

## 2. Masalah dan Tujuan

### Masalah

- Pengguna pemula dapat merasa bingung atau tidak percaya diri saat menggunakan layanan modern atau fasilitas umum.
- Panduan tersebar di banyak platform, dengan kualitas dan format yang tidak seragam.
- Artikel panjang dan video yang tidak terstruktur sulit diikuti ketika pengguna sedang melakukan aktivitas.

### Tujuan

- Menyediakan panduan praktis yang terpusat dan mudah ditemukan.
- Membantu pengguna mengikuti aktivitas melalui instruksi pendek dan berurutan.
- Memungkinkan pengguna melanjutkan tutorial melalui progres dan favorit.
- Membangun aplikasi Flutter dengan struktur yang dapat dikembangkan kelompok.

### Indikator keberhasilan

- Pengguna dapat mencapai langkah pertama tutorial dari beranda dalam maksimal tiga ketukan.
- Pengguna dapat menyelesaikan tutorial dengan navigasi Kembali/Lanjut.
- Pengguna terdaftar dapat menyimpan favorit dan progresnya.
- Tutorial yang pernah dibuka dapat dibaca kembali tanpa koneksi internet.
- Aplikasi Android dapat dijalankan dan diuji melalui perangkat fisik.

## 3. Pengguna dan Hak Akses

| Peran | Hak akses |
|---|---|
| Tamu | Melihat kategori, mencari dan membaca tutorial, mengubah pengaturan tampilan, mendaftar atau masuk. |
| Pengguna terdaftar | Seluruh hak tamu, ditambah favorit, progres belajar, dan penilaian tutorial. |
| Admin | Menambah, mengubah, dan menghapus tutorial serta kategori. |

Target utama meliputi pengguna pertama kali, lansia, mahasiswa/perantau, masyarakat umum, dan wisatawan.

## 4. Lingkup Fitur

### 4.1 Fitur versi tugas

| ID | Fitur | Prioritas | Kriteria ringkas |
|---|---|---|---|
| KF-01 | Kategori | Tinggi | Beranda menampilkan kategori; memilih kategori membuka daftar tutorial terkait. |
| KF-02 | Pencarian | Tinggi | Kata kunci menyaring tutorial berdasarkan judul/ringkasan; keadaan kosong dijelaskan. |
| KF-03 | Daftar tutorial | Tinggi | Daftar per kategori menampilkan judul, tingkat kesulitan, dan ringkasan atau metadata relevan. |
| KF-04 | Detail langkah tutorial | Tinggi | Menampilkan judul, progres, ilustrasi, nomor/judul/deskripsi langkah, tips, dan persiapan tutorial. |
| KF-05 | Navigasi langkah | Tinggi | Tombol Kembali/Lanjut berpindah langkah; langkah pertama/terakhir menangani batas navigasi. |
| KF-11 | Manajemen konten admin | Tinggi | Admin dapat CRUD tutorial dan kategori melalui alur pengelolaan yang ditentukan kelompok. |
| KF-06 | Progres | Sedang | Pengguna terdaftar dapat menyimpan langkah terakhir dan status selesai. |
| KF-07 | Favorit | Sedang | Pengguna terdaftar dapat menambah/menghapus tutorial favorit dan melihat daftarnya. |
| KF-08 | Akun | Sedang | Pengguna dapat daftar, masuk, dan keluar. Membaca tutorial tidak mensyaratkan akun. |
| KF-10 | Pengaturan tampilan | Sedang | Ukuran teks dan tema terang/gelap dapat diubah dan disimpan. |
| KF-12 | Baca offline | Sedang | Tutorial yang pernah dibuka tersedia dari cache lokal saat offline. |
| KF-09 | Penilaian | Rendah | Pengguna terdaftar dapat memberi jawaban apakah tutorial membantu. |

### 4.2 Di luar lingkup awal

- Video tutorial dan dukungan multi-bahasa.
- Pembelian, pemesanan, pembayaran, atau integrasi transaksi dengan layanan pihak ketiga.
- Panel analitik produksi atau moderasi konten skala besar.
- Jaminan distribusi iOS; build iOS bergantung ketersediaan perangkat/macOS kelompok.

## 5. Struktur Navigasi dan Halaman

Navigasi utama memakai bilah bawah dengan **Beranda**, **Favorit**, dan **Profil**. Halaman daftar dan detail tutorial dibuka dari Beranda/pencarian. Akses Favorit dan aksi akun mengarahkan tamu untuk masuk bila diperlukan.

### 5.1 Beranda

- App bar/judul LangkahKu dan kolom pencarian.
- Kisi kategori besar: Perjalanan, Kuliner, Penginapan, Fasilitas Umum; Layanan Digital dapat ditampilkan sebagai kategori tambahan.
- Bagian Populer berisi tutorial pilihan/populer.
- Bilah navigasi bawah: Beranda, Favorit, Profil.
- Menampilkan loading, error/retry, dan empty state yang jelas.

### 5.2 Daftar Tutorial

- Judul kategori dan navigasi kembali.
- Chip filter: Semua, Mudah, Baru sesuai mockup.
- Kartu tutorial menampilkan judul, tingkat kesulitan, dan ringkasan/metadata.
- Mengetuk kartu membuka Detail Tutorial pada progres terakhir bila tersedia.

### 5.3 Detail Tutorial

- Judul tutorial dan indikator progres.
- Informasi estimasi waktu, persiapan, dan jumlah langkah.
- Satu langkah utama per tampilan: ilustrasi, nomor, judul, deskripsi, dan kotak tips/peringatan.
- Tombol Kembali dan Lanjut; aksi akhir menyatakan tutorial selesai.
- Bookmark/favorit meminta login untuk tamu.

### 5.4 Favorit dan Riwayat

- Tab Favorit dan Riwayat.
- Setiap kartu menampilkan status Belum dimulai, Lanjutkan, atau Selesai.
- Empty state mengarahkan pengguna kembali menjelajah tutorial.

### 5.5 Profil dan Pengaturan

- Menampilkan status tamu/akun dan aksi masuk/daftar/keluar.
- Pengaturan ukuran huruf dan tema.
- Profil juga dapat menjadi tempat melihat data akun; detail visual menunggu rancangan UI/UX final.

### 5.6 Autentikasi dan Admin

- Form daftar/masuk sederhana dengan validasi dan pesan kegagalan.
- Area admin hanya ditampilkan kepada akun dengan peran admin.
- CRUD konten harus memberi konfirmasi untuk tindakan hapus dan validasi field wajib.

## 6. Alur Pengguna Utama

1. Buka aplikasi → Beranda.
2. Pilih kategori atau cari tutorial.
3. Pilih tutorial dari daftar.
4. Lihat informasi persiapan lalu ikuti langkah demi langkah.
5. Lanjut sampai langkah terakhir → status tutorial selesai.
6. Secara opsional masuk untuk menyimpan favorit atau memberi penilaian.

Pengguna dapat membaca seluruh tutorial sampai selesai tanpa mendaftar. Akun dibutuhkan untuk favorit, progres tersinkron, dan penilaian.

## 7. Persyaratan Nonfungsional

- **Platform:** Android 8.0/API 26 ke atas sebagai target utama; web sebagai target tambahan.
- **Aksesibilitas:** teks isi minimal 16sp sebagai default, ukuran teks dapat diperbesar, kontras sasaran WCAG AA, target sentuh minimal 48dp, status tidak dibedakan lewat warna saja.
- **Kinerja:** sasaran beranda tampil kurang dari tiga detik pada koneksi 4G; gunakan cache gambar dan data secara bertahap.
- **Keandalan:** tampilkan loading, retry, error, dan keadaan offline; cache tutorial yang pernah dibuka.
- **Keamanan:** Firebase Authentication; data akun tidak menyimpan kata sandi; Firestore Rules membatasi admin dan kepemilikan data pribadi.
- **Pemeliharaan:** kode dipisah berdasarkan tanggung jawab, konsisten formatnya, dan dikelola melalui Git.

## 8. Model Data dan Integrasi

### 8.1 Model inti

- `Category`: `id`, `name`, `icon`, `sortOrder`.
- `Tutorial`: `id`, `categoryId`, `title`, `summary`, `difficulty`, `coverImageUrl`, `estimatedMinutes`, `preparation`, `updatedAt`, `steps`.
- `TutorialStep`: `number`, `title`, `description`, `imageUrl`, `tips`, `warning` (opsional).
- `User`: `uid`, `name`, `email`, `role`.
- `Favorite`: `tutorialId`, `addedAt`.
- `Progress`: `tutorialId`, `lastStep`, `completed`.
- `Rating`: `tutorialId`, `uid`, `helpful`, `createdAt`.

### 8.2 Sumber data

- Backend: Firebase Authentication, Cloud Firestore, Firebase Storage.
- Lokal: SQLite (`sqflite`) untuk cache tutorial dan `shared_preferences` untuk tema/ukuran teks.
- Repository menjadi satu pintu akses data: baca cache lokal terlebih dahulu, lalu sinkronkan Firestore saat daring.
- Tahap awal UI dapat memakai data mock lokal; integrasi Firebase dilakukan setelah alur dan model disepakati.

### 8.3 Aturan akses

- Kategori dan tutorial dapat dibaca pengguna.
- Hanya admin yang dapat menulis/menghapus kategori dan tutorial.
- Favorit dan progres hanya dapat dibaca/diubah pemilik akun.
- Penilaian mencatat pengguna dan tutorial; aturan satu penilaian per pengguna/tutorial perlu ditetapkan saat implementasi.

## 9. Arsitektur dan Struktur Proyek Flutter

Ikuti pemisahan presentasi, logika/model, dan data seperti rancangan kelompok. Struktur awal yang disarankan:

```text
lib/
  main.dart
  app/
    app.dart
    router.dart
    theme/
      app_theme.dart
  models/
    category.dart
    tutorial.dart
    tutorial_step.dart
    user_profile.dart
  data/
    mock/
      sample_categories.dart
      sample_tutorials.dart
    repositories/
      tutorial_repository.dart
      user_repository.dart
    services/
      auth_service.dart
      local_cache_service.dart
  state/
    tutorial_provider.dart
    settings_provider.dart
    auth_provider.dart
  features/
    home/
      screens/home_screen.dart
      widgets/category_card.dart
    tutorial/
      screens/tutorial_list_screen.dart
      screens/tutorial_detail_screen.dart
      widgets/tutorial_card.dart
      widgets/tutorial_step_view.dart
    favorites/
      screens/favorites_screen.dart
    profile/
      screens/profile_screen.dart
    auth/
      screens/login_screen.dart
      screens/register_screen.dart
    admin/
      screens/admin_content_screen.dart
  shared/
    widgets/
      app_bottom_nav.dart
      loading_view.dart
      error_view.dart
```

Paket yang direncanakan: Provider, `go_router`, Firebase SDK, `sqflite`, `shared_preferences`, dan `cached_network_image`. Tambahkan dependency saat fitur terkait mulai dibuat, bukan semuanya sekaligus.

## 10. Tahapan Implementasi dan Penerimaan

### Tahap A — Kerangka dan navigasi

- Hapus counter demo Flutter.
- Siapkan tema dasar, router, dan bottom navigation.
- Beranda, Favorit, Profil tampil dan dapat berpindah.
- **Lulus jika:** aplikasi berjalan di Android; web boleh dipakai sebagai preview tambahan.

### Tahap B — Konten mock dan alur baca

- Tambahkan model kategori/tutorial/step dan data contoh.
- Implementasikan pencarian, daftar kategori, detail, navigasi step, dan status selesai.
- **Lulus jika:** alur dari Beranda ke akhir tutorial bisa dilakukan tanpa akun.

### Tahap C — Favorit, progres, dan pengaturan lokal

- Implementasikan state dan persistensi lokal awal.
- **Lulus jika:** favorit/progres/pengaturan tetap ada setelah aplikasi dibuka ulang sesuai kebijakan lokal.

### Tahap D — Firebase dan autentikasi

- Hubungkan Firebase, login/daftar, Firestore, Storage, dan Security Rules.
- **Lulus jika:** akun biasa tidak dapat mengubah konten admin dan data privat terisolasi per pengguna.

### Tahap E — Cache offline, admin, penilaian

- Cache tutorial, CRUD admin, dan rating membantu.
- **Lulus jika:** tutorial yang pernah dibuka dapat tampil offline; CRUD mengikuti role; rating tersimpan.

### Tahap F — QA dan rilis tugas

- Uji perangkat Android, ukuran layar, kondisi jaringan, akun/role, serta validasi form.
- Catat bug dan perbaiki sebelum APK final.

## 11. Asumsi dan Keputusan yang Menunggu Konfirmasi Kelompok

1. Desain warna, ikon, ilustrasi, tipografi, dan ukuran breakpoint mengikuti file Figma/mockup final; mockup Word menjadi acuan struktur awal, bukan spesifikasi visual final.
2. Mockup Word menampilkan 4 layar (Beranda, Daftar, Detail, Favorit), sementara Profil disebut di navigasi. Detail visual Profil dan layar autentikasi/admin masih perlu desain.
3. Mockup menampilkan filter Mudah/Baru; perlu disepakati arti “Baru” (tanggal publikasi atau pembaruan).
4. Dokumen rancangan menyebut progres akun dan tutorial offline. Perilaku progres tamu—disimpan lokal atau tidak—perlu diputuskan.
5. Tentukan apakah admin mengelola konten dari aplikasi Flutter atau melalui Firebase Console; mockup belum memuat layar admin.
6. Tentukan namespace Android/application ID sebelum rilis final. Scaffold boleh memakai ID sementara.
7. Kategori awal yang dijanjikan: Perjalanan, Kuliner, Penginapan, Fasilitas Umum, Layanan Digital.

## 12. Referensi Produk

PRD ini diturunkan dari dokumen perencanaan kelompok LangkahKu, termasuk user flow, use case, arsitektur tiga lapisan, dan wireframe empat layar. Jika desain Figma final berbeda, perbarui bagian layar, navigasi, dan kriteria penerimaan sebelum implementasi visual selesai.
