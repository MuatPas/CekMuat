import 'package:flutter/material.dart';

import '../../../core/widgets/feature_placeholder.dart';

/// S04 Form truk (FR-02): plat, JBI, berat kosong, masa uji, ukuran bak.
class TruckFormScreen extends StatelessWidget {
  const TruckFormScreen({super.key, this.truckId});

  /// Null saat menambah truk baru.
  final String? truckId;

  @override
  Widget build(BuildContext context) {
    final isEdit = truckId != null;
    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Ubah Truk' : 'Tambah Truk')),
      body: FeaturePlaceholder(
        icon: Icons.edit_note_outlined,
        title: isEdit ? 'Ubah data truk' : 'Data truk baru',
        message: 'Isian: plat nomor, JBI (kg), berat kosong (kg), masa '
            'berlaku uji berkala, dan ukuran bak. Data ditolak bila JBI '
            'tidak lebih besar dari berat kosong.\n\n'
            'Form dan penyimpanan Firestore diisi pada Minggu 3.',
      ),
    );
  }
}
