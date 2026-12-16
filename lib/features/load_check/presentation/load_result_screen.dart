import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/widgets/feature_placeholder.dart';

/// S06 Hasil cek (FR-04).
class LoadResultScreen extends StatelessWidget {
  const LoadResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hasil Cek')),
      body: FeaturePlaceholder(
        icon: Icons.speed_outlined,
        title: 'Hasil cek muatan',
        message: 'Status (Aman / Hampir batas / Berlebih), meter, total kg, '
            'batas kg, persentase, dan selisih kg tampil di sini. Berlebih '
            'mengunci surat jalan dan menampilkan tombol "Lihat pembagian '
            'rit".\n\n'
            'Disclaimer: perkiraan; acuan resmi adalah hasil timbang.\n\n'
            'Layar disusun pada Minggu 4.',
        actions: [
          OutlinedButton(
            onPressed: () => context.push(AppRoutes.checkSplit),
            child: const Text('Pratinjau pembagian rit (S07)'),
          ),
          FilledButton(
            onPressed: () => context.push(AppRoutes.deliveryNote('contoh')),
            child: const Text('Pratinjau surat jalan (S08)'),
          ),
        ],
      ),
    );
  }
}
