import 'package:flutter/material.dart';
import 'render_boxes/circular_layout.dart';
import 'render_boxes/spiral_layout.dart';
import 'render_boxes/diagonal_layout.dart';
import 'render_boxes/wave_layout.dart';

/// Method 4: RenderObject/RenderBox（渲染层定制）演示
///
/// RenderObject 是 Flutter 渲染层的核心，RenderBox 是处理二维笛卡尔坐标系的 RenderObject 子类
///
/// 核心概念：
/// 1. performLayout(): 实现自定义布局逻辑，计算子组件位置和大小
/// 2. paint(): 在画布上绘制内容（可选）
/// 3. hitTestChildren(): 处理触摸事件的命中测试
/// 4. BoxConstraints: 约束系统，父组件传递尺寸限制给子组件
/// 5. ParentData: 存储子组件的布局信息（如位置 offset）
///
/// 与 CustomPainter 的区别：
/// - CustomPainter 只负责绘制，不参与布局
/// - RenderBox 同时控制布局和绘制，是更底层的机制
/// - RenderBox 可以有子组件，CustomPainter 不能

class RenderObjectDemoScreen extends StatelessWidget {
  const RenderObjectDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Method 4: RenderObject/RenderBox'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSection(
            context,
            title: '1. 圆形布局 (Circular Layout)',
            description: '将子组件排列成圆形，展示基本的 RenderBox 布局逻辑',
            child: Container(
              height: 400,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: CircularLayout(
                radius: 120,
                startAngle: 0,
                children: List.generate(
                  8,
                  (index) => _buildNumberBox(index + 1, Colors.blue),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            title: '2. 螺旋布局 (Spiral Layout)',
            description: '按阿基米德螺线排列，演示复杂的数学布局算法',
            child: Container(
              height: 500,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: SingleChildScrollView(
                child: SpiralLayout(
                  spacing: 30,
                  children: List.generate(
                    15,
                    (index) => _buildNumberBox(index + 1, Colors.purple),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            title: '3. 对角线交错布局 (Diagonal Layout)',
            description: '沿对角线方向交错排列子组件',
            child: Container(
              height: 400,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DiagonalLayout(
                  spacing: 15,
                  direction: Axis.horizontal,
                  children: List.generate(
                    10,
                    (index) => _buildNumberBox(index + 1, Colors.orange),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            title: '4. 波浪布局 (Wave Layout)',
            description: '按正弦波形排列子组件，展示数学曲线在布局中的应用',
            child: Container(
              height: 300,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: WaveLayout(
                  amplitude: 60,
                  wavelength: 250,
                  spacing: 70,
                  children: List.generate(
                    12,
                    (index) => _buildNumberBox(index + 1, Colors.teal),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          _buildKeyPoints(),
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

  Widget _buildNumberBox(int number, Color color) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: Text(
          '$number',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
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
              '1. Widget 层',
              '继承 MultiChildRenderObjectWidget，定义对外接口和属性',
            ),
            _buildKeyPoint(
              '2. RenderBox 层',
              '继承 RenderBox + ContainerRenderObjectMixin，实现布局逻辑',
            ),
            _buildKeyPoint(
              '3. setupParentData()',
              '设置子组件的 ParentData，用于存储布局信息（如 offset）',
            ),
            _buildKeyPoint(
              '4. performLayout()',
              '核心方法：布局子组件，计算位置，设置自身 size',
            ),
            _buildKeyPoint(
              '5. Layout Protocol',
              'child.layout() 传递约束，parentUsesSize: true 表示使用子组件尺寸',
            ),
            _buildKeyPoint(
              '6. paint()',
              '可选：绘制辅助线或背景，使用 defaultPaint() 绘制子组件',
            ),
            _buildKeyPoint(
              '7. hitTestChildren()',
              '实现触摸事件处理，通常使用 defaultHitTestChildren()',
            ),
            _buildKeyPoint(
              '8. markNeedsLayout()',
              '属性改变时调用，触发重新布局',
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                '💡 使用场景：需要完全自定义子组件的布局算法，如特殊的排列方式、'
                '物理模拟布局、自适应网格等。RenderBox 提供了最大的灵活性，'
                '但实现复杂度也最高。',
                style: TextStyle(fontSize: 14),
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
