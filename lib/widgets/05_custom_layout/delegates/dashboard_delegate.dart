import 'package:flutter/material.dart';

/// 仪表板布局 ID
enum DashboardSlot {
  header,
  leftPanel,
  rightPanel,
  footer,
}

/// 仪表板布局代理 - MultiChildLayoutDelegate 示例
/// 创建一个典型的仪表板布局：顶部标题、左右面板、底部页脚
class DashboardLayoutDelegate extends MultiChildLayoutDelegate {
  final double headerHeight;
  final double footerHeight;
  final double leftPanelWidth;

  DashboardLayoutDelegate({
    this.headerHeight = 80,
    this.footerHeight = 60,
    this.leftPanelWidth = 200,
  });

  @override
  void performLayout(Size size) {
    final availableWidth = size.width;
    final availableHeight = size.height;

    // 1. 布局 Header（顶部）
    if (hasChild(DashboardSlot.header)) {
      layoutChild(
        DashboardSlot.header,
        BoxConstraints.tightFor(
          width: availableWidth,
          height: headerHeight,
        ),
      );
      positionChild(DashboardSlot.header, Offset.zero);
    }

    // 2. 布局 Footer（底部）
    if (hasChild(DashboardSlot.footer)) {
      layoutChild(
        DashboardSlot.footer,
        BoxConstraints.tightFor(
          width: availableWidth,
          height: footerHeight,
        ),
      );
      positionChild(
        DashboardSlot.footer,
        Offset(0, availableHeight - footerHeight),
      );
    }

    // 3. 计算中间区域的高度
    final middleHeight = availableHeight - headerHeight - footerHeight;

    // 4. 布局 Left Panel（左侧面板）
    if (hasChild(DashboardSlot.leftPanel)) {
      layoutChild(
        DashboardSlot.leftPanel,
        BoxConstraints.tightFor(
          width: leftPanelWidth,
          height: middleHeight,
        ),
      );
      positionChild(
        DashboardSlot.leftPanel,
        Offset(0, headerHeight),
      );
    }

    // 5. 布局 Right Panel（右侧内容区）
    if (hasChild(DashboardSlot.rightPanel)) {
      final rightPanelWidth = availableWidth - leftPanelWidth;
      layoutChild(
        DashboardSlot.rightPanel,
        BoxConstraints.tightFor(
          width: rightPanelWidth,
          height: middleHeight,
        ),
      );
      positionChild(
        DashboardSlot.rightPanel,
        Offset(leftPanelWidth, headerHeight),
      );
    }
  }

  @override
  bool shouldRelayout(DashboardLayoutDelegate oldDelegate) {
    return oldDelegate.headerHeight != headerHeight ||
        oldDelegate.footerHeight != footerHeight ||
        oldDelegate.leftPanelWidth != leftPanelWidth;
  }
}
