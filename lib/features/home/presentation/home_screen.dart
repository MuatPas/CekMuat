import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_dimens.dart';
import '../../../core/widgets/feature_placeholder.dart';

/// S02 Beranda.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('MuatPas'),
        actions: [
          IconButton(
            tooltip: 'Pindai QR surat jalan',
            icon: const Icon(Icons.qr_code_scanner),
            onPressed: () => context.push(AppRoutes.scan),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            Text('Beranda', style: textTheme.titleLarge),
            const SizedBox(height: AppSpacing.md),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.cardPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text('Truk saya', style: textTheme.titleMedium),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Belum ada truk. Tambahkan dulu untuk mulai cek muatan.',
                      style: textTheme.bodySmall,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    OutlinedButton.icon(
                      onPressed: () => context.go(AppRoutes.truckNew),
                      icon: const Icon(Icons.add),
                      label: const Text('Tambah truk'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            FilledButton.icon(
              onPressed: () => context.push(AppRoutes.check),
              icon: const Icon(Icons.scale_outlined),
              label: const Text('CEK MUATAN'),
            ),
            const SizedBox(height: AppSpacing.md),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.cardPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Riwayat terakhir', style: textTheme.titleMedium),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Perjalanan yang kamu simpan akan muncul di sini.',
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            const FeaturePlaceholder(
              icon: Icons.construction_outlined,
              title: 'Setup proyek selesai',
              message: 'Tema, navigasi, konstanta, dan logika hitung muatan '
                  'sudah tersedia. Layar diisi bertahap sesuai jadwal '
                  'SCOPE.md (Minggu 2–8).',
            ),
          ],
        ),
      ),
    );
  }
}
