import 'package:flutter/material.dart';
import 'dashboard.dart';

// palet warna lokal (sama seperti di file lain)
const Color kPrimaryBlue = Color(0xFF003366);
const Color kAccentOrange = Color(0xFFFF7F00);
const Color kAppWhite = Colors.white;

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
  late final Animation<double> _scale = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutBack);

  @override
  void initState() {
    super.initState();
    _ctrl.forward();
    Future<void>.delayed(const Duration(milliseconds: 1400), () {
      Navigator.of(context).pushReplacement(PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (context, animation, secondaryAnimation) {
          return FadeTransition(opacity: animation, child: const DashboardScreen());
        },
      ));
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryBlue,
      body: Center(
        child: ScaleTransition(
          scale: _scale,
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: kAppWhite,
              shape: BoxShape.circle,
              boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 12, offset: Offset(0, 6))],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                // Jika Anda punya asset gambar logo, ganti Text di bawah dengan Image.asset('assets/it3cn_logo.png', width: 96)
                Text('IT3CN', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF003366))),
                SizedBox(height: 6),
                Text('Monitoring Aset', style: TextStyle(fontSize: 12, color: Color(0xFF444444))),
              ],
            ),
          ),
        ),
      ),
    );
  }
}