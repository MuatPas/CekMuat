# Scope: MuatPas

Dokumen terkait: `PRD.md` (detail fitur dan aturan hitung)

## 1. Batasan proyek

| Hal | Ketetapan |
|-----|-----------|
| Tim | 1 developer |
| Durasi MVP | 8 minggu, sekitar 15 jam per minggu (asumsi, sesuaikan) |
| Platform | Android (iOS belakangan) |
| Bahasa | Indonesia |
| Anggaran | Memakai layanan paket gratis |

## 2. Masuk scope MVP

- [ ] Daftar dan masuk dengan email atau Google (FR-01)
- [ ] Profil truk: tambah, ubah, hapus (FR-02)
- [ ] Input daftar barang (FR-03)
- [ ] Cek muatan dengan tiga status (FR-04)
- [ ] Saran pembagian rit (FR-05)
- [ ] Surat jalan digital dengan QR (FR-06)
- [ ] Pindai dan verifikasi QR (FR-07)
- [ ] Riwayat perjalanan (FR-08)

**Bila masih ada waktu (P1):** pengingat masa uji (FR-09), ekspor PDF (FR-10), cek dimensi (FR-11).

## 3. Fase 2

- Daftar muatan balik dan pernyataan minat (FR-12)
- Kalkulator ongkos (FR-13)
- Peta rute asal dan tujuan
- Akun perusahaan dengan beberapa sopir

## 4. Di luar scope

- Pembayaran di dalam aplikasi
- Pelacakan GPS real-time
- Perhitungan beban per sumbu (MST)
- Integrasi dengan sistem pemerintah (BLU-e, ETLE)
- Membaca dokumen uji otomatis (OCR)
- Chat di dalam aplikasi
- Aplikasi web atau dashboard admin

## 5. Jadwal

| Minggu | Pekerjaan | Hasil |
|--------|-----------|-------|
| 1 | Wawancara 3–5 calon pengguna, wireframe | Temuan dan wireframe |
| 2 | Setup Flutter, Firebase, tema, navigasi, login | Bisa masuk dan keluar |
| 3 | Profil truk dan aturan Firestore | CRUD truk jalan |
| 4 | Input muatan, logika cek, unit test | Status tampil benar |
| 5 | Pembagian rit dan riwayat | Alur cek lengkap |
| 6 | Surat jalan, QR, pemindai | QR bisa diverifikasi |
| 7 | Mode offline, pesan error, uji ke pengguna | Daftar perbaikan |
| 8 | Perbaikan, APK rilis, README, video demo | Siap dipresentasikan |

## 6. Definisi selesai (MVP)

- [ ] Semua fitur P0 (kecuali yang dipangkas sesuai bagian 7) memenuhi kriteria diterima di `PRD.md`
- [ ] Semua contoh uji hitung muatan lulus unit test
- [ ] Aturan keamanan Firestore sudah diuji dengan dua akun berbeda
- [ ] Cek muatan berjalan dalam mode pesawat
- [ ] APK terpasang dan dicoba di minimal satu HP fisik
- [ ] Disclaimer tampil di layar hasil dan surat jalan

## 7. Urutan pemangkasan bila waktu mepet

1. Semua fitur P1
2. Pindai QR di dalam aplikasi (FR-07)
3. Login Google (cukup email)

Jangan memangkas FR-02 sampai FR-05. Itu inti aplikasinya.
