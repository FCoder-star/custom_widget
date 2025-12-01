import 'package:flutter/material.dart';

/// 渐变背景绘制器 - CustomPainter 示例
/// 演示各种渐变效果（线性渐变、径向渐变、扫描渐变）
class GradientPainter extends CustomPainter {
  final List<Color> colors;

  GradientPainter({required this.colors});

  @override
  void paint(Canvas canvas, Size size) {
    // 将画布分成 3 部分
    final cellHeight = size.height / 3;

    // 1. 线性渐变（Linear Gradient）
    _drawLinearGradient(canvas, Offset(0, 0), Size(size.width, cellHeight));

    // 2. 径向渐变（Radial Gradient）
    _drawRadialGradient(
        canvas, Offset(0, cellHeight), Size(size.width, cellHeight));

    // 3. 扫描渐变（Sweep Gradient）
    _drawSweepGradient(
        canvas, Offset(0, cellHeight * 2), Size(size.width, cellHeight));
  }

  /// 1. 线性渐变
  void _drawLinearGradient(Canvas canvas, Offset offset, Size size) {
    final rect = Rect.fromLTWH(offset.dx, offset.dy, size.width, size.height);

    final paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: colors,
        stops: const [0.0, 0.5, 1.0], // 可选：定义颜色的位置
      ).createShader(rect);

    canvas.drawRect(rect, paint);

    // 添加标签
    _drawLabel(canvas, 'Linear Gradient', offset, size);
  }

  /// 2. 径向渐变
  void _drawRadialGradient(Canvas canvas, Offset offset, Size size) {
    final rect = Rect.fromLTWH(offset.dx, offset.dy, size.width, size.height);

    final paint = Paint()
      ..shader = RadialGradient(
        center: Alignment.center,
        radius: 0.8,
        colors: colors,
        stops: const [0.0, 0.5, 1.0],
      ).createShader(rect);

    canvas.drawRect(rect, paint);

    _drawLabel(canvas, 'Radial Gradient', offset, size);
  }

  /// 3. 扫描渐变
  void _drawSweepGradient(Canvas canvas, Offset offset, Size size) {
    final rect = Rect.fromLTWH(offset.dx, offset.dy, size.width, size.height);

    final paint = Paint()
      ..shader = SweepGradient(
        center: Alignment.center,
        colors: colors,
        stops: const [0.0, 0.5, 1.0],
      ).createShader(rect);

    canvas.drawRect(rect, paint);

    _drawLabel(canvas, 'Sweep Gradient', offset, size);
  }

  /// 绘制标签
  void _drawLabel(Canvas canvas, String text, Offset offset, Size size) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
          shadows: [
            Shadow(
              color: Colors.black,
              offset: Offset(1, 1),
              blurRadius: 3,
            ),
          ],
        ),
      ),
      textDirection: TextDirection.ltr,
    );

    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(
        offset.dx + (size.width - textPainter.width) / 2,
        offset.dy + (size.height - textPainter.height) / 2,
      ),
    );
  }

  @override
  bool shouldRepaint(GradientPainter oldDelegate) {
    return oldDelegate.colors != colors;
  }
}
