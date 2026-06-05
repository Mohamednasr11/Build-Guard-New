import 'dart:math' as math;
import 'package:flutter/material.dart';

class CustomGaugePainter extends CustomPainter {
  final double score;
  final Color needleColor;

  CustomGaugePainter({
    required this.score,
    required this.needleColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.92);

    // حجم العداد
    final radius = size.width * 0.42;

    // سمك الألوان
    const arcStrokeWidth = 34.0;

    final rect = Rect.fromCircle(
      center: center,
      radius: radius,
    );

    // ألوان الجيج
    final List<Color> colors = [
      const Color(0xFF6ED11F),
      const Color(0xFFAAD61E),
      const Color(0xFFF1DA1A),
      const Color(0xFFFFB31A),
      const Color(0xFFFF641A),
      const Color(0xFFFF1200),
    ];

    final arcPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = arcStrokeWidth
      ..strokeCap = StrokeCap.butt;

    // رسم الألوان
    final double segmentSweep = math.pi / colors.length;

    for (int i = 0; i < colors.length; i++) {
      arcPaint.color = colors[i];

      canvas.drawArc(
        rect,
        math.pi + (segmentSweep * i),
        segmentSweep,
        false,
        arcPaint,
      );
    }

    // رسم العلامات
    _drawTicks(
      canvas,
      center,
      radius + (arcStrokeWidth / 2) + 8,
    );

    // رسم النيدل
    _drawNeedle(
      canvas,
      center,
      radius,
    );
  }

  void _drawTicks(
      Canvas canvas,
      Offset center,
      double tickRadius,
      ) {
    final tickPaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i <= 60; i++) {
      final angle = math.pi + ((i / 60) * math.pi);

      // العلامات الكبيرة
      final bool isMajor = i % 5 == 0;

      final double tickLength = isMajor ? 12 : 6;
      final double strokeWidth = isMajor ? 2.5 : 1.5;

      tickPaint.strokeWidth = strokeWidth;

      final start = Offset(
        center.dx + tickRadius * math.cos(angle),
        center.dy + tickRadius * math.sin(angle),
      );

      final end = Offset(
        center.dx +
            (tickRadius + tickLength) * math.cos(angle),
        center.dy +
            (tickRadius + tickLength) * math.sin(angle),
      );

      canvas.drawLine(start, end, tickPaint);
    }
  }

  void _drawNeedle(
      Canvas canvas,
      Offset center,
      double radius,
      ) {
    final needlePaint = Paint()
      ..color = needleColor
      ..style = PaintingStyle.fill;

    // تحويل السكور لزاوية
    final double angle =
        math.pi + ((score.clamp(0, 100) / 100) * math.pi);

    // طول النيدل
    final double needleLength = radius + 40;

    // عرض قاعدة النيدل
    const double baseWidth = 6;

    // طرف النيدل
    final tip = Offset(
      center.dx + needleLength * math.cos(angle),
      center.dy + needleLength * math.sin(angle),
    );

    // قاعدة النيدل
    final baseLeft = Offset(
      center.dx +
          baseWidth * math.cos(angle + math.pi / 2),
      center.dy +
          baseWidth * math.sin(angle + math.pi / 2),
    );

    final baseRight = Offset(
      center.dx +
          baseWidth * math.cos(angle - math.pi / 2),
      center.dy +
          baseWidth * math.sin(angle - math.pi / 2),
    );

    // رسم النيدل
    final needlePath = Path()
      ..moveTo(tip.dx, tip.dy)
      ..lineTo(baseLeft.dx, baseLeft.dy)
      ..lineTo(baseRight.dx, baseRight.dy)
      ..close();

    canvas.drawPath(needlePath, needlePaint);

    // الدائرة الخارجية
    canvas.drawCircle(
      center,
      6,
      needlePaint,
    );

    // الدائرة الداخلية
    canvas.drawCircle(
      center,
      3,
      Paint()..color = Colors.white,
    );
  }

  @override
  bool shouldRepaint(covariant CustomGaugePainter oldDelegate) {
    return oldDelegate.score != score ||
        oldDelegate.needleColor != needleColor;
  }
}