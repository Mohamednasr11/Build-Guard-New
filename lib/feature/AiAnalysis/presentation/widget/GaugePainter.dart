import 'package:flutter/material.dart';
import 'dart:math' as math;

class CustomGaugePainter extends CustomPainter {
  final double score;
  final Color needleColor;

  CustomGaugePainter({required this.score, required this.needleColor});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.92);
    final radius = size.width * 0.40;
    const strokeWidth = 31.0;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.butt;

    final rect = Rect.fromCircle(center: center, radius: radius);

    final List<Color> colors = [
      const Color(0xFF4CAF50),
      const Color(0xFF8BC34A),
      const Color(0xFFFFEB3B),
      const Color(0xFFFFC107),
      const Color(0xFFFF9800),
      const Color(0xFFF44336),
    ];

    double sweepAngle = math.pi / colors.length;
    for (int i = 0; i < colors.length; i++) {
      _drawArc(
        canvas,
        rect,
        paint,
        math.pi + (i * sweepAngle),
        sweepAngle,
        colors[i],
      );
    }

    // رسم شرطات التحديد (Ticks)
    _drawTicks(canvas, center, radius + (strokeWidth / 2) + 3);

    // إضافة نصوص مستويات الخطورة (Low, Medium, High)
    _drawRiskLabels(canvas, center, radius, ttf: null); // Pass a font if needed, or use default

    // رسم الإبرة بطولها الجديد المتناسق
    _drawNeedle(canvas, center, radius, strokeWidth);
  }

  void _drawRiskLabels(Canvas canvas, Offset center, double radius, {dynamic ttf}) {
    final labels = ["Low Risk", "Medium Risk", "High Risk"];
    final colors = [const Color(0xFF4CAF50), const Color(0xFFFFC107), const Color(0xFFF44336)];
    
    // Angles for labels (roughly left, top, right)
    final angles = [math.pi * 1.2, math.pi * 1.5, math.pi * 1.8];

    for (int i = 0; i < labels.length; i++) {
      final textSpan = TextSpan(
        text: labels[i],
        style: TextStyle(
          color: colors[i],
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      );
      final textPainter = TextPainter(
        text: textSpan,
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();

      final offset = Offset(
        center.dx + (radius * 0.6) * math.cos(angles[i]) - (textPainter.width / 2),
        center.dy + (radius * 0.6) * math.sin(angles[i]) - (textPainter.height / 2),
      );
      textPainter.paint(canvas, offset);
    }
  }

  void _drawArc(
    Canvas canvas,
    Rect rect,
    Paint paint,
    double start,
    double sweep,
    Color color,
  ) {
    canvas.drawArc(rect, start, sweep, false, paint..color = color);
  }

  void _drawTicks(Canvas canvas, Offset center, double tickRadius) {
    final tickPaint = Paint()
      ..color = Colors.black54
      ..strokeWidth = 1.0;
    for (int i = 0; i <= 20; i++) {
      double angle = math.pi + (i / 20) * math.pi;
      double tickLength = (i % 5 == 0) ? 7 : 4;
      Offset start = Offset(
        center.dx + tickRadius * math.cos(angle),
        center.dy + tickRadius * math.sin(angle),
      );
      Offset end = Offset(
        center.dx + (tickRadius + tickLength) * math.cos(angle),
        center.dy + (tickRadius + tickLength) * math.sin(angle),
      );
      canvas.drawLine(start, end, tickPaint);
    }
  }

  void _drawNeedle(
    Canvas canvas,
    Offset center,
    double radius,
    double strokeWidth,
  ) {
    final needlePaint = Paint()
      ..color = const Color(0xFF1A1A1A)
      ..style = PaintingStyle.fill;

    double angle = math.pi + (score / 100) * math.pi;

    // تعديل الطول: Radius + (strokeWidth / 4) يجعل الإبرة تخترق ربع القوس الملون
    // يمكنك تغيير المعامل (0.25) إذا أردتها أطول أو أقصر قليلاً
    double needleLength = radius + (strokeWidth * 0.25);
    double baseHalfWidth = 3.5; // أنحف قليلاً لزيادة الأناقة

    Path needlePath = Path();
    Offset tip = Offset(
      center.dx + needleLength * math.cos(angle),
      center.dy + needleLength * math.sin(angle),
    );
    Offset base1 = Offset(
      center.dx + baseHalfWidth * math.cos(angle + math.pi / 2),
      center.dy + baseHalfWidth * math.sin(angle + math.pi / 2),
    );
    Offset base2 = Offset(
      center.dx + baseHalfWidth * math.cos(angle - math.pi / 2),
      center.dy + baseHalfWidth * math.sin(angle - math.pi / 2),
    );

    needlePath.moveTo(tip.dx, tip.dy);
    needlePath.lineTo(base1.dx, base1.dy);
    needlePath.lineTo(base2.dx, base2.dy);
    needlePath.close();
    canvas.drawPath(needlePath, needlePaint);

    // الرأس المركزي (Pivot)
    double pivotRadius = 10.0;
    canvas.drawCircle(center, pivotRadius, needlePaint);
    canvas.drawCircle(
      center,
      5.0,
      Paint()..color = Colors.white.withOpacity(0.15),
    );
    canvas.drawCircle(
      center,
      2.0,
      Paint()..color = Colors.white.withOpacity(0.8),
    );
  }

  @override
  bool shouldRepaint(CustomGaugePainter oldDelegate) =>
      oldDelegate.score != score;
}
