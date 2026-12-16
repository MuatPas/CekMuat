import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/widgets/feature_placeholder.dart';

/// S11 Profil (FR-01: keluar).
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: FeaturePlaceholder(
        icon: Icons.person_outline,
        title: 'Profil pengguna',
        message: 'Nama dan nomor HP bisa diubah di sini. Tidak meminta data '
            'KTP dan tidak melacak lokasi di MVP.\n\n'
            'Profil dan tombol keluar disambungkan ke Firebase Auth pada '
            'Minggu 2.',
        actions: [
          OutlinedButton(
            onPressed: () => context.go(AppRoutes.login),
            child: const Text('Keluar'),
          ),
        ],
      ),
    );
  }
}
