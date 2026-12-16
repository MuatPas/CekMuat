import 'package:flutter/material.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/widgets/feature_placeholder.dart';

/// S08 Surat jalan digital + QR (FR-06).
class DeliveryNoteScreen extends StatelessWidget {
  const DeliveryNoteScreen({super.key, required this.tripId});

  final String tripId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Surat Jalan')),
      body: FeaturePlaceholder(
        icon: Icons.qr_code_2_outlined,
        title: 'Surat jalan digital',
        message: 'Hanya bisa dibuat bila status bukan berlebih. QR berisi '
            '"${AppConstants.qrPayloadForNote(tripId)}".\n\n'
            'Isi: plat, asal, tujuan, daftar barang, total kg, batas kg, '
            'status, sumber berat, dan waktu terbit. Tidak memuat data '
            'pribadi.\n\n'
            'Surat jalan, QR, dan bagikan diisi pada Minggu 6.',
      ),
    );
  }
}
