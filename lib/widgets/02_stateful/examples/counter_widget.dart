import 'package:flutter/material.dart';

/// 计数器组件 - StatefulWidget 示例
/// 演示 setState 的基本用法和状态管理
class CounterWidget extends StatefulWidget {
  final int initialValue;
  final Color? accentColor;

  const CounterWidget({
    super.key,
    this.initialValue = 0,
    this.accentColor,
  });

  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  late int _counter;

  @override
  void initState() {
    super.initState();
    // 初始化状态
    _counter = widget.initialValue;
    debugPrint('CounterWidget initState: counter = $_counter');
  }

  @override
  void didUpdateWidget(CounterWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    // 当父组件传入新的 initialValue 时，重新设置计数器
    if (oldWidget.initialValue != widget.initialValue) {
      _counter = widget.initialValue;
      debugPrint('CounterWidget didUpdateWidget: counter reset to $_counter');
    }
  }

  @override
  void dispose() {
    debugPrint('CounterWidget dispose: counter = $_counter');
    super.dispose();
  }

  void _increment() {
    setState(() {
      _counter++;
    });
  }

  void _decrement() {
    setState(() {
      _counter--;
    });
  }

  void _reset() {
    setState(() {
      _counter = widget.initialValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.accentColor ?? Theme.of(context).colorScheme.primary;

    return Container(
      padding: const EdgeInsets.all(24.0),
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
            '计数器',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 24),
          // 计数值显示
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withValues(alpha: 0.1),
              border: Border.all(
                color: color,
                width: 3,
              ),
            ),
            child: Center(
              child: Text(
                '$_counter',
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      color: color,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          // 控制按钮
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 减少按钮
              IconButton.filled(
                onPressed: _decrement,
                icon: const Icon(Icons.remove),
                style: IconButton.styleFrom(
                  backgroundColor: color,
                ),
              ),
              const SizedBox(width: 16),
              // 重置按钮
              OutlinedButton(
                onPressed: _reset,
                child: const Text('重置'),
              ),
              const SizedBox(width: 16),
              // 增加按钮
              IconButton.filled(
                onPressed: _increment,
                icon: const Icon(Icons.add),
                style: IconButton.styleFrom(
                  backgroundColor: color,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
