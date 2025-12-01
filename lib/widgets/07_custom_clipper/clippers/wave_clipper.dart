import 'package:flutter/material.dart';

/// 波浪裁剪器 - CustomClipper 示例
/// 创建波浪形的裁剪路径
class WaveClipper extends CustomClipper<Path> {
  final double waveHeight; // 波浪高度
  final int waveCount; // 波浪数量

  WaveClipper({
    this.waveHeight = 20.0,
    this.waveCount = 2,
  });

  @override
  Path getClip(Size size) {
    final path = Path();

    // 从左上角开始
    path.lineTo(0, size.height - waveHeight);

    // 绘制底部波浪
    final waveLength = size.width / waveCount;
    for (int i = 0; i < waveCount; i++) {
      final x1 = i * waveLength;
      final x2 = x1 + waveLength / 2;
      final x3 = x1 + waveLength;

      // 使用二次贝塞尔曲线绘制波浪
      path.quadraticBezierTo(
        x2,
        size.height, // 波谷
        x3,
        size.height - waveHeight, // 回到基线
      );
    }

    // 完成路径
    path.lineTo(size.width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(WaveClipper oldClipper) {
    return oldClipper.waveHeight != waveHeight ||
        oldClipper.waveCount != waveCount;
  }
}
