import 'package:flutter/material.dart';

/// 自定义隐式动画组件 - 位置动画
///
/// 演示如何为 Offset 创建隐式动画
class AnimatedPositionBox extends ImplicitlyAnimatedWidget {
  final Offset position;
  final Widget child;

  const AnimatedPositionBox({
    super.key,
    required this.position,
    required this.child,
    super.duration = const Duration(milliseconds: 500),
    super.curve = Curves.easeInOut,
  });

  @override
  AnimatedPositionBoxState createState() => AnimatedPositionBoxState();
}

class AnimatedPositionBoxState
    extends AnimatedWidgetBaseState<AnimatedPositionBox> {
  Tween<Offset>? _positionTween;

  @override
  void forEachTween(TweenVisitor<dynamic> visitor) {
    _positionTween = visitor(
      _positionTween,
      widget.position,
      (dynamic value) => Tween<Offset>(begin: value as Offset),
    ) as Tween<Offset>?;
  }

  @override
  Widget build(BuildContext context) {
    final offset = _positionTween?.evaluate(animation) ?? Offset.zero;

    return Transform.translate(
      offset: offset,
      child: widget.child,
    );
  }
}
