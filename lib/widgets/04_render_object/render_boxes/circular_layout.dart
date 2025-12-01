import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'dart:math' as math;

/// 圆形布局 - RenderBox 示例
/// 将子组件排列成圆形

/// Widget 层：定义接口
class CircularLayout extends MultiChildRenderObjectWidget {
  final double radius;
  final double startAngle;

  const CircularLayout({
    super.key,
    required this.radius,
    this.startAngle = 0.0,
    required super.children,
  });

  @override
  RenderObject createRenderObject(BuildContext context) {
    return RenderCircularLayout(
      radius: radius,
      startAngle: startAngle,
    );
  }

  @override
  void updateRenderObject(
      BuildContext context, RenderCircularLayout renderObject) {
    renderObject
      ..radius = radius
      ..startAngle = startAngle;
  }
}

/// RenderBox 层：实现布局逻辑
class RenderCircularLayout extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, MultiChildLayoutParentData>,
        RenderBoxContainerDefaultsMixin<RenderBox, MultiChildLayoutParentData> {
  double _radius;
  double _startAngle;

  RenderCircularLayout({
    required double radius,
    required double startAngle,
  })  : _radius = radius,
        _startAngle = startAngle;

  double get radius => _radius;
  set radius(double value) {
    if (_radius == value) return;
    _radius = value;
    markNeedsLayout(); // 标记需要重新布局
  }

  double get startAngle => _startAngle;
  set startAngle(double value) {
    if (_startAngle == value) return;
    _startAngle = value;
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
    // 1. 确定自身大小
    // 圆形布局需要的总空间 = 半径 * 2 + 子组件的最大尺寸
    double maxChildSize = 0;

    // 先让所有子组件进行布局，获取它们的大小
    RenderBox? child = firstChild;
    while (child != null) {
      // 给子组件宽松的约束，让它们自由确定大小
      child.layout(
        BoxConstraints.loose(constraints.biggest),
        parentUsesSize: true,
      );

      // 记录最大子组件尺寸
      maxChildSize = math.max(
        maxChildSize,
        math.max(child.size.width, child.size.height),
      );

      final childParentData = child.parentData as MultiChildLayoutParentData;
      child = childParentData.nextSibling;
    }

    // 计算总尺寸
    final totalSize = _radius * 2 + maxChildSize;

    // 2. 设置自身大小（受父组件约束）
    size = constraints.constrain(Size(totalSize, totalSize));

    // 3. 布局子组件（排列成圆形）
    final center = Offset(size.width / 2, size.height / 2);
    final childCount = this.childCount;

    if (childCount == 0) return;

    // 计算每个子组件之间的角度间隔
    final angleStep = (2 * math.pi) / childCount;

    child = firstChild;
    int index = 0;

    while (child != null) {
      final childParentData = child.parentData as MultiChildLayoutParentData;

      // 计算子组件的角度
      final angle = _startAngle + angleStep * index;

      // 计算子组件的位置（圆周上的点）
      final x = center.dx + _radius * math.cos(angle) - child.size.width / 2;
      final y = center.dy + _radius * math.sin(angle) - child.size.height / 2;

      // 设置子组件的偏移
      childParentData.offset = Offset(x, y);

      child = childParentData.nextSibling;
      index++;
    }
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    // 绘制子组件
    defaultPaint(context, offset);

    // 可选：绘制辅助线（圆形轮廓）
    if (childCount > 0) {
      final center = offset + Offset(size.width / 2, size.height / 2);
      final paint = Paint()
        ..color = const Color(0x30000000)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0;

      context.canvas.drawCircle(center, _radius, paint);
    }
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    // 实现点击测试
    return defaultHitTestChildren(result, position: position);
  }
}
