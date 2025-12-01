# 性能优化原理

## 概述

性能优化是 Flutter 开发中的重要主题。本文将深入讲解 Flutter 的性能优化原理，帮助你编写高性能的自定义 Widget。

## 1. 性能指标

### 1.1 帧率（FPS）

**目标**：60fps（每帧 16.67ms）或 120fps（每帧 8.33ms）

**帧预算分配**：
- UI 线程（Dart）：~8ms
  - Build: ~2ms
  - Layout: ~2ms
  - Paint: ~2ms
- GPU 线程（Rasterize）：~8ms

### 1.2 性能问题的表现

- **卡顿（Jank）**：帧率低于 60fps
- **掉帧（Frame Drop）**：某些帧超过 16.67ms
- **内存泄漏**：内存持续增长
- **启动慢**：应用启动时间过长

## 2. Widget 重建优化

### 2.1 使用 const 构造函数

**原理**：const Widget 在编译时创建，可以被复用，避免重复创建。

```dart
// ❌ 不好：每次 build 都创建新实例
class BadExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Title'),
        Text('Subtitle'),
      ],
    );
  }
}

// ✅ 好：使用 const，可以复用
class GoodExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Text('Title'),
        Text('Subtitle'),
      ],
    );
  }
}
```

**性能提升**：
- 减少对象创建
- 减少垃圾回收压力
- Element 可以直接复用

### 2.2 缩小 StatefulWidget 的范围

**原理**：setState 会重建整个 Widget 子树，范围越小性能越好。

```dart
// ❌ 不好：整个页面都会重建
class BadPage extends StatefulWidget {
  @override
  State<BadPage> createState() => _BadPageState();
}

class _BadPageState extends State<BadPage> {
  int _counter = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const ExpensiveWidget(),  // 不需要重建但会重建
        Text('$_counter'),
        ElevatedButton(
          onPressed: () => setState(() => _counter++),
          child: const Text('Increment'),
        ),
      ],
    );
  }
}

// ✅ 好：只重建需要更新的部分
class GoodPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const ExpensiveWidget(),  // 不会重建
        const CounterWidget(),     // 只有这个会重建
      ],
    );
  }
}

class CounterWidget extends StatefulWidget {
  const CounterWidget();

  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int _counter = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('$_counter'),
        ElevatedButton(
          onPressed: () => setState(() => _counter++),
          child: const Text('Increment'),
        ),
      ],
    );
  }
}
```

### 2.3 使用 ValueNotifier 和 ValueListenableBuilder

**原理**：只重建监听的部分，不触发整个 Widget 树重建。

```dart
class OptimizedCounter extends StatefulWidget {
  @override
  State<OptimizedCounter> createState() => _OptimizedCounterState();
}

class _OptimizedCounterState extends State<OptimizedCounter> {
  final _counter = ValueNotifier<int>(0);

  @override
  void dispose() {
    _counter.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const ExpensiveWidget(),  // 永远不会重建
        ValueListenableBuilder<int>(
          valueListenable: _counter,
          builder: (context, value, child) {
            return Text('$value');  // 只有这里会重建
          },
        ),
        ElevatedButton(
          onPressed: () => _counter.value++,
          child: const Text('Increment'),
        ),
      ],
    );
  }
}
```

## 3. 布局优化

### 3.1 避免深层嵌套

**问题**：深层嵌套导致布局计算复杂度增加。

```dart
// ❌ 不好：过度嵌套
Container(
  child: Padding(
    padding: EdgeInsets.all(8),
    child: Center(
      child: Container(
        child: Text('Hello'),
      ),
    ),
  ),
)

// ✅ 好：扁平化结构
Container(
  padding: EdgeInsets.all(8),
  alignment: Alignment.center,
  child: Text('Hello'),
)
```

### 3.2 使用 LayoutBuilder 缓存计算

```dart
class OptimizedLayout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // 只在约束变化时重新计算
        final itemWidth = constraints.maxWidth / 3;

        return Wrap(
          children: List.generate(
            100,
            (index) => SizedBox(
              width: itemWidth,
              child: Text('Item $index'),
            ),
          ),
        );
      },
    );
  }
}
```

### 3.3 避免无限约束

**问题**：无限约束会导致布局错误或性能问题。

```dart
// ❌ 错误：ListView 在 Column 中没有高度约束
Column(
  children: [
    ListView(  // 错误！
      children: [...],
    ),
  ],
)

// ✅ 正确：使用 Expanded 或指定高度
Column(
  children: [
    Expanded(
      child: ListView(
        children: [...],
      ),
    ),
  ],
)
```

## 4. 绘制优化

### 4.1 使用 RepaintBoundary

**原理**：隔离重绘区域，避免影响其他部分。

```dart
class AnimatedWidget extends StatefulWidget {
  @override
  State<AnimatedWidget> createState() => _AnimatedWidgetState();
}

class _AnimatedWidgetState extends State<AnimatedWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const ExpensiveWidget(),  // 不会重绘
        RepaintBoundary(  // 隔离重绘
          child: RotationTransition(
            turns: _controller,
            child: const Icon(Icons.refresh),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
```

### 4.2 优化 shouldRepaint

```dart
class MyPainter extends CustomPainter {
  final Color color;
  final double progress;

  MyPainter({
    required this.color,
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // 绘制逻辑
  }

  @override
  bool shouldRepaint(MyPainter oldDelegate) {
    // 只在必要时重绘
    return color != oldDelegate.color ||
           progress != oldDelegate.progress;
  }
}
```

### 4.3 避免在 paint 中创建对象

```dart
// ❌ 不好：每次 paint 都创建新对象
class BadPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()  // 每次都创建
      ..color = Colors.blue;

    canvas.drawCircle(Offset.zero, 50, paint);
  }

  @override
  bool shouldRepaint(BadPainter oldDelegate) => false;
}

// ✅ 好：复用 Paint 对象
class GoodPainter extends CustomPainter {
  final Paint _paint = Paint()..color = Colors.blue;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawCircle(Offset.zero, 50, _paint);
  }

  @override
  bool shouldRepaint(GoodPainter oldDelegate) => false;
}
```

## 5. 列表优化

### 5.1 使用 ListView.builder

```dart
// ❌ 不好：一次性创建所有 Widget
ListView(
  children: List.generate(
    1000,
    (index) => ListTile(title: Text('Item $index')),
  ),
)

// ✅ 好：按需创建
ListView.builder(
  itemCount: 1000,
  itemBuilder: (context, index) {
    return ListTile(title: Text('Item $index'));
  },
)
```

### 5.2 使用 itemExtent 或 prototypeItem

```dart
// ✅ 更好：指定固定高度，避免布局计算
ListView.builder(
  itemCount: 1000,
  itemExtent: 56.0,  // 固定高度
  itemBuilder: (context, index) {
    return ListTile(title: Text('Item $index'));
  },
)
```

### 5.3 使用 AutomaticKeepAliveClientMixin

```dart
class KeepAliveItem extends StatefulWidget {
  @override
  State<KeepAliveItem> createState() => _KeepAliveItemState();
}

class _KeepAliveItemState extends State<KeepAliveItem>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);  // 必须调用
    return ExpensiveWidget();
  }
}
```

## 6. 图片优化

### 6.1 使用合适的图片尺寸

```dart
// ❌ 不好：加载大图然后缩小
Image.asset(
  'assets/large_image.png',  // 4000x3000
  width: 100,
  height: 100,
)

// ✅ 好：使用合适尺寸的图片
Image.asset(
  'assets/thumbnail.png',  // 100x100
  width: 100,
  height: 100,
)
```

### 6.2 使用 cacheWidth 和 cacheHeight

```dart
Image.asset(
  'assets/image.png',
  cacheWidth: 100,  // 解码时缩放
  cacheHeight: 100,
)
```

### 6.3 使用 precacheImage

```dart
@override
void didChangeDependencies() {
  super.didChangeDependencies();
  precacheImage(
    AssetImage('assets/image.png'),
    context,
  );
}
```

## 7. 内存优化

### 7.1 及时释放资源

```dart
class ResourceWidget extends StatefulWidget {
  @override
  State<ResourceWidget> createState() => _ResourceWidgetState();
}

class _ResourceWidgetState extends State<ResourceWidget> {
  late AnimationController _controller;
  StreamSubscription? _subscription;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );
    _subscription = stream.listen((data) {});
  }

  @override
  void dispose() {
    _controller.dispose();  // 释放动画控制器
    _subscription?.cancel();  // 取消订阅
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
```

### 7.2 避免内存泄漏

```dart
// ❌ 不好：可能导致内存泄漏
class BadWidget extends StatefulWidget {
  @override
  State<BadWidget> createState() => _BadWidgetState();
}

class _BadWidgetState extends State<BadWidget> {
  @override
  void initState() {
    super.initState();
    Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {});  // 即使 Widget 已销毁，timer 仍在运行
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

// ✅ 好：正确管理 Timer
class GoodWidget extends StatefulWidget {
  @override
  State<GoodWidget> createState() => _GoodWidgetState();
}

class _GoodWidgetState extends State<GoodWidget> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
```

## 8. 性能监控工具

### 8.1 Performance Overlay

```dart
void main() {
  runApp(
    MaterialApp(
      showPerformanceOverlay: true,
      home: MyApp(),
    ),
  );
}
```

### 8.2 DevTools

使用 Flutter DevTools 进行性能分析：
- Timeline：查看帧率和性能瓶颈
- Memory：监控内存使用
- Performance：分析性能问题

### 8.3 Profile 模式

```bash
# 在 Profile 模式下运行
flutter run --profile
```

## 9. 性能优化清单

### 构建阶段
- [ ] 使用 const 构造函数
- [ ] 缩小 StatefulWidget 范围
- [ ] 使用 ValueNotifier 代替 setState
- [ ] 避免在 build 中创建复杂对象

### 布局阶段
- [ ] 避免深层嵌套
- [ ] 使用 LayoutBuilder 缓存计算
- [ ] 避免无限约束
- [ ] 使用固定尺寸（itemExtent）

### 绘制阶段
- [ ] 使用 RepaintBoundary 隔离重绘
- [ ] 优化 shouldRepaint 逻辑
- [ ] 避免在 paint 中创建对象
- [ ] 缓存复杂的绘制结果

### 列表优化
- [ ] 使用 ListView.builder
- [ ] 指定 itemExtent
- [ ] 使用 AutomaticKeepAliveClientMixin
- [ ] 避免在 itemBuilder 中进行耗时操作

### 图片优化
- [ ] 使用合适尺寸的图片
- [ ] 使用 cacheWidth/cacheHeight
- [ ] 预加载图片
- [ ] 使用图片缓存

### 内存管理
- [ ] 及时释放资源
- [ ] 取消订阅和定时器
- [ ] 检查 mounted 状态
- [ ] 避免循环引用

## 10. 总结

### 核心原则

1. **减少重建**：使用 const、缩小范围、使用 ValueNotifier
2. **优化布局**：扁平化结构、缓存计算、避免无限约束
3. **隔离重绘**：使用 RepaintBoundary、优化 shouldRepaint
4. **按需加载**：使用 builder、懒加载、预加载
5. **资源管理**：及时释放、避免泄漏

### 性能优化步骤

1. **测量**：使用 DevTools 找出性能瓶颈
2. **分析**：确定问题原因
3. **优化**：应用相应的优化技巧
4. **验证**：再次测量确认效果

### 下一步

现在你已经掌握了基础理论，可以开始学习具体的自定义 Widget 类型：
- [基础组合型](../01-basic-composition/README.md) - 从最简单的开始

---

> 🔥 **性能提示**：过早优化是万恶之源。先让代码工作，再根据实际性能问题进行优化。
