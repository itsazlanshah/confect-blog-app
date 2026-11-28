import 'dart:math' as math;

import 'package:flutter/material.dart';

class ConfectLogo extends StatelessWidget {
  const ConfectLogo({
    super.key,
    this.size = 80,
    this.strokeWidth,
    this.color = const Color(0xFF9D62FF),
  });

  final double size;
  final double? strokeWidth;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _ConfectLogoPainter(color, strokeWidth ?? size * 0.14),
      ),
    );
  }
}

class _ConfectLogoPainter extends CustomPainter {
  const _ConfectLogoPainter(this.color, this.strokeWidth);

  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(
      strokeWidth / 2,
      strokeWidth / 2,
      size.width - strokeWidth,
      size.height - strokeWidth,
    );
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(rect, 0.22 * math.pi, 1.56 * math.pi, false, paint);
  }

  @override
  bool shouldRepaint(covariant _ConfectLogoPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.strokeWidth != strokeWidth;
  }
}
