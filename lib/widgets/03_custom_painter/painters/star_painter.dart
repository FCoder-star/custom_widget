import 'package:flutter/material.dart';
import 'dart:math' as math;

/// 星形绘制器 - CustomPainter 示例
/// 演示使用 Canvas.drawPath 绘制复杂路径
class StarPainter extends CustomPainter {
  final Color color;
  final int points; // 星星的角数
  final double innerRadiusRatio; // 内半径与外半径的比例

  StarPainter({
    required this.color,
    this.points = 5,
    this.innerRadiusRatio = 0.4,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // 计算中心点
    final center = Offset(size.width / 2, size.height / 2);
    final outerRadius = math.min(size.width, size.height) / 2;
    final innerRadius = outerRadius * innerRadiusRatio;

    // 创建路径
    final path = Path();

    // 计算星形的各个顶点
    for (int i = 0; i < points * 2; i++) {
      // 交替使用外半径和内半径
      final radius = i.isEven ? outerRadius : innerRadius;

      // 计算角度（从正上方开始，顺时针）
      final angle = (i * math.pi / points) - math.pi / 2;

      // 计算顶点坐标
      final x = center.dx + radius * math.cos(angle);
      final y = center.dy + radius * math.sin(angle);

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    // 闭合路径
    path.close();

    // 创建画笔
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill; // 填充模式

    // 绘制星形
    canvas.drawPath(path, paint);

    // 绘制边框
    final borderPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    canvas.drawPath(path, borderPaint);
  }

  @override
  bool shouldRepaint(StarPainter oldDelegate) {
    // 当颜色、点数或内半径比例改变时需要重绘
    return oldDelegate.color != color ||
        oldDelegate.points != points ||
        oldDelegate.innerRadiusRatio != innerRadiusRatio;
  }
}
