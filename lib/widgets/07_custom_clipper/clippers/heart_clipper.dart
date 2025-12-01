import 'package:flutter/material.dart';

/// 心形裁剪器 - CustomClipper 示例
/// 创建心形裁剪路径
class HeartClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    final width = size.width;
    final height = size.height;

    // 从底部尖端开始绘制心形
    path.moveTo(width / 2, height * 0.9);

    // 左下曲线：从底部到左侧
    path.cubicTo(
      width * 0.15, height * 0.65,
      0, height * 0.45,
      0, height * 0.3,
    );

    // 左上圆弧：左侧顶部的圆形部分
    path.cubicTo(
      0, height * 0.1,
      width * 0.15, 0,
      width * 0.3, 0,
    );

    // 左顶到中心：左侧圆弧到中心凹陷
    path.cubicTo(
      width * 0.45, 0,
      width / 2, height * 0.1,
      width / 2, height * 0.2,
    );

    // 中心到右顶：中心凹陷到右侧圆弧
    path.cubicTo(
      width / 2, height * 0.1,
      width * 0.55, 0,
      width * 0.7, 0,
    );

    // 右上圆弧：右侧顶部的圆形部分
    path.cubicTo(
      width * 0.85, 0,
      width, height * 0.1,
      width, height * 0.3,
    );

    // 右下曲线：从右侧到底部
    path.cubicTo(
      width, height * 0.45,
      width * 0.85, height * 0.65,
      width / 2, height * 0.9,
    );

    path.close();

    return path;
  }

  @override
  bool shouldReclip(HeartClipper oldClipper) {
    return false;
  }
}
