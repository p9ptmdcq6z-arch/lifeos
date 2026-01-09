import 'dart:math';
import 'package:flutter/material.dart';

class WaterWaveBackground extends StatefulWidget {
  const WaterWaveBackground({super.key});

  @override
  State<WaterWaveBackground> createState() => _WaterWaveBackgroundState();
}

class _WaterWaveBackgroundState extends State<WaterWaveBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) {
        return CustomPaint(
          size: MediaQuery.of(context).size,
          painter: _WavePainter(_controller.value),
        );
      },
    );
  }
}

class _WavePainter extends CustomPainter {
  final double progress;

  _WavePainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    // Fond sombre futuriste
    final backgroundPaint = Paint()
      ..shader = LinearGradient(
        colors: [
          const Color(0xFF050B14),
          const Color(0xFF0A1A2F),
          const Color(0xFF081726),
        ],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      backgroundPaint,
    );

    _drawWave(
      canvas,
      size,
      amplitude: 28,
      wavelength: size.width / 1.2,
      speed: 2,
      yOffset: size.height * 0.55,
      color: const Color(0xFF1DA1F2).withValues(alpha: 0.35),
    );

    _drawWave(
      canvas,
      size,
      amplitude: 20,
      wavelength: size.width / 1.6,
      speed: 1.4,
      yOffset: size.height * 0.6,
      color: const Color(0xFF4DD0E1).withValues(alpha: 0.25),
    );

    _drawWave(
      canvas,
      size,
      amplitude: 14,
      wavelength: size.width / 2,
      speed: 0.9,
      yOffset: size.height * 0.65,
      color: const Color(0xFF80DEEA).withValues(alpha: 0.18),
    );
  }

  void _drawWave(
    Canvas canvas,
    Size size, {
    required double amplitude,
    required double wavelength,
    required double speed,
    required double yOffset,
    required Color color,
  }) {
    final path = Path();
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    path.moveTo(0, size.height);

    for (double x = 0; x <= size.width; x++) {
      final y = sin(
            (2 * pi / wavelength) * x +
                (2 * pi * progress * speed),
          ) *
          amplitude +
          yOffset;
      path.lineTo(x, y);
    }

    path.lineTo(size.width, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
