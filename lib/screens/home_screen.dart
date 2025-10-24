import 'package:flutter/material.dart';
import 'station_detail_screen.dart';
import 'widgets/logo_header.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<String> stations = const [
  'Arjawinangun',
  'Babakan',
  'Banjarharjo',
  'Brebes',
  'Cangkring',
  'Cikaum',
  'Cikedung',
  'Ciledug',
  'Cilegeh',
  'Cipunegara',
  'Cirebon (Kejaksan)',
  'Cirebon Prujakan',
  'Jatibarang',
  'Kertasmaya',
  'Ketanggungan',
  'Ketanggungan Barat',
  'Losari',
  'Luwung',
  'Pabuaran',
  'Palimanan',
  'Pasirbungur',
  'Patrol',
  'Pegadenbaru',
  'Sindanglaut',
  'Sukahaji',
  'Tanjung',
  'Telagasari',
  'Waruduwur',
];
  @override
  Widget build(BuildContext context) {
    return GreyGradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('Monitoring Aset IT'),
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const LogoHeader(),
            Card(
              color: Colors.white.withOpacity(0.95),
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: const [
                    Icon(Icons.info_outline, color: Colors.blueGrey),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Pilih stasiun untuk melihat detail dan aset IT yang terdata.',
                        style: TextStyle(color: Colors.blueGrey),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            ...stations.map((station) => Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 2,
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                leading: CircleAvatar(
                  backgroundColor: Colors.blueGrey[100],
                  child: Icon(Icons.location_on, color: Colors.blueGrey[700]),
                ),
                title: Text(
                  station,
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
                ),
                trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 20, color: Colors.blueGrey),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => StationDetailScreen(station),
                    ),
                  );
                },
              ),
            )),
          ],
        ),
      ),
    );
  }
}