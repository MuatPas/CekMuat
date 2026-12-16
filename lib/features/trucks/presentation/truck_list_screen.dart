import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/widgets/feature_placeholder.dart';

/// S03 Daftar truk (FR-02).
class TruckListScreen extends StatelessWidget {
  const TruckListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Truk Saya'),
        actions: [
          IconButton(
            tooltip: 'Tambah truk',
            icon: const Icon(Icons.add),
            onPressed: () => context.go(AppRoutes.truckNew),
          ),
        ],
      ),
      body: FeaturePlaceholder(
        icon: Icons.local_shipping_outlined,
        title: 'Belum ada truk',
        message: 'Belum ada truk. Tambahkan dulu untuk mulai cek muatan.',
        actions: [
          FilledButton.icon(
            onPressed: () => context.go(AppRoutes.truckNew),
            icon: const Icon(Icons.add),
            label: const Text('Tambah truk'),
          ),
        ],
      ),
    );
  }
}
