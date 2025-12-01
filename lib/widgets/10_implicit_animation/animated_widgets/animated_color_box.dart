import 'package:flutter/material.dart';

/// 自定义隐式动画组件 - 颜色和尺寸动画
///
/// 继承 ImplicitlyAnimatedWidget，实现自动动画效果
class AnimatedColorBox extends ImplicitlyAnimatedWidget {
  final double size;
  final Color color;
  final BorderRadius? borderRadius;

  const AnimatedColorBox({
    super.key,
    required this.size,
    required this.color,
    this.borderRadius,
    super.duration = const Duration(milliseconds: 300),
    super.curve = Curves.easeInOut,
  });

  @override
  AnimatedColorBoxState createState() => AnimatedColorBoxState();
}

class AnimatedColorBoxState
    extends AnimatedWidgetBaseState<AnimatedColorBox> {
  Tween<double>? _sizeTween;
  ColorTween? _colorTween;
  BorderRadiusTween? _borderRadiusTween;

  @override
  void forEachTween(TweenVisitor<dynamic> visitor) {
    // 尺寸动画
    _sizeTween = visitor(
      _sizeTween,
      widget.size,
      (dynamic value) => Tween<double>(begin: value as double),
    ) as Tween<double>?;

    // 颜色动画
    _colorTween = visitor(
      _colorTween,
      widget.color,
      (dynamic value) => ColorTween(begin: value as Color),
    ) as ColorTween?;

    // 圆角动画
    _borderRadiusTween = visitor(
      _borderRadiusTween,
      widget.borderRadius ?? BorderRadius.zero,
      (dynamic value) => BorderRadiusTween(begin: value as BorderRadius),
    ) as BorderRadiusTween?;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: _sizeTween?.evaluate(animation),
      height: _sizeTween?.evaluate(animation),
      decoration: BoxDecoration(
        color: _colorTween?.evaluate(animation),
        borderRadius: _borderRadiusTween?.evaluate(animation),
      ),
    );
  }
}
