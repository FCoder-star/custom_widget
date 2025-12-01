import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'dart:ui' as ui;

/// 几何图形绘制器 - CustomPainter 示例
/// 演示 Canvas 的各种基础绘制方法
class ShapePainter extends CustomPainter {
  final Color color;

  ShapePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final strokePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    // 将画布分成 2x3 的网格
    final cellWidth = size.width / 3;
    final cellHeight = size.height / 2;

    // 1. drawRect - 绘制矩形
    _drawRectExample(canvas, Offset(0, 0), Size(cellWidth, cellHeight),
        paint, strokePaint);

    // 2. drawCircle - 绘制圆形
    _drawCircleExample(canvas, Offset(cellWidth, 0),
        Size(cellWidth, cellHeight), paint, strokePaint);

    // 3. drawOval - 绘制椭圆
    _drawOvalExample(canvas, Offset(cellWidth * 2, 0),
        Size(cellWidth, cellHeight), paint, strokePaint);

    // 4. drawLine - 绘制线条
    _drawLineExample(canvas, Offset(0, cellHeight),
        Size(cellWidth, cellHeight), paint, strokePaint);

    // 5. drawPoints - 绘制点
    _drawPointsExample(canvas, Offset(cellWidth, cellHeight),
        Size(cellWidth, cellHeight), paint, strokePaint);

    // 6. drawRRect - 绘制圆角矩形
    _drawRRectExample(canvas, Offset(cellWidth * 2, cellHeight),
        Size(cellWidth, cellHeight), paint, strokePaint);
  }

  /// 1. 绘制矩形示例
  void _drawRectExample(Canvas canvas, Offset offset, Size size, Paint paint,
      Paint strokePaint) {
    final rect = Rect.fromLTWH(
      offset.dx + size.width * 0.2,
      offset.dy + size.height * 0.2,
      size.width * 0.6,
      size.height * 0.6,
    );
    canvas.drawRect(rect, paint);
    canvas.drawRect(rect, strokePaint);

    // 添加标签
    _drawLabel(canvas, 'Rect', offset, size);
  }

  /// 2. 绘制圆形示例
  void _drawCircleExample(Canvas canvas, Offset offset, Size size, Paint paint,
      Paint strokePaint) {
    final center = Offset(
      offset.dx + size.width / 2,
      offset.dy + size.height / 2,
    );
    final radius = math.min(size.width, size.height) * 0.3;

    canvas.drawCircle(center, radius, paint);
    canvas.drawCircle(center, radius, strokePaint);

    _drawLabel(canvas, 'Circle', offset, size);
  }

  /// 3. 绘制椭圆示例
  void _drawOvalExample(Canvas canvas, Offset offset, Size size, Paint paint,
      Paint strokePaint) {
    final rect = Rect.fromLTWH(
      offset.dx + size.width * 0.15,
      offset.dy + size.height * 0.25,
      size.width * 0.7,
      size.height * 0.5,
    );
    canvas.drawOval(rect, paint);
    canvas.drawOval(rect, strokePaint);

    _drawLabel(canvas, 'Oval', offset, size);
  }

  /// 4. 绘制线条示例
  void _drawLineExample(Canvas canvas, Offset offset, Size size, Paint paint,
      Paint strokePaint) {
    final linePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round;

    // 绘制多条线
    for (int i = 0; i < 5; i++) {
      final y = offset.dy + size.height * (0.2 + i * 0.15);
      canvas.drawLine(
        Offset(offset.dx + size.width * 0.2, y),
        Offset(offset.dx + size.width * 0.8, y),
        linePaint,
      );
    }

    _drawLabel(canvas, 'Line', offset, size);
  }

  /// 5. 绘制点示例
  void _drawPointsExample(Canvas canvas, Offset offset, Size size, Paint paint,
      Paint strokePaint) {
    final pointPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..strokeWidth = 8.0
      ..strokeCap = StrokeCap.round;

    final points = <Offset>[];
    for (int i = 0; i < 5; i++) {
      for (int j = 0; j < 5; j++) {
        points.add(Offset(
          offset.dx + size.width * (0.2 + i * 0.15),
          offset.dy + size.height * (0.2 + j * 0.15),
        ));
      }
    }

    canvas.drawPoints(ui.PointMode.points, points, pointPaint);

    _drawLabel(canvas, 'Points', offset, size);
  }

  /// 6. 绘制圆角矩形示例
  void _drawRRectExample(Canvas canvas, Offset offset, Size size, Paint paint,
      Paint strokePaint) {
    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        offset.dx + size.width * 0.2,
        offset.dy + size.height * 0.2,
        size.width * 0.6,
        size.height * 0.6,
      ),
      const Radius.circular(15),
    );
    canvas.drawRRect(rrect, paint);
    canvas.drawRRect(rrect, strokePaint);

    _drawLabel(canvas, 'RRect', offset, size);
  }

  /// 绘制标签
  void _drawLabel(Canvas canvas, String text, Offset offset, Size size) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    );

    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(
        offset.dx + (size.width - textPainter.width) / 2,
        offset.dy + 5,
      ),
    );
  }

  @override
  bool shouldRepaint(ShapePainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
