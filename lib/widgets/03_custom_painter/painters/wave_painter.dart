import 'package:flutter/material.dart';

/// 波浪绘制器 - CustomPainter 示例
/// 演示使用 Canvas.drawPath 和贝塞尔曲线绘制波浪
class WavePainter extends CustomPainter {
  final Color color;
  final double waveHeight; // 波浪高度
  final double waveLength; // 波浪长度（一个完整波的宽度）
  final double offset; // 动画偏移量（0.0 - 1.0）

  WavePainter({
    required this.color,
    this.waveHeight = 20.0,
    this.waveLength = 100.0,
    this.offset = 0.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path();

    // 计算起始点（考虑偏移）
    final startX = -waveLength * offset;

    // 移动到起始点
    path.moveTo(startX, size.height / 2);

    // 绘制多个波浪，覆盖整个宽度
    final waveCount = (size.width / waveLength).ceil() + 2;

    for (int i = 0; i < waveCount; i++) {
      final x = startX + i * waveLength;

      // 使用二次贝塞尔曲线绘制波浪的上半部分
      path.quadraticBezierTo(
        x + waveLength / 4, // 控制点 x
        size.height / 2 - waveHeight, // 控制点 y（波峰）
        x + waveLength / 2, // 结束点 x
        size.height / 2, // 结束点 y
      );

      // 使用二次贝塞尔曲线绘制波浪的下半部分
      path.quadraticBezierTo(
        x + waveLength * 3 / 4, // 控制点 x
        size.height / 2 + waveHeight, // 控制点 y（波谷）
        x + waveLength, // 结束点 x
        size.height / 2, // 结束点 y
      );
    }

    // 闭合路径到底部
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    // 创建渐变画笔
    final paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          color.withValues(alpha: 0.6),
          color,
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    // 绘制波浪
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(WavePainter oldDelegate) {
    // 当任何属性改变时需要重绘
    return oldDelegate.color != color ||
        oldDelegate.waveHeight != waveHeight ||
        oldDelegate.waveLength != waveLength ||
        oldDelegate.offset != offset;
  }
}
