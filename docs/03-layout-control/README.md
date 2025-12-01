# 布局控制型 Widget

## 概述

布局控制型通过自定义 RenderObject、MultiChildRenderObject 或使用 CustomMultiChildLayout 等方式实现特殊的布局逻辑。适用于标准布局 Widget 无法满足的复杂布局需求。

**难度**：⭐⭐ 中级
**前置知识**：基础组合型、Flutter 布局基础

## 核心知识点

- Flutter 布局协议（Constraints go down, sizes go up）
- RenderObject 工作原理
- 约束传递和处理
- performLayout 实现
- 布局性能优化

## 实战示例

### 示例 1：流式布局（FlowLayout）
- **场景**：标签云、搜索历史等自动换行布局
- **知识点**：CustomMultiChildLayout、Flow、布局计算
- **代码位置**：`lib/widgets/03_layout_control/flow_layout.dart`

### 示例 2：瀑布流布局（WaterfallLayout）
- **场景**：图片墙、商品列表等不等高网格
- **知识点**：SliverGrid 自定义、高度计算、滚动性能
- **代码位置**：`lib/widgets/03_layout_control/waterfall_layout.dart`

### 示例 3：自定义网格（CustomGrid）
- **场景**：复杂的网格布局需求
- **知识点**：RenderBox、performLayout、不规则网格
- **代码位置**：`lib/widgets/03_layout_control/custom_grid.dart`

## 文档结构

- [实现原理](theory.md) - 布局协议、约束传递、RenderObject
- [最佳实践](best-practices.md) - 布局性能、约束处理
- [常见陷阱](common-pitfalls.md) - 无限约束、布局循环
- [示例说明](examples.md) - 详细的示例说明

## 学习路径

1. 理解 Flutter 布局协议
2. 学习约束传递机制
3. 了解 RenderObject 工作原理
4. 实践自定义布局实现

---

> 📝 **注意**：本文档为大纲，详细内容待补充。
