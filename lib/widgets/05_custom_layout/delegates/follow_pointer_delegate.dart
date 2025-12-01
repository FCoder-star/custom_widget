import 'package:flutter/material.dart';

/// 跟随指针布局代理 - SingleChildLayoutDelegate 示例
/// 让子组件跟随指定的位置（如鼠标/触摸位置）
class FollowPointerDelegate extends SingleChildLayoutDelegate {
  final Offset pointerPosition;
  final Offset childAnchor; // 子组件的锚点（0,0 = 左上角，0.5,0.5 = 中心）

  FollowPointerDelegate({
    required this.pointerPosition,
    this.childAnchor = const Offset(0.5, 0.5),
  });

  @override
  Size getSize(BoxConstraints constraints) {
    return constraints.biggest;
  }

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) {
    return BoxConstraints.loose(constraints.biggest);
  }

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    // 根据锚点计算子组件位置
    // 例如：锚点 (0.5, 0.5) 表示子组件中心对齐指针位置
    final anchorOffsetX = childSize.width * childAnchor.dx;
    final anchorOffsetY = childSize.height * childAnchor.dy;

    double x = pointerPosition.dx - anchorOffsetX;
    double y = pointerPosition.dy - anchorOffsetY;

    // 确保子组件不超出边界
    x = x.clamp(0.0, size.width - childSize.width);
    y = y.clamp(0.0, size.height - childSize.height);

    return Offset(x, y);
  }

  @override
  bool shouldRelayout(FollowPointerDelegate oldDelegate) {
    return oldDelegate.pointerPosition != pointerPosition ||
        oldDelegate.childAnchor != childAnchor;
  }
}
