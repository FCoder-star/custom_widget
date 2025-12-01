# 自定义裁剪型 Widget

## 概述

自定义裁剪型使用 ClipPath、ShaderMask、CustomClipper 等技术实现特殊的裁剪和遮罩效果。适用于不规则形状、渐变遮罩、特殊视觉效果等场景。

**难度**：⭐⭐⭐ 高级
**前置知识**：自绘制型、Path 基础

## 核心知识点

- 裁剪路径原理
- CustomClipper 实现
- Shader 和混合模式
- 图层合成
- 抗锯齿处理
- 裁剪性能优化

## 实战示例

### 示例 1：ClipPath 应用（ClipPathDemo）
- **场景**：不规则形状裁剪（波浪边、多边形等）
- **知识点**：CustomClipper、Path 操作、贝塞尔曲线
- **代码位置**：`lib/widgets/05_custom_clipping/clip_path_demo.dart`

### 示例 2：ShaderMask 效果（ShaderMaskDemo）
- **场景**：渐变遮罩、文字渐变、图片特效
- **知识点**：LinearGradient、RadialGradient、BlendMode
- **代码位置**：`lib/widgets/05_custom_clipping/shader_mask_demo.dart`

### 示例 3：自定义裁剪器（CustomClipperDemo）
- **场景**：复杂裁剪需求（聊天气泡、票券等）
- **知识点**：getClip 实现、shouldReclip 优化
- **代码位置**：`lib/widgets/05_custom_clipping/custom_clipper_demo.dart`

## 文档结构

- [实现原理](theory.md) - 裁剪路径、Shader、混合模式
- [最佳实践](best-practices.md) - 裁剪性能优化
- [常见陷阱](common-pitfalls.md) - 抗锯齿、性能问题
- [示例说明](examples.md) - 详细的示例说明

## 学习路径

1. 了解裁剪的基本概念
2. 学习 ClipPath 和 CustomClipper
3. 掌握 ShaderMask 和混合模式
4. 实践复杂裁剪效果
5. 优化裁剪性能

## 快速开始

```dart
// ClipPath 示例
ClipPath(
  clipper: MyClipper(),
  child: Container(
    width: 200,
    height: 200,
    color: Colors.blue,
  ),
)

// CustomClipper 实现
class MyClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    // 绘制裁剪路径
    path.lineTo(0, size.height);
    path.lineTo(size.width, size.height);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(MyClipper oldClipper) => false;
}
```

---

> 📝 **注意**：本文档为大纲，详细内容待补充。
