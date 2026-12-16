import 'package:flutter/material.dart';

import '../../../core/widgets/feature_placeholder.dart';

/// S09 Pindai QR (FR-07).
class QrScannerScreen extends StatelessWidget {
  const QrScannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pindai QR')),
      body: const FeaturePlaceholder(
        icon: Icons.qr_code_scanner,
        title: 'Pindai surat jalan',
        message: 'Arahkan kamera ke QR surat jalan. Bila izin kamera ditolak: '
            '"Aktifkan izin kamera untuk memindai QR." Bila kode tidak '
            'dikenal: "Kode ini bukan surat jalan MuatPas."\n\n'
            'Pemindai mobile_scanner disambungkan pada Minggu 6.',
      ),
    );
  }
}
