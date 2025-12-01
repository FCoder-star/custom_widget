import 'package:flutter/material.dart';
import 'custom_slivers/stretchy_header_delegate.dart';
import 'custom_slivers/pinned_header_delegate.dart';

/// Method 6: Sliver（滚动组件）演示
///
/// Sliver 是 Flutter 滚动机制的核心，用于构建高性能的可滚动组件
///
/// 核心概念：
/// 1. SliverPersistentHeader - 可固定/浮动的头部
///    - 通过 SliverPersistentHeaderDelegate 控制
///    - 可实现伸缩、固定等效果
///
/// 2. RenderSliver - 自定义 Sliver 渲染对象
///    - 更底层的实现方式
///    - 控制滚动几何（SliverGeometry）
///    - 适合复杂的滚动布局
///
/// 3. CustomScrollView - Sliver 容器
///    - 组合多个 Sliver
///    - 统一的滚动视图
///
/// Sliver 几何：
/// - scrollExtent: 总滚动范围
/// - paintExtent: 当前绘制范围
/// - layoutExtent: 占用的布局空间
/// - cacheExtent: 缓存范围

class SliverDemoScreen extends StatelessWidget {
  const SliverDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // 1. 可伸缩头部
          SliverPersistentHeader(
            pinned: true,
            delegate: StretchyHeaderDelegate(
              minHeight: 80 + MediaQuery.of(context).padding.top,
              maxHeight: 300,
              title: 'Method 6: Sliver',
              backgroundImage:
                  'https://picsum.photos/800/400?random=1',
            ),
          ),

          // 介绍部分
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '示例 1: 可伸缩头部',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '上方的头部使用 SliverPersistentHeader 实现，支持拉伸和收缩效果。'
                    '向上滚动时，头部会逐渐收缩并固定在顶部。',
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                ],
              ),
            ),
          ),

          // 2. 固定分类头部
          SliverPersistentHeader(
            pinned: true,
            delegate: PinnedHeaderDelegate(
              height: 50,
              backgroundColor: Colors.blue.shade50,
              child: const Center(
                child: Text(
                  '示例 2: 固定分类头部',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),

          // 分类说明
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                '这是一个固定的分类头部，滚动时始终保持在可见区域顶部。',
                style: TextStyle(color: Colors.grey[700]),
              ),
            ),
          ),

          // 3. SliverList 示例
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue,
                      child: Text('${index + 1}'),
                    ),
                    title: Text('List Item ${index + 1}'),
                    subtitle: Text('这是使用 SliverList 创建的列表项'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  ),
                );
              },
              childCount: 5,
            ),
          ),

          // 4. 另一个固定头部
          SliverPersistentHeader(
            pinned: true,
            delegate: PinnedHeaderDelegate(
              height: 50,
              backgroundColor: Colors.purple.shade50,
              child: const Center(
                child: Text(
                  '示例 3: SliverGrid 网格布局',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),

          // Grid 说明
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                '下方使用 SliverGrid 创建网格布局，所有 Sliver 可以在同一个滚动视图中无缝组合。',
                style: TextStyle(color: Colors.grey[700]),
              ),
            ),
          ),

          // 5. SliverGrid 示例
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 1.2,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final colors = [
                    Colors.red,
                    Colors.green,
                    Colors.blue,
                    Colors.orange,
                    Colors.purple,
                    Colors.teal,
                  ];
                  return Container(
                    decoration: BoxDecoration(
                      color: colors[index % colors.length].shade100,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: colors[index % colors.length],
                        width: 2,
                      ),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.grid_on,
                            size: 40,
                            color: colors[index % colors.length],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Grid ${index + 1}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: colors[index % colors.length],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
                childCount: 6,
              ),
            ),
          ),

          // 6. 浮动头部示例
          SliverPersistentHeader(
            floating: true,
            delegate: PinnedHeaderDelegate(
              height: 50,
              backgroundColor: Colors.green.shade50,
              child: const Center(
                child: Text(
                  '示例 4: 浮动头部（向下滚动立即出现）',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),

          // 更多列表项
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: ListTile(
                    leading: Icon(
                      Icons.star,
                      color: Colors.amber.shade600,
                    ),
                    title: Text('浮动头部下方的项目 ${index + 1}'),
                    subtitle: const Text('继续向下滚动，然后向上滚动观察浮动效果'),
                  ),
                );
              },
              childCount: 10,
            ),
          ),

          // 底部说明
          SliverToBoxAdapter(
            child: Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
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
                  _buildKeyPoint('1. SliverPersistentHeaderDelegate',
                      '控制头部行为：minExtent、maxExtent、build()'),
                  _buildKeyPoint('2. pinned 和 floating',
                      'pinned=固定在顶部，floating=向下滚动立即出现'),
                  _buildKeyPoint('3. SliverGeometry',
                      '定义 Sliver 的滚动几何属性（scrollExtent、paintExtent等）'),
                  _buildKeyPoint('4. CustomScrollView',
                      'Sliver 的容器，可组合多个不同类型的 Sliver'),
                  _buildKeyPoint('5. 性能优化',
                      'Sliver 采用懒加载和视口裁剪，只渲染可见区域'),
                  _buildKeyPoint('6. 常用 Sliver',
                      'SliverList、SliverGrid、SliverAppBar、SliverToBoxAdapter'),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.blue.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      '💡 使用场景：需要复杂滚动效果的场景，如可伸缩头部、'
                      '多种类型列表组合、自定义滚动行为等。Sliver 提供了最灵活的滚动控制。',
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 底部间距
          const SliverToBoxAdapter(
            child: SizedBox(height: 40),
          ),
        ],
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
