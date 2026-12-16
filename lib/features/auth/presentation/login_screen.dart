import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/widgets/feature_placeholder.dart';

/// S01 Masuk / Daftar (FR-01).
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Masuk / Daftar')),
      body: FeaturePlaceholder(
        icon: Icons.lock_outline,
        title: 'Masuk atau daftar',
        message: 'Email, kata sandi, dan login Google diisi pada Minggu 2. '
            'Reset kata sandi juga tersedia di sini.',
        actions: [
          FilledButton(
            onPressed: () => context.go(AppRoutes.home),
            child: const Text('Lanjut tanpa masuk (sementara)'),
          ),
        ],
      ),
    );
  }
}
