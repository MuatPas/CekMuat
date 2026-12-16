import 'dart:math' as math;

import '../../../core/constants/app_constants.dart';
import 'cargo_item.dart';

/// Status hasil cek muatan (PRD bagian 7.2).
enum LoadStatus { safe, nearLimit, over }

/// Hasil perhitungan cek muatan.
sealed class LoadCheckOutcome {
  const LoadCheckOutcome();
}

/// Perhitungan berhasil.
class LoadCheckSuccess extends LoadCheckOutcome {
  const LoadCheckSuccess({
    required this.totalCargoKg,
    required this.maxPayloadKg,
    required this.usagePercent,
    required this.status,
  });

  final double totalCargoKg;
  final double maxPayloadKg;
  final double usagePercent;
  final LoadStatus status;

  /// Sisa kapasitas; negatif berarti kelebihan muatan.
  double get remainingKg => maxPayloadKg - totalCargoKg;

  /// Kelebihan muatan dalam kg (0 bila tidak berlebih).
  double get excessKg => math.max(0, totalCargoKg - maxPayloadKg);

  /// Sisa kapasitas yang masih bisa dipakai (0 bila berlebih).
  double get spareKg => math.max(0, maxPayloadKg - totalCargoKg);
}

/// Data truk tidak valid, mis. `muatanMaksKg ≤ 0`.
class LoadCheckInvalidTruck extends LoadCheckOutcome {
  const LoadCheckInvalidTruck({
    required this.maxPayloadKg,
    required this.message,
  });

  final double maxPayloadKg;
  final String message;
}

/// Ada barang dengan jumlah atau berat tidak valid.
class LoadCheckInvalidItems extends LoadCheckOutcome {
  const LoadCheckInvalidItems({required this.message});

  final String message;
}

/// Aturan hitung muatan (PRD bagian 7).
///
/// Kelas Dart murni tanpa dependensi Firebase/Flutter UI agar mudah diuji.
class LoadCalculator {
  const LoadCalculator._();

  /// `muatanMaksKg = jbiKg - beratKosongKg - beratOrangKg`.
  static double maxPayloadKg({
    required double jbiKg,
    required double emptyWeightKg,
    required double crewWeightKg,
  }) {
    return jbiKg - emptyWeightKg - crewWeightKg;
  }

  /// `totalMuatanKg = Σ (jumlah × beratPerUnitKg)`.
  static double totalCargoKg(Iterable<CargoItem> items) {
    var total = 0.0;
    for (final item in items) {
      total += item.totalWeightKg;
    }
    return total;
  }

  /// Status dari persentase pemakaian.
  ///
  /// - `safe`: persentase < 90
  /// - `nearLimit`: 90 ≤ persentase ≤ 100
  /// - `over`: persentase > 100
  static LoadStatus statusForPercent(double usagePercent) {
    if (usagePercent > AppConstants.fullPercent) return LoadStatus.over;
    if (usagePercent >= AppConstants.nearLimitMinPercent) {
      return LoadStatus.nearLimit;
    }
    return LoadStatus.safe;
  }

  /// Cek muatan lengkap.
  static LoadCheckOutcome evaluate({
    required double jbiKg,
    required double emptyWeightKg,
    required double crewWeightKg,
    required Iterable<CargoItem> items,
  }) {
    final maxPayload = maxPayloadKg(
      jbiKg: jbiKg,
      emptyWeightKg: emptyWeightKg,
      crewWeightKg: crewWeightKg,
    );

    final truckDataValid = maxPayload.isFinite &&
        maxPayload > 0 &&
        jbiKg > 0 &&
        jbiKg.isFinite &&
        emptyWeightKg >= 0 &&
        emptyWeightKg.isFinite &&
        crewWeightKg >= 0 &&
        crewWeightKg.isFinite;

    if (!truckDataValid) {
      return LoadCheckInvalidTruck(
        maxPayloadKg: maxPayload,
        message: 'Data truk tidak valid: JBI harus lebih besar dari '
            'berat kosong ditambah berat orang.',
      );
    }

    final itemList = items.toList(growable: false);
    if (itemList.any((item) => !item.isValid)) {
      return const LoadCheckInvalidItems(
        message: 'Jumlah dan berat barang harus lebih dari 0.',
      );
    }

    final total = totalCargoKg(itemList);
    final usagePercent = total / maxPayload * AppConstants.fullPercent;

    return LoadCheckSuccess(
      totalCargoKg: total,
      maxPayloadKg: maxPayload,
      usagePercent: usagePercent,
      status: statusForPercent(usagePercent),
    );
  }
}
