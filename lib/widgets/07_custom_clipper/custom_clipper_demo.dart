import 'package:flutter/material.dart';
import 'clippers/wave_clipper.dart';
import 'clippers/diagonal_clipper.dart';
import 'clippers/heart_clipper.dart';
import 'clippers/star_clipper.dart';
import 'clippers/ticket_clipper.dart';

/// Method 7: CustomClipper（自定义裁剪）演示
///
/// CustomClipper 用于创建非矩形的裁剪区域
///
/// 核心概念：
/// 1. getClip(Size) - 返回裁剪路径
///    - 接收组件大小
///    - 返回 Path 对象定义裁剪形状
///
/// 2. shouldReclip() - 优化性能
///    - 返回 true 时重新计算裁剪路径
///    - 比较新旧 Clipper 的属性
///
/// 使用方式：
/// - ClipPath: 裁剪任意 Widget
/// - ClipRRect: 裁剪成圆角矩形
/// - ClipOval: 裁剪成椭圆/圆形
///
/// Path 操作：
/// - moveTo/lineTo: 直线
/// - quadraticBezierTo: 二次贝塞尔曲线
/// - cubicTo: 三次贝塞尔曲线
/// - arcToPoint: 圆弧
/// - close: 闭合路径

class CustomClipperDemoScreen extends StatelessWidget {
  const CustomClipperDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Method 7: CustomClipper'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSection(
            context,
            title: '1. 波浪裁剪 (Wave Clipper)',
            description: '使用二次贝塞尔曲线创建波浪形底边',
            child: ClipPath(
              clipper: WaveClipper(waveHeight: 25, waveCount: 3),
              child: Container(
                height: 200,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Colors.blue.shade300, Colors.blue.shade600],
                  ),
                ),
                child: const Center(
                  child: Text(
                    '波浪裁剪',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            title: '2. 对角线裁剪 (Diagonal Clipper)',
            description: '创建各种对角线切割效果',
            child: SizedBox(
              height: 400,
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _buildDiagonalExample(
                    'Top Left → Bottom Right',
                    DiagonalDirection.topLeftToBottomRight,
                    Colors.purple,
                  ),
                  _buildDiagonalExample(
                    'Top Right → Bottom Left',
                    DiagonalDirection.topRightToBottomLeft,
                    Colors.orange,
                  ),
                  _buildDiagonalExample(
                    'Bottom Left → Top Right',
                    DiagonalDirection.bottomLeftToTopRight,
                    Colors.teal,
                  ),
                  _buildDiagonalExample(
                    'Bottom Right → Top Left',
                    DiagonalDirection.bottomRightToTopLeft,
                    Colors.pink,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            title: '3. 心形裁剪 (Heart Clipper)',
            description: '使用三次贝塞尔曲线创建心形路径',
            child: Center(
              child: ClipPath(
                clipper: HeartClipper(),
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.red.shade300, Colors.red.shade700],
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            title: '4. 星形裁剪 (Star Clipper)',
            description: '创建多角星形裁剪',
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStarExample(5, '5角星', Colors.amber),
                _buildStarExample(6, '6角星', Colors.blue),
                _buildStarExample(8, '8角星', Colors.green),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            title: '5. 票据裁剪 (Ticket Clipper)',
            description: '使用 arcToPoint 创建两侧缺口',
            child: ClipPath(
              clipper: TicketClipper(notchRadius: 20, notchPosition: 0.5),
              child: Container(
                height: 150,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.purple.shade200, Colors.purple.shade400],
                  ),
                ),
                child: Stack(
                  children: [
                    // 虚线分割线
                    Positioned(
                      left: 0,
                      right: 0,
                      top: 75,
                      child: CustomPaint(
                        size: const Size(double.infinity, 1),
                        painter: _DashedLinePainter(),
                      ),
                    ),
                    // 内容
                    const Padding(
                      padding: EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '优惠券',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  '满100减20',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '¥20',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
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

  Widget _buildDiagonalExample(
    String label,
    DiagonalDirection direction,
    MaterialColor color,
  ) {
    return ClipPath(
      clipper: DiagonalClipper(direction: direction),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [color[300]!, color[600]!],
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStarExample(int points, String label, MaterialColor color) {
    return Column(
      children: [
        ClipPath(
          clipper: StarClipper(points: points, innerRadiusRatio: 0.4),
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [color[300]!, color[600]!],
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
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
              '1. getClip(Size size)',
              '核心方法，返回 Path 对象定义裁剪形状',
            ),
            _buildKeyPoint(
              '2. shouldReclip()',
              '性能优化，决定是否需要重新计算裁剪路径',
            ),
            _buildKeyPoint(
              '3. Path 操作',
              'moveTo、lineTo、quadraticBezierTo、cubicTo、arcToPoint',
            ),
            _buildKeyPoint(
              '4. ClipPath vs ClipRRect',
              'ClipPath 用于复杂形状，ClipRRect 用于圆角矩形（更高效）',
            ),
            _buildKeyPoint(
              '5. 贝塞尔曲线',
              '二次曲线适合简单弧线，三次曲线适合复杂曲线（如心形）',
            ),
            _buildKeyPoint(
              '6. 性能考虑',
              '复杂路径会影响性能，应缓存 Path 并合理使用 shouldReclip',
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                '💡 使用场景：需要非矩形裁剪的场景，如卡片特殊形状、'
                '波浪背景、票据样式、图标形状等。CustomClipper 提供了灵活的路径控制。',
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

/// 虚线绘制器（用于票据分割线）
class _DashedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.5)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    const dashWidth = 5.0;
    const dashSpace = 5.0;
    double startX = 0;

    while (startX < size.width) {
      canvas.drawLine(
        Offset(startX, 0),
        Offset(startX + dashWidth, 0),
        paint,
      );
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(_DashedLinePainter oldDelegate) => false;
}
