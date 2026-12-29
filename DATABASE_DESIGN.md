# Dokumentasi Perancangan Database — LangkahKu (Minggu 1)

**Penanggung jawab:** Fachri (Backend 2 — Database & Data Management)
**Project Firebase:** `langkahku-22004` (Cloud Firestore, database: `(default)`)

## 1. Struktur Koleksi & Field

### `users/{uid}`

Menyimpan profil dan hak akses pengguna (tidak menyimpan password).

- `uid` (String) — ID unik dari Firebase Authentication
- `name` (String) — Nama pengguna
- `email` (String) — Email pengguna
- `role` (String) — `'user'` atau `'admin'` (default register: `'user'`)
- `createdAt` (Timestamp) — Waktu pembuatan akun

### `categories/{categoryId}`

Menyimpan 5 kategori utama aplikasi.

- `id` (String) — ID kategori (contoh: `'perjalanan'`, `'kuliner'`)
- `name` (String) — Nama tampilan kategori
- `icon` (String) — Nama ikon Material
- `order` (Number) — Urutan tampil di beranda

### `tutorials/{tutorialId}`

Menyimpan data utama setiap tutorial.

- `title` (String) — Judul tutorial
- `description` (String) — Ringkasan singkat
- `categoryId` (String) — Relasi ke dokumen `categories`
- `coverImage` (String) — URL gambar sampul
- `difficulty` (String) — `'Mudah'` | `'Sedang'` | `'Sulit'`
- `estimatedTime` (String) — Estimasi durasi (contoh: `'5 menit'`)
- `preparation` (Array<String>) — Daftar persiapan/perlengkapan
- `keywords` (Array<String>) — Kata kunci pencarian
- `totalSteps` (Number) — Jumlah langkah
- `isPublished` (Boolean) — Status tayang tutorial
- `updatedAt` (Timestamp) — Waktu pembaruan terakhir

### `tutorials/{tutorialId}/steps/{stepId}` (Subkoleksi)

Menyimpan urutan langkah dari masing-masing tutorial.

- `stepNumber` (Number) — Nomor urut langkah
- `title` (String) — Judul langkah
- `description` (String) — Penjelasan singkat
- `imageUrl` (String) — URL ilustrasi langkah
- `tips` (String) — Tips tambahan
- `warning` (String) — Peringatan kesalahan umum

### `favorites/{uid}_{tutorialId}`

Menyimpan daftar tutorial favorit pengguna.

- `userId` (String) — UID pemilik
- `tutorialId` (String) — ID tutorial yang difavoritkan
- `addedAt` (Timestamp) — Waktu ditambahkan

### `progress/{uid}_{tutorialId}`

Menyimpan progres penyelesaian tutorial pengguna.

- `userId` (String) — UID pemilik
- `tutorialId` (String) — ID tutorial
- `lastStep` (Number) — Nomor langkah terakhir yang dibaca
- `isCompleted` (Boolean) — Status selesai
- `updatedAt` (Timestamp) — Waktu pembaruan progres

## 2. Hubungan Data (Relasi)

### Diagram Relasi Database (ERD)

```mermaid
erDiagram
    CATEGORIES {
        string id PK
        string name
        string icon
        number order
    }

    TUTORIALS {
        string tutorialId PK
        string title
        string description
        string categoryId FK
        string coverImage
        string difficulty
        string estimatedTime
        array preparation
        array keywords
        number totalSteps
        boolean isPublished
        timestamp updatedAt
    }

    STEPS {
        string stepId PK "subkoleksi tutorials/{id}/steps"
        number stepNumber
        string title
        string description
        string imageUrl
        string tips
        string warning
    }

    USERS {
        string uid PK
        string name
        string email
        string role "'user' | 'admin'"
        timestamp createdAt
    }

    FAVORITES {
        string favId PK "{uid}_{tutorialId}"
        string userId FK
        string tutorialId FK
        timestamp addedAt
    }

    PROGRESS {
        string progressId PK "{uid}_{tutorialId}"
        string userId FK
        string tutorialId FK
        number lastStep
        boolean isCompleted
        timestamp updatedAt
    }

    CATEGORIES ||--o{ TUTORIALS : "memiliki"
    TUTORIALS ||--|{ STEPS : "berisi subkoleksi"
    USERS ||--o{ FAVORITES : "menyimpan"
    TUTORIALS ||--o{ FAVORITES : "difavoritkan"
    USERS ||--o{ PROGRESS : "mencatat"
    TUTORIALS ||--o{ PROGRESS : "dilacak di"

- **1 `categories` → banyak `tutorials`** (melalui field `categoryId`).
- **1 `tutorials` → banyak `steps`** (subkoleksi di dalam dokumen tutorial).
- **1 `users` → banyak `favorites` & `progress`** (melalui field `userId`, masing-masing merujuk ke `tutorialId`).

## 3. Hasil Diskusi Role & Aturan Akses (Azriel & Fachri)

- **Guest (belum login):** Hanya dapat membaca `categories`, serta `tutorials` dan `steps` yang `isPublished == true`.
- **User (sudah login):** Hak Guest + dapat mengelola data `favorites` dan `progress` miliknya sendiri, serta membaca/memperbarui profil sendiri tanpa bisa mengubah `role`.
- **Admin:** Dapat menambah, mengubah, dan menghapus `categories`, `tutorials`, dan `steps`. Role `'admin'` hanya ditetapkan manual lewat Firebase Console.

## 4. Contoh Data Awal (Seed Data)

Telah dimasukkan ke Firestore menggunakan `seed.js` (script Node.js + Firebase Admin SDK):

- **5 kategori:** Perjalanan, Kuliner, Penginapan, Fasilitas Umum, Layanan Digital.
- **3 tutorial awal (masing-masing 3 langkah):**
  1. Cara Menggunakan Lift dengan Aman (`fasilitas-umum`)
  2. Cara Check-in Mandiri di Bandara (`perjalanan`)
  3. Cara Memesan Makanan di Kios Mandiri (`kuliner`)

## 5. Model Data Dart

File model siap dipindahkan ke `lib/models/` setelah proyek Flutter tersedia:

- `category_model.dart`
- `tutorial_model.dart`
- `step_model.dart`
- `user_model.dart`
- `favorite_model.dart`
- `progress_model.dart`
```
