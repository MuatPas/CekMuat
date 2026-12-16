import 'package:flutter/material.dart';

import '../../../core/widgets/feature_placeholder.dart';

/// S10 Riwayat perjalanan (FR-08).
class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat')),
      body: const FeaturePlaceholder(
        icon: Icons.history,
        title: 'Riwayat perjalanan',
        message: 'Perjalanan yang kamu simpan akan muncul di sini, '
            'terurut dari yang terbaru, lengkap dengan statusnya. '
            'Query: trips where ownerId == uid orderBy createdAt desc '
            '(butuh indeks di DATABASE.md).\n\n'
            'Riwayat dan detail disambungkan ke Firestore pada Minggu 5.',
      ),
    );
  }
}
