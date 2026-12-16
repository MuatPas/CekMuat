# MuatPas

Aplikasi Flutter untuk pemilik dan sopir truk kecil: mengecek apakah muatan
masih di dalam batas sebelum berangkat, menyarankan pembagian rit bila berlebih,
dan membuat surat jalan digital ber-QR.

Dokumen proyek:

| Dokumen | Isi |
|---------|-----|
| [PRD.md](PRD.md) | Fitur, aturan hitung, contoh uji, teknologi |
| [SCOPE.md](SCOPE.md) | Batasan MVP, jadwal 8 minggu, definisi selesai |
| [DESIGN_BRIEF.md](DESIGN_BRIEF.md) | Warna, tipografi, komponen, daftar layar S01–S11 |
| [USER_FLOW.md](USER_FLOW.md) | Alur masuk, cek muatan, QR, status perjalanan |
| [DATABASE.md](DATABASE.md) | Skema Cloud Firestore, aturan keamanan, indeks |

## Status: fondasi selesai (Minggu 2)

Yang sudah ada di repositori ini:

- Proyek Flutter (Android) `muat_pas`, application ID `id.muatpas.muat_pas`,
  minSdk 26 (Android 8.0), label aplikasi "MuatPas".
- Tema Material 3 sesuai `DESIGN_BRIEF.md`: token warna, Plus Jakarta Sans
  (dibundel di `assets/google_fonts/` agar jalan offline), ukuran tombol 56 dp,
  radius kartu 16 dp, navigasi bawah.
- Navigasi `go_router` untuk semua layar S01–S11 (kerangka + placeholder).
- Konstanta produk: ambang 90%, berat orang awal 130 kg, batas 100 barang,
  pengingat uji 30 hari, format QR `muatpas:note:{noteId}`.
- Logika Dart murni (tanpa Firebase/UI) beserta unit test:
  - `load_calculator.dart` — aturan hitung & status (PRD 7.1–7.3)
  - `trip_splitter.dart` — pembagian rit first-fit decreasing (PRD 7.4)
  - `indonesian_formatter.dart` — format `5.120 kg`, `78,1%`
- Aturan keamanan Firestore (`firestore.rules`), indeks
  (`firestore.indexes.json`), dan konfigurasi emulator (`firebase.json`).
- Inisialisasi Firebase yang aman: aplikasi tetap bisa dijalankan dan diuji
  sebelum proyek Firebase dikonfigurasi.

Belum diisi (sesuai jadwal `SCOPE.md`): layar login/registrasi, CRUD truk,
form input muatan, layar hasil, pembagian rit, surat jalan + QR, pemindai,
riwayat, mode offline lanjutan.

## Teknologi

| Kebutuhan | Paket |
|-----------|-------|
| Framework | Flutter 3.47.4 / Dart 3.13.3 |
| State management | `flutter_riverpod` |
| Navigasi | `go_router` |
| Auth & data | `firebase_core`, `firebase_auth`, `cloud_firestore`, `google_sign_in` |
| QR | `qr_flutter`, `mobile_scanner` |
| Font | `google_fonts` + font bundel `assets/google_fonts/` |
| Format Indonesia | `intl`, `flutter_localizations` |
| Offline | Firestore persistence (bawaan Android) + `connectivity_plus`, `shared_preferences` |
| PDF (P1) | `pdf`, `printing` |

## Prasyarat

- Flutter SDK 3.47.4 stable (Dart 3.13.3). Di mesin ini SDK ada di
  `C:\Users\Isep\develop\flutter\bin`; tambahkan ke `PATH` bila belum.
- Android SDK (minimal platform API 26) dan JDK 17+.
- Perangkat/emulator Android untuk `flutter run`.

## Menjalankan

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

## Konfigurasi Firebase

Aplikasi berjalan tanpa Firebase (placeholder). Untuk mengaktifkan Auth dan
Firestore:

1. Buat proyek Firebase dan daftarkan aplikasi Android dengan package name
   `id.muatpas.muat_pas`.
2. Aktifkan **Authentication**: provider Email/Password dan Google.
3. Buat **Cloud Firestore** (mode produksi).
4. Pasang FlutterFire CLI lalu jalankan dari akar proyek:

   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```

   Perintah ini membuat `lib/firebase_options.dart` dan menaruh
   `android/app/google-services.json`. Proyek ini sudah menerapkan plugin
   Google Services secara otomatis bila file tersebut ada.
5. Deploy aturan dan indeks:

   ```bash
   firebase deploy --only firestore:rules,firestore:indexes
   ```

> Aturan di `firestore.rules` adalah salinan dari `DATABASE.md` dan **belum
> diuji** di emulator/Playground. Uji dengan dua akun berbeda sebelum rilis
> (lihat definisi selesai di `SCOPE.md`).

## Struktur folder

```text
lib/
  main.dart                        inisialisasi font offline + Firebase + ProviderScope
  app.dart                         MaterialApp.router, tema, locale Indonesia
  core/
    constants/app_constants.dart   ambang 90%, berat orang 130 kg, prefix QR
    firebase/firebase_bootstrap.dart
    router/app_router.dart         rute S01–S11 + navigasi bawah
    router/app_routes.dart
    theme/app_colors.dart          token warna DESIGN_BRIEF
    theme/app_dimens.dart          jarak 8 dp, radius, ukuran sentuh
    theme/app_theme.dart           ThemeData Material 3
    utils/indonesian_formatter.dart
    widgets/feature_placeholder.dart
  features/
    auth/                          S01
    home/                          S02
    trucks/                        S03, S04
    load_check/
      domain/load_calculator.dart  logika murni + unit test
      domain/trip_splitter.dart    logika murni + unit test
      domain/cargo_item.dart
      presentation/                S05, S06, S07
    delivery_note/                 S08, S09
    history/                       S10
    profile/                       S11
    shell/                         navigasi bawah
test/
  load_calculator_test.dart        tabel uji PRD 7.3
  trip_splitter_test.dart          contoh PRD 7.4
  core/indonesian_formatter_test.dart
  widget_test.dart
assets/google_fonts/               Plus Jakarta Sans 400/600/700/800
firestore.rules                    aturan keamanan (DATABASE.md)
firestore.indexes.json             indeks trips & loads
firebase.json
```

## Langkah berikutnya

1. Minggu 2: sambungkan Firebase Auth (email + Google), redirect login di
   `app_router.dart`, isi layar S01 dan profil.
2. Minggu 3: model truk, repository Firestore, CRUD S03/S04 dengan validasi
   JBI > berat kosong.
3. Minggu 4: form S05, layar hasil S06 memakai `LoadCalculator`.
