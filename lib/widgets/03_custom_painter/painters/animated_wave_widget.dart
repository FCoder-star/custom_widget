import 'package:flutter/material.dart';
import 'wave_painter.dart';

/// 动画波浪组件 - 结合 CustomPainter 和动画
/// 演示如何让 CustomPainter 动起来
class AnimatedWaveWidget extends StatefulWidget {
  final Color color;
  final double height;

  const AnimatedWaveWidget({
    super.key,
    required this.color,
    this.height = 150,
  });

  @override
  State<AnimatedWaveWidget> createState() => _AnimatedWaveWidgetState();
}

class _AnimatedWaveWidgetState extends State<AnimatedWaveWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    // 创建动画控制器，持续循环
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(); // 无限循环
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          // 每次动画值改变时，重新绘制波浪
          return CustomPaint(
            painter: WavePainter(
              color: widget.color,
              waveHeight: 15.0,
              waveLength: 120.0,
              offset: _controller.value, // 使用动画值作为偏移
            ),
            child: Container(), // 空容器，只用于占位
          );
        },
      ),
    );
  }
}
