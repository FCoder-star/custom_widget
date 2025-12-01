import 'package:flutter/material.dart';

/// 居中偏移布局代理 - SingleChildLayoutDelegate 示例
/// 将子组件居中，并可以添加自定义偏移量
class CenterWithOffsetDelegate extends SingleChildLayoutDelegate {
  final Offset offset;

  CenterWithOffsetDelegate({this.offset = Offset.zero});

  @override
  Size getSize(BoxConstraints constraints) {
    // 返回父组件的大小
    return constraints.biggest;
  }

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) {
    // 给子组件宽松的约束，让它自由确定大小
    return BoxConstraints.loose(constraints.biggest);
  }

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    // 计算居中位置
    final centerX = (size.width - childSize.width) / 2;
    final centerY = (size.height - childSize.height) / 2;

    // 添加自定义偏移
    return Offset(centerX + offset.dx, centerY + offset.dy);
  }

  @override
  bool shouldRelayout(CenterWithOffsetDelegate oldDelegate) {
    // 当偏移量改变时需要重新布局
    return oldDelegate.offset != offset;
  }
}
