import 'package:flutter/material.dart';

// Palet warna sama dengan dashboard
const Color kPrimaryBlue = Color(0xFF003366);
const Color kAccentOrange = Color(0xFFFF7F00);
const Color kAppWhite = Colors.white;

class AssetTableScreen extends StatefulWidget {
  final String assetType;
  final List<Map<String, String>> assets;
  const AssetTableScreen({super.key, required this.assetType, required this.assets});

  @override
  State<AssetTableScreen> createState() => _AssetTableScreenState();
}

class _AssetTableScreenState extends State<AssetTableScreen> {
  @override
  Widget build(BuildContext context) {
    final rows = widget.assets;

    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.assetType.toUpperCase()} TABEL  '),
        backgroundColor: kPrimaryBlue,
        elevation: 0,
      ),
      backgroundColor: kAppWhite,
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Card(
          color: kAppWhite,
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
            child: rows.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.table_rows, size: 48, color: kPrimaryBlue.withOpacity(0.9)),
                        const SizedBox(height: 8),
                        Text('Belum ada data aset', style: TextStyle(color: kPrimaryBlue.withOpacity(0.85))),
                      ],
                    ),
                  )
                : SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      headingRowColor: MaterialStateProperty.all(kPrimaryBlue),
                      headingTextStyle: const TextStyle(color: kAppWhite, fontWeight: FontWeight.w600),
                      dataRowColor: MaterialStateProperty.resolveWith((states) {
                        if (states.contains(MaterialState.selected)) {
                          return kPrimaryBlue.withOpacity(0.08);
                        }
                        return Colors.white;
                      }),
                      dataTextStyle: TextStyle(color: kPrimaryBlue.withOpacity(0.9)),
                      dividerThickness: 1,
                      columns: const [
                        DataColumn(label: Text('No')),
                        DataColumn(label: Text('Inventaris')),
                        DataColumn(label: Text('SN')),
                        DataColumn(label: Text('Jenis')),
                        DataColumn(label: Text('Nama')),
                        DataColumn(label: Text('Lokasi')),
                        DataColumn(label: Text('Tgl Masuk')),
                        DataColumn(label: Text('Aksi')),
                      ],
                      rows: List.generate(rows.length, (index) {
                        final item = rows[index];
                        final inventaris = item['inventaris'] ?? '-';
                        final sn = item['sn'] ?? '-';
                        final jenis = item['jenis'] ?? '-';
                        final nama = item['nama'] ?? '-';
                        final lokasi = item['nama_lokasi'] ?? '-';
                        final tanggal = item['tanggal_masuk'] ?? '-';
                        return DataRow(cells: [
                          DataCell(Text('${index + 1}')),
                          DataCell(Text(inventaris)),
                          DataCell(Text(sn)),
                          DataCell(Text(jenis)),
                          DataCell(Text(nama)),
                          DataCell(Text(lokasi)),
                          DataCell(Text(tanggal)),
                          DataCell(Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit),
                                color: kPrimaryBlue,
                                tooltip: 'Edit',
                                onPressed: () {
                                  // placeholder: edit sederhana -> buka dialog prefilled
                                  final inventarisCtrl = TextEditingController(text: inventaris);
                                  final snCtrl = TextEditingController(text: sn);
                                  final jenisCtrl = TextEditingController(text: jenis);
                                  final namaCtrl = TextEditingController(text: nama);
                                  final tglCtrl = TextEditingController(text: tanggal);
                                  showDialog(
                                    context: context,
                                    builder: (context) => AlertDialog(
                                      title: const Text('Edit Aset'),
                                      content: SingleChildScrollView(
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            TextField(controller: inventarisCtrl, decoration: const InputDecoration(labelText: 'Inventaris')),
                                            TextField(controller: snCtrl, decoration: const InputDecoration(labelText: 'SN')),
                                            TextField(controller: jenisCtrl, decoration: const InputDecoration(labelText: 'Jenis')),
                                            TextField(controller: namaCtrl, decoration: const InputDecoration(labelText: 'Nama')),
                                            TextField(
                                              controller: tglCtrl,
                                              readOnly: true,
                                              decoration: const InputDecoration(labelText: 'Tanggal Masuk'),
                                              onTap: () async {
                                                final d = await showDatePicker(
                                                  context: context,
                                                  initialDate: DateTime.tryParse(tglCtrl.text) ?? DateTime.now(),
                                                  firstDate: DateTime(2000),
                                                  lastDate: DateTime(2100),
                                                );
                                                if (d != null) {
                                                  tglCtrl.text = '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
                                                }
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                      actions: [
                                        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
                                        ElevatedButton(
                                          style: ElevatedButton.styleFrom(backgroundColor: kPrimaryBlue),
                                          onPressed: () {
                                            setState(() {
                                              rows[index] = {
                                                'inventaris': inventarisCtrl.text.trim(),
                                                'sn': snCtrl.text.trim(),
                                                'jenis': jenisCtrl.text.trim(),
                                                'nama': namaCtrl.text.trim(),
                                                'nama_lokasi': lokasi,
                                                'tanggal_masuk': tglCtrl.text.trim(),
                                              };
                                            });
                                            Navigator.pop(context);
                                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                              content: const Text('Aset diperbarui', style: TextStyle(color: kAppWhite)),
                                              backgroundColor: kPrimaryBlue,
                                            ));
                                          },
                                          child: const Text('Simpan'),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(width: 6),
                              IconButton(
                                icon: const Icon(Icons.delete),
                                color: Colors.redAccent,
                                tooltip: 'Hapus',
                                onPressed: () {
                                  setState(() => rows.removeAt(index));
                                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                    content: const Text('Aset dihapus', style: TextStyle(color: kAppWhite)),
                                    backgroundColor: kPrimaryBlue,
                                  ));
                                },
                              ),
                            ],
                          )),
                        ]);
                      }),
                    ),
                  ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: kAccentOrange,
        foregroundColor: kAppWhite,
        onPressed: () {
          // dialog tambah aset sesuai kolom baru
          final inventarisCtrl = TextEditingController();
          final snCtrl = TextEditingController();
          final jenisCtrl = TextEditingController();
          final namaCtrl = TextEditingController();
          final tglCtrl = TextEditingController(text: DateTime.now().toIso8601String().split('T').first);

          showDialog(
            context: context,
            builder: (context) => StatefulBuilder(builder: (context, setDialogState) {
              return AlertDialog(
                title: const Text('Tambah Aset Baru'),
                content: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(controller: inventarisCtrl, decoration: const InputDecoration(labelText: 'Inventaris')),
                      TextField(controller: snCtrl, decoration: const InputDecoration(labelText: 'SN')),
                      TextField(controller: jenisCtrl, decoration: const InputDecoration(labelText: 'Jenis')),
                      TextField(controller: namaCtrl, decoration: const InputDecoration(labelText: 'Nama')),
                      TextField(
                        controller: tglCtrl,
                        readOnly: true,
                        decoration: const InputDecoration(labelText: 'Tanggal Masuk'),
                        onTap: () async {
                          final d = await showDatePicker(
                            context: context,
                            initialDate: DateTime.tryParse(tglCtrl.text) ?? DateTime.now(),
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2100),
                          );
                          if (d != null) {
                            setDialogState(() {
                              tglCtrl.text = '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
                            });
                          }
                        },
                      ),
                    ],
                  ),
                ),
                actions: [
                  TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: kPrimaryBlue),
                    onPressed: () {
                      final inventaris = inventarisCtrl.text.trim();
                      final nama = namaCtrl.text.trim();
                      if (inventaris.isEmpty || nama.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: const Text('Inventaris dan Nama wajib diisi', style: TextStyle(color: kAppWhite)),
                          backgroundColor: kAccentOrange,
                        ));
                        return;
                      }
                      setState(() {
                        widget.assets.add({
                          'inventaris': inventaris,
                          'sn': snCtrl.text.trim(),
                          'jenis': jenisCtrl.text.trim(),
                          'nama': nama,
                          'nama_lokasi': widget.assetType,
                          'tanggal_masuk': tglCtrl.text.trim(),
                        });
                      });
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: const Text('Aset ditambahkan', style: TextStyle(color: kAppWhite)),
                        backgroundColor: kPrimaryBlue,
                      ));
                    },
                    child: const Text('Tambah'),
                  ),
                ],
              );
            }),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}