import 'package:flutter/material.dart';
import 'dart:math' as math;

/// 径向菜单布局代理 - MultiChildLayoutDelegate 示例
/// 将子组件围绕中心点呈圆形排列
class RadialMenuLayoutDelegate extends MultiChildLayoutDelegate {
  final List<Object> itemIds; // 子组件的 ID 列表
  final double radius; // 圆形半径
  final double startAngle; // 起始角度（弧度）

  RadialMenuLayoutDelegate({
    required this.itemIds,
    this.radius = 120,
    this.startAngle = 0,
  });

  @override
  void performLayout(Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final itemCount = itemIds.length;

    if (itemCount == 0) return;

    // 计算每个项目之间的角度间隔
    final angleStep = (2 * math.pi) / itemCount;

    for (int i = 0; i < itemCount; i++) {
      final itemId = itemIds[i];

      if (hasChild(itemId)) {
        // 给子组件宽松约束，让它自由确定大小
        final childSize = layoutChild(
          itemId,
          BoxConstraints.loose(size),
        );

        // 计算当前项目的角度
        final angle = startAngle + angleStep * i;

        // 计算圆周上的位置
        final x = center.dx + radius * math.cos(angle) - childSize.width / 2;
        final y = center.dy + radius * math.sin(angle) - childSize.height / 2;

        // 定位子组件
        positionChild(itemId, Offset(x, y));
      }
    }
  }

  @override
  bool shouldRelayout(RadialMenuLayoutDelegate oldDelegate) {
    return oldDelegate.radius != radius ||
        oldDelegate.startAngle != startAngle ||
        oldDelegate.itemIds.length != itemIds.length;
  }
}
