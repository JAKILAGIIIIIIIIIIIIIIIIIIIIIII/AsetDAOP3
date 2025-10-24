import 'data_it_assets.dart';

// Filter berdasarkan kategori (Kantor, Resor, Stasiun)
List<Map<String, String>> filterByKategori(String kategori) {
  return itInventory.where((item) => item['kategori'] == kategori).toList();
}

// Filter berdasarkan unit di kantor/resor
List<Map<String, String>> filterByUnit(String unit) {
  return itInventory.where((item) => item['unit'] == unit).toList();
}

// Search global (nama_lokasi, unit, inventaris, jenis, nama)
List<Map<String, String>> searchAssets(String keyword) {
  final lower = keyword.toLowerCase();
  return itInventory.where((item) =>
    (item['nama_lokasi']?.toLowerCase().contains(lower) ?? false) ||
    (item['unit']?.toLowerCase().contains(lower) ?? false) ||
    (item['inventaris']?.toLowerCase().contains(lower) ?? false) ||
    (item['jenis']?.toLowerCase().contains(lower) ?? false) ||
    (item['nama']?.toLowerCase().contains(lower) ?? false)
  ).toList();
}