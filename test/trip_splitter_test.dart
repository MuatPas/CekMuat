import 'package:flutter_test/flutter_test.dart';
import 'package:muat_pas/features/load_check/domain/cargo_item.dart';
import 'package:muat_pas/features/load_check/domain/load_calculator.dart';
import 'package:muat_pas/features/load_check/domain/trip_splitter.dart';

void main() {
  group('TripSplitter.split: contoh PRD 7.4', () {
    test('20 peti x 100 kg + 80 karung x 50 kg, kapasitas 5.120 kg', () {
      final result = TripSplitter.split(
        items: const [
          CargoItem(name: 'Peti', qty: 20, unitWeightKg: 100),
          CargoItem(name: 'Karung beras', qty: 80, unitWeightKg: 50),
        ],
        maxPayloadKg: 5120,
      );

      expect(result.hasOversizedItems, isFalse);
      expect(result.trips, hasLength(2));

      final rit1 = result.trips[0];
      expect(rit1.totalWeightKg, closeTo(5100, 1e-9));
      expect(rit1.items, hasLength(2));
      expect(rit1.items[0], const CargoItem(name: 'Peti', qty: 20, unitWeightKg: 100));
      expect(
        rit1.items[1],
        const CargoItem(name: 'Karung beras', qty: 62, unitWeightKg: 50),
      );
      expect(rit1.usagePercentFor(5120), closeTo(99.609375, 1e-6));
      expect(rit1.statusFor(5120), LoadStatus.nearLimit);

      final rit2 = result.trips[1];
      expect(rit2.totalWeightKg, closeTo(900, 1e-9));
      expect(rit2.items, hasLength(1));
      expect(
        rit2.items.single,
        const CargoItem(name: 'Karung beras', qty: 18, unitWeightKg: 50),
      );
      expect(rit2.statusFor(5120), LoadStatus.safe);
    });
  });

  group('TripSplitter.split: barang terlalu berat', () {
    test('unit lebih berat dari kapasitas ditandai, tidak dibuatkan rit', () {
      const heavy = CargoItem(name: 'Mesin', qty: 1, unitWeightKg: 6000);
      const normal = CargoItem(name: 'Karung', qty: 2, unitWeightKg: 50);

      final result = TripSplitter.split(
        items: const [heavy, normal],
        maxPayloadKg: 5120,
      );

      expect(result.hasOversizedItems, isTrue);
      expect(result.oversizedItems, [heavy]);
      expect(result.trips, hasLength(1));
      expect(result.trips.single.totalWeightKg, 100);
      expect(result.trips.single.items, [normal]);
    });

    test('semua barang terlalu berat -> tidak ada rit', () {
      final result = TripSplitter.split(
        items: const [CargoItem(name: 'Mesin', qty: 2, unitWeightKg: 6000)],
        maxPayloadKg: 5120,
      );
      expect(result.trips, isEmpty);
      expect(result.hasOversizedItems, isTrue);
      expect(result.oversizedItems.single.qty, 2);
      expect(result.isEmpty, isFalse);
    });
  });

  group('TripSplitter.split: perilaku first-fit decreasing', () {
    test('semua muatan pas -> satu rit', () {
      final result = TripSplitter.split(
        items: const [
          CargoItem(name: 'A', qty: 1, unitWeightKg: 50),
          CargoItem(name: 'B', qty: 1, unitWeightKg: 25),
        ],
        maxPayloadKg: 100,
      );
      expect(result.trips, hasLength(1));
      expect(result.trips.single.totalWeightKg, 75);
    });

    test('mengisi rit pertama yang masih cukup sebelum membuka rit baru', () {
      // Unit terurut: 60, 40, 40, 30 dengan kapasitas 100.
      // Rit 1: 60 + 40 = 100; Rit 2: 40 + 30 = 70.
      final result = TripSplitter.split(
        items: const [
          CargoItem(name: 'A', qty: 1, unitWeightKg: 60),
          CargoItem(name: 'B', qty: 2, unitWeightKg: 40),
          CargoItem(name: 'C', qty: 1, unitWeightKg: 30),
        ],
        maxPayloadKg: 100,
      );

      expect(result.trips, hasLength(2));
      expect(result.trips[0].totalWeightKg, 100);
      expect(result.trips[0].items, const [
        CargoItem(name: 'A', qty: 1, unitWeightKg: 60),
        CargoItem(name: 'B', qty: 1, unitWeightKg: 40),
      ]);
      expect(result.trips[1].totalWeightKg, 70);
      expect(result.trips[1].items, const [
        CargoItem(name: 'B', qty: 1, unitWeightKg: 40),
        CargoItem(name: 'C', qty: 1, unitWeightKg: 30),
      ]);
    });

    test('tepat di batas kapasitas', () {
      final result = TripSplitter.split(
        items: const [CargoItem(name: 'A', qty: 2, unitWeightKg: 50)],
        maxPayloadKg: 100,
      );
      expect(result.trips, hasLength(1));
      expect(result.trips.single.totalWeightKg, 100);
      expect(result.trips.single.statusFor(100), LoadStatus.nearLimit);
    });

    test('barang seberat kapasitas tidak dianggap terlalu berat', () {
      final result = TripSplitter.split(
        items: const [CargoItem(name: 'A', qty: 1, unitWeightKg: 100)],
        maxPayloadKg: 100,
      );
      expect(result.hasOversizedItems, isFalse);
      expect(result.trips, hasLength(1));
    });

    test('daftar kosong', () {
      final result = TripSplitter.split(items: const [], maxPayloadKg: 5120);
      expect(result.trips, isEmpty);
      expect(result.oversizedItems, isEmpty);
      expect(result.isEmpty, isTrue);
    });
  });

  group('TripSplitter.split: input tidak valid', () {
    test('kapasitas 0 atau negatif ditolak', () {
      expect(
        () => TripSplitter.split(items: const [], maxPayloadKg: 0),
        throwsArgumentError,
      );
      expect(
        () => TripSplitter.split(items: const [], maxPayloadKg: -1),
        throwsArgumentError,
      );
    });

    test('barang tidak valid ditolak', () {
      expect(
        () => TripSplitter.split(
          items: const [CargoItem(name: 'A', qty: 0, unitWeightKg: 10)],
          maxPayloadKg: 100,
        ),
        throwsArgumentError,
      );
    });
  });
}
