import 'package:flutter/material.dart';
import 'dart:math' as math;

/// 星形裁剪器 - CustomClipper 示例
/// 创建星形裁剪路径
class StarClipper extends CustomClipper<Path> {
  final int points; // 星形的角数
  final double innerRadiusRatio; // 内半径比例（0.0 - 1.0）

  StarClipper({
    this.points = 5,
    this.innerRadiusRatio = 0.4,
  });

  @override
  Path getClip(Size size) {
    final path = Path();

    final center = Offset(size.width / 2, size.height / 2);
    final outerRadius = math.min(size.width, size.height) / 2;
    final innerRadius = outerRadius * innerRadiusRatio;

    // 计算星形的各个顶点
    for (int i = 0; i < points * 2; i++) {
      // 交替使用外半径和内半径
      final radius = i.isEven ? outerRadius : innerRadius;

      // 计算角度（从顶部开始，顺时针）
      final angle = (i * math.pi / points) - math.pi / 2;

      final x = center.dx + radius * math.cos(angle);
      final y = center.dy + radius * math.sin(angle);

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    path.close();

    return path;
  }

  @override
  bool shouldReclip(StarClipper oldClipper) {
    return oldClipper.points != points ||
        oldClipper.innerRadiusRatio != innerRadiusRatio;
  }
}
