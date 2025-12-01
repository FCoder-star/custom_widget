import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'dart:math' as math;

/// 波浪布局 - RenderBox 示例
/// 将子组件排列成正弦波形

/// Widget 层
class WaveLayout extends MultiChildRenderObjectWidget {
  final double amplitude; // 波浪振幅
  final double wavelength; // 波长
  final double spacing; // 水平间距

  const WaveLayout({
    super.key,
    this.amplitude = 50.0,
    this.wavelength = 200.0,
    this.spacing = 60.0,
    required super.children,
  });

  @override
  RenderObject createRenderObject(BuildContext context) {
    return RenderWaveLayout(
      amplitude: amplitude,
      wavelength: wavelength,
      spacing: spacing,
    );
  }

  @override
  void updateRenderObject(
      BuildContext context, RenderWaveLayout renderObject) {
    renderObject
      ..amplitude = amplitude
      ..wavelength = wavelength
      ..spacing = spacing;
  }
}

/// RenderBox 层
class RenderWaveLayout extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, MultiChildLayoutParentData>,
        RenderBoxContainerDefaultsMixin<RenderBox, MultiChildLayoutParentData> {
  double _amplitude;
  double _wavelength;
  double _spacing;

  RenderWaveLayout({
    required double amplitude,
    required double wavelength,
    required double spacing,
  })  : _amplitude = amplitude,
        _wavelength = wavelength,
        _spacing = spacing;

  double get amplitude => _amplitude;
  set amplitude(double value) {
    if (_amplitude == value) return;
    _amplitude = value;
    markNeedsLayout();
  }

  double get wavelength => _wavelength;
  set wavelength(double value) {
    if (_wavelength == value) return;
    _wavelength = value;
    markNeedsLayout();
  }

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

    // 计算波浪路径位置
    double maxX = 0;
    double maxY = 0;
    double minY = double.infinity;

    child = firstChild;
    int index = 0;

    while (child != null) {
      final childParentData = child.parentData as MultiChildLayoutParentData;

      // 计算水平位置
      final x = index * _spacing;

      // 计算正弦波垂直位置
      // y = A * sin(2π * x / λ) + offset
      final angle = (2 * math.pi * x) / _wavelength;
      final y = _amplitude * math.sin(angle) + _amplitude;

      childParentData.offset = Offset(x, y);

      // 更新边界
      maxX = math.max(maxX, x + child.size.width);
      maxY = math.max(maxY, y + child.size.height);
      minY = math.min(minY, y);

      child = childParentData.nextSibling;
      index++;
    }

    // 计算所需的总大小
    final width = maxX;
    final height = maxY;

    size = constraints.constrain(Size(width + 40, height + 40));
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    // 可选：绘制波浪曲线
    if (childCount > 1) {
      final path = Path();

      // 绘制平滑的正弦曲线
      for (double x = 0; x <= size.width; x += 2) {
        final angle = (2 * math.pi * x) / _wavelength;
        final y = _amplitude * math.sin(angle) + _amplitude;

        if (x == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }

      final paint = Paint()
        ..color = const Color(0x30000000)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0;

      context.canvas.drawPath(path.shift(offset), paint);

      // 绘制从子组件中心到波浪线的连接线
      RenderBox? child = firstChild;
      while (child != null) {
        final childParentData = child.parentData as MultiChildLayoutParentData;
        final center = childParentData.offset +
            Offset(child.size.width / 2, child.size.height / 2);

        final x = childParentData.offset.dx + child.size.width / 2;
        final angle = (2 * math.pi * x) / _wavelength;
        final waveY = _amplitude * math.sin(angle) + _amplitude;

        final linePaint = Paint()
          ..color = const Color(0x20000000)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.0;

        context.canvas.drawLine(
          Offset(center.dx, waveY) + offset,
          center + offset,
          linePaint,
        );

        child = childParentData.nextSibling;
      }
    }

    // 绘制子组件
    defaultPaint(context, offset);
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    return defaultHitTestChildren(result, position: position);
  }
}
