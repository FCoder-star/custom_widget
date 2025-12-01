import 'package:flutter/material.dart';

/// 可伸缩头部代理 - SliverPersistentHeaderDelegate 示例
/// 创建一个可以拉伸和收缩的头部组件
class StretchyHeaderDelegate extends SliverPersistentHeaderDelegate {
  final double minHeight;
  final double maxHeight;
  final String title;
  final String backgroundImage;

  StretchyHeaderDelegate({
    required this.minHeight,
    required this.maxHeight,
    required this.title,
    required this.backgroundImage,
  });

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    // 计算收缩进度 (0.0 = 完全展开, 1.0 = 完全收缩)
    final progress = (shrinkOffset / (maxHeight - minHeight)).clamp(0.0, 1.0);

    // 根据进度计算背景透明度
    final opacity = 1.0 - progress;

    // 根据进度计算标题大小
    final titleSize = 32.0 - (progress * 12.0); // 从 32 缩小到 20

    // 根据进度计算标题位置
    final titlePadding = EdgeInsets.only(
      left: 16.0,
      bottom: 16.0 + (progress * 20.0), // 向上移动
    );

    return Stack(
      fit: StackFit.expand,
      children: [
        // 背景图片（带视差效果）
        Opacity(
          opacity: opacity,
          child: Image.network(
            backgroundImage,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.blue.shade400,
                      Colors.purple.shade400,
                    ],
                  ),
                ),
              );
            },
          ),
        ),

        // 渐变遮罩
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withValues(alpha: 0.3 * opacity),
                Colors.black.withValues(alpha: 0.7 * opacity),
              ],
            ),
          ),
        ),

        // 收缩后的纯色背景
        Opacity(
          opacity: progress,
          child: Container(
            color: Theme.of(context).colorScheme.primary,
          ),
        ),

        // 标题
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: Padding(
            padding: titlePadding,
            child: Text(
              title,
              style: TextStyle(
                color: Colors.white,
                fontSize: titleSize,
                fontWeight: FontWeight.bold,
                shadows: [
                  Shadow(
                    color: Colors.black.withValues(alpha: 0.5),
                    blurRadius: 4,
                  ),
                ],
              ),
            ),
          ),
        ),

        // 返回按钮
        Positioned(
          top: MediaQuery.of(context).padding.top,
          left: 0,
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
      ],
    );
  }

  @override
  double get maxExtent => maxHeight;

  @override
  double get minExtent => minHeight;

  @override
  bool shouldRebuild(StretchyHeaderDelegate oldDelegate) {
    return oldDelegate.minHeight != minHeight ||
        oldDelegate.maxHeight != maxHeight ||
        oldDelegate.title != title ||
        oldDelegate.backgroundImage != backgroundImage;
  }
}
