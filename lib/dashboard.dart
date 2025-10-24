import 'package:flutter/material.dart';
import 'screens/asset_table_screen.dart';
import 'theme_provider.dart';

// palet warna KAI
const Color kPrimaryBlue = Color(0xFF003366);
const Color kAccentOrange = Color(0xFFFF7F00);
const Color kAppWhite = Colors.white;

// Daftar contoh lokasi
final List<String> daftarKantor = [
  'Kantor Daop',
  'Workshop Sintel',
  'UPT JJ Mekanik Ringan',
  'Dipo kereta',
  'Dipo gerbong',
  'Dipo Loko',
];

final List<String> daftarResor = [
  'Resor JJ 3.1 PAB',
  'Resor JJ 3.2 PAS',
  'Resor JJ 3.3 PGB',
];

final List<String> daftarStasiun = [
  'TanjungRasa',
  'Pabuaran',
  'Pringkasap',
  'Pasirbungur',
  'Cikaum',
];

// logo map sederhana
final Map<String, IconData> logoKantorStasiun = {
  'Kantor Daop': Icons.business,
  'Workshop Sintel': Icons.build,
  'Dipo kereta': Icons.train,
};

// contoh data aset (kosong sementara)
final List<Map<String, String>> itInventory = [];

enum TopChoice { stasiun, kantor, resor }

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  TopChoice selected = TopChoice.stasiun;
  bool editMode = false;
  String searchText = '';

  List<String> get currentList {
    switch (selected) {
      case TopChoice.kantor:
        return daftarKantor;
      case TopChoice.resor:
        return daftarResor;
      case TopChoice.stasiun:
      default:
        return daftarStasiun;
    }
  }

  void _openTable(String lokasi) {
    Navigator.of(context).push(PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, animation, secondaryAnimation) {
        return FadeTransition(
          opacity: animation,
          child: AssetTableScreen(
            assetType: selected == TopChoice.kantor
                ? 'Kantor'
                : selected == TopChoice.resor
                    ? 'Resor'
                    : 'Stasiun',
            assets: itInventory.where((item) => item['nama_lokasi'] == lokasi).toList(),
          ),
        );
      },
    ));
  }

  void _deleteAsetLokasi(String lokasi) {
    setState(() {
      itInventory.removeWhere((item) => item['nama_lokasi'] == lokasi);
      currentList.removeWhere((e) => e == lokasi);
    });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: const Text('Lokasi dihapus', style: TextStyle(color: kAppWhite)),
      backgroundColor: kPrimaryBlue,
    ));
  }

  // sekarang menerima tipe opsional untuk pre-select (stasiun/kantor/resor)
  void _showAddLocationDialog({TopChoice? forcedType}) {
    final nameController = TextEditingController();
    final unitController = TextEditingController();
    TopChoice type = forcedType ?? selected;
    bool hasUnit = false;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(builder: (context, setDialogState) {
          return AlertDialog(
            title: const Text('Tambah Lokasi Baru', style: TextStyle(fontWeight: FontWeight.w700)),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Nama Lokasi'),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: type == TopChoice.stasiun ? kPrimaryBlue : kAppWhite,
                          foregroundColor: type == TopChoice.stasiun ? kAppWhite : kPrimaryBlue,
                          side: BorderSide(color: kPrimaryBlue.withOpacity(0.12)),
                        ),
                        onPressed: () => setDialogState(() => type = TopChoice.stasiun),
                        child: const Text('Stasiun'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: type == TopChoice.kantor ? kPrimaryBlue : kAppWhite,
                          foregroundColor: type == TopChoice.kantor ? kAppWhite : kPrimaryBlue,
                          side: BorderSide(color: kPrimaryBlue.withOpacity(0.12)),
                        ),
                        onPressed: () => setDialogState(() => type = TopChoice.kantor),
                        child: const Text('Kantor'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: type == TopChoice.resor ? kPrimaryBlue : kAppWhite,
                          foregroundColor: type == TopChoice.resor ? kAppWhite : kPrimaryBlue,
                          side: BorderSide(color: kPrimaryBlue.withOpacity(0.12)),
                        ),
                        onPressed: () => setDialogState(() => type = TopChoice.resor),
                        child: const Text('Resor'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                // hanya tampilkan switch & input unit saat tipe adalah Kantor
                if (type == TopChoice.kantor) ...[
                  const SizedBox(height: 6),
                  SwitchListTile(
                    title: const Text('Unit (Opsional)'),
                    value: hasUnit,
                    activeColor: kPrimaryBlue,
                    onChanged: (v) => setDialogState(() {
                      hasUnit = v;
                      if (!hasUnit) unitController.clear();
                    }),
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                  ),
                  if (hasUnit)
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: TextField(
                        controller: unitController,
                        decoration: const InputDecoration(labelText: 'Nama Unit (opsional)'),
                      ),
                    ),
                ],
              ],
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: kPrimaryBlue),
                onPressed: () {
                  final name = nameController.text.trim();
                  final unit = unitController.text.trim();
                  if (name.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: const Text('Nama lokasi tidak boleh kosong', style: TextStyle(color: kAppWhite)),
                      backgroundColor: kAccentOrange,
                    ));
                    return;
                  }
                  final listRef = (type == TopChoice.kantor)
                      ? daftarKantor
                      : (type == TopChoice.resor)
                          ? daftarResor
                          : daftarStasiun;
                  String finalName = name;
                  if (type == TopChoice.kantor && unit.isNotEmpty) {
                    finalName = '$name (Unit: $unit)';
                  }
                  if (listRef.any((e) => e.toLowerCase() == finalName.toLowerCase())) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: const Text('Lokasi sudah ada', style: TextStyle(color: kAppWhite)),
                      backgroundColor: kAccentOrange,
                    ));
                    return;
                  }
                  setState(() => listRef.add(finalName));
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: const Text('Lokasi berhasil ditambahkan', style: TextStyle(color: kAppWhite)),
                    backgroundColor: kPrimaryBlue,
                  ));
                },
                child: const Text('Tambah'),
              ),
            ],
          );
        });
      },
    );
  }

  // Tambah: dialog untuk mengubah nama lokasi
  void _showEditNameDialog(String oldName) {
    final controller = TextEditingController(text: oldName);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Ubah Nama Lokasi'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(labelText: 'Nama Lokasi'),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: kPrimaryBlue),
              onPressed: () {
                final newName = controller.text.trim();
                if (newName.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: const Text('Nama tidak boleh kosong', style: TextStyle(color: kAppWhite)),
                    backgroundColor: kAccentOrange,
                  ));
                  return;
                }

                // cari daftar yang berisi oldName
                List<String> listRef;
                if (daftarStasiun.contains(oldName)) {
                  listRef = daftarStasiun;
                } else if (daftarKantor.contains(oldName)) {
                  listRef = daftarKantor;
                } else {
                  listRef = daftarResor;
                }

                // cek duplikat (boleh sama dengan oldName)
                if (listRef.any((e) => e.toLowerCase() == newName.toLowerCase()) && newName.toLowerCase() != oldName.toLowerCase()) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: const Text('Nama lokasi sudah ada', style: TextStyle(color: kAppWhite)),
                    backgroundColor: kAccentOrange,
                  ));
                  return;
                }

                setState(() {
                  final idx = listRef.indexOf(oldName);
                  if (idx >= 0) listRef[idx] = newName;

                  // perbarui referensi pada itInventory
                  for (var i = 0; i < itInventory.length; i++) {
                    if (itInventory[i]['nama_lokasi'] == oldName) {
                      itInventory[i]['nama_lokasi'] = newName;
                    }
                  }
                });

                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: const Text('Nama lokasi diperbarui', style: TextStyle(color: kAppWhite)),
                  backgroundColor: kPrimaryBlue,
                ));
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  Widget topChoiceButton(TopChoice value, String label) {
    final active = selected == value;
    return Expanded(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: active ? kPrimaryBlue : kAppWhite,
          foregroundColor: active ? kAppWhite : kPrimaryBlue,
          side: BorderSide(color: kPrimaryBlue.withOpacity(0.12)),
        ),
        onPressed: () {
          setState(() {
            selected = value;
            searchText = '';
          });
        },
        child: Text(label),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final list = currentList.where((e) => e.toLowerCase().contains(searchText.toLowerCase())).toList();

    // gunakan DefaultTextStyle untuk menerapkan font family yang rapi (system Roboto) pada halaman ini
    return DefaultTextStyle.merge(
      style: const TextStyle(fontFamily: 'Roboto', color: Colors.black87),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('MONITORING ASET IT', style: TextStyle(fontWeight: FontWeight.w700)),
          backgroundColor: kPrimaryBlue,
          actions: [
            // Tombol tambah untuk Stasiun dipindahkan ke AppBar (di sebelah kiri ikon edit)
            if (editMode)
              IconButton(
                icon: const Icon(Icons.add, color: kAccentOrange),
                tooltip: 'Tambah Stasiun',
                onPressed: () => _showAddLocationDialog(forcedType: TopChoice.stasiun),
              ),
            IconButton(
              icon: Icon(editMode ? Icons.close : Icons.edit),
              onPressed: () => setState(() => editMode = !editMode),
              tooltip: editMode ? 'Tutup Edit' : 'Edit Data',
            ),
          ],
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  topChoiceButton(TopChoice.stasiun, 'Stasiun'),
                  const SizedBox(width: 8),
                  topChoiceButton(TopChoice.kantor, 'Kantor'),
                  const SizedBox(width: 8),
                  topChoiceButton(TopChoice.resor, 'Resor'),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Cari...',
                  prefixIcon: const Icon(Icons.search, color: kPrimaryBlue),
                  filled: true,
                  fillColor: kAppWhite,
                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: kPrimaryBlue.withOpacity(0.06))),
                  focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: kPrimaryBlue.withOpacity(0.18))),
                ),
                onChanged: (v) => setState(() => searchText = v),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: list.length,
                itemBuilder: (context, index) {
                  final lokasi = list[index];
                  final logo = logoKantorStasiun[lokasi] ?? Icons.location_on;
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                    color: kAppWhite,
                    elevation: 2,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8), side: BorderSide(color: kPrimaryBlue.withOpacity(0.04))),
                    child: InkWell(
                      splashColor: kAccentOrange.withOpacity(0.14),
                      onTap: editMode ? null : () => _openTable(lokasi),
                      borderRadius: BorderRadius.circular(8),
                      child: ListTile(
                        leading: Icon(selected == TopChoice.stasiun ? Icons.train : logo, size: 40, color: kPrimaryBlue),
                        title: Text(lokasi, style: const TextStyle(fontWeight: FontWeight.w600)),
                        subtitle: editMode ? Text(selected == TopChoice.kantor ? 'Kantor' : selected == TopChoice.resor ? 'Resor' : 'Stasiun', style: TextStyle(color: kPrimaryBlue.withOpacity(0.75))) : null,
                        trailing: editMode
                            ? Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // Edit lokasi -> panggil dialog ubah nama
                                  Material(
                                    color: Colors.transparent,
                                    child: InkWell(
                                      borderRadius: BorderRadius.circular(20),
                                      onTap: () => _showEditNameDialog(lokasi),
                                      child: const Padding(padding: EdgeInsets.all(6.0), child: Icon(Icons.edit, color: kPrimaryBlue)),
                                    ),
                                  ),
                                  // Hapus lokasi
                                  Material(
                                    color: Colors.transparent,
                                    child: InkWell(
                                      borderRadius: BorderRadius.circular(20),
                                      onTap: () => _deleteAsetLokasi(lokasi),
                                      child: const Padding(padding: EdgeInsets.all(6.0), child: Icon(Icons.delete, color: Colors.red)),
                                    ),
                                  ),
                                ],
                              )
                            : null,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: kAccentOrange,
          foregroundColor: kAppWhite,
          onPressed: () {
            // tampilkan pilihan tipe lokasi sebelum membuka dialog tambah
            showModalBottomSheet(
              context: context,
              builder: (context) => SafeArea(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ListTile(
                      leading: const Icon(Icons.business, color: kPrimaryBlue),
                      title: const Text('Tambah Kantor'),
                      onTap: () {
                        Navigator.pop(context);
                        _showAddLocationDialog(forcedType: TopChoice.kantor);
                      },
                    ),
                    ListTile(
                      leading: const Icon(Icons.park, color: kPrimaryBlue),
                      title: const Text('Tambah Resor'),
                      onTap: () {
                        Navigator.pop(context);
                        _showAddLocationDialog(forcedType: TopChoice.resor);
                      },
                    ),
                  ],
                ),
              ),
            );
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}