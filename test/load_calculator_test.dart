import 'package:flutter_test/flutter_test.dart';
import 'package:muat_pas/core/constants/app_constants.dart';
import 'package:muat_pas/features/load_check/domain/cargo_item.dart';
import 'package:muat_pas/features/load_check/domain/load_calculator.dart';

void main() {
  group('LoadCalculator.maxPayloadKg', () {
    test('contoh PRD 7.3: JBI 8.250, kosong 3.000, orang 130 -> 5.120 kg',
        () {
      expect(
        LoadCalculator.maxPayloadKg(
          jbiKg: 8250,
          emptyWeightKg: 3000,
          crewWeightKg: 130,
        ),
        5120,
      );
    });

    test('berat orang bisa diubah', () {
      expect(
        LoadCalculator.maxPayloadKg(
          jbiKg: 5000,
          emptyWeightKg: 2500,
          crewWeightKg: 150,
        ),
        2350,
      );
    });
  });

  group('LoadCalculator.evaluate: tabel uji PRD 7.3', () {
    LoadCheckOutcome evaluateTotal(double totalKg) {
      return LoadCalculator.evaluate(
        jbiKg: 8250,
        emptyWeightKg: 3000,
        crewWeightKg: 130,
        items: [CargoItem(name: 'Muatan', qty: 1, unitWeightKg: totalKg)],
      );
    }

    test('4.000 kg -> 78,1% Aman', () {
      final result = evaluateTotal(4000) as LoadCheckSuccess;
      expect(result.totalCargoKg, 4000);
      expect(result.maxPayloadKg, 5120);
      expect(result.usagePercent, closeTo(78.125, 1e-9));
      expect(result.status, LoadStatus.safe);
      expect(result.excessKg, 0);
      expect(result.remainingKg, closeTo(1120, 1e-9));
    });

    test('4.608 kg -> 90,0% Hampir batas', () {
      final result = evaluateTotal(4608) as LoadCheckSuccess;
      expect(result.usagePercent, closeTo(90.0, 1e-9));
      expect(result.status, LoadStatus.nearLimit);
    });

    test('5.120 kg -> 100,0% Hampir batas', () {
      final result = evaluateTotal(5120) as LoadCheckSuccess;
      expect(result.usagePercent, closeTo(100.0, 1e-9));
      expect(result.status, LoadStatus.nearLimit);
      expect(result.remainingKg, closeTo(0, 1e-9));
    });

    test('5.121 kg -> Berlebih 1 kg', () {
      final result = evaluateTotal(5121) as LoadCheckSuccess;
      expect(result.usagePercent, closeTo(100.01953125, 1e-9));
      expect(result.status, LoadStatus.over);
      expect(result.excessKg, closeTo(1, 1e-9));
    });

    test('6.000 kg -> Berlebih 880 kg', () {
      final result = evaluateTotal(6000) as LoadCheckSuccess;
      expect(result.usagePercent, closeTo(117.1875, 1e-9));
      expect(result.status, LoadStatus.over);
      expect(result.excessKg, closeTo(880, 1e-9));
    });
  });

  group('LoadCalculator.evaluate: total beberapa barang', () {
    test('20 peti x 100 kg + 80 karung x 50 kg = 6.000 kg', () {
      final result = LoadCalculator.evaluate(
        jbiKg: 8250,
        emptyWeightKg: 3000,
        crewWeightKg: 130,
        items: const [
          CargoItem(name: 'Peti', qty: 20, unitWeightKg: 100),
          CargoItem(name: 'Karung beras', qty: 80, unitWeightKg: 50),
        ],
      ) as LoadCheckSuccess;
      expect(result.totalCargoKg, 6000);
      expect(result.status, LoadStatus.over);
    });

    test('daftar barang kosong -> 0 kg, Aman', () {
      final result = LoadCalculator.evaluate(
        jbiKg: 8250,
        emptyWeightKg: 3000,
        crewWeightKg: 130,
        items: const [],
      ) as LoadCheckSuccess;
      expect(result.totalCargoKg, 0);
      expect(result.usagePercent, 0);
      expect(result.status, LoadStatus.safe);
    });
  });

  group('LoadCalculator.evaluate: data tidak valid', () {
    test('muatan maksimum 0 atau negatif ditolak', () {
      expect(
        LoadCalculator.evaluate(
          jbiKg: 3130,
          emptyWeightKg: 3000,
          crewWeightKg: 130,
          items: const [CargoItem(name: 'A', qty: 1, unitWeightKg: 10)],
        ),
        isA<LoadCheckInvalidTruck>(),
      );
      expect(
        LoadCalculator.evaluate(
          jbiKg: 2000,
          emptyWeightKg: 3000,
          crewWeightKg: 130,
          items: const [CargoItem(name: 'A', qty: 1, unitWeightKg: 10)],
        ),
        isA<LoadCheckInvalidTruck>(),
      );
    });

    test('berat negatif ditolak', () {
      expect(
        LoadCalculator.evaluate(
          jbiKg: 8250,
          emptyWeightKg: 3000,
          crewWeightKg: -1,
          items: const [],
        ),
        isA<LoadCheckInvalidTruck>(),
      );
    });

    test('jumlah atau berat barang 0/negatif ditolak', () {
      for (final item in const [
        CargoItem(name: 'A', qty: 0, unitWeightKg: 10),
        CargoItem(name: 'A', qty: 1, unitWeightKg: 0),
        CargoItem(name: 'A', qty: -2, unitWeightKg: 10),
        CargoItem(name: 'A', qty: 1, unitWeightKg: -5),
      ]) {
        expect(
          LoadCalculator.evaluate(
            jbiKg: 8250,
            emptyWeightKg: 3000,
            crewWeightKg: 130,
            items: [item],
          ),
          isA<LoadCheckInvalidItems>(),
        );
      }
    });
  });

  group('LoadCalculator.statusForPercent', () {
    test('batas 90% dan 100%', () {
      expect(LoadCalculator.statusForPercent(89.99), LoadStatus.safe);
      expect(LoadCalculator.statusForPercent(90), LoadStatus.nearLimit);
      expect(LoadCalculator.statusForPercent(100), LoadStatus.nearLimit);
      expect(LoadCalculator.statusForPercent(100.01), LoadStatus.over);
    });
  });

  group('AppConstants', () {
    test('nilai produk', () {
      expect(AppConstants.nearLimitMinPercent, 90);
      expect(AppConstants.defaultCrewWeightKg, 130);
      expect(AppConstants.maxItemsPerTrip, 100);
    });

    test('payload QR surat jalan', () {
      final payload = AppConstants.qrPayloadForNote('trip_123');
      expect(payload, 'muatpas:note:trip_123');
      expect(AppConstants.noteIdFromQr(payload), 'trip_123');
      expect(AppConstants.noteIdFromQr('muatpas:note:'), isNull);
      expect(AppConstants.noteIdFromQr('https://contoh.id'), isNull);
    });
  });
}
