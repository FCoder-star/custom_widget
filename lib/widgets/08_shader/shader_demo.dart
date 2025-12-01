import 'package:flutter/material.dart';
import 'dart:math' as math;

/// Method 8: Shader（着色器）演示
///
/// Shader 用于创建高性能的视觉效果
///
/// 核心概念：
/// 1. Gradient Shader - 渐变着色器
///    - LinearGradient.createShader()
///    - RadialGradient.createShader()
///    - SweepGradient.createShader()
///
/// 2. ShaderMask - 着色器遮罩
///    - 使用 Shader 对子组件进行遮罩
///    - BlendMode 控制混合模式
///
/// 3. ImageShader - 图片着色器
///    - 使用图片作为纹理
///
/// 4. FragmentProgram (Flutter 3.10+)
///    - 自定义 GLSL 着色器
///    - 需要 .frag 文件
///
/// 注意：本演示使用内置 Shader 功能，不需要自定义 GLSL 文件

class ShaderDemoScreen extends StatefulWidget {
  const ShaderDemoScreen({super.key});

  @override
  State<ShaderDemoScreen> createState() => _ShaderDemoScreenState();
}

class _ShaderDemoScreenState extends State<ShaderDemoScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Method 8: Shader'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSection(
            context,
            title: '1. LinearGradient Shader',
            description: '线性渐变着色器，创建从一点到另一点的颜色过渡',
            child: Container(
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
              ),
              child: CustomPaint(
                painter: _LinearGradientPainter(),
                size: const Size(double.infinity, 200),
              ),
            ),
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            title: '2. RadialGradient Shader',
            description: '径向渐变着色器，从中心向外辐射的颜色过渡',
            child: Container(
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
              ),
              child: CustomPaint(
                painter: _RadialGradientPainter(),
                size: const Size(double.infinity, 200),
              ),
            ),
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            title: '3. SweepGradient Shader',
            description: '扫描渐变着色器，围绕中心点旋转的颜色过渡',
            child: Container(
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
              ),
              child: CustomPaint(
                painter: _SweepGradientPainter(),
                size: const Size(double.infinity, 200),
              ),
            ),
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            title: '4. ShaderMask - 渐变文字效果',
            description: '使用 ShaderMask 为文字添加渐变效果',
            child: Center(
              child: ShaderMask(
                shaderCallback: (Rect bounds) {
                  return LinearGradient(
                    colors: const [
                      Colors.purple,
                      Colors.blue,
                      Colors.pink,
                    ],
                  ).createShader(bounds);
                },
                child: const Text(
                  'Gradient Text',
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            title: '5. ShaderMask - 图标渐变',
            description: '为图标应用渐变着色器',
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildGradientIcon(Icons.favorite, [
                    Colors.red.shade300,
                    Colors.red.shade700,
                  ]),
                  _buildGradientIcon(Icons.star, [
                    Colors.amber.shade300,
                    Colors.orange.shade700,
                  ]),
                  _buildGradientIcon(Icons.cloud, [
                    Colors.blue.shade300,
                    Colors.purple.shade700,
                  ]),
                  _buildGradientIcon(Icons.local_fire_department, [
                    Colors.orange.shade400,
                    Colors.red.shade700,
                  ]),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            title: '6. 动画渐变效果',
            description: '结合 Animation 创建动态渐变',
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Container(
                  height: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: CustomPaint(
                    painter: _AnimatedGradientPainter(
                      animation: _controller.value,
                    ),
                    size: const Size(double.infinity, 200),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            title: '7. ShaderMask - BlendMode 效果',
            description: '不同的 BlendMode 创建不同的视觉效果',
            child: SizedBox(
              height: 300,
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _buildBlendModeExample('srcIn', BlendMode.srcIn),
                  _buildBlendModeExample('dstIn', BlendMode.dstIn),
                  _buildBlendModeExample('srcOut', BlendMode.srcOut),
                  _buildBlendModeExample('dstOut', BlendMode.dstOut),
                ],
              ),
            ),
          ),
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

  Widget _buildGradientIcon(IconData icon, List<Color> colors) {
    return ShaderMask(
      shaderCallback: (Rect bounds) {
        return LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ).createShader(bounds);
      },
      child: Icon(
        icon,
        size: 60,
        color: Colors.white,
      ),
    );
  }

  Widget _buildBlendModeExample(String label, BlendMode blendMode) {
    return Column(
      children: [
        Expanded(
          child: ShaderMask(
            blendMode: blendMode,
            shaderCallback: (Rect bounds) {
              return LinearGradient(
                colors: const [Colors.red, Colors.blue, Colors.green],
              ).createShader(bounds);
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: const Center(
                child: Icon(Icons.flutter_dash, size: 60, color: Colors.black),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
        ),
      ],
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
              '1. Gradient.createShader()',
              '创建渐变着色器：LinearGradient、RadialGradient、SweepGradient',
            ),
            _buildKeyPoint(
              '2. ShaderMask',
              '对子组件应用着色器遮罩，常用于文字和图标渐变',
            ),
            _buildKeyPoint(
              '3. BlendMode',
              '控制着色器与内容的混合方式（srcIn、dstIn、multiply 等）',
            ),
            _buildKeyPoint(
              '4. shaderCallback',
              '回调函数接收 bounds 参数，返回 Shader 对象',
            ),
            _buildKeyPoint(
              '5. 性能优势',
              'Shader 在 GPU 上运行，比 Canvas 绘制更高效',
            ),
            _buildKeyPoint(
              '6. FragmentProgram (高级)',
              'Flutter 3.10+ 支持自定义 GLSL 着色器，需要 .frag 文件',
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                '💡 使用场景：渐变文字、渐变图标、动态背景效果、图片滤镜等。'
                'Shader 提供了高性能的视觉效果，特别适合动画和交互场景。\n\n'
                '注意：本演示使用内置 Gradient Shader。自定义 GLSL 着色器需要 '
                'Flutter 3.10+ 和 FragmentProgram API。',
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

/// 线性渐变绘制器
class _LinearGradientPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final shader = const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color(0xFF4A148C),
        Color(0xFF880E4F),
        Color(0xFFE91E63),
        Color(0xFFFF6F00),
      ],
    ).createShader(rect);

    final paint = Paint()..shader = shader;
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(12)),
      paint,
    );
  }

  @override
  bool shouldRepaint(_LinearGradientPainter oldDelegate) => false;
}

/// 径向渐变绘制器
class _RadialGradientPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);

    final shader = RadialGradient(
      center: Alignment.center,
      radius: 0.8,
      colors: const [
        Color(0xFF00BCD4),
        Color(0xFF2196F3),
        Color(0xFF3F51B5),
        Color(0xFF673AB7),
      ],
    ).createShader(rect);

    final paint = Paint()..shader = shader;
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(12)),
      paint,
    );
  }

  @override
  bool shouldRepaint(_RadialGradientPainter oldDelegate) => false;
}

/// 扫描渐变绘制器
class _SweepGradientPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);

    final shader = const SweepGradient(
      center: Alignment.center,
      colors: [
        Color(0xFFFF0000),
        Color(0xFFFFFF00),
        Color(0xFF00FF00),
        Color(0xFF00FFFF),
        Color(0xFF0000FF),
        Color(0xFFFF00FF),
        Color(0xFFFF0000),
      ],
    ).createShader(rect);

    final paint = Paint()..shader = shader;
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(12)),
      paint,
    );
  }

  @override
  bool shouldRepaint(_SweepGradientPainter oldDelegate) => false;
}

/// 动画渐变绘制器
class _AnimatedGradientPainter extends CustomPainter {
  final double animation;

  _AnimatedGradientPainter({required this.animation});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);

    // 根据动画值旋转渐变
    final angle = animation * 2 * math.pi;
    final begin = Alignment(math.cos(angle), math.sin(angle));
    final end = Alignment(-math.cos(angle), -math.sin(angle));

    final shader = LinearGradient(
      begin: begin,
      end: end,
      colors: const [
        Color(0xFFE91E63),
        Color(0xFF9C27B0),
        Color(0xFF3F51B5),
        Color(0xFF00BCD4),
      ],
    ).createShader(rect);

    final paint = Paint()..shader = shader;
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(12)),
      paint,
    );
  }

  @override
  bool shouldRepaint(_AnimatedGradientPainter oldDelegate) {
    return oldDelegate.animation != animation;
  }
}
