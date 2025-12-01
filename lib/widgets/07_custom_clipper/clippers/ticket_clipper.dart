import 'package:flutter/material.dart';

/// 票据裁剪器 - CustomClipper 示例
/// 创建票据/优惠券形状（两侧带半圆缺口）
class TicketClipper extends CustomClipper<Path> {
  final double notchRadius; // 缺口半径
  final double notchPosition; // 缺口位置（0.0 - 1.0）

  TicketClipper({
    this.notchRadius = 15.0,
    this.notchPosition = 0.5,
  });

  @override
  Path getClip(Size size) {
    final path = Path();

    final notchY = size.height * notchPosition;

    // 从左上角开始
    path.moveTo(0, 0);

    // 顶边
    path.lineTo(size.width, 0);

    // 右边（包含缺口）
    // 上半部分
    path.lineTo(size.width, notchY - notchRadius);

    // 右侧缺口（半圆）
    path.arcToPoint(
      Offset(size.width, notchY + notchRadius),
      radius: Radius.circular(notchRadius),
      clockwise: false,
    );

    // 下半部分
    path.lineTo(size.width, size.height);

    // 底边
    path.lineTo(0, size.height);

    // 左边（包含缺口）
    // 下半部分
    path.lineTo(0, notchY + notchRadius);

    // 左侧缺口（半圆）
    path.arcToPoint(
      Offset(0, notchY - notchRadius),
      radius: Radius.circular(notchRadius),
      clockwise: false,
    );

    // 上半部分
    path.lineTo(0, 0);

    path.close();

    return path;
  }

  @override
  bool shouldReclip(TicketClipper oldClipper) {
    return oldClipper.notchRadius != notchRadius ||
        oldClipper.notchPosition != notchPosition;
  }
}
