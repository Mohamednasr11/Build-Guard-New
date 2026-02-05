import 'package:flutter/material.dart';
import 'dart:math' as math;

class CustomGaugePainter extends CustomPainter {
  final double score;
  final Color needleColor;

  CustomGaugePainter({required this.score, required this.needleColor});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height);
    final radius = size.width / 2;
    const strokeWidth = 35.0;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.butt;

    final rect = Rect.fromCircle(center: center, radius: radius - 20);

    // رسم أقواس الخلفية الملونة
    _drawArc(
      canvas,
      rect,
      paint,
      math.pi,
      math.pi / 4,
      Colors.green.withOpacity(0.5),
    );
    _drawArc(
      canvas,
      rect,
      paint,
      math.pi + (math.pi / 4),
      math.pi / 4,
      Colors.yellow,
    );
    _drawArc(
      canvas,
      rect,
      paint,
      math.pi + (2 * math.pi / 4),
      math.pi / 4,
      Colors.orange,
    );
    _drawArc(
      canvas,
      rect,
      paint,
      math.pi + (3 * math.pi / 4),
      math.pi / 4,
      Colors.red,
    );

    // رسم الإبرة
    final needlePaint = Paint()
      ..color = Colors.black87
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    double angle = math.pi + (score / 100) * math.pi;
    Offset end = Offset(
      center.dx + (radius - 15) * math.cos(angle),
      center.dy + (radius - 15) * math.sin(angle),
    );

    canvas.drawLine(center, end, needlePaint);
    canvas.drawCircle(center, 6, needlePaint);
  }

  void _drawArc(
    Canvas canvas,
    Rect rect,
    Paint paint,
    double start,
    double sweep,
    Color c,
  ) {
    canvas.drawArc(rect, start, sweep, false, paint..color = c);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
