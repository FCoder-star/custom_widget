import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// 对角线交错布局 - RenderBox 示例
/// 将子组件沿对角线方向交错排列

/// Widget 层
class DiagonalLayout extends MultiChildRenderObjectWidget {
  final double spacing; // 组件间距
  final Axis direction; // 对角线方向

  const DiagonalLayout({
    super.key,
    this.spacing = 20.0,
    this.direction = Axis.horizontal,
    required super.children,
  });

  @override
  RenderObject createRenderObject(BuildContext context) {
    return RenderDiagonalLayout(spacing: spacing, direction: direction);
  }

  @override
  void updateRenderObject(
      BuildContext context, RenderDiagonalLayout renderObject) {
    renderObject
      ..spacing = spacing
      ..direction = direction;
  }
}

/// RenderBox 层
class RenderDiagonalLayout extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, MultiChildLayoutParentData>,
        RenderBoxContainerDefaultsMixin<RenderBox, MultiChildLayoutParentData> {
  double _spacing;
  Axis _direction;

  RenderDiagonalLayout({
    required double spacing,
    required Axis direction,
  })  : _spacing = spacing,
        _direction = direction;

  double get spacing => _spacing;
  set spacing(double value) {
    if (_spacing == value) return;
    _spacing = value;
    markNeedsLayout();
  }

  Axis get direction => _direction;
  set direction(Axis value) {
    if (_direction == value) return;
    _direction = value;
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

    // 计算对角线布局
    double currentX = 0;
    double currentY = 0;
    double maxX = 0;
    double maxY = 0;

    child = firstChild;

    while (child != null) {
      final childParentData = child.parentData as MultiChildLayoutParentData;

      // 根据方向计算位置
      if (_direction == Axis.horizontal) {
        // 水平对角线：从左上到右下
        childParentData.offset = Offset(currentX, currentY);
        currentX += child.size.width + _spacing;
        currentY += child.size.height / 2 + _spacing / 2;
      } else {
        // 垂直对角线：从左上到右下
        childParentData.offset = Offset(currentX, currentY);
        currentX += child.size.width / 2 + _spacing / 2;
        currentY += child.size.height + _spacing;
      }

      // 更新最大边界
      maxX = currentX > maxX ? currentX : maxX;
      maxY = currentY > maxY ? currentY : maxY;

      child = childParentData.nextSibling;
    }

    // 计算最终尺寸（包含最后一个子组件的完整大小）
    child = firstChild;
    while (child != null) {
      final childParentData = child.parentData as MultiChildLayoutParentData;
      final right = childParentData.offset.dx + child.size.width;
      final bottom = childParentData.offset.dy + child.size.height;
      maxX = right > maxX ? right : maxX;
      maxY = bottom > maxY ? bottom : maxY;
      final nextChild = childParentData.nextSibling;
      child = nextChild;
    }

    size = constraints.constrain(Size(maxX + 20, maxY + 20));
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    // 可选：绘制对角线引导线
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
