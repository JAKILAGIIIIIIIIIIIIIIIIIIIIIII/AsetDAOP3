import 'package:flutter/material.dart';

class EditInventoryScreen extends StatefulWidget {
  final Map<String, String> initialData;

  const EditInventoryScreen({super.key, required this.initialData});

  @override
  State<EditInventoryScreen> createState() => _EditInventoryScreenState();
}

class _EditInventoryScreenState extends State<EditInventoryScreen> {
  late TextEditingController kategoriController;
  late TextEditingController namaLokasiController;
  late TextEditingController unitController;
  late TextEditingController inventarisController;
  late TextEditingController snController;
  late TextEditingController jenisController;
  late TextEditingController namaController;
  late TextEditingController tanggalMasukController;
  late TextEditingController logoController;

  @override
  void initState() {
    super.initState();
    kategoriController = TextEditingController(text: widget.initialData['kategori']);
    namaLokasiController = TextEditingController(text: widget.initialData['nama_lokasi']);
    unitController = TextEditingController(text: widget.initialData['unit']);
    inventarisController = TextEditingController(text: widget.initialData['inventaris']);
    snController = TextEditingController(text: widget.initialData['sn']);
    jenisController = TextEditingController(text: widget.initialData['jenis']);
    namaController = TextEditingController(text: widget.initialData['nama']);
    tanggalMasukController = TextEditingController(text: widget.initialData['tanggal_masuk']);
    logoController = TextEditingController(text: widget.initialData['logo']);
  }

  @override
  void dispose() {
    kategoriController.dispose();
    namaLokasiController.dispose();
    unitController.dispose();
    inventarisController.dispose();
    snController.dispose();
    jenisController.dispose();
    namaController.dispose();
    tanggalMasukController.dispose();
    logoController.dispose();
    super.dispose();
  }

  void saveData() {
    Navigator.pop(context, {
      'kategori': kategoriController.text,
      'nama_lokasi': namaLokasiController.text,
      'unit': unitController.text,
      'inventaris': inventarisController.text,
      'sn': snController.text,
      'jenis': jenisController.text,
      'nama': namaController.text,
      'tanggal_masuk': tanggalMasukController.text,
      'logo': logoController.text,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah/Edit Inventaris IT')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            DropdownButtonFormField<String>(
              initialValue: kategoriController.text.isNotEmpty ? kategoriController.text : null,
              decoration: const InputDecoration(labelText: 'Kategori'),
              items: ['Kantor', 'Resor', 'Stasiun'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (value) {
                kategoriController.text = value ?? '';
              },
            ),
            TextField(
              controller: namaLokasiController,
              decoration: const InputDecoration(labelText: 'Nama Lokasi (Kantor/Resor/Stasiun)'),
            ),
            TextField(
              controller: unitController,
              decoration: const InputDecoration(labelText: 'Unit (Opsional, untuk Kantor/Resor)'),
            ),
            TextField(
              controller: inventarisController,
              decoration: const InputDecoration(labelText: 'IT Inventaris'),
            ),
            TextField(
              controller: snController,
              decoration: const InputDecoration(labelText: 'SN'),
            ),
            TextField(
              controller: jenisController,
              decoration: const InputDecoration(labelText: 'Jenis Perangkat'),
            ),
            TextField(
              controller: namaController,
              decoration: const InputDecoration(labelText: 'Nama Perangkat'),
            ),
            TextField(
              controller: tanggalMasukController,
              decoration: const InputDecoration(labelText: 'Tanggal Masuk (YYYY-MM-DD)'),
            ),
            TextField(
              controller: logoController,
              decoration: const InputDecoration(labelText: 'Nama File Logo (Opsional)'),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: saveData,
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}