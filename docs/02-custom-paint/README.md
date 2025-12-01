# 自绘制型 Widget

## 概述

自绘制型使用 CustomPaint 和 CustomPainter 在 Canvas 上进行底层绘制。适用于需要精确控制绘制过程的场景，如图表、进度条、特殊形状等。

**难度**：⭐⭐ 中级
**前置知识**：基础组合型、Canvas 基础

## 核心知识点

- Canvas 绘图 API 详解
- Paint 对象配置和效果
- 坐标系统和变换矩阵
- Path 路径绘制
- shouldRepaint 性能优化

## 实战示例

### 示例 1：环形进度条（ProgressRing）
- **场景**：显示加载或完成进度的环形指示器
- **知识点**：Canvas.drawArc、Paint 配置、动画集成
- **代码位置**：`lib/widgets/02_custom_paint/progress_ring.dart`

### 示例 2：波浪动画（WaveAnimation）
- **场景**：水波纹效果，用于加载或背景装饰
- **知识点**：Path.quadraticBezierTo、正弦波计算、动画控制
- **代码位置**：`lib/widgets/02_custom_paint/wave_animation.dart`

### 示例 3：图表组件（ChartWidget）
- **场景**：数据可视化（折线图/柱状图）
- **知识点**：坐标映射、文本绘制、触摸交互
- **代码位置**：`lib/widgets/02_custom_paint/chart_widget.dart`

## 文档结构

- [实现原理](theory.md) - Canvas、Paint、坐标系统
- [最佳实践](best-practices.md) - 性能优化、缓存策略
- [常见陷阱](common-pitfalls.md) - 重绘陷阱、内存问题
- [示例说明](examples.md) - 详细的示例说明

## 学习路径

1. 阅读理论文档，理解 Canvas 绘图原理
2. 学习 Paint 对象的各种配置
3. 实践路径绘制和坐标变换
4. 优化重绘性能（shouldRepaint）

## 快速开始

```dart
class MyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blue
      ..style = PaintingStyle.fill;

    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2),
      50,
      paint,
    );
  }

  @override
  bool shouldRepaint(MyPainter oldDelegate) => false;
}

// 使用
CustomPaint(
  painter: MyPainter(),
  size: Size(200, 200),
)
```

---

> 📝 **注意**：本文档为大纲，详细内容待补充。
