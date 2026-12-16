import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

/// Inisialisasi Firebase yang tidak membuat aplikasi gagal saat konfigurasi
/// proyek Firebase belum ditambahkan.
///
/// Setelah menjalankan `flutterfire configure` (lihat README.md), tambahkan
/// `google-services.json` ke `android/app/`, lalu aplikasi akan memakai opsi
/// dari file tersebut tanpa perlu mengubah kelas ini.
class FirebaseBootstrap {
  const FirebaseBootstrap._();

  static Future<bool> initialize() async {
    try {
      await Firebase.initializeApp();
      return true;
    } catch (error) {
      debugPrint(
        'MuatPas: Firebase belum dikonfigurasi ($error). '
        'Tambahkan android/app/google-services.json agar auth dan Firestore aktif.',
      );
      return false;
    }
  }
}
