# Product Requirements Document

## LangkahKu

**Versi:** 1.0 (draf implementasi)  
**Platform utama:** Android (Flutter)  
**Platform tambahan:** Web, bila waktu memungkinkan  
**Pemilik produk:** Kelompok 5 TIF RP 24E CNS  
**Peran frontend:** M. Fachri

## 1. Ringkasan Produk

LangkahKu adalah aplikasi panduan praktis untuk membantu pengguna melakukan aktivitas sehari-hari yang belum familiar. Aplikasi mengumpulkan tutorial singkat dalam satu tempat dan memandu pengguna melalui langkah bernomor, ilustrasi, estimasi waktu, persiapan, tips, serta peringatan kesalahan umum.

Pengguna dapat menjelajah dan membaca tutorial tanpa membuat akun. Akun diperlukan untuk fitur personal seperti favorit, progres, dan penilaian. User dan admin memakai alur autentikasi yang sama; hak akses ditentukan oleh role setelah masuk. Aplikasi dirancang mobile-first: target implementasi dan pengujian utama adalah Android melalui perangkat fisik. Web menjadi target tambahan jika kapasitas kelompok mencukupi.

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

| Peran              | Hak akses                                                                                           |
| ------------------ | --------------------------------------------------------------------------------------------------- |
| Tamu               | Melihat kategori, mencari dan membaca tutorial, mengubah pengaturan tampilan, mendaftar atau masuk. |
| Pengguna terdaftar | Seluruh hak tamu, ditambah favorit, progres belajar, dan penilaian tutorial.                        |
| Admin              | Menambah, mengubah, dan menghapus tutorial serta kategori.                                          |

Target utama meliputi pengguna pertama kali, lansia, mahasiswa/perantau, masyarakat umum, dan wisatawan.

## 4. Lingkup Fitur

### 4.1 Fitur versi tugas

| ID    | Fitur                   | Prioritas | Kriteria ringkas                                                                                    |
| ----- | ----------------------- | --------- | --------------------------------------------------------------------------------------------------- |
| KF-01 | Kategori                | Tinggi    | Beranda menampilkan kategori; memilih kategori membuka daftar tutorial terkait.                     |
| KF-02 | Pencarian               | Tinggi    | Kata kunci menyaring tutorial berdasarkan judul/ringkasan; keadaan kosong dijelaskan.               |
| KF-03 | Daftar tutorial         | Tinggi    | Daftar per kategori menampilkan judul, tingkat kesulitan, dan ringkasan atau metadata relevan.      |
| KF-04 | Detail langkah tutorial | Tinggi    | Menampilkan judul, progres, ilustrasi, nomor/judul/deskripsi langkah, tips, dan persiapan tutorial. |
| KF-05 | Navigasi langkah        | Tinggi    | Tombol Kembali/Lanjut berpindah langkah; langkah pertama/terakhir menangani batas navigasi.         |
| KF-11 | Manajemen konten admin  | Tinggi    | Admin dapat CRUD tutorial dan kategori melalui alur pengelolaan yang ditentukan kelompok.           |
| KF-06 | Progres                 | Sedang    | Pengguna terdaftar dapat menyimpan langkah terakhir dan status selesai.                             |
| KF-07 | Favorit                 | Sedang    | Pengguna terdaftar dapat menambah/menghapus tutorial favorit dan melihat daftarnya.                 |
| KF-08 | Akun                    | Sedang    | Pengguna dapat daftar, masuk, dan keluar. Membaca tutorial tidak mensyaratkan akun.                 |
| KF-10 | Pengaturan tampilan     | Sedang    | Ukuran teks dan tema terang/gelap dapat diubah dan disimpan.                                        |
| KF-12 | Baca offline            | Sedang    | Tutorial yang pernah dibuka tersedia dari cache lokal saat offline.                                 |
| KF-09 | Penilaian               | Rendah    | Pengguna terdaftar dapat memberi jawaban apakah tutorial membantu.                                  |

### 4.2 Lingkup implementasi tampilan

- Implementasi awal frontend memprioritaskan tampilan dan navigasi nyata antarhalaman, dengan data contoh bila backend belum siap.
- Beranda, daftar tutorial, detail tutorial, favorit, profil, login, sign up, dan halaman administrasi merupakan layar/route yang berbeda.
- Setiap kategori membuka route daftar kategori. Daftar dapat memakai satu template layar yang menerima kategori dan datanya sebagai parameter.
- Detail tutorial dibuka untuk tutorial yang dipilih dari kategori, pencarian, rekomendasi, atau favorit.
- Favorit dapat menampilkan keadaan kosong dengan label dan ajakan menjelajah tutorial.
- Profil pengguna guest menampilkan kebutuhan login/sign up. Setelah autentikasi, tampilan menyesuaikan role.
- Header Beranda menempatkan tombol Login/Sign Up di sisi kanan, sejajar dengan identitas LangkahKu. Setelah user masuk, area ini berubah menjadi akses profil/avatar.
- Admin dapat mengakses halaman CRUD konten setelah login dengan role admin.

### 4.3 Di luar lingkup awal

- Video tutorial dan dukungan multi-bahasa.
- Pembelian, pemesanan, pembayaran, atau integrasi transaksi dengan layanan pihak ketiga.
- Panel analitik produksi atau moderasi konten skala besar.
- Jaminan distribusi iOS; build iOS bergantung ketersediaan perangkat/macOS kelompok.

## 5. Struktur Navigasi dan Halaman

Navigasi utama memakai bilah bawah dengan **Beranda**, **Favorit**, dan **Profil**. Halaman daftar dan detail tutorial dibuka dari Beranda/pencarian. Akses Favorit dan aksi akun mengarahkan tamu untuk masuk bila diperlukan.

### 5.1 Beranda

- Header LangkahKu dengan tombol Login/Sign Up di sisi kanan saat guest.
- Kolom pencarian.
- Kisi kategori besar: Perjalanan, Kuliner, Penginapan, Fasilitas Umum; Layanan Digital dapat ditampilkan sebagai kategori tambahan.
- Bagian Populer berisi tutorial pilihan/populer.
- Bilah navigasi bawah: Beranda, Favorit, Profil.
- Ketukan pada kategori membuka daftar tutorial kategori itu; ketukan pada tutorial membuka detail tutorial.
- Menampilkan loading, error/retry, dan empty state yang jelas.

### 5.2 Daftar Tutorial

- Route daftar berbeda untuk kategori yang dipilih; layout dan komponen daftar dapat digunakan ulang.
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

### 5.4 Favorit

- Versi awal dapat menampilkan empty state dengan label/keterangan dan aksi untuk menjelajah tutorial.
- Setelah fitur favorit diaktifkan, tampilkan kartu dengan status Belum dimulai, Lanjutkan, atau Selesai.
- Tab Riwayat dapat ditambahkan ketika definisi riwayat dan progres disepakati.

### 5.5 Profil dan Pengaturan

- Guest melihat keterangan bahwa login diperlukan serta tombol Login dan Sign Up.
- Pengguna yang sudah masuk melihat informasi akun dan aksi keluar.
- Admin memperoleh akses menuju halaman pengelolaan konten sesuai role.
- Pengaturan ukuran huruf dan tema.
- Profil juga dapat menjadi tempat melihat data akun; detail visual menunggu rancangan UI/UX final.

### 5.6 Autentikasi dan Admin

- Login dan Sign Up adalah layar terpisah yang saling terhubung; user dan admin memakai entry point autentikasi yang sama.
- Form memberi validasi dan pesan kegagalan yang jelas.
- Setelah login, role menentukan navigasi dan hak akses. Area admin tidak tampil untuk user biasa.
- CRUD konten harus memberi konfirmasi untuk tindakan hapus dan validasi field wajib.

## 6. Alur Pengguna Utama

1. Buka aplikasi → Beranda.
2. Pilih kategori atau cari tutorial → route Daftar Tutorial.
3. Pilih tutorial → route Detail Tutorial.
4. Baca persiapan lalu ikuti langkah demi langkah sampai selesai.
5. Secara opsional masuk melalui tombol kanan atas atau Profil untuk menggunakan fitur akun.
6. User dapat menyimpan favorit/progres/penilaian; admin melihat akses pengelolaan konten setelah autentikasi.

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

Ikuti pemisahan presentasi, logika/model, dan data seperti rancangan kelompok. Tiap halaman memiliki file screen dan route sendiri. Widget bersama dan repository menjaga agar kategori, tutorial, dan integrasi backend dapat digunakan ulang. Struktur berikut mendukung frontend dan backend dikerjakan paralel; nama folder dapat disepakati bersama sebelum merge:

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
      screens/admin_home_screen.dart
      screens/tutorial_form_screen.dart
      screens/category_form_screen.dart
  shared/
    widgets/
      app_bottom_nav.dart
      loading_view.dart
      error_view.dart
```

Paket yang direncanakan: Provider, `go_router`, Firebase SDK, `sqflite`, `shared_preferences`, dan `cached_network_image`. Tambahkan dependency saat fitur terkait mulai dibuat. Frontend menggunakan kontrak model/repository yang disepakati bersama; rekan backend dapat mengimplementasikan sumber Firebase di balik repository tanpa mengubah screen secara besar.

## 10. Tahapan Implementasi dan Penerimaan

### Tahap A — Kerangka, route, dan navigasi

- Hapus counter demo Flutter.
- Siapkan tema dasar, router, dan bottom navigation.
- Beranda, daftar kategori, detail, Favorit, Profil, Login, Sign Up, dan area admin memiliki route/halaman masing-masing.
- **Lulus jika:** ketukan kategori/tutorial membuka halaman yang benar; aplikasi berjalan di Android; web boleh dipakai sebagai preview tambahan.

### Tahap B — Konten mock dan alur baca

- Tambahkan model kategori/tutorial/step dan data contoh.
- Implementasikan pencarian, daftar kategori, detail, navigasi step, dan status selesai.
- **Lulus jika:** alur dari Beranda ke akhir tutorial bisa dilakukan tanpa akun.

### Tahap C — Favorit, progres, dan pengaturan lokal

- Implementasikan state dan persistensi lokal awal.
- **Lulus jika:** favorit/progres/pengaturan tetap ada setelah aplikasi dibuka ulang sesuai kebijakan lokal.

### Tahap D — Integrasi backend dan autentikasi

- Integrasikan pekerjaan backend rekan kelompok melalui model, repository, dan kontrak autentikasi yang disepakati.
- Hubungkan Firebase, login/daftar, Firestore, Storage, dan Security Rules.
- **Lulus jika:** akun biasa tidak dapat mengubah konten admin dan data privat terisolasi per pengguna.

### Tahap E — Cache offline, admin, penilaian

- Cache tutorial, CRUD admin, dan rating membantu.
- **Lulus jika:** tutorial yang pernah dibuka dapat tampil offline; CRUD mengikuti role; rating tersimpan.

### Tahap F — QA dan rilis tugas

- Uji perangkat Android, ukuran layar, kondisi jaringan, akun/role, serta validasi form.
- Catat bug dan perbaiki sebelum APK final.

## 11. Asumsi dan Keputusan yang Menunggu Konfirmasi Kelompok

1. Desain visual tetap mengikuti wireframe Word terlebih dahulu; detail warna, ikon, ilustrasi, tipografi, dan ukuran mengikuti Figma final.
2. Setiap kategori memiliki route masing-masing, sementara layar daftar boleh memakai satu template reusable dengan parameter kategori.
3. Filter “Baru” berarti tutorial yang baru ditambahkan.
4. Halaman Favorit boleh menampilkan empty state pada tahap tampilan awal.
5. User dan admin memakai login/sign up yang sama; role menentukan akses setelah login.
6. Login/Sign Up tampil di kanan atas header ketika guest; Profil guest juga memberi ajakan autentikasi.
7. Admin mengelola konten dari dalam aplikasi Flutter; layar CRUD admin belum terdapat di wireframe dan perlu disepakati desain tambahannya.
8. Struktur model/repository perlu diselaraskan dengan rekan backend sebelum integrasi.
9. Tentukan namespace Android/application ID sebelum rilis final. Scaffold boleh memakai ID sementara.
10. Kategori awal: Perjalanan, Kuliner, Penginapan, Fasilitas Umum, Layanan Digital.

## 12. Referensi Produk

PRD ini diturunkan dari dokumen perencanaan kelompok LangkahKu, termasuk user flow, use case, arsitektur tiga lapisan, dan wireframe empat layar. Jika desain Figma final berbeda, perbarui bagian layar, navigasi, dan kriteria penerimaan sebelum implementasi visual selesai.
