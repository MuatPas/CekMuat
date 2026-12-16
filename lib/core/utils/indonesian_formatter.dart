import 'package:intl/intl.dart';

/// Format angka Indonesia: titik ribuan, koma desimal.
///
/// Contoh: `5.120 kg`, `78,1%`.
class IndonesianFormatter {
  const IndonesianFormatter._();

  static final NumberFormat _kg = NumberFormat('#,##0.#', 'id_ID');
  static final NumberFormat _percent = NumberFormat('#,##0.0', 'id_ID');
  static final NumberFormat _number = NumberFormat('#,##0.#', 'id_ID');
  static final DateFormat _date = DateFormat('d MMMM yyyy', 'id_ID');

  /// `5120` -> `5.120 kg`.
  static String kg(num value) => '${_kg.format(value)} kg';

  /// `78.125` -> `78,1%`.
  static String percent(num value) => '${_percent.format(value)}%';

  /// `5120` -> `5.120` (tanpa satuan).
  static String number(num value) => _number.format(value);

  /// `DateTime(2027, 1, 1)` -> `1 Januari 2027`.
  static String date(DateTime value) => _date.format(value);
}
