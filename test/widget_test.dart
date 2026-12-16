import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:muat_pas/app.dart';

void main() {
  setUpAll(() {
    // Font dibundel di assets/google_fonts; jangan mengunduh saat uji.
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('Beranda menampilkan kondisi belum ada truk dan navigasi bawah',
      (tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: MuatPasApp()),
    );
    await tester.pumpAndSettle();

    expect(
      find.text('Belum ada truk. Tambahkan dulu untuk mulai cek muatan.'),
      findsOneWidget,
    );
    expect(find.text('CEK MUATAN'), findsOneWidget);
    expect(find.text('Beranda'), findsWidgets);
    expect(find.text('Truk'), findsOneWidget);
    expect(find.text('Riwayat'), findsOneWidget);
    expect(find.text('Profil'), findsOneWidget);
  });

  testWidgets('Navigasi ke tab Truk lalu ke form tambah truk',
      (tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: MuatPasApp()),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Truk'));
    await tester.pumpAndSettle();
    expect(find.text('Truk Saya'), findsOneWidget);
    expect(find.text('Belum ada truk'), findsOneWidget);

    await tester.tap(find.text('Tambah truk'));
    await tester.pumpAndSettle();
    expect(find.text('Tambah Truk'), findsWidgets);
    expect(find.text('Data truk baru'), findsOneWidget);
  });

  testWidgets('Tombol Cek Muatan membuka layar input muatan',
      (tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: MuatPasApp()),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('CEK MUATAN'));
    await tester.pumpAndSettle();
    expect(find.text('Input muatan'), findsOneWidget);
    expect(find.text('Cek Muatan'), findsOneWidget);
  });

  testWidgets('Tombol pindai QR di app bar membuka layar pemindai',
      (tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: MuatPasApp()),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Pindai QR surat jalan'));
    await tester.pumpAndSettle();
    expect(find.text('Pindai surat jalan'), findsOneWidget);
  });
}
