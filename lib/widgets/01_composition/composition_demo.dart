import 'package:flutter/material.dart';
import 'examples/user_card.dart';
import 'examples/product_card.dart';
import 'examples/feature_tile.dart';
import 'examples/info_banner.dart';

/// Demo screen for Method 1: Widget Composition
/// 演示通过组合已有 Widget 构建自定义组件的方法
///
/// 核心概念：
/// - 不需要继承或自定义渲染
/// - 通过组合 Container、Row、Column、Text、Icon 等基础组件
/// - 封装复用的 UI 模块
/// - 保持组件的可组合性和灵活性
class CompositionDemoScreen extends StatelessWidget {
  const CompositionDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Widget Composition'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // 标题和说明
          Text(
            'Widget 组合',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            '通过组合 Flutter 提供的基础 Widget，构建自定义的复杂组件。这是最简单、最常用的自定义方式。',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 24),

          // 示例 1: 用户卡片
          _buildSection(
            context,
            title: '示例 1: 用户卡片',
            description: '组合 Container、Row、Column、CircleAvatar、Text 等组件',
            child: const UserCard(
              name: '张三',
              email: 'zhangsan@example.com',
              avatarUrl: 'https://i.pravatar.cc/150?img=1',
              followers: 1234,
              following: 567,
            ),
          ),

          const SizedBox(height: 24),

          // 示例 2: 产品卡片
          _buildSection(
            context,
            title: '示例 2: 产品卡片',
            description: '组合 Image、Container、Text、Icon、Stack 等组件',
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  const ProductCard(
                    title: 'Flutter 开发指南',
                    description: '从入门到精通，全面掌握 Flutter 应用开发',
                    price: 99.99,
                    imageUrl: 'https://picsum.photos/280/180?random=1',
                    rating: 4.8,
                    isNew: true,
                  ),
                  const SizedBox(width: 16),
                  const ProductCard(
                    title: 'Dart 编程语言',
                    description: '深入理解 Dart 语言特性和最佳实践',
                    price: 79.99,
                    imageUrl: 'https://picsum.photos/280/180?random=2',
                    rating: 4.6,
                  ),
                  const SizedBox(width: 16),
                  const ProductCard(
                    title: 'UI/UX 设计',
                    description: '打造优秀的用户界面和用户体验',
                    price: 89.99,
                    imageUrl: 'https://picsum.photos/280/180?random=3',
                    rating: 4.9,
                    isNew: true,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // 示例 3: 功能瓦片
          _buildSection(
            context,
            title: '示例 3: 功能瓦片',
            description: '组合 Icon、Text、InkWell 创建可交互的功能入口',
            child: Column(
              children: [
                FeatureTile(
                  icon: Icons.brush,
                  title: 'CustomPainter',
                  subtitle: '使用 Canvas API 自绘组件',
                  iconColor: Colors.purple,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('点击了 CustomPainter')),
                    );
                  },
                ),
                const SizedBox(height: 12),
                FeatureTile(
                  icon: Icons.animation,
                  title: 'Animation',
                  subtitle: '创建流畅的动画效果',
                  iconColor: Colors.orange,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('点击了 Animation')),
                    );
                  },
                ),
                const SizedBox(height: 12),
                FeatureTile(
                  icon: Icons.code,
                  title: 'RenderObject',
                  subtitle: '底层渲染对象定制',
                  iconColor: Colors.blue,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('点击了 RenderObject')),
                    );
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // 示例 4: 信息横幅
          _buildSection(
            context,
            title: '示例 4: 信息横幅',
            description: '组合 Icon、Text、Container 创建不同类型的提示横幅',
            child: Column(
              children: [
                InfoBanner(
                  message: '这是一条信息提示',
                  type: InfoBannerType.info,
                  onClose: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('关闭了信息横幅')),
                    );
                  },
                ),
                const SizedBox(height: 12),
                InfoBanner(
                  message: '操作成功完成！',
                  type: InfoBannerType.success,
                  onClose: () {},
                ),
                const SizedBox(height: 12),
                InfoBanner(
                  message: '请注意：这个操作可能需要一些时间',
                  type: InfoBannerType.warning,
                  onClose: () {},
                ),
                const SizedBox(height: 12),
                InfoBanner(
                  message: '发生错误，请重试',
                  type: InfoBannerType.error,
                  onClose: () {},
                ),
              ],
            ),
          ),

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
                'Widget 组合的核心要点',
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
            '✓ 无需继承或自定义渲染逻辑',
          ),
          _buildKeyPoint(
            context,
            '✓ 使用 StatelessWidget 或 StatefulWidget 作为容器',
          ),
          _buildKeyPoint(
            context,
            '✓ 组合 Container、Row、Column、Text、Icon 等基础组件',
          ),
          _buildKeyPoint(
            context,
            '✓ 封装可复用的 UI 模块，提高代码复用性',
          ),
          _buildKeyPoint(
            context,
            '✓ 保持组件的灵活性，通过参数控制样式和行为',
          ),
          _buildKeyPoint(
            context,
            '✓ 这是最简单、最常用的自定义 Widget 方式',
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
