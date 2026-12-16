# Design Brief: MuatPas

## 1. Inti desain

**Satu pertanyaan yang harus terjawab sekilas: "Truk ini boleh berangkat atau belum?"**

## 2. Konteks pemakaian

- Di luar ruangan, sering di bawah matahari terik
- Sambil berdiri, satu tangan, kadang tangan kotor atau bersarung
- HP Android kelas bawah, sinyal tidak stabil
- Pengguna tidak selalu terbiasa dengan aplikasi yang rumit

## 3. Kepribadian

**Tegas, jelas, membantu.** Seperti petugas timbang yang ramah: memberi tahu angka apa adanya dan cara memperbaikinya, tanpa menyalahkan.

Hindari: kesan korporat yang dingin, ilustrasi berlebihan, istilah teknis tanpa penjelasan.

## 4. Prinsip

1. **Status dulu, rincian belakangan.** Warna dan kata status paling besar di layar.
2. **Angka mudah dibaca.** Format Indonesia: `5.120 kg`, `78,1%`.
3. **Sedikit mengetik.** Keyboard angka, tombol tambah/kurang, nilai awal yang sudah terisi.
4. **Selalu ada langkah berikutnya.** Status merah disertai tombol "Lihat pembagian rit".
5. **Warna tidak berdiri sendiri.** Selalu ditemani ikon dan teks.

## 5. Warna

| Token | Hex | Pemakaian | Teks di atasnya |
|-------|-----|-----------|-----------------|
| `primary` | `#14406B` | App bar, tombol utama | putih |
| `safe` | `#1E6B34` | Status aman | putih |
| `warning` | `#F5B301` | Status hampir batas | `#16202A` |
| `danger` | `#B3261E` | Status berlebih, hapus | putih |
| `background` | `#F6F7F9` | Latar | `#16202A` |
| `surface` | `#FFFFFF` | Kartu | `#16202A` |
| `textSecondary` | `#4A5663` | Keterangan | (dipakai di latar terang) |

## 6. Tipografi

Font: **Plus Jakarta Sans** (paket `google_fonts`; sertakan file font di aset agar jalan offline).

| Gaya | Ukuran | Tebal | Pemakaian |
|------|--------|-------|-----------|
| Display | 40 sp | 800 | Persentase muatan |
| Judul | 22 sp | 700 | Judul layar |
| Subjudul | 18 sp | 600 | Judul kartu |
| Isi | 16 sp | 400 | Teks utama |
| Keterangan | 14 sp | 400 | Info tambahan |

## 7. Komponen

- Tombol utama: tinggi 56 dp, lebar penuh, radius 12 dp
- Area sentuh minimal 48 × 48 dp
- Kartu: radius 16 dp, padding 16 dp
- Jarak memakai kelipatan 8 dp
- Ikon: Material Symbols; status memakai centang, segitiga peringatan, dan tanda stop

## 8. Daftar layar

| Kode | Layar | Isi utama | Aksi utama |
|------|-------|-----------|------------|
| S01 | Masuk / Daftar | Email, kata sandi, Google | Masuk |
| S02 | Beranda | Truk saya, riwayat terakhir, pengingat uji | **Cek Muatan** |
| S03 | Daftar truk | Kartu truk | Tambah truk |
| S04 | Form truk | Plat, JBI, berat kosong, masa berlaku uji, ukuran bak | Simpan |
| S05 | Input muatan | Truk terpilih, asal, tujuan, berat orang, barang, sumber berat (perkiraan/timbang) | Cek |
| S06 | Hasil cek | Status, meter, angka | Buat surat jalan / Lihat rit |
| S07 | Pembagian rit | Daftar rit dan isinya | Pakai pembagian ini |
| S08 | Surat jalan | QR, ringkasan | Bagikan |
| S09 | Pindai QR | Kamera | Pindai |
| S10 | Riwayat | Daftar perjalanan | Buka detail |
| S11 | Profil | Nama, nomor HP | Keluar |

Navigasi bawah: **Beranda · Truk · Riwayat · Profil**. Tombol pindai QR ada di app bar Beranda.

## 9. Wireframe layar kunci (S06)

```
┌─────────────────────────────┐
│ ←  Hasil Cek                │
├─────────────────────────────┤
│  ⛔  MUATAN BERLEBIH         │  ← blok merah
│        117,2%               │
│  ████████████████████▓▓▓    │
├─────────────────────────────┤
│  Muatan       6.000 kg      │
│  Batas        5.120 kg      │
│  Kelebihan      880 kg      │
├─────────────────────────────┤
│  [  LIHAT PEMBAGIAN RIT  ]  │
│  [      Ubah muatan      ]  │
│  Perkiraan. Acuan resmi     │
│  adalah hasil timbang.      │
└─────────────────────────────┘
```

## 10. Kondisi layar yang wajib didesain

| Kondisi | Contoh teks |
|---------|-------------|
| Belum ada truk | "Belum ada truk. Tambahkan dulu untuk mulai cek muatan." |
| Belum ada riwayat | "Perjalanan yang kamu simpan akan muncul di sini." |
| Offline | "Tidak ada internet. Data disimpan di HP dan dikirim nanti." |
| Data tidak valid | "JBI harus lebih besar dari berat kosong." |
| QR tidak dikenal | "Kode ini bukan surat jalan MuatPas." |
| Izin kamera ditolak | "Aktifkan izin kamera untuk memindai QR." |

## 11. Hasil yang diharapkan dari desain

- [ ] Wireframe S01–S11
- [ ] Desain jadi untuk S02, S05, S06, S08
- [ ] Komponen dan token warna di Figma atau `ThemeData`
- [ ] Ikon aplikasi (truk sederhana dengan tanda centang)
- [ ] Uji baca layar S06 di bawah sinar matahari
