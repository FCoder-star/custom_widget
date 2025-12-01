import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'animated_widgets/animated_color_box.dart';
import 'animated_widgets/animated_position_box.dart';
import 'animated_widgets/animated_gradient_container.dart';

/// Method 10: ImplicitlyAnimatedWidget（隐式动画）演示
///
/// ImplicitlyAnimatedWidget 用于创建自动管理动画的组件
///
/// 核心概念：
/// 1. ImplicitlyAnimatedWidget - 基类
///    - 自动创建和管理 AnimationController
///    - 当属性改变时自动触发动画
///
/// 2. AnimatedWidgetBaseState - 状态基类
///    - 提供 animation 对象
///    - 管理动画生命周期
///
/// 3. forEachTween() - 核心方法
///    - 为每个需要动画的属性创建 Tween
///    - 使用 TweenVisitor 管理 Tween
///
/// 4. Tween 类型：
///    - Tween\<double\> - 数值动画
///    - ColorTween - 颜色动画
///    - BorderRadiusTween - 圆角动画
///    - DecorationTween - 装饰动画
///    - 等等...
///
/// 优势：
/// - 无需手动管理 AnimationController
/// - 自动处理动画生命周期
/// - 代码更简洁
/// - 状态改变时自动触发动画
///
/// 与显式动画对比：
/// - 显式动画：需要 AnimationController，手动控制
/// - 隐式动画：自动管理，属性变化时自动播放

class ImplicitAnimationDemoScreen extends StatefulWidget {
  const ImplicitAnimationDemoScreen({super.key});

  @override
  State<ImplicitAnimationDemoScreen> createState() =>
      _ImplicitAnimationDemoScreenState();
}

class _ImplicitAnimationDemoScreenState
    extends State<ImplicitAnimationDemoScreen> {
  // AnimatedColorBox 状态
  double _boxSize = 100;
  Color _boxColor = Colors.blue;
  BorderRadius _borderRadius = BorderRadius.circular(8);

  // AnimatedPositionBox 状态
  Offset _position = const Offset(0, 0);

  // AnimatedGradientContainer 状态
  double _gradientWidth = 200;
  double _gradientHeight = 100;
  Gradient _gradient = const LinearGradient(
    colors: [Colors.purple, Colors.blue],
  );

  // 内置 AnimatedContainer 状态
  double _containerSize = 150;
  Color _containerColor = Colors.orange;

  void _randomizeColorBox() {
    setState(() {
      _boxSize = 80 + math.Random().nextDouble() * 120;
      _boxColor = Color.fromRGBO(
        math.Random().nextInt(256),
        math.Random().nextInt(256),
        math.Random().nextInt(256),
        1,
      );
      _borderRadius = BorderRadius.circular(math.Random().nextDouble() * 50);
    });
  }

  void _randomizePosition() {
    setState(() {
      _position = Offset(
        -50 + math.Random().nextDouble() * 100,
        -50 + math.Random().nextDouble() * 100,
      );
    });
  }

  void _randomizeGradient() {
    setState(() {
      _gradientWidth = 150 + math.Random().nextDouble() * 100;
      _gradientHeight = 80 + math.Random().nextDouble() * 80;

      final colors = [
        Colors.red,
        Colors.orange,
        Colors.yellow,
        Colors.green,
        Colors.blue,
        Colors.purple,
        Colors.pink,
      ];
      colors.shuffle();

      _gradient = LinearGradient(
        colors: [colors[0], colors[1]],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    });
  }

  void _randomizeContainer() {
    setState(() {
      _containerSize = 100 + math.Random().nextDouble() * 150;
      _containerColor = Color.fromRGBO(
        math.Random().nextInt(256),
        math.Random().nextInt(256),
        math.Random().nextInt(256),
        1,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Method 10: ImplicitlyAnimatedWidget'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSection(
            context,
            title: '1. 自定义 AnimatedColorBox',
            description: '自定义隐式动画组件：同时动画尺寸、颜色、圆角',
            child: Column(
              children: [
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: AnimatedColorBox(
                      size: _boxSize,
                      color: _boxColor,
                      borderRadius: _borderRadius,
                      duration: const Duration(milliseconds: 800),
                      curve: Curves.elasticOut,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: _randomizeColorBox,
                  icon: const Icon(Icons.refresh),
                  label: const Text('随机变换'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            title: '2. 自定义 AnimatedPositionBox',
            description: '自定义位置动画组件',
            child: Column(
              children: [
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: AnimatedPositionBox(
                      position: _position,
                      duration: const Duration(milliseconds: 600),
                      curve: Curves.bounceOut,
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.star,
                          color: Colors.white,
                          size: 40,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: _randomizePosition,
                  icon: const Icon(Icons.swap_horiz),
                  label: const Text('随机移动'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            title: '3. 自定义 AnimatedGradientContainer',
            description: '自定义渐变动画组件',
            child: Column(
              children: [
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: AnimatedGradientContainer(
                      width: _gradientWidth,
                      height: _gradientHeight,
                      gradient: _gradient,
                      borderRadius: BorderRadius.circular(12),
                      duration: const Duration(milliseconds: 700),
                      curve: Curves.easeInOut,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: _randomizeGradient,
                  icon: const Icon(Icons.gradient),
                  label: const Text('随机渐变'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            title: '4. 内置 AnimatedContainer 对比',
            description: 'Flutter 提供的内置隐式动画组件',
            child: Column(
              children: [
                Container(
                  height: 250,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeInOut,
                      width: _containerSize,
                      height: _containerSize,
                      decoration: BoxDecoration(
                        color: _containerColor,
                        borderRadius: BorderRadius.circular(_containerSize / 4),
                        boxShadow: [
                          BoxShadow(
                            color: _containerColor.withValues(alpha: 0.5),
                            blurRadius: 20,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.favorite,
                        color: Colors.white,
                        size: 50,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: _randomizeContainer,
                  icon: const Icon(Icons.auto_awesome),
                  label: const Text('随机变换'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            title: '5. 内置隐式动画组件',
            description: 'Flutter 提供的常用隐式动画组件',
            child: _buildBuiltInAnimations(),
          ),
          const SizedBox(height: 24),
          _buildImplementationExample(),
          const SizedBox(height: 24),
          _buildKeyPoints(),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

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
        const SizedBox(height: 8),
        Text(
          description,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey[700],
              ),
        ),
        const SizedBox(height: 16),
        child,
      ],
    );
  }

  Widget _buildBuiltInAnimations() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAnimationItem(
            'AnimatedContainer',
            '最常用的隐式动画组件，可以动画几乎所有属性',
          ),
          _buildAnimationItem(
            'AnimatedOpacity',
            '透明度动画',
          ),
          _buildAnimationItem(
            'AnimatedPadding',
            'Padding 动画',
          ),
          _buildAnimationItem(
            'AnimatedAlign',
            '对齐方式动画',
          ),
          _buildAnimationItem(
            'AnimatedPositioned',
            'Stack 中的位置动画',
          ),
          _buildAnimationItem(
            'AnimatedDefaultTextStyle',
            '文字样式动画',
          ),
          _buildAnimationItem(
            'AnimatedPhysicalModel',
            '物理模型动画（阴影、高度等）',
          ),
          _buildAnimationItem(
            'AnimatedTheme',
            '主题动画',
          ),
          _buildAnimationItem(
            'AnimatedCrossFade',
            '两个组件之间的交叉淡入淡出',
          ),
          _buildAnimationItem(
            'AnimatedSwitcher',
            '组件切换动画',
          ),
        ],
      ),
    );
  }

  Widget _buildAnimationItem(String name, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.animation, size: 20, color: Colors.blue),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImplementationExample() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '实现示例：自定义 AnimatedColorBox',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SelectableText(
                  '''
class AnimatedColorBox extends ImplicitlyAnimatedWidget {
  final double size;
  final Color color;

  const AnimatedColorBox({
    required this.size,
    required this.color,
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

  @override
  void forEachTween(TweenVisitor<dynamic> visitor) {
    // 为每个属性创建 Tween
    _sizeTween = visitor(
      _sizeTween,
      widget.size,
      (dynamic value) => Tween<double>(begin: value as double),
    ) as Tween<double>?;

    _colorTween = visitor(
      _colorTween,
      widget.color,
      (dynamic value) => ColorTween(begin: value as Color),
    ) as ColorTween?;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: _sizeTween?.evaluate(animation),
      height: _sizeTween?.evaluate(animation),
      color: _colorTween?.evaluate(animation),
    );
  }
}''',
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 12,
                    color: Colors.white,
                    height: 1.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildKeyPoints() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '关键要点',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            _buildKeyPoint(
              '1. 继承 ImplicitlyAnimatedWidget',
              '创建自定义隐式动画组件的基类',
            ),
            _buildKeyPoint(
              '2. State 继承 AnimatedWidgetBaseState',
              '提供 animation 对象和动画管理',
            ),
            _buildKeyPoint(
              '3. 实现 forEachTween()',
              '为每个需要动画的属性创建 Tween，使用 TweenVisitor 管理',
            ),
            _buildKeyPoint(
              '4. Tween.evaluate(animation)',
              '在 build() 中使用 Tween 计算当前动画值',
            ),
            _buildKeyPoint(
              '5. 自动管理生命周期',
              'AnimationController 由框架自动创建和销毁',
            ),
            _buildKeyPoint(
              '6. 属性变化触发动画',
              '当 widget 属性改变时，自动触发新的动画',
            ),
            _buildKeyPoint(
              '7. duration 和 curve',
              '在构造函数中指定动画时长和曲线',
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '💡 使用场景：',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '• 需要自动管理的简单动画\n'
                    '• 状态变化时的平滑过渡\n'
                    '• 不需要精细控制的动画\n'
                    '• 减少样板代码',
                    style: TextStyle(fontSize: 14, height: 1.5),
                  ),
                  SizedBox(height: 12),
                  Text(
                    '⚡ 优势：',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '• 无需手动管理 AnimationController\n'
                    '• 代码更简洁，易于维护\n'
                    '• 自动处理动画生命周期\n'
                    '• 属性变化时自动触发动画',
                    style: TextStyle(fontSize: 14, height: 1.5),
                  ),
                  SizedBox(height: 12),
                  Text(
                    '🆚 与显式动画对比：',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '隐式动画：\n'
                    '  ✓ 自动管理，无需 AnimationController\n'
                    '  ✓ 代码简洁\n'
                    '  ✗ 控制能力有限\n\n'
                    '显式动画：\n'
                    '  ✓ 完全控制（播放、暂停、反向等）\n'
                    '  ✓ 可以创建复杂动画序列\n'
                    '  ✗ 需要手动管理 AnimationController',
                    style: TextStyle(fontSize: 14, height: 1.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildKeyPoint(String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check_circle, size: 20, color: Colors.green),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
