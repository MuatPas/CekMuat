# PRD: MuatPas

**Versi:** 1.0 (draf) · **Tanggal:** 16 Desember 2026 · **Platform:** Flutter (Android lebih dulu)

Dokumen terkait: `SCOPE.md`, `DESIGN_BRIEF.md`, `USER_FLOW.md`, `DATABASE.md`

---

## 1. Ringkasan

MuatPas adalah aplikasi untuk pemilik dan sopir truk kecil. Aplikasi ini mengecek apakah muatan masih di dalam batas yang diizinkan **sebelum** truk berangkat, menyarankan pembagian muatan bila berlebih, dan membuat surat jalan digital ber-QR. Di fase berikutnya, aplikasi membantu mencari muatan untuk perjalanan pulang.

## 2. Latar belakang

- Penindakan Zero ODOL (kelebihan dimensi dan muatan) dijadwalkan mulai 1 Januari 2027. Sampai akhir Desember 2026 pelanggar baru diberi surat peringatan. [1]
- Biaya logistik Indonesia 14,29% dari PDB (data 2022). [2]
- Banyak armada pulang tanpa muatan sehingga ongkos distribusi naik. [3]
- Ada usulan agar Zero ODOL diterapkan bertahap. [4] Aturan di aplikasi harus mudah diubah.

## 3. Masalah

| No | Masalah | Dampak |
|----|---------|--------|
| M1 | Sopir atau pemilik menaksir muatan dengan perkiraan kasar | Risiko kelebihan muatan dan ditindak |
| M2 | Data batas kendaraan ada di dokumen uji, tidak dipakai saat memuat | Batas sering tidak diketahui saat keputusan dibuat |
| M3 | Catatan muatan berupa kertas | Sulit dicek ulang dan mudah hilang |
| M4 | Truk pulang kosong | Pendapatan per perjalanan turun |

M1 sampai M3 adalah dugaan yang **perlu divalidasi** lewat wawancara (lihat bagian 12).

## 4. Tujuan dan bukan tujuan

**Tujuan**
1. Pengguna tahu status muatan (aman, hampir batas, berlebih) sebelum berangkat.
2. Cek muatan selesai dalam waktu kurang dari 2 menit untuk truk yang sudah terdaftar.
3. Setiap perjalanan punya catatan digital yang bisa diverifikasi lewat QR.

**Bukan tujuan**
- Menggantikan jembatan timbang atau penetapan resmi petugas.
- Menghitung beban per sumbu (MST) pada versi awal.
- Menjadi marketplace angkutan penuh dengan pembayaran.

## 5. Target pengguna

| Persona | Gambaran | Kebutuhan utama |
|---------|----------|-----------------|
| **Pak Budi**, sopir | Memakai HP Android sederhana, sering di lapangan | Cek cepat, tombol besar, tetap jalan saat sinyal lemah |
| **Ibu Sari**, pemilik 1–10 truk | Mengurus order dan armada sendiri | Data truk rapi, riwayat muatan, pengingat masa uji |
| **Andi**, pelaku UMKM (fase 2) | Kirim barang ke luar kota | Menemukan truk searah dengan biaya wajar |

Persona ini rekaan untuk memandu desain.

## 6. Kebutuhan fungsional

Prioritas: **P0** wajib di MVP, **P1** bila sempat, **P2** fase 2.

| ID | Fitur | Prioritas | Kriteria diterima |
|----|-------|-----------|-------------------|
| FR-01 | Daftar dan masuk (email atau Google) | P0 | Pengguna bisa daftar, masuk, keluar, dan reset kata sandi |
| FR-02 | Kelola profil truk | P0 | Tambah, ubah, hapus truk. Wajib: plat, JBI, berat kosong. Ditolak bila JBI ≤ berat kosong |
| FR-03 | Input muatan | P0 | Tambah beberapa barang (nama, jumlah, berat per unit). Total berubah langsung |
| FR-04 | Cek muatan | P0 | Tampil status, total kg, batas kg, persentase, dan selisih kg |
| FR-05 | Saran pembagian rit | P0 | Bila berlebih, tampil daftar rit, tiap rit tidak melebihi batas |
| FR-06 | Surat jalan digital + QR | P0 | Hanya bisa dibuat bila status bukan "berlebih" |
| FR-07 | Pindai dan verifikasi QR | P0 | Pengguna yang sudah masuk bisa melihat isi surat jalan |
| FR-08 | Riwayat perjalanan | P0 | Daftar terurut dari yang terbaru, dengan status |
| FR-09 | Pengingat masa uji berkala | P1 | Peringatan di beranda 30 hari sebelum habis |
| FR-10 | Ekspor surat jalan ke PDF | P1 | PDF berisi data perjalanan dan QR |
| FR-11 | Cek dimensi sederhana | P1 | Peringatan bila barang tidak muat di bak atau tinggi total melewati batas kelas jalan |
| FR-12 | Daftar muatan balik | P2 | Pengirim memasang muatan, sopir menyatakan minat |
| FR-13 | Kalkulator ongkos | P2 | Hitung perkiraan ongkos per rit dan per kg dari biaya yang diisi |

## 7. Aturan hitung

### 7.1 Batas muatan

```
muatanMaksKg = jbiKg - beratKosongKg - beratOrangKg
totalMuatanKg = Σ (jumlah × beratPerUnitKg)
persentase   = totalMuatanKg / muatanMaksKg × 100
```

- `beratOrangKg` adalah berat sopir, kernet, dan penumpang. Nilai awal 130 kg, bisa diubah.
- Bila `muatanMaksKg ≤ 0`, tampilkan kesalahan data truk.

### 7.2 Status

| Status | Kondisi | Aksi |
|--------|---------|------|
| `safe` (Aman) | persentase < 90 | Boleh buat surat jalan |
| `nearLimit` (Hampir batas) | 90 ≤ persentase ≤ 100 | Boleh, dengan saran timbang dulu |
| `over` (Berlebih) | persentase > 100 | Surat jalan dikunci, tampilkan saran rit |

Ambang 90% adalah **keputusan produk** sebagai jarak aman, bukan angka dari peraturan.

### 7.3 Contoh uji

JBI 8.250 kg, berat kosong 3.000 kg, orang 130 kg → muatan maksimum **5.120 kg**.

| Total muatan | Persentase | Status |
|--------------|------------|--------|
| 4.000 kg | 78,1% | Aman |
| 4.608 kg | 90,0% | Hampir batas |
| 5.120 kg | 100,0% | Hampir batas |
| 5.121 kg | di atas 100% | Berlebih 1 kg |
| 6.000 kg | 117,2% | Berlebih 880 kg |

Gunakan tabel ini sebagai unit test.

### 7.4 Pembagian rit (first-fit decreasing)

1. Jika ada satu unit barang lebih berat dari `muatanMaksKg`, tandai "tidak bisa diangkut truk ini".
2. Urutkan unit barang dari yang terberat.
3. Masukkan tiap unit ke rit pertama yang masih cukup. Bila tidak ada, buat rit baru.

Contoh: 20 peti × 100 kg dan 80 karung × 50 kg (total 6.000 kg) → Rit 1: 20 peti + 62 karung = 5.100 kg. Rit 2: 18 karung = 900 kg.

Karena rit diisi sampai 100%, sebagian rit akan berstatus "Hampir batas" (Rit 1 di contoh ini 99,6%). Bila ingin semua rit berstatus "Aman", pakai kapasitas di bawah 90% saat membagi.

Algoritma ini hanya melihat berat, belum volume. Hasilnya praktis, tetapi tidak selalu jumlah rit paling sedikit.

## 8. Kebutuhan non-fungsional

| Aspek | Target |
|-------|--------|
| Offline | Cek muatan dan riwayat yang pernah dibuka tetap jalan tanpa internet |
| Perangkat | Android 8.0 ke atas, nyaman di layar 5 inci |
| Kinerja | Hasil cek tampil kurang dari 1 detik untuk 100 jenis barang |
| Keamanan | Pengguna hanya bisa membaca data miliknya (lihat `DATABASE.md`) |
| Privasi | Tidak meminta data KTP. Lokasi tidak dilacak di MVP |
| Bahasa | Indonesia |

## 9. Teknologi

| Kebutuhan | Pilihan |
|-----------|---------|
| Framework | Flutter + Dart |
| State management | Riverpod |
| Navigasi | go_router |
| Auth dan data | Firebase Auth, Cloud Firestore |
| QR | qr_flutter, mobile_scanner |
| PDF (P1) | pdf, printing |
| Peta (fase 2) | flutter_map + OpenStreetMap |

MVP sengaja tidak memakai Cloud Functions, Cloud Storage, atau login OTP SMS supaya tidak bergantung pada paket berbayar Firebase. Cek harga dan kuota terbaru sebelum mulai. Server peta publik OpenStreetMap punya batas pemakaian, jadi baca kebijakannya sebelum rilis.

## 10. Metrik keberhasilan (target usulan untuk uji coba)

| Metrik | Target |
|--------|--------|
| Penguji menyelesaikan cek muatan tanpa dibantu | 4 dari 5 orang |
| Waktu cek muatan (truk sudah terdaftar) | < 2 menit |
| Hasil hitung sesuai contoh uji | 100% |
| Penguji bersedia memakai lagi | 3 dari 5 orang |

## 11. Risiko

| Risiko | Mitigasi |
|--------|----------|
| Pengguna menganggap hasil aplikasi sebagai jaminan lolos | Disclaimer di layar hasil dan surat jalan |
| Berat barang yang diisi tidak akurat | Tandai sumber berat: perkiraan atau hasil timbang |
| Aturan berubah | Simpan ambang dan batas sebagai konfigurasi |
| Pengguna malas mengisi data | Profil truk cukup diisi sekali, berat orang sudah terisi otomatis |
| Sudah ada platform angkutan besar (mis. Kargo, Waresix) | Fokus pada kepatuhan muatan untuk pemain kecil |

## 12. Asumsi dan pertanyaan terbuka

**Asumsi:** dikerjakan satu orang, untuk portofolio atau tugas, anggaran mendekati nol.

**Perlu divalidasi ke 3–5 sopir atau pemilik truk:**
1. Bagaimana mereka menentukan batas muatan sekarang?
2. Apakah berat tiap barang biasanya diketahui?
3. Siapa yang memegang HP saat memuat?
4. Apakah surat jalan digital diterima oleh penerima barang?

## Sumber

1. https://www.industry.co.id/read/160682/zero-odol-mulai-1-januari-2027-batas-muatan-cara-hitung-sanksi
2. https://katadata.co.id/indepth/opini/6aeb3a1ca4e98/menurunkan-biaya-logistik-mulai-dari-memangkas-pemborosan
3. https://industri.kontan.co.id/news/biaya-logistik-tinggi-pemerataan-industri-dinilai-jadi-solusi
4. https://www.viva.co.id/bisnis/1947766-pemerintah-bakal-terapkan-kebijakan-zero-odol-2027-secara-bertahap-hingga-2030-begini-strateginya

Sumber di atas adalah berita dan opini. Untuk skripsi atau rilis publik, rujuk teks peraturan resminya.
