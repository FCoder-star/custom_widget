import 'package:flutter/material.dart';

/// 动画盒子组件 - StatefulWidget + AnimationController 示例
/// 演示如何在 StatefulWidget 中使用 AnimationController
class AnimatedBox extends StatefulWidget {
  const AnimatedBox({super.key});

  @override
  State<AnimatedBox> createState() => _AnimatedBoxState();
}

class _AnimatedBoxState extends State<AnimatedBox>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rotationAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    // 初始化 AnimationController
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    // 旋转动画
    _rotationAnimation = Tween<double>(
      begin: 0,
      end: 2 * 3.14159, // 360度
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    // 缩放动画
    _scaleAnimation = Tween<double>(
      begin: 0.5,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut,
    ));

    debugPrint('AnimatedBox initState: AnimationController created');
  }

  @override
  void dispose() {
    // 必须在 dispose 中释放 AnimationController
    _controller.dispose();
    debugPrint('AnimatedBox dispose: AnimationController disposed');
    super.dispose();
  }

  void _toggleAnimation() {
    if (_controller.isAnimating) {
      _controller.stop();
    } else if (_controller.isCompleted) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
  }

  void _resetAnimation() {
    _controller.reset();
  }

  void _repeatAnimation() {
    _controller.repeat();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Theme.of(context).colorScheme.outlineVariant,
          width: 1,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 标题
          Text(
            'AnimationController 示例',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 24),
          // 动画盒子
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Transform.rotate(
                angle: _rotationAnimation.value,
                child: Transform.scale(
                  scale: _scaleAnimation.value,
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Theme.of(context).colorScheme.primary,
                          Theme.of(context).colorScheme.secondary,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Theme.of(context)
                              .colorScheme
                              .primary
                              .withValues(alpha: 0.4),
                          blurRadius: 20,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Icon(
                        Icons.star,
                        color: Theme.of(context).colorScheme.onPrimary,
                        size: 40,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 24),
          // 进度条
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Column(
                children: [
                  LinearProgressIndicator(
                    value: _controller.value,
                    backgroundColor:
                        Theme.of(context).colorScheme.surfaceContainerHighest,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '进度: ${(_controller.value * 100).toStringAsFixed(0)}%',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 20),
          // 控制按钮
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: _toggleAnimation,
                icon: Icon(_controller.isAnimating
                    ? Icons.pause
                    : Icons.play_arrow),
                label: Text(_controller.isAnimating ? '暂停' : '播放'),
              ),
              OutlinedButton.icon(
                onPressed: _resetAnimation,
                icon: const Icon(Icons.refresh),
                label: const Text('重置'),
              ),
              FilledButton.icon(
                onPressed: _repeatAnimation,
                icon: const Icon(Icons.repeat),
                label: const Text('循环'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
