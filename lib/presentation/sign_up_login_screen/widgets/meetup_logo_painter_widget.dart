import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';

// V5 Path Draw — CustomPainter draws logo path via PathMetrics — LOCKED
class MeetUpLogoPainter extends CustomPainter {
  final double progress;

  const MeetUpLogoPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.42;

    // Background circle
    final bgPaint = Paint()
      ..color = AppTheme.primaryMuted
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, size.width / 2, bgPaint);

    // Draw the "M" path
    final path = Path();
    final left = size.width * 0.2;
    final right = size.width * 0.8;
    final top = size.height * 0.28;
    final bottom = size.height * 0.72;
    final mid = size.height * 0.5;

    path.moveTo(left, bottom);
    path.lineTo(left, top);
    path.lineTo(center.dx, mid);
    path.lineTo(right, top);
    path.lineTo(right, bottom);

    final pathMetrics = path.computeMetrics().toList();
    if (pathMetrics.isEmpty) return;

    final totalLength = pathMetrics.fold<double>(0, (sum, m) => sum + m.length);
    final drawLength = totalLength * progress;

    double consumed = 0;
    final drawPaint = Paint()
      ..color = AppTheme.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.09
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    for (final metric in pathMetrics) {
      if (consumed >= drawLength) break;
      final remaining = drawLength - consumed;
      final segmentLength = remaining.clamp(0.0, metric.length);
      final extractedPath = metric.extractPath(0, segmentLength);
      canvas.drawPath(extractedPath, drawPaint);
      consumed += metric.length;
    }

    // Location pin dot
    if (progress > 0.85) {
      final dotOpacity = ((progress - 0.85) / 0.15).clamp(0.0, 1.0);
      final dotPaint = Paint()
        ..color = AppTheme.primary.withAlpha((255 * dotOpacity).round())
        ..style = PaintingStyle.fill;
      canvas.drawCircle(center, radius * 0.15, dotPaint);
    }
  }

  @override
  bool shouldRepaint(MeetUpLogoPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
