import 'package:flutter/material.dart';
import 'data_it_assets.dart';

class DetailITScreen extends StatelessWidget {
  const DetailITScreen({super.key});

  // Hitung jumlah per kategori dari data global
  Map<String, int> getAssetCountByCategory() {
    final Map<String, int> result = {};
    for (var item in itInventory) {
      final jenis = item['jenis'] ?? '';
      result[jenis] = (result[jenis] ?? 0) + 1;
    }
    return result;
  } 

  @override
  Widget build(BuildContext context) {
    final assetCounts = getAssetCountByCategory();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail IT Assets'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: assetCounts.entries.map((entry) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${entry.key}: ${entry.value} unit'),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  textStyle: const TextStyle(fontSize: 18),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(entry.key),
                    Text('${entry.value}'),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}