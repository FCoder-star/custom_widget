# 基础组合型 Widget

## 概述

基础组合型是最常用的自定义 Widget 方式，通过组合 Flutter 提供的基础 Widget（如 Container、Row、Column 等）来创建新的组件。这种方式简单直观，适合大多数 UI 需求，是学习自定义 Widget 的入门方式。

## 学习目标

完成本章学习后，你将能够：

- ✅ 理解 Widget 组合的基本原则
- ✅ 掌握 StatelessWidget 和 StatefulWidget 的使用
- ✅ 学会设计可复用的组件接口
- ✅ 掌握 const 构造函数优化技巧
- ✅ 理解组合 vs 继承的选择

## 核心概念

### 什么是组合？

组合是指通过将多个简单的 Widget 组合在一起，创建一个新的、更复杂的 Widget。这是 Flutter 推荐的方式，符合"组合优于继承"的设计原则。

```dart
// 通过组合 Container、Padding、Text 等创建新组件
class MyCard extends StatelessWidget {
  final String title;

  const MyCard({required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(title),
    );
  }
}
```

### 为什么选择组合？

1. **灵活性**：可以自由组合任意 Widget
2. **可维护性**：每个组件职责单一，易于理解和修改
3. **可复用性**：组件可以在不同场景中复用
4. **性能**：Flutter 对组合进行了优化

## 文档导航

### 📖 理论学习

1. [实现原理](theory.md)
   - Widget 组合原则
   - StatelessWidget vs StatefulWidget
   - const 构造函数优化
   - 参数传递机制

2. [最佳实践](best-practices.md)
   - 代码组织规范
   - 参数设计原则
   - 性能优化技巧
   - 测试策略

3. [常见陷阱](common-pitfalls.md)
   - 过度组合
   - 忘记使用 const
   - 参数设计不当
   - 状态管理错误

4. [示例说明](examples.md)
   - 三个实战示例的详细说明
   - 使用场景和知识点
   - 实现要点和注意事项

## 实战示例

### 示例 1：自定义卡片（CustomCard）

**难度**：⭐ 入门
**场景**：信息展示卡片，支持标题、副标题、图标、操作按钮

**核心知识点**：
- Column/Row 布局
- Padding 和 Decoration
- InkWell 点击效果
- 参数设计

**代码位置**：`lib/widgets/01_basic_composition/custom_card.dart`

### 示例 2：个人资料头部（ProfileHeader）

**难度**：⭐⭐ 入门
**场景**：用户资料页头部，包含头像、姓名、简介、统计数据

**核心知识点**：
- Stack 布局
- CircleAvatar 头像
- Positioned 定位
- Flexible 弹性布局

**代码位置**：`lib/widgets/01_basic_composition/profile_header.dart`

### 示例 3：状态徽章（StatusBadge）

**难度**：⭐ 入门
**场景**：显示状态标签（在线/离线/忙碌等）

**核心知识点**：
- Container 装饰
- Text 样式
- 条件渲染
- 不同形状实现

**代码位置**：`lib/widgets/01_basic_composition/status_badge.dart`

## 学习路径

### 第一步：阅读理论文档

建议按以下顺序阅读：
1. [实现原理](theory.md) - 理解基础概念
2. [最佳实践](best-practices.md) - 学习正确的做法
3. [常见陷阱](common-pitfalls.md) - 避免常见错误

### 第二步：查看示例代码

1. 先阅读 [示例说明](examples.md)，了解每个示例的目的
2. 运行项目，查看实际效果
3. 阅读源代码，理解实现细节
4. 尝试修改参数，观察变化

### 第三步：动手实践

1. 尝试修改现有示例
2. 创建自己的组合型 Widget
3. 应用到实际项目中

## 快速开始

### 运行示例

```bash
# 1. 确保在项目根目录
cd custom_widget

# 2. 获取依赖
flutter pub get

# 3. 运行项目
flutter run

# 4. 在应用中选择"基础组合型"分类
```

### 最简单的示例

```dart
import 'package:flutter/material.dart';

// 最简单的组合型 Widget
class SimpleCard extends StatelessWidget {
  final String title;
  final String subtitle;

  const SimpleCard({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(subtitle),
          ],
        ),
      ),
    );
  }
}

// 使用示例
SimpleCard(
  title: '标题',
  subtitle: '这是副标题',
)
```

## 关键要点

### ✅ 推荐做法

1. **使用 const 构造函数**
   ```dart
   const Text('Hello')  // ✅ 好
   Text('Hello')        // ❌ 不好
   ```

2. **合理的参数设计**
   ```dart
   // ✅ 好：提供默认值
   class MyWidget extends StatelessWidget {
     final Color color;

     const MyWidget({
       this.color = Colors.blue,
     });
   }
   ```

3. **单一职责原则**
   ```dart
   // ✅ 好：每个 Widget 只做一件事
   class UserAvatar extends StatelessWidget { ... }
   class UserName extends StatelessWidget { ... }
   class UserBio extends StatelessWidget { ... }
   ```

### ❌ 避免的做法

1. **过度嵌套**
   ```dart
   // ❌ 不好
   Container(
     child: Padding(
       child: Center(
         child: Container(
           child: Text('Hello'),
         ),
       ),
     ),
   )
   ```

2. **在 build 中创建复杂对象**
   ```dart
   // ❌ 不好
   @override
   Widget build(BuildContext context) {
     final data = expensiveComputation();  // 每次 build 都计算
     return Text(data);
   }
   ```

## 性能提示

1. **使用 const**：尽可能使用 const 构造函数
2. **缩小范围**：将 StatefulWidget 的范围缩到最小
3. **避免重建**：使用 ValueNotifier 代替 setState
4. **提取组件**：将可复用的部分提取为独立组件

## 常见问题

### Q1: 什么时候使用 StatelessWidget，什么时候使用 StatefulWidget？

**答**：
- 如果 Widget 不需要维护可变状态，使用 StatelessWidget
- 如果需要响应用户交互或数据变化，使用 StatefulWidget

### Q2: 如何决定组件的粒度？

**答**：
- 遵循单一职责原则
- 考虑复用性
- 平衡性能和可维护性

### Q3: const 构造函数有什么限制？

**答**：
- 所有字段必须是 final
- 所有参数必须是编译时常量
- 不能有初始化列表中的复杂计算

## 下一步

完成基础组合型的学习后，可以继续学习：

- [自绘制型](../02-custom-paint/README.md) - 学习使用 Canvas 绘制
- [布局控制型](../03-layout-control/README.md) - 学习自定义布局

---

> 💡 **提示**：基础组合型是最常用的方式，掌握好这部分内容对后续学习非常重要。
