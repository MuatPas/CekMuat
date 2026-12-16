import 'package:flutter/material.dart';

import '../../../core/widgets/feature_placeholder.dart';

/// S07 Pembagian rit (FR-05).
class TripSplitScreen extends StatelessWidget {
  const TripSplitScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pembagian Rit')),
      body: const FeaturePlaceholder(
        icon: Icons.inventory_2_outlined,
        title: 'Saran pembagian rit',
        message: 'Daftar rit beserta isinya, tiap rit tidak melebihi batas '
            'muatan. Barang yang satu unitnya lebih berat dari batas truk '
            'ditandai "tidak bisa diangkut truk ini".\n\n'
            'Algoritma first-fit decreasing sudah siap di '
            'trip_splitter.dart; tampilan disusun pada Minggu 5.',
      ),
    );
  }
}
