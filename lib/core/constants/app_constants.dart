/// Konstanta produk MuatPas. Lihat PRD.md bagian 7 dan DATABASE.md.
class AppConstants {
  const AppConstants._();

  /// Batas bawah status "Hampir batas" dalam persen.
  ///
  /// Keputusan produk sebagai jarak aman, bukan angka dari peraturan.
  static const double nearLimitMinPercent = 90;

  /// Persentase muatan penuh.
  static const double fullPercent = 100;

  /// Berat awal sopir + kernet + penumpang (kg). Bisa diubah pengguna.
  static const double defaultCrewWeightKg = 130;

  /// Jumlah maksimal baris barang dalam satu perjalanan.
  static const int maxItemsPerTrip = 100;

  /// Pengingat masa uji berkala ditampilkan sekian hari sebelum habis (FR-09).
  static const int inspectionReminderDays = 30;

  /// Awalan isi QR surat jalan: `muatpas:note:{noteId}`.
  static const String qrNotePrefix = 'muatpas:note:';

  static String qrPayloadForNote(String noteId) => '$qrNotePrefix$noteId';

  /// Mengembalikan noteId bila [raw] adalah QR surat jalan MuatPas.
  static String? noteIdFromQr(String raw) {
    final value = raw.trim();
    if (!value.startsWith(qrNotePrefix)) return null;
    final id = value.substring(qrNotePrefix.length);
    return id.isEmpty ? null : id;
  }

  /// Nama koleksi Firestore (DATABASE.md).
  static const String usersCollection = 'users';
  static const String trucksCollection = 'trucks';
  static const String tripsCollection = 'trips';
  static const String deliveryNotesCollection = 'deliveryNotes';
}
