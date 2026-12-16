import 'package:flutter/foundation.dart';

/// Satu baris barang pada muatan.
///
/// Disimpan di Firestore sebagai `{ name, qty, unitWeightKg }`
/// (lihat DATABASE.md, koleksi `trips.items`).
@immutable
class CargoItem {
  const CargoItem({
    required this.name,
    required this.qty,
    required this.unitWeightKg,
  });

  final String name;

  /// Jumlah unit barang (bilangan bulat positif).
  final int qty;

  /// Berat satu unit dalam kg.
  final double unitWeightKg;

  /// Berat total baris ini: `qty × unitWeightKg`.
  double get totalWeightKg => qty * unitWeightKg;

  /// Validasi dasar sesuai USER_FLOW bagian 6:
  /// jumlah atau berat 0/negatif ditolak.
  bool get isValid =>
      qty > 0 && unitWeightKg > 0 && unitWeightKg.isFinite;

  CargoItem copyWith({String? name, int? qty, double? unitWeightKg}) {
    return CargoItem(
      name: name ?? this.name,
      qty: qty ?? this.qty,
      unitWeightKg: unitWeightKg ?? this.unitWeightKg,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CargoItem &&
        other.name == name &&
        other.qty == qty &&
        other.unitWeightKg == unitWeightKg;
  }

  @override
  int get hashCode => Object.hash(name, qty, unitWeightKg);

  @override
  String toString() =>
      'CargoItem(name: $name, qty: $qty, unitWeightKg: $unitWeightKg)';
}
