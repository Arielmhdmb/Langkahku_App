# Dokumentasi Konfigurasi Firebase — LangkahKu

Dokumentasi ini berisi informasi konfigurasi Firebase, panduan *setup* lokal untuk anggota tim, serta rancangan awal autentikasi dan hak akses (*role*) pengguna pada aplikasi **LangkahKu**.

---

## 1. Informasi Project Firebase

| Keterangan | Nilai |
| :--- | :--- |
| **Project ID** | `langkahku-22004` |
| **Platform Terdaftar** | Android, Web |
| **Android Package Name** | `com.example.langkahku` |
| **Android App ID** | `1:314000297198:android:e33ec69f465fc4bf82b7ff` |
| **Web App ID** | `1:314000297198:web:5de7e0185047496c82b7ff` |
| **Layanan Aktif** | Cloud Firestore, Firebase Authentication (Email/Password), Security Rules |

---

## 2. File & Package Terkait di Repo

* **Packages (`pubspec.yaml`):**
  * `firebase_core`
  * `firebase_auth`
  * `cloud_firestore`
* **File Konfigurasi:**
  * `lib/firebase_options.dart` — Konfigurasi otomatis hasil `flutterfire configure`
  * `firebase.json` — Mapping proyek Firebase & Flutter
  * `android/app/google-services.json` — Konfigurasi Firebase untuk Android
  * `lib/main.dart` — Inisialisasi `Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform)`
* **Model Data (`lib/models/`):**
  * Model Firestore baru: `category_model.dart`, `tutorial_model.dart`, `user_model.dart`, `step_model.dart`, `favorite_model.dart`, `progress_model.dart`
  * Model UI lama (masih dipertahankan sementara selama masa transisi): `category.dart`, `tutorial.dart`, `user_profile.dart`

---

## 3. Panduan Setup Lokal untuk Anggota Tim

Setelah *pull* perubahan terbaru dari branch `develop`, anggota tim **tidak perlu** menjalankan `flutterfire configure` ulang kecuali ada penambahan platform baru (misalnya iOS) atau perubahan *package name*.

Cukup jalankan:

```bash
git checkout develop
git pull origin develop
flutter pub get
flutter run
(Jika muncul error terkait platform atau konfigurasi ulang diperlukan, pastikan sudah login firebase login lalu jalankan flutterfire configure --project=langkahku-22004.)
```

## 4. Bukti Verifikasi KoneksiAplikasi berhasil diinisialisasi dan terhubung ke project Firebase langkahku-22004 tanpa error pada Console browser:

![Bukti koneksi Firebase di Console](docs/images/firebase-connected.png)

## 5. Rancangan Autentikasi & Role PenggunaMetode autentikasi yang digunakan adalah Firebase Authentication (Email & Password). Password pengguna tidak pernah disimpan secara manual di Cloud Firestore.RoleHak Akses UtamaGuestMelihat halaman beranda, daftar kategori, daftar tutorial, dan detail tutorial (tanpa fitur simpan/progres).UserSemua akses Guest, ditambah fitur login/register, menyimpan tutorial ke Favorit, dan mencatat Progres belajar.AdminSemua akses User, ditambah akses mengelola data kategori dan tutorial (tambah, edit, hapus).(Rincian skema koleksi dan aturan akses database merujuk pada DATABASE_DESIGN.md serta firestore.rules.)