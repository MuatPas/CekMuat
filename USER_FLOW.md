# User Flow: MuatPas

Kode layar (S01 dan seterusnya) mengacu ke `DESIGN_BRIEF.md`.

## 1. Alur masuk dan persiapan

```mermaid
flowchart TD
    A([Buka aplikasi]) --> B{Sudah masuk?}
    B -- Belum --> C["S01 Masuk / Daftar"]
    C --> D{Berhasil?}
    D -- Tidak --> C
    D -- Ya --> E
    B -- Sudah --> E["S02 Beranda"]
    E --> F{Sudah punya truk?}
    F -- Belum --> G["S04 Form truk"]
    G --> H{Data valid?}
    H -- Tidak --> G
    H -- Ya --> E
    F -- Sudah --> I([Siap cek muatan])
```

## 2. Alur utama: cek muatan sampai surat jalan

```mermaid
flowchart TD
    A["S02 Tekan Cek Muatan"] --> B["S05 Pilih truk, isi asal, tujuan, barang"]
    B --> C["Hitung muatan"]
    C --> D{"S06 Status?"}
    D -- Aman --> F
    D -- Hampir batas --> E["Tampilkan saran timbang dulu"]
    E --> F["Buat surat jalan"]
    D -- Berlebih --> G["S07 Pembagian rit"]
    G --> H{Terima saran?}
    H -- Tidak --> B
    H -- Ya --> I["Simpan tiap rit sebagai draf"]
    I --> J["Buka salah satu rit"]
    J --> F
    F --> K["S08 Surat jalan + QR"]
    K --> L["Berangkat"]
    L --> M["Tandai selesai"]
    M --> N["S10 Riwayat"]
```

## 3. Alur verifikasi QR

```mermaid
flowchart TD
    A["S09 Pindai QR"] --> B{Izin kamera?}
    B -- Ditolak --> C["Arahkan ke pengaturan"]
    B -- Diizinkan --> D["Baca kode"]
    D --> E{Surat jalan ditemukan?}
    E -- Ya --> F["Tampilkan ringkasan"]
    E -- Tidak --> G["Kode tidak dikenal"]
    E -- Offline --> H["Minta sambungkan internet"]
```

## 4. Status perjalanan

```mermaid
stateDiagram-v2
    [*] --> draft
    draft --> ready: surat jalan dibuat
    ready --> onRoute: tekan Berangkat
    onRoute --> done: tekan Selesai
    draft --> cancelled
    ready --> cancelled
    done --> [*]
    cancelled --> [*]
```

Setelah status `ready`, data muatan tidak bisa diubah. Bila ada perubahan, batalkan dan buat perjalanan baru.

## 5. Fase 2: muatan balik

```mermaid
flowchart TD
    A["Pengirim pasang muatan"] --> B["Status: open"]
    C["Sopir cari muatan searah"] --> D["Lihat detail"]
    B --> D
    D --> E["Nyatakan minat"]
    E --> F["Pengirim lihat daftar peminat"]
    F --> G["Pengirim hubungi sopir"]
    G --> H{Sepakat?}
    H -- Ya --> I["Status: taken"]
    H -- Tidak --> F
    I --> J["Sopir jalankan cek muatan"]
```

## 6. Kasus khusus

| Kasus | Perilaku aplikasi |
|-------|-------------------|
| Satu barang lebih berat dari batas | Tandai barang tersebut, jangan buat rit |
| Daftar barang kosong | Tombol Cek nonaktif |
| Jumlah atau berat 0 atau negatif | Tolak dengan pesan di bawah kolom |
| Truk dihapus, riwayat masih ada | Riwayat tetap tampil dari salinan data truk |
| Truk diubah setelah perjalanan dibuat | Perjalanan lama tidak berubah |
| Masa uji berkala habis | Peringatan sebelum membuat surat jalan |
| Aplikasi ditutup saat mengisi | Draf dipulihkan |
| Offline saat membuat surat jalan | Tersimpan di HP; QR baru bisa diverifikasi orang lain setelah terkirim |
