import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/widgets/feature_placeholder.dart';

/// S05 Input muatan (FR-03).
class LoadInputScreen extends StatelessWidget {
  const LoadInputScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cek Muatan')),
      body: FeaturePlaceholder(
        icon: Icons.playlist_add_outlined,
        title: 'Input muatan',
        message: 'Pilih truk, isi asal, tujuan, berat orang, daftar barang '
            '(nama, jumlah, berat per unit), dan sumber berat '
            '(perkiraan/timbang).\n\n'
            'Tombol Cek nonaktif bila daftar barang kosong.\n\n'
            'Form diisi pada Minggu 4; logika hitungnya sudah siap.',
        actions: [
          OutlinedButton(
            onPressed: () => context.push(AppRoutes.checkResult),
            child: const Text('Pratinjau layar hasil (S06)'),
          ),
        ],
      ),
    );
  }
}
