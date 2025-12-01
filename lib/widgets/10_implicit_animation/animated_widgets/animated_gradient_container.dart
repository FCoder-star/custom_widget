import 'package:flutter/material.dart';

/// 自定义隐式动画组件 - 渐变动画
///
/// 演示如何为 Gradient 创建隐式动画
class AnimatedGradientContainer extends ImplicitlyAnimatedWidget {
  final double width;
  final double height;
  final Gradient gradient;
  final BorderRadius? borderRadius;

  const AnimatedGradientContainer({
    super.key,
    required this.width,
    required this.height,
    required this.gradient,
    this.borderRadius,
    super.duration = const Duration(milliseconds: 600),
    super.curve = Curves.easeInOut,
  });

  @override
  AnimatedGradientContainerState createState() =>
      AnimatedGradientContainerState();
}

class AnimatedGradientContainerState
    extends AnimatedWidgetBaseState<AnimatedGradientContainer> {
  Tween<double>? _widthTween;
  Tween<double>? _heightTween;
  DecorationTween? _decorationTween;

  @override
  void forEachTween(TweenVisitor<dynamic> visitor) {
    _widthTween = visitor(
      _widthTween,
      widget.width,
      (dynamic value) => Tween<double>(begin: value as double),
    ) as Tween<double>?;

    _heightTween = visitor(
      _heightTween,
      widget.height,
      (dynamic value) => Tween<double>(begin: value as double),
    ) as Tween<double>?;

    _decorationTween = visitor(
      _decorationTween,
      BoxDecoration(
        gradient: widget.gradient,
        borderRadius: widget.borderRadius,
      ),
      (dynamic value) => DecorationTween(begin: value as Decoration),
    ) as DecorationTween?;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: _widthTween?.evaluate(animation),
      height: _heightTween?.evaluate(animation),
      decoration: _decorationTween?.evaluate(animation),
    );
  }
}
