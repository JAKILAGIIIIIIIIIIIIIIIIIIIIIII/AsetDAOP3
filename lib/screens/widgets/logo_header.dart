import 'package:flutter/material.dart';

class LogoHeader extends StatelessWidget {
  final double height;
  const LogoHeader({super.key, this.height = 100});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 24),
        Image.asset(
          'assets/logoit.png',
          height: height,
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

class GreyGradientBackground extends StatelessWidget {
  final Widget child;
  const GreyGradientBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFFF5F6FA), // Abu muda
            Color(0xFFB0BEC5), // Abu sedang
            Color(0xFF78909C), // Abu tua
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: child,
    );
  }
}