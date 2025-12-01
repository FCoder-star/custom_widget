import 'package:flutter/material.dart';
import 'delegates/center_with_offset_delegate.dart';
import 'delegates/follow_pointer_delegate.dart';
import 'delegates/dashboard_delegate.dart';
import 'delegates/radial_menu_delegate.dart';

/// Method 5: CustomLayout（自定义布局）演示
///
/// CustomLayout 提供了比 RenderBox 更简单的自定义布局方式
///
/// 两种类型：
/// 1. CustomSingleChildLayout - 单个子组件的自定义布局
///    - 通过 SingleChildLayoutDelegate 控制
///    - 适合简单的位置计算场景
///
/// 2. CustomMultiChildLayout - 多个子组件的自定义布局
///    - 通过 MultiChildLayoutDelegate 控制
///    - 使用 LayoutId 标识不同的子组件
///    - 适合复杂的多组件布局
///
/// 与 RenderBox 的区别：
/// - 更高层次的 API，更简单易用
/// - 不需要处理 paint 和 hitTest
/// - 适合纯布局场景，不涉及自定义绘制

class CustomLayoutDemoScreen extends StatefulWidget {
  const CustomLayoutDemoScreen({super.key});

  @override
  State<CustomLayoutDemoScreen> createState() => _CustomLayoutDemoScreenState();
}

class _CustomLayoutDemoScreenState extends State<CustomLayoutDemoScreen> {
  Offset _pointerPosition = const Offset(150, 150);
  double _animationValue = 0;

  @override
  void initState() {
    super.initState();
    // 启动动画让径向菜单旋转
    Future.delayed(Duration.zero, () {
      _startAnimation();
    });
  }

  void _startAnimation() {
    Future.doWhile(() async {
      if (!mounted) return false;
      await Future.delayed(const Duration(milliseconds: 50));
      if (mounted) {
        setState(() {
          _animationValue += 0.02;
        });
      }
      return mounted;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Method 5: CustomLayout'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSection(
            context,
            title: '1. CustomSingleChildLayout - 居中偏移',
            description: '使用 SingleChildLayoutDelegate 实现带偏移的居中布局',
            child: Container(
              height: 200,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: CustomSingleChildLayout(
                delegate: CenterWithOffsetDelegate(
                  offset: const Offset(30, -20),
                ),
                child: Container(
                  width: 100,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Center(
                    child: Text(
                      '居中+偏移',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            title: '2. CustomSingleChildLayout - 跟随指针',
            description: '拖动来移动子组件位置',
            child: GestureDetector(
              onPanUpdate: (details) {
                setState(() {
                  _pointerPosition = details.localPosition;
                });
              },
              child: Container(
                height: 300,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blue.withValues(alpha: 0.3)),
                ),
                child: CustomSingleChildLayout(
                  delegate: FollowPointerDelegate(
                    pointerPosition: _pointerPosition,
                    childAnchor: const Offset(0.5, 0.5),
                  ),
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.orange,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.2),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.touch_app,
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            title: '3. CustomMultiChildLayout - 仪表板布局',
            description: '使用 MultiChildLayoutDelegate 实现复杂的多区域布局',
            child: Container(
              height: 400,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: CustomMultiChildLayout(
                delegate: DashboardLayoutDelegate(
                  headerHeight: 60,
                  footerHeight: 50,
                  leftPanelWidth: 120,
                ),
                children: [
                  LayoutId(
                    id: DashboardSlot.header,
                    child: Container(
                      color: Colors.blue,
                      child: const Center(
                        child: Text(
                          'Header',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  LayoutId(
                    id: DashboardSlot.leftPanel,
                    child: Container(
                      color: Colors.green,
                      child: const Center(
                        child: Text(
                          'Left\nPanel',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  LayoutId(
                    id: DashboardSlot.rightPanel,
                    child: Container(
                      color: Colors.purple.withValues(alpha: 0.3),
                      child: const Center(
                        child: Text(
                          'Main Content Area',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  LayoutId(
                    id: DashboardSlot.footer,
                    child: Container(
                      color: Colors.orange,
                      child: const Center(
                        child: Text(
                          'Footer',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            title: '4. CustomMultiChildLayout - 径向菜单',
            description: '将子组件围绕中心点呈圆形排列（带旋转动画）',
            child: Container(
              height: 400,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: CustomMultiChildLayout(
                delegate: RadialMenuLayoutDelegate(
                  itemIds: const ['item1', 'item2', 'item3', 'item4', 'item5', 'item6'],
                  radius: 120,
                  startAngle: _animationValue,
                ),
                children: [
                  for (int i = 0; i < 6; i++)
                    LayoutId(
                      id: 'item${i + 1}',
                      child: _buildMenuItem(
                        [
                          Icons.home,
                          Icons.search,
                          Icons.favorite,
                          Icons.settings,
                          Icons.person,
                          Icons.notifications
                        ][i],
                        [
                          Colors.red,
                          Colors.blue,
                          Colors.pink,
                          Colors.green,
                          Colors.purple,
                          Colors.orange
                        ][i],
                      ),
                    ),
                ],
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

  Widget _buildMenuItem(IconData icon, Color color) {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Icon(
        icon,
        color: Colors.white,
        size: 30,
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
              '1. SingleChildLayoutDelegate',
              '控制单个子组件的布局：getSize()、getConstraintsForChild()、getPositionForChild()',
            ),
            _buildKeyPoint(
              '2. MultiChildLayoutDelegate',
              '控制多个子组件的布局：performLayout()、layoutChild()、positionChild()',
            ),
            _buildKeyPoint(
              '3. LayoutId',
              '为 CustomMultiChildLayout 的子组件指定唯一标识符',
            ),
            _buildKeyPoint(
              '4. hasChild()',
              '检查某个 ID 的子组件是否存在',
            ),
            _buildKeyPoint(
              '5. shouldRelayout()',
              '决定何时需要重新布局，返回 true 时触发 performLayout',
            ),
            _buildKeyPoint(
              '6. 与 RenderBox 对比',
              'CustomLayout 更简单，只处理布局；RenderBox 更底层，可控制绘制和事件',
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                '💡 使用场景：需要自定义布局但不需要自定义绘制时，CustomLayout '
                '是比 RenderBox 更简单的选择。适合仪表板、卡片排列、径向菜单等布局场景。',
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
