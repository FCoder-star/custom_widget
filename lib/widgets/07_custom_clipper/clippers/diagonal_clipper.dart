import 'package:flutter/material.dart';

/// 对角线裁剪器 - CustomClipper 示例
/// 创建对角线切割效果
class DiagonalClipper extends CustomClipper<Path> {
  final DiagonalDirection direction;

  DiagonalClipper({this.direction = DiagonalDirection.topLeftToBottomRight});

  @override
  Path getClip(Size size) {
    final path = Path();

    switch (direction) {
      case DiagonalDirection.topLeftToBottomRight:
        // 从左上到右下的对角线
        path.moveTo(0, 0);
        path.lineTo(size.width, 0);
        path.lineTo(size.width, size.height);
        path.lineTo(0, size.height * 0.8);
        path.close();
        break;

      case DiagonalDirection.topRightToBottomLeft:
        // 从右上到左下的对角线
        path.moveTo(0, 0);
        path.lineTo(size.width, 0);
        path.lineTo(size.width, size.height * 0.8);
        path.lineTo(0, size.height);
        path.close();
        break;

      case DiagonalDirection.bottomLeftToTopRight:
        // 从左下到右上的对角线
        path.moveTo(0, size.height * 0.2);
        path.lineTo(size.width, 0);
        path.lineTo(size.width, size.height);
        path.lineTo(0, size.height);
        path.close();
        break;

      case DiagonalDirection.bottomRightToTopLeft:
        // 从右下到左上的对角线
        path.moveTo(0, 0);
        path.lineTo(size.width, size.height * 0.2);
        path.lineTo(size.width, size.height);
        path.lineTo(0, size.height);
        path.close();
        break;
    }

    return path;
  }

  @override
  bool shouldReclip(DiagonalClipper oldClipper) {
    return oldClipper.direction != direction;
  }
}

/// 对角线方向
enum DiagonalDirection {
  topLeftToBottomRight,
  topRightToBottomLeft,
  bottomLeftToTopRight,
  bottomRightToTopLeft,
}
