import 'package:flutter/material.dart';

import '../../models/category.dart';
import '../../models/tutorial.dart';

const homeCategories = <Category>[
  Category(
    id: 'perjalanan',
    name: 'Perjalanan',
    icon: Icons.directions_bus_outlined,
  ),
  Category(id: 'kuliner', name: 'Kuliner', icon: Icons.restaurant_outlined),
  Category(id: 'penginapan', name: 'Penginapan', icon: Icons.hotel_outlined),
  Category(
    id: 'fasilitas-umum',
    name: 'Fasilitas Umum',
    icon: Icons.apartment_outlined,
  ),
];

const popularTutorials = <Tutorial>[
  Tutorial(
    id: 'tiket-pesawat',
    categoryId: 'perjalanan',
    title: 'Beli tiket pesawat',
    difficulty: 'Mudah',
    summary: 'Panduan memilih jadwal dan menyelesaikan pemesanan tiket.',
    updatedAt: '2026-12-20',
    steps: [
      TutorialStep(
        title: 'Siapkan data perjalanan',
        description: 'Tentukan kota asal, tujuan, tanggal berangkat, dan jumlah penumpang.',
        tip: 'Siapkan identitas penumpang sebelum mulai memesan.',
      ),
      TutorialStep(
        title: 'Pilih jadwal penerbangan',
        description:
            'Bandingkan waktu dan harga, lalu pilih penerbangan yang sesuai.',
        tip: 'Periksa kembali tanggal dan bandara keberangkatan.',
      ),
      TutorialStep(
        title: 'Isi data penumpang',
        description:
            'Masukkan nama sesuai identitas dan lengkapi kontak yang diminta.',
      ),
      TutorialStep(
        title: 'Periksa ringkasan pesanan',
        description:
            'Pastikan detail penerbangan dan data penumpang sudah benar.',
      ),
      TutorialStep(
        title: 'Selesaikan pemesanan',
        description: 'Ikuti instruksi pembayaran dan simpan bukti pemesanan.',
      ),
    ],
  ),
  Tutorial(
    id: 'pesan-di-kfc',
    categoryId: 'kuliner',
    title: 'Pesan di KFC',
    difficulty: 'Mudah',
    summary: 'Langkah sederhana memesan makanan di restoran cepat saji.',
    updatedAt: '2026-12-18',
    steps: [
      TutorialStep(
        title: 'Pilih cara memesan',
        description:
            'Gunakan kasir atau mesin pemesanan mandiri yang tersedia.',
      ),
      TutorialStep(
        title: 'Pilih menu',
        description: 'Pilih makanan dan minuman, lalu tentukan jumlahnya.',
      ),
      TutorialStep(
        title: 'Periksa pesanan',
        description:
            'Cek kembali pilihan menu sebelum melanjutkan ke pembayaran.',
        tip: 'Sampaikan kebutuhan khusus kepada petugas sebelum membayar.',
      ),
      TutorialStep(
        title: 'Bayar dan ambil pesanan',
        description:
            'Selesaikan pembayaran lalu tunggu nomor pesanan dipanggil.',
      ),
    ],
  ),
  Tutorial(
    id: 'check-in-bandara',
    categoryId: 'perjalanan',
    title: 'Check-in di bandara',
    difficulty: 'Mudah',
    summary: 'Persiapan check-in hingga menuju ruang tunggu.',
    updatedAt: '2026-12-24',
    steps: [
      TutorialStep(
        title: 'Siapkan tiket dan identitas',
        description: 'Buka tiket dan siapkan identitas yang sesuai.',
      ),
      TutorialStep(
        title: 'Datangi konter atau mesin check-in',
        description: 'Ikuti petunjuk maskapai untuk memperoleh boarding pass.',
      ),
      TutorialStep(
        title: 'Periksa boarding pass',
        description: 'Cek nomor penerbangan, waktu, dan gate keberangkatan.',
      ),
    ],
  ),
  Tutorial(
    id: 'pesan-kamar',
    categoryId: 'penginapan',
    title: 'Check-in di penginapan',
    difficulty: 'Mudah',
    summary: 'Proses check-in dan menerima kunci kamar.',
    updatedAt: '2026-12-12',
    steps: [
      TutorialStep(
        title: 'Datangi resepsionis',
        description: 'Sampaikan nama pemesan dan tunjukkan identitas.',
      ),
      TutorialStep(
        title: 'Konfirmasi reservasi',
        description: 'Periksa tanggal menginap dan tipe kamar.',
      ),
      TutorialStep(
        title: 'Terima akses kamar',
        description: 'Simpan kartu atau kunci kamar dengan aman.',
      ),
    ],
  ),
  Tutorial(
    id: 'gunakan-lift',
    categoryId: 'fasilitas-umum',
    title: 'Cara memakai lift',
    difficulty: 'Mudah',
    summary: 'Memanggil lift dan memilih lantai tujuan dengan aman.',
    updatedAt: '2026-12-10',
    steps: [
      TutorialStep(
        title: 'Panggil lift',
        description: 'Tekan tombol arah lantai yang ingin dituju.',
      ),
      TutorialStep(
        title: 'Masuk dengan tertib',
        description: 'Beri jalan bagi penumpang yang keluar lebih dulu.',
      ),
      TutorialStep(
        title: 'Pilih lantai tujuan',
        description: 'Tekan tombol lantai dan tunggu sampai pintu terbuka.',
      ),
    ],
  ),
];
