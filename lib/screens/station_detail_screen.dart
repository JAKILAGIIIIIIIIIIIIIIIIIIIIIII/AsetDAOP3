import 'package:flutter/material.dart';
import 'data_it_assets.dart';
import 'detail_it_screen.dart';
import 'asset_table_screen.dart';
import 'widgets/logo_header.dart';
List<Map<String, String>> getAssetsByStation(String station) {
  return itInventory.where((item) => item['stasiun'] == station).toList();
}
List<Map<String, String>> getAssetsByType(String type, String station) {
  return itInventory.where((item) =>
    item['jenis']?.toLowerCase() == type.toLowerCase() &&
    item['stasiun'] == station
  ).toList();
}

class StationDetailScreen extends StatefulWidget {
  final String stationName;
  const StationDetailScreen(this.stationName, {super.key});

  @override
  State<StationDetailScreen> createState() => _StationDetailScreenState();
}

class _StationDetailScreenState extends State<StationDetailScreen> {
  // Ambil jumlah per kategori dari data global
  Map<String, int> getAssetCountByCategory() {
    final Map<String, int> result = {};
    for (var item in itInventory) {
      final jenis = item['jenis'] ?? '';
      result[jenis] = (result[jenis] ?? 0) + 1;
    }
    return result;
  }

  List<Map<String, String>> getAssetsByType(String type) {
    return itInventory.where((item) => (item['jenis'] ?? '').toLowerCase() == type.toLowerCase()).toList();
  }

  @override
  Widget build(BuildContext context) {
    final assetCounts = getAssetCountByCategory();
    final categories = assetCounts.keys.toList();

    return GreyGradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text(widget.stationName),
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        body: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const LogoHeader(height: 80),
            Card(
              color: Colors.white.withOpacity(0.92),
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Detail Stasiun',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.blueGrey[900],
                          ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.location_on, color: Colors.blueGrey),
                        const SizedBox(width: 8),
                        Text(
                          widget.stationName,
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.devices, color: Colors.blueGrey),
                        const SizedBox(width: 8),
                        Text(
                          'Total Aset IT: ${itInventory.length}',
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueGrey[700],
                foregroundColor: Colors.white,
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailITScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.table_chart),
              label: const Text('Lihat Rekap Aset IT'),
            ),
            const SizedBox(height: 30),
            Text(
              'Kategori Aset IT',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.blueGrey[800],
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: categories.map((label) {
                return ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueGrey[400],
                    foregroundColor: Colors.white,
                    elevation: 1,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
                    textStyle: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  icon: Icon(_getIcon(label)),
                  label: Text('$label (${assetCounts[label]})'),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AssetTableScreen(
                          assetType: label,
                          assets: getAssetsByType(label),
                        ),
                      ),
                    );
                  },
                );
              }).toList(),
            ),
            // ...card info di bawahnya...
          ],
        ),
      ),
    );
  }

  IconData _getIcon(String label) {
    switch (label.toLowerCase()) {
      case 'laptop': return Icons.laptop;
      case 'printer': return Icons.print;
      case 'monitor': return Icons.monitor;
      case 'cctv': return Icons.videocam;
      case 'pc': return Icons.computer;
      case 'switch': return Icons.swap_horiz;
      case 'access point': return Icons.wifi;
      case 'projector': return Icons.present_to_all;
      default: return Icons.devices;
    }
  }
}