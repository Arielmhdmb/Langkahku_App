const { initializeApp, cert } = require("firebase-admin/app");
const { getFirestore, FieldValue } = require("firebase-admin/firestore");
const serviceAccount = require("./serviceAccountKey.json");

initializeApp({
  credential: cert(serviceAccount),
  projectId: serviceAccount.project_id,
});

const db = getFirestore();

const categories = [
  { id: "perjalanan", name: "Perjalanan", icon: "flight", order: 1 },
  { id: "kuliner", name: "Kuliner", icon: "restaurant", order: 2 },
  { id: "penginapan", name: "Penginapan", icon: "hotel", order: 3 },
  { id: "fasilitas-umum", name: "Fasilitas Umum", icon: "apartment", order: 4 },
  { id: "layanan-digital", name: "Layanan Digital", icon: "devices", order: 5 },
];

const tutorials = [
  {
    id: "cara-menggunakan-lift",
    data: {
      title: "Cara Menggunakan Lift dengan Aman",
      description:
        "Panduan singkat bagi pemula untuk memanggil, masuk, dan memilih lantai di lift gedung.",
      categoryId: "fasilitas-umum",
      coverImage: "",
      difficulty: "Mudah",
      estimatedTime: "2 menit",
      preparation: ["Perhatikan arah lantai yang dituju (naik atau turun)"],
      keywords: ["lift", "elevator", "gedung", "fasilitas"],
      totalSteps: 3,
      isPublished: true,
      updatedAt: FieldValue.serverTimestamp(),
    },
    steps: [
      {
        stepNumber: 1,
        title: "Tekan tombol panggil",
        description:
          "Di luar pintu lift, tekan tombol panah atas jika ingin naik, atau panah bawah jika ingin turun.",
        imageUrl: "",
        tips: "Cukup tekan sekali sampai lampu tombol menyala.",
        warning:
          "Jangan menahan pintu lift terlalu lama saat orang lain hendak keluar.",
      },
      {
        stepNumber: 2,
        title: "Tunggu pintu terbuka dan dahulukan yang keluar",
        description:
          "Berdiri sedikit di samping pintu. Biarkan penumpang di dalam keluar terlebih dahulu sebelum kamu masuk.",
        imageUrl: "",
        tips: "Perhatikan papan indikator lantai di atas pintu.",
        warning: "",
      },
      {
        stepNumber: 3,
        title: "Pilih nomor lantai tujuan",
        description:
          "Setelah masuk, tekan angka lantai tujuan pada panel di samping pintu dan tunggu hingga pintu terbuka di lantai tersebut.",
        imageUrl: "",
        tips: "Huruf G atau L biasanya berarti lantai dasar (Ground/Lobby).",
        warning:
          "Jika terjadi keadaan darurat, tekan tombol bel/interkom bergambar lonceng.",
      },
    ],
  },
  {
    id: "cara-check-in-bandara",
    data: {
      title: "Cara Check-in Mandiri di Bandara",
      description:
        "Langkah dasar melakukan check-in penerbangan bagi penumpang pertama kali.",
      categoryId: "perjalanan",
      coverImage: "",
      difficulty: "Sedang",
      estimatedTime: "10 menit",
      preparation: ["KTP/Paspor", "Kode booking (e-ticket)"],
      keywords: ["bandara", "pesawat", "check-in", "boarding pass"],
      totalSteps: 3,
      isPublished: true,
      updatedAt: FieldValue.serverTimestamp(),
    },
    steps: [
      {
        stepNumber: 1,
        title: "Siapkan kode booking dan identitas",
        description:
          "Pastikan kamu sudah berada di terminal keberangkatan minimal 2 jam sebelum jadwal terbang.",
        imageUrl: "",
        tips: "Simpan tangkapan layar e-ticket agar tetap bisa dibuka saat sinyal lemah.",
        warning: "",
      },
      {
        stepNumber: 2,
        title: "Gunakan mesin kios check-in atau konter maskapai",
        description:
          "Masukkan kode booking pada layar kios sesuai nama maskapai, lalu pilih kursi jika tersedia.",
        imageUrl: "",
        tips: "Jika membawa bagasi besar (tercatat), tetap kunjungi konter bag drop.",
        warning: "Pastikan nama pada tiket sama persis dengan KTP/Paspor.",
      },
      {
        stepNumber: 3,
        title: "Ambil boarding pass dan cek gate",
        description:
          "Setelah cetak boarding pass, perhatikan nomor gate (pintu keberangkatan) dan waktu boarding.",
        imageUrl: "",
        tips: "Selalu cek layar monitor jadwal di bandara karena gate bisa berubah.",
        warning: "",
      },
    ],
  },
  {
    id: "cara-pesan-kios-mandiri",
    data: {
      title: "Cara Memesan Makanan di Kios Mandiri",
      description:
        "Panduan mudah memesan makanan di restoran cepat saji menggunakan layar sentuh.",
      categoryId: "kuliner",
      coverImage: "",
      difficulty: "Mudah",
      estimatedTime: "5 menit",
      preparation: ["Metode pembayaran (QRIS, debit, atau tunai di kasir)"],
      keywords: ["kios", "self order", "makanan", "restoran", "kuliner"],
      totalSteps: 3,
      isPublished: true,
      updatedAt: FieldValue.serverTimestamp(),
    },
    steps: [
      {
        stepNumber: 1,
        title: "Pilih bahasa dan tempat makan",
        description:
          "Sentuh layar untuk memulai, lalu pilih makan di tempat (Dine In) atau bawa pulang (Take Away).",
        imageUrl: "",
        tips: "Gunakan pilihan bahasa Indonesia jika lebih nyaman.",
        warning: "",
      },
      {
        stepNumber: 2,
        title: "Pilih menu dan cek pesanan",
        description:
          "Pilih kategori makanan atau minuman, tentukan jumlahnya, lalu ketuk tombol lihat pesanan/keranjang.",
        imageUrl: "",
        tips: "Periksa kembali total harga sebelum menekan lanjut bayar.",
        warning: "",
      },
      {
        stepNumber: 3,
        title: "Bayar dan ambil struk nomor antrean",
        description:
          "Scan QRIS/gesek kartu pada mesin di bawah layar (atau pilih bayar di kasir), lalu ambil struk berisi nomor antrean.",
        imageUrl: "",
        tips: "Tunggu nomor kamu muncul di layar pengambilan pesanan.",
        warning: "Jangan tinggalkan kios sebelum struk antrean keluar.",
      },
    ],
  },
];

async function seed() {
  for (const cat of categories) {
    await db.collection("categories").doc(cat.id).set(cat);
  }
  console.log("5 kategori berhasil ditambahkan.");

  for (const tut of tutorials) {
    const tutRef = db.collection("tutorials").doc(tut.id);
    await tutRef.set(tut.data);

    for (const step of tut.steps) {
      await tutRef.collection("steps").doc(`step-${step.stepNumber}`).set(step);
    }
  }
  console.log("3 tutorial beserta subkoleksi steps berhasil ditambahkan.");
  process.exit(0);
}

seed().catch((err) => {
  console.error("Gagal seeding:", err);
  process.exit(1);
});
