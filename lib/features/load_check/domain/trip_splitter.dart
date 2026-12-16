import 'cargo_item.dart';
import 'load_calculator.dart';

/// Satu rit hasil pembagian muatan.
class TripPlan {
  const TripPlan({required this.items, required this.totalWeightKg});

  final List<CargoItem> items;
  final double totalWeightKg;

  double usagePercentFor(double maxPayloadKg) =>
      totalWeightKg / maxPayloadKg * 100;

  LoadStatus statusFor(double maxPayloadKg) =>
      LoadCalculator.statusForPercent(usagePercentFor(maxPayloadKg));
}

/// Hasil pembagian rit.
class TripSplitResult {
  const TripSplitResult({
    required this.maxPayloadKg,
    required this.trips,
    required this.oversizedItems,
  });

  final double maxPayloadKg;
  final List<TripPlan> trips;

  /// Barang dengan satu unit lebih berat dari batas truk ini.
  final List<CargoItem> oversizedItems;

  bool get hasOversizedItems => oversizedItems.isNotEmpty;
  bool get isEmpty => trips.isEmpty && oversizedItems.isEmpty;
}

/// Pembagian rit dengan algoritma first-fit decreasing (PRD bagian 7.4).
///
/// Kelas Dart murni tanpa dependensi Firebase/Flutter UI agar mudah diuji.
class TripSplitter {
  const TripSplitter._();

  /// Membagi [items] ke beberapa rit yang tiap ritnya tidak melebihi
  /// [maxPayloadKg].
  ///
  /// 1. Unit barang yang lebih berat dari kapasitas ditandai di
  ///    [TripSplitResult.oversizedItems] dan tidak dibuatkan rit.
  /// 2. Unit diurutkan dari yang terberat.
  /// 3. Tiap unit masuk ke rit pertama yang masih cukup; bila tidak ada,
  ///    dibuat rit baru.
  static TripSplitResult split({
    required List<CargoItem> items,
    required double maxPayloadKg,
  }) {
    if (!maxPayloadKg.isFinite || maxPayloadKg <= 0) {
      throw ArgumentError.value(
        maxPayloadKg,
        'maxPayloadKg',
        'Batas muatan harus lebih dari 0 kg.',
      );
    }

    const epsilon = 1e-9;
    final oversized = <CargoItem>[];
    final units = <_Unit>[];
    var unitOrder = 0;

    for (var itemIndex = 0; itemIndex < items.length; itemIndex++) {
      final item = items[itemIndex];
      if (!item.isValid) {
        throw ArgumentError.value(
          item,
          'items',
          'Jumlah dan berat barang harus lebih dari 0.',
        );
      }
      if (item.unitWeightKg > maxPayloadKg + epsilon) {
        oversized.add(item);
        continue;
      }
      for (var i = 0; i < item.qty; i++) {
        units.add(
          _Unit(
            itemIndex: itemIndex,
            item: item,
            weightKg: item.unitWeightKg,
            order: unitOrder++,
          ),
        );
      }
    }

    // Terberat dulu; bila sama, pertahankan urutan asli.
    units.sort((a, b) {
      final byWeight = b.weightKg.compareTo(a.weightKg);
      if (byWeight != 0) return byWeight;
      return a.order.compareTo(b.order);
    });

    final bins = <_Bin>[];
    for (final unit in units) {
      _Bin? target;
      for (final bin in bins) {
        if (bin.loadKg + unit.weightKg <= maxPayloadKg + epsilon) {
          target = bin;
          break;
        }
      }
      if (target == null) {
        target = _Bin();
        bins.add(target);
      }
      target.add(unit);
    }

    return TripSplitResult(
      maxPayloadKg: maxPayloadKg,
      trips: List<TripPlan>.unmodifiable(bins.map((bin) => bin.toPlan())),
      oversizedItems: List<CargoItem>.unmodifiable(oversized),
    );
  }
}

class _Unit {
  const _Unit({
    required this.itemIndex,
    required this.item,
    required this.weightKg,
    required this.order,
  });

  final int itemIndex;
  final CargoItem item;
  final double weightKg;
  final int order;
}

class _Bin {
  final List<_Unit> _units = [];
  double loadKg = 0;

  void add(_Unit unit) {
    _units.add(unit);
    loadKg += unit.weightKg;
  }

  TripPlan toPlan() {
    final countsByItem = <int, int>{};
    for (final unit in _units) {
      countsByItem.update(unit.itemIndex, (value) => value + 1,
          ifAbsent: () => 1);
    }

    final sortedIndexes = countsByItem.keys.toList()..sort();
    final grouped = <CargoItem>[
      for (final index in sortedIndexes)
        CargoItem(
          name: _units.firstWhere((u) => u.itemIndex == index).item.name,
          qty: countsByItem[index]!,
          unitWeightKg:
              _units.firstWhere((u) => u.itemIndex == index).item.unitWeightKg,
        ),
    ];

    return TripPlan(
      items: List<CargoItem>.unmodifiable(grouped),
      totalWeightKg: loadKg,
    );
  }
}
