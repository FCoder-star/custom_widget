import 'package:flutter/material.dart';
import 'painters/star_painter.dart';
import 'painters/progress_painter.dart';
import 'painters/shape_painter.dart';
import 'painters/gradient_painter.dart';
import 'painters/animated_wave_widget.dart';

/// Demo screen for Method 3: CustomPainter
/// 演示如何使用 CustomPainter 自绘组件
///
/// 核心概念：
/// - CustomPaint Widget 和 CustomPainter 类
/// - Canvas API：绘制各种图形
/// - Paint：配置绘制样式
/// - Path：构建复杂路径
/// - shouldRepaint：控制重绘时机
/// - 结合动画实现动态绘制
class CustomPainterDemoScreen extends StatefulWidget {
  const CustomPainterDemoScreen({super.key});

  @override
  State<CustomPainterDemoScreen> createState() =>
      _CustomPainterDemoScreenState();
}

class _CustomPainterDemoScreenState extends State<CustomPainterDemoScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _progressController;
  late Animation<double> _progressAnimation;

  @override
  void initState() {
    super.initState();
    // 创建进度动画控制器
    _progressController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    _progressAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _progressController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _progressController.dispose();
    super.dispose();
  }

  void _toggleProgress() {
    if (_progressController.isAnimating) {
      _progressController.stop();
    } else if (_progressController.isCompleted) {
      _progressController.reverse();
    } else {
      _progressController.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CustomPainter'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // 标题和说明
          Text(
            'CustomPainter',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            '使用 Canvas API 在画布上绘制自定义图形。可以绘制任何你能想象的图形，从简单的线条到复杂的动画效果。',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 24),

          // 示例 1: 基础图形
          _buildSection(
            context,
            title: '示例 1: 基础图形绘制',
            description: '演示 Canvas 的基础绘制方法（Rect, Circle, Oval, Line, Points, RRect）',
            child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(12),
              ),
              child: CustomPaint(
                size: const Size(double.infinity, 300),
                painter: ShapePainter(
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),

          // 示例 2: 路径绘制 - 星形
          _buildSection(
            context,
            title: '示例 2: 路径绘制 - 星形',
            description: '使用 Path 和 drawPath 绘制复杂的多边形',
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStarCard(context, 5, Colors.amber),
                _buildStarCard(context, 6, Colors.blue),
                _buildStarCard(context, 8, Colors.purple),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // 示例 3: 渐变效果
          _buildSection(
            context,
            title: '示例 3: 渐变效果',
            description: '演示线性渐变、径向渐变和扫描渐变',
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Theme.of(context).colorScheme.outlineVariant,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CustomPaint(
                  size: const Size(double.infinity, 300),
                  painter: GradientPainter(
                    colors: [
                      Theme.of(context).colorScheme.primary,
                      Theme.of(context).colorScheme.secondary,
                      Theme.of(context).colorScheme.tertiary,
                    ],
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),

          // 示例 4: 圆形进度条
          _buildSection(
            context,
            title: '示例 4: 圆形进度条',
            description: '使用 drawArc 和 drawCircle 创建动画进度指示器',
            child:  Center(
              child: AnimatedBuilder(
                animation: _progressAnimation,
                builder: (context, child) {
                  return CustomPaint(
                    size: const Size(200, 200),
                    painter: ProgressPainter(
                      progress: _progressAnimation.value,
                      backgroundColor: Theme.of(context)
                          .colorScheme
                          .surfaceContainerHighest,
                      progressColor: Theme.of(context).colorScheme.primary,
                      strokeWidth: 15.0,
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: _toggleProgress,
            icon: Icon(_progressController.isAnimating
                ? Icons.pause
                : Icons.play_arrow),
            label: Text(_progressController.isAnimating ? '暂停' : '播放'),
          ),

          const SizedBox(height: 24),

          // 示例 5: 动画波浪
          _buildSection(
            context,
            title: '示例 5: 动画波浪',
            description: '结合 AnimationController 实现持续动画效果',
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Theme.of(context).colorScheme.outlineVariant,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: AnimatedWaveWidget(
                  color: Theme.of(context).colorScheme.primary,
                  height: 150,
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Canvas API 参考
          _buildCanvasAPIReference(context),

          const SizedBox(height: 24),

          // 核心要点
          _buildKeyPoints(context),

          const SizedBox(height: 16),
        ],
      ),
    );
  }

  /// 构建星形卡片
  Widget _buildStarCard(BuildContext context, int points, Color color) {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(12),
      ),
      child: CustomPaint(
        painter: StarPainter(
          color: color,
          points: points,
        ),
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

  /// 构建 Canvas API 参考
  Widget _buildCanvasAPIReference(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Theme.of(context)
            .colorScheme
            .secondaryContainer
            .withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color:
              Theme.of(context).colorScheme.secondary.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.api,
                color: Theme.of(context).colorScheme.secondary,
              ),
              const SizedBox(width: 8),
              Text(
                'Canvas API 常用方法',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.secondary,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildAPIItem(context, 'drawRect()', '绘制矩形'),
          _buildAPIItem(context, 'drawCircle()', '绘制圆形'),
          _buildAPIItem(context, 'drawOval()', '绘制椭圆'),
          _buildAPIItem(context, 'drawLine()', '绘制直线'),
          _buildAPIItem(context, 'drawPath()', '绘制路径'),
          _buildAPIItem(context, 'drawArc()', '绘制圆弧'),
          _buildAPIItem(context, 'drawPoints()', '绘制点集'),
          _buildAPIItem(context, 'drawRRect()', '绘制圆角矩形'),
          _buildAPIItem(context, 'drawImage()', '绘制图片'),
          _buildAPIItem(context, 'drawParagraph()', '绘制文本段落'),
          _buildAPIItem(context, 'save() / restore()', '保存/恢复画布状态'),
          _buildAPIItem(context, 'translate()', '平移画布'),
          _buildAPIItem(context, 'rotate()', '旋转画布'),
          _buildAPIItem(context, 'scale()', '缩放画布'),
        ],
      ),
    );
  }

  Widget _buildAPIItem(BuildContext context, String method, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Row(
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
                    text: method,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontFamily: 'monospace',
                    ),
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
        color: Theme.of(context)
            .colorScheme
            .primaryContainer
            .withValues(alpha: 0.3),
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
                'CustomPainter 核心要点',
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
            '✓ 使用 CustomPaint Widget 挂载 CustomPainter',
          ),
          _buildKeyPoint(
            context,
            '✓ 重写 paint() 方法进行绘制',
          ),
          _buildKeyPoint(
            context,
            '✓ 重写 shouldRepaint() 控制重绘时机',
          ),
          _buildKeyPoint(
            context,
            '✓ Canvas 提供丰富的绘制 API',
          ),
          _buildKeyPoint(
            context,
            '✓ Paint 对象配置颜色、样式、渐变等',
          ),
          _buildKeyPoint(
            context,
            '✓ Path 用于构建复杂路径',
          ),
          _buildKeyPoint(
            context,
            '✓ 结合 AnimationController 实现动画',
          ),
          _buildKeyPoint(
            context,
            '✓ 适用于图表、图形、特效等自定义绘制需求',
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
