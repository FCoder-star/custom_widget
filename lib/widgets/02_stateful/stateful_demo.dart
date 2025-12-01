import 'package:flutter/material.dart';
import 'examples/counter_widget.dart';
import 'examples/color_picker_widget.dart';
import 'examples/animated_box.dart';
import 'examples/text_input_widget.dart';

/// Demo screen for Method 2: StatefulWidget
/// 演示如何创建和管理有状态的自定义组件
///
/// 核心概念：
/// - StatefulWidget 和 State 的分离
/// - 生命周期方法：initState、didUpdateWidget、dispose
/// - setState() 触发重建
/// - 资源管理：Controller 的创建和销毁
/// - SingleTickerProviderStateMixin 用于动画
class StatefulDemoScreen extends StatelessWidget {
  const StatefulDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('StatefulWidget'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // 标题和说明
          Text(
            'StatefulWidget',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            '封装带状态的自定义组件，管理内部状态和生命周期。适用于需要响应用户交互、动画或数据变化的场景。',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 24),

          // 示例 1: 计数器
          _buildSection(
            context,
            title: '示例 1: 计数器组件',
            description: '展示 setState() 的基本用法和生命周期方法',
            child: const CounterWidget(
              initialValue: 0,
            ),
          ),

          const SizedBox(height: 24),

          // 示例 2: 颜色选择器
          _buildSection(
            context,
            title: '示例 2: 颜色选择器',
            description: '演示复杂状态管理和多个状态变量的协同',
            child: ColorPickerWidget(
              onColorChanged: (color) {
                debugPrint('Color changed: $color');
              },
            ),
          ),

          const SizedBox(height: 24),

          // 示例 3: AnimationController
          _buildSection(
            context,
            title: '示例 3: AnimationController',
            description: '在 StatefulWidget 中使用动画控制器',
            child: const AnimatedBox(),
          ),

          const SizedBox(height: 24),

          // 示例 4: 文本输入
          _buildSection(
            context,
            title: '示例 4: 文本输入组件',
            description: '管理 TextEditingController 和表单状态',
            child: const TextInputWidget(),
          ),

          const SizedBox(height: 24),

          // 生命周期说明
          _buildLifecycleInfo(context),

          const SizedBox(height: 24),

          // 核心要点
          _buildKeyPoints(context),

          const SizedBox(height: 16),
        ],
      ),
    );
  }

  /// 构建示例区块
  Widget _buildSection(
    BuildContext context, {
    required String title,
    required String description,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          description,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
        const SizedBox(height: 12),
        child,
      ],
    );
  }

  /// 构建生命周期说明
  Widget _buildLifecycleInfo(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.secondaryContainer.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Theme.of(context).colorScheme.secondary.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.timeline,
                color: Theme.of(context).colorScheme.secondary,
              ),
              const SizedBox(width: 8),
              Text(
                'StatefulWidget 生命周期',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.secondary,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildLifecycleItem(
            context,
            title: '1. createState()',
            description: '创建 State 对象',
          ),
          _buildLifecycleItem(
            context,
            title: '2. initState()',
            description: '初始化状态、创建 Controller、订阅数据',
          ),
          _buildLifecycleItem(
            context,
            title: '3. didChangeDependencies()',
            description: '依赖的 InheritedWidget 发生变化时调用',
          ),
          _buildLifecycleItem(
            context,
            title: '4. build()',
            description: '构建 Widget 树',
          ),
          _buildLifecycleItem(
            context,
            title: '5. didUpdateWidget()',
            description: '父组件重建导致配置变化时调用',
          ),
          _buildLifecycleItem(
            context,
            title: '6. setState()',
            description: '更新状态，触发重建',
          ),
          _buildLifecycleItem(
            context,
            title: '7. dispose()',
            description: '释放资源、取消订阅、释放 Controller',
          ),
        ],
      ),
    );
  }

  Widget _buildLifecycleItem(
    BuildContext context, {
    required String title,
    required String description,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '• ',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: Theme.of(context).textTheme.bodyMedium,
                children: [
                  TextSpan(
                    text: title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: ' - $description'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 构建核心要点说明
  Widget _buildKeyPoints(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.lightbulb_outline,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(width: 8),
              Text(
                'StatefulWidget 核心要点',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildKeyPoint(
            context,
            '✓ Widget 和 State 分离，Widget 不可变，State 可变',
          ),
          _buildKeyPoint(
            context,
            '✓ 使用 setState() 更新状态并触发重建',
          ),
          _buildKeyPoint(
            context,
            '✓ initState() 中初始化，dispose() 中清理资源',
          ),
          _buildKeyPoint(
            context,
            '✓ Controller（如 AnimationController、TextEditingController）必须在 dispose 中释放',
          ),
          _buildKeyPoint(
            context,
            '✓ 使用 Mixin（如 SingleTickerProviderStateMixin）提供额外能力',
          ),
          _buildKeyPoint(
            context,
            '✓ 通过 widget.xxx 访问父组件传入的配置参数',
          ),
          _buildKeyPoint(
            context,
            '✓ 查看控制台日志可以观察生命周期调用顺序',
          ),
        ],
      ),
    );
  }

  Widget _buildKeyPoint(BuildContext context, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        text,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    );
  }
}
