# UTS Pemrograman Aplikasi Mobile (IF13AM13)

Repository ini berisi implementasi UI aplikasi Android berbasis **Flutter (Dart)** untuk **Ujian Tengah Semester (UTS)** mata kuliah **Pemrograman Aplikasi Mobile (IF13AM13)**, Departemen Informatika UISI.

Seluruh soal (Soal 1 hingga Soal 3) dikerjakan dalam project Flutter Android terpisah dengan pendekatan komponen Material UI standar dan navigasi antar layar tanpa penyimpanan eksternal/database.

---

## Daftar Project

### 1. Soal 1 — Warung Mang Ujang (`soal_1/`)
Aplikasi pemesanan makanan & minuman sederhana dengan tema warna *teal*.
- **File utama:** `soal_1/lib/main.dart`
- **Tampilan & Alur:**
  - **Menu Utama:** Banner *Warung Mang Ujang*, daftar menu (*Bakso Urat*, *Soto Betawi*, *Es Kelapa Muda*), dan tombol tambah ke keranjang.
  - **Pesanan / Keranjang:** Mendukung state keranjang kosong (*Keranjang masih kosong*) dan keranjang terisi dengan pengatur jumlah item (`-` / `+`), total biaya, serta tombol *Bayar Sekarang*.
  - **Pembayaran Berhasil:** Ringkasan total pembayaran dan jumlah item, dilengkapi tombol *Kembali* dan *Lihat ringkasan order*.

### 2. Soal 2 — LMS Kampus (`soal_2/`)
Aplikasi *Learning Management System* dengan tema warna *purple/indigo* yang menampilkan state koneksi dan daftar kelas offline.
- **File utama:** `soal_2/lib/main.dart`
- **Tampilan & Alur:**
  - **Tab Jelajah — Error Offline:** Pesan *Tidak dapat memuat kelas dari server* dengan tombol *Coba Lagi* dan pintasan ke kelas tersimpan.
  - **Tab Jelajah — Menghubungkan Kembali:** Indikator *loading* saat mencoba memuat ulang daftar kelas.
  - **Tab Tersimpan:** Daftar kelas tersimpan (*Basis Data*, *Pemrograman Flutter*), banner *Mode Offline* (saat ≥ 2 kelas), banner *Disimpan di perangkat* (saat tersisa 1 kelas), tombol *Hapus* per kelas, serta *empty state* (*Belum ada kelas tersimpan*).

### 3. Soal 3 — Seminar Kampus (`soal_3/`)
Aplikasi informasi dan pendaftaran seminar/workshop kampus dengan tema warna *indigo*.
- **File utama:** `soal_3/lib/main.dart`
- **Tampilan & Alur:**
  - **Beranda (Temukan Acara):** Tab *Seminar* dan *Workshop*, daftar acara (*Seminar AI untuk Pemula*, *Workshop Flutter*) beserta status pendaftaran.
  - **Langkah 1 dari 2 (Pilih Tiket):** Detail acara terpilih, pilihan *Tiket Reguler (Gratis)*, banner info biaya `Rp 0`, serta tombol *Batal* dan *Lanjut →*.
  - **Langkah 2 dari 2 (Periksa Data):** Ringkasan pendaftaran, banner konfirmasi *Data sudah diperiksa*, serta tombol *Kembali* dan *Daftar →*.
  - **Pendaftaran Berhasil:** Konfirmasi pendaftaran selesai, kartu acara terdaftar, tombol *Ke Beranda*, dan *Info Penting*.

---

## Struktur Direktori

```text
UTS_PemroMobile/
├── UTS Mobile 2026.pdf
├── README.md
├── soal_1/
│   ├── lib/main.dart
│   └── test/widget_test.dart
├── soal_2/
│   ├── lib/main.dart
│   └── test/widget_test.dart
└── soal_3/
    ├── lib/main.dart
    └── test/widget_test.dart
```

---

## Cara Menjalankan & Verifikasi

Pastikan **Flutter SDK** sudah terpasang, lalu jalankan perintah berikut pada masing-masing folder (`soal_1`, `soal_2`, atau `soal_3`):

```bash
cd soal_1
flutter pub get
flutter run
```

Untuk menjalankan analisis statis dan widget test:

```bash
flutter analyze
flutter test
```

