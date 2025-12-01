import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'dart:math' as math;

/// 螺旋布局 - RenderBox 示例
/// 将子组件排列成螺旋形

/// Widget 层
class SpiralLayout extends MultiChildRenderObjectWidget {
  final double spacing; // 螺旋间距

  const SpiralLayout({
    super.key,
    this.spacing = 20.0,
    required super.children,
  });

  @override
  RenderObject createRenderObject(BuildContext context) {
    return RenderSpiralLayout(spacing: spacing);
  }

  @override
  void updateRenderObject(
      BuildContext context, RenderSpiralLayout renderObject) {
    renderObject.spacing = spacing;
  }
}

/// RenderBox 层
class RenderSpiralLayout extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, MultiChildLayoutParentData>,
        RenderBoxContainerDefaultsMixin<RenderBox, MultiChildLayoutParentData> {
  double _spacing;

  RenderSpiralLayout({required double spacing}) : _spacing = spacing;

  double get spacing => _spacing;
  set spacing(double value) {
    if (_spacing == value) return;
    _spacing = value;
    markNeedsLayout();
  }

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! MultiChildLayoutParentData) {
      child.parentData = MultiChildLayoutParentData();
    }
  }

  @override
  void performLayout() {
    // 布局所有子组件
    RenderBox? child = firstChild;
    while (child != null) {
      child.layout(
        BoxConstraints.loose(constraints.biggest),
        parentUsesSize: true,
      );
      final childParentData = child.parentData as MultiChildLayoutParentData;
      child = childParentData.nextSibling;
    }

    if (childCount == 0) {
      size = constraints.constrain(const Size(100, 100));
      return;
    }

    // 计算螺旋路径
    double maxX = 0, maxY = 0, minX = 0, minY = 0;
    child = firstChild;

    // 螺旋参数
    const turnsPerChild = 0.3; // 每个子组件转过的圈数
    double currentAngle = 0;
    double currentRadius = 0;

    while (child != null) {
      final childParentData = child.parentData as MultiChildLayoutParentData;

      // 计算螺旋位置
      // 阿基米德螺线：r = a + b * θ
      currentRadius += _spacing * turnsPerChild;
      currentAngle += 2 * math.pi * turnsPerChild;

      final x = currentRadius * math.cos(currentAngle);
      final y = currentRadius * math.sin(currentAngle);

      childParentData.offset = Offset(x, y);

      // 更新边界
      maxX = math.max(maxX, x + child.size.width);
      maxY = math.max(maxY, y + child.size.height);
      minX = math.min(minX, x);
      minY = math.min(minY, y);

      child = childParentData.nextSibling;
    }

    // 计算所需的总大小
    final width = maxX - minX;
    final height = maxY - minY;

    size = constraints.constrain(Size(width + 50, height + 50));

    // 调整所有子组件的位置，使其居中
    final centerOffsetX = (size.width - width) / 2 - minX;
    final centerOffsetY = (size.height - height) / 2 - minY;

    child = firstChild;
    while (child != null) {
      final childParentData = child.parentData as MultiChildLayoutParentData;
      childParentData.offset = Offset(
        childParentData.offset.dx + centerOffsetX,
        childParentData.offset.dy + centerOffsetY,
      );
      child = childParentData.nextSibling;
    }
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    // 可选：绘制螺旋线
    if (childCount > 1) {
      final path = Path();
      RenderBox? child = firstChild;
      bool isFirst = true;

      while (child != null) {
        final childParentData = child.parentData as MultiChildLayoutParentData;
        final center = childParentData.offset +
            Offset(child.size.width / 2, child.size.height / 2);

        if (isFirst) {
          path.moveTo(center.dx, center.dy);
          isFirst = false;
        } else {
          path.lineTo(center.dx, center.dy);
        }

        child = childParentData.nextSibling;
      }

      final paint = Paint()
        ..color = const Color(0x30000000)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0;

      context.canvas.drawPath(path.shift(offset), paint);
    }

    // 绘制子组件
    defaultPaint(context, offset);
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    return defaultHitTestChildren(result, position: position);
  }
}
