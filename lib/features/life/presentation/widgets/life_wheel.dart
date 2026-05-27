import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../domain/life_area.dart';

class LifeWheel extends StatelessWidget {
  const LifeWheel({super.key, required this.areas});

  final List<LifeArea> areas;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: CustomPaint(
        painter: _LifeWheelPainter(areas),
        child: Center(
          child: Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  blurRadius: 24,
                  color: Colors.black.withValues(alpha: 0.08),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  _average.toStringAsFixed(1),
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                ),
                Text(
                  'balance',
                  style: Theme.of(context).textTheme.labelSmall,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  double get _average {
    final total = areas.fold<double>(0, (sum, area) => sum + area.score);
    return total / areas.length;
  }
}

class _LifeWheelPainter extends CustomPainter {
  const _LifeWheelPainter(this.areas);

  final List<LifeArea> areas;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = math.min(size.width, size.height) / 2 - 8;
    final segment = 2 * math.pi / areas.length;
    final background = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 26
      ..strokeCap = StrokeCap.round
      ..color = const Color(0xFFE8ECE6);

    final progress = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 26
      ..strokeCap = StrokeCap.round;

    for (var i = 0; i < areas.length; i++) {
      final start = -math.pi / 2 + (segment * i) + 0.08;
      final sweep = segment - 0.16;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        start,
        sweep,
        false,
        background,
      );
      progress.color = areas[i].color;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        start,
        sweep * (areas[i].score / 10),
        false,
        progress,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _LifeWheelPainter oldDelegate) {
    return oldDelegate.areas != areas;
  }
}
