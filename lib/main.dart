import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app.dart';
import 'core/firebase/firebase_bootstrap.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Font dibundel di assets/google_fonts agar tetap tampil saat offline.
  GoogleFonts.config.allowRuntimeFetching = false;

  await FirebaseBootstrap.initialize();

  runApp(const ProviderScope(child: MuatPasApp()));
}
