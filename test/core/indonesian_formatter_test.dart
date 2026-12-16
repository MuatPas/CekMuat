import 'package:flutter_test/flutter_test.dart';
import 'package:muat_pas/core/utils/indonesian_formatter.dart';

void main() {
  group('IndonesianFormatter', () {
    test('kg memakai titik ribuan', () {
      expect(IndonesianFormatter.kg(5120), '5.120 kg');
      expect(IndonesianFormatter.kg(5121), '5.121 kg');
      expect(IndonesianFormatter.kg(0), '0 kg');
    });

    test('kg dengan pecahan memakai koma desimal', () {
      expect(IndonesianFormatter.kg(5121.5), '5.121,5 kg');
    });

    test('persen satu angka desimal sesuai tabel PRD', () {
      expect(IndonesianFormatter.percent(78.125), '78,1%');
      expect(IndonesianFormatter.percent(90), '90,0%');
      expect(IndonesianFormatter.percent(100), '100,0%');
      expect(IndonesianFormatter.percent(117.1875), '117,2%');
    });

    test('angka tanpa satuan', () {
      expect(IndonesianFormatter.number(6000), '6.000');
    });
  });
}
