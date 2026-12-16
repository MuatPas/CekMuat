import 'package:flutter/material.dart';

import '../../../core/widgets/feature_placeholder.dart';

/// Detail perjalanan dari riwayat.
class TripDetailScreen extends StatelessWidget {
  const TripDetailScreen({super.key, required this.tripId});

  final String tripId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Perjalanan')),
      body: FeaturePlaceholder(
        icon: Icons.receipt_long_outlined,
        title: 'Perjalanan $tripId',
        message: 'Status perjalanan: draf, siap, berangkat, selesai, atau '
            'batal. Data truk diambil dari salinan (truckSnapshot) agar '
            'riwayat tidak berubah saat data truk diubah.\n\n'
            'Detail dan aksi Berangkat/Selesai diisi pada Minggu 5.',
      ),
    );
  }
}
