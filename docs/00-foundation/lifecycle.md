# 生命周期详解

## 概述

理解 Widget 的生命周期对于正确管理资源、优化性能和避免内存泄漏至关重要。本文将详细讲解 StatelessWidget 和 StatefulWidget 的生命周期。

## 1. StatelessWidget 生命周期

StatelessWidget 的生命周期非常简单，因为它是无状态的。

### 1.1 生命周期流程

```
1. 构造函数
   ↓
2. createElement()
   ↓
3. build()
```

### 1.2 示例代码

```dart
class MyStatelessWidget extends StatelessWidget {
  const MyStatelessWidget({super.key});

  // 1. 构造函数
  // 创建 Widget 实例时调用

  // 2. createElement() - 框架自动调用
  // 创建对应的 Element

  // 3. build() - 构建 UI
  @override
  Widget build(BuildContext context) {
    print('StatelessWidget build');
    return Container();
  }
}
```

### 1.3 重建时机

StatelessWidget 的 build 方法会在以下情况被调用：
- 首次创建
- 父 Widget 重建
- InheritedWidget 依赖变化

## 2. StatefulWidget 生命周期

StatefulWidget 的生命周期更加复杂，因为它需要管理可变状态。

### 2.1 完整生命周期流程

```
1. 构造函数（Widget）
   ↓
2. createState()
   ↓
3. initState()
   ↓
4. didChangeDependencies()
   ↓
5. build()
   ↓
6. didUpdateWidget()（当 Widget 配置改变时）
   ↓
7. setState()（触发重建）
   ↓
8. deactivate()
   ↓
9. dispose()
```

### 2.2 详细说明

#### 2.2.1 构造函数

```dart
class MyStatefulWidget extends StatefulWidget {
  final String title;

  // 构造函数：创建 Widget 实例
  const MyStatefulWidget({
    super.key,
    required this.title,
  });

  @override
  State<MyStatefulWidget> createState() => _MyStatefulWidgetState();
}
```

**调用时机**：每次创建 Widget 时
**作用**：接收配置参数

#### 2.2.2 createState()

```dart
@override
State<MyStatefulWidget> createState() {
  print('createState');
  return _MyStatefulWidgetState();
}
```

**调用时机**：Widget 首次插入树时
**调用次数**：整个生命周期只调用一次
**作用**：创建 State 对象

#### 2.2.3 initState()

```dart
class _MyStatefulWidgetState extends State<MyStatefulWidget> {
  late String _data;

  @override
  void initState() {
    super.initState();
    print('initState');

    // 初始化状态
    _data = 'Initial data';

    // 订阅事件
    // 启动动画
    // 发起网络请求
  }
}
```

**调用时机**：State 对象创建后立即调用
**调用次数**：整个生命周期只调用一次
**作用**：
- 初始化状态变量
- 订阅事件监听
- 启动动画控制器
- 发起异步请求

**注意事项**：
- 必须调用 `super.initState()`
- 此时无法使用 `BuildContext` 访问 InheritedWidget
- 不能调用 `setState()`

#### 2.2.4 didChangeDependencies()

```dart
@override
void didChangeDependencies() {
  super.didChangeDependencies();
  print('didChangeDependencies');

  // 访问 InheritedWidget
  final theme = Theme.of(context);

  // 根据依赖更新状态
}
```

**调用时机**：
- initState() 之后立即调用
- 依赖的 InheritedWidget 变化时

**作用**：
- 访问 InheritedWidget
- 根据依赖更新状态

**注意事项**：
- 可能被多次调用
- 可以安全使用 BuildContext

#### 2.2.5 build()

```dart
@override
Widget build(BuildContext context) {
  print('build');
  return Container(
    child: Text(_data),
  );
}
```

**调用时机**：
- didChangeDependencies() 之后
- setState() 之后
- didUpdateWidget() 之后
- 父 Widget 重建时

**作用**：构建 Widget 树

**注意事项**：
- 应该是纯函数，不应有副作用
- 可能被频繁调用
- 不应在此方法中进行耗时操作

#### 2.2.6 didUpdateWidget()

```dart
@override
void didUpdateWidget(MyStatefulWidget oldWidget) {
  super.didUpdateWidget(oldWidget);
  print('didUpdateWidget');

  // 对比新旧 Widget
  if (widget.title != oldWidget.title) {
    // 更新状态
    setState(() {
      _data = widget.title;
    });
  }
}
```

**调用时机**：父 Widget 重建且配置改变时
**作用**：响应 Widget 配置变化

**注意事项**：
- 可以访问 `widget`（新配置）和 `oldWidget`（旧配置）
- 通常需要调用 `setState()` 来更新 UI

#### 2.2.7 setState()

```dart
void _updateData() {
  setState(() {
    _data = 'New data';
  });
}
```

**作用**：标记状态已改变，触发重建

**注意事项**：
- 只能在 State 对象中调用
- 不能在 build、dispose 等方法中调用
- 回调函数应该是同步的

#### 2.2.8 deactivate()

```dart
@override
void deactivate() {
  print('deactivate');
  super.deactivate();
}
```

**调用时机**：State 对象从树中移除时
**作用**：清理临时资源

**注意事项**：
- State 对象可能被重新插入树中
- 不应在此方法中释放重要资源

#### 2.2.9 dispose()

```dart
@override
void dispose() {
  print('dispose');

  // 取消订阅
  _subscription?.cancel();

  // 释放动画控制器
  _controller?.dispose();

  // 关闭流
  _streamController?.close();

  super.dispose();
}
```

**调用时机**：State 对象永久移除时
**调用次数**：整个生命周期只调用一次
**作用**：
- 取消事件订阅
- 释放动画控制器
- 关闭流和定时器
- 清理其他资源

**注意事项**：
- 必须调用 `super.dispose()`
- 这是最后的清理机会
- 不能再调用 `setState()`

## 3. 完整示例

```dart
class LifecycleDemo extends StatefulWidget {
  final String title;

  const LifecycleDemo({
    super.key,
    required this.title,
  });

  @override
  State<LifecycleDemo> createState() {
    print('1. createState');
    return _LifecycleDemoState();
  }
}

class _LifecycleDemoState extends State<LifecycleDemo> {
  late String _data;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    print('2. initState');

    _data = widget.title;

    // 启动定时器
    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        setState(() {
          _data = DateTime.now().toString();
        });
      },
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    print('3. didChangeDependencies');
  }

  @override
  Widget build(BuildContext context) {
    print('4. build');
    return Text(_data);
  }

  @override
  void didUpdateWidget(LifecycleDemo oldWidget) {
    super.didUpdateWidget(oldWidget);
    print('5. didUpdateWidget');

    if (widget.title != oldWidget.title) {
      setState(() {
        _data = widget.title;
      });
    }
  }

  @override
  void deactivate() {
    print('6. deactivate');
    super.deactivate();
  }

  @override
  void dispose() {
    print('7. dispose');
    _timer?.cancel();
    super.dispose();
  }
}
```

## 4. 常见场景和最佳实践

### 4.1 初始化异步数据

```dart
class AsyncDataWidget extends StatefulWidget {
  @override
  State<AsyncDataWidget> createState() => _AsyncDataWidgetState();
}

class _AsyncDataWidgetState extends State<AsyncDataWidget> {
  String? _data;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final data = await fetchDataFromApi();
    if (mounted) {
      setState(() {
        _data = data;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const CircularProgressIndicator();
    }
    return Text(_data ?? 'No data');
  }
}
```

**注意**：异步操作完成后要检查 `mounted` 属性。

### 4.2 订阅和取消订阅

```dart
class StreamWidget extends StatefulWidget {
  final Stream<int> stream;

  const StreamWidget({required this.stream});

  @override
  State<StreamWidget> createState() => _StreamWidgetState();
}

class _StreamWidgetState extends State<StreamWidget> {
  StreamSubscription<int>? _subscription;
  int _value = 0;

  @override
  void initState() {
    super.initState();
    _subscription = widget.stream.listen((value) {
      setState(() {
        _value = value;
      });
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text('$_value');
  }
}
```

### 4.3 动画控制器管理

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
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _controller,
      child: const Icon(Icons.refresh),
    );
  }
}
```

### 4.4 响应配置变化

```dart
class ConfigurableWidget extends StatefulWidget {
  final Color color;
  final String text;

  const ConfigurableWidget({
    required this.color,
    required this.text,
  });

  @override
  State<ConfigurableWidget> createState() => _ConfigurableWidgetState();
}

class _ConfigurableWidgetState extends State<ConfigurableWidget> {
  late Color _currentColor;

  @override
  void initState() {
    super.initState();
    _currentColor = widget.color;
  }

  @override
  void didUpdateWidget(ConfigurableWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    // 只在颜色变化时更新
    if (widget.color != oldWidget.color) {
      setState(() {
        _currentColor = widget.color;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: _currentColor,
      child: Text(widget.text),
    );
  }
}
```

## 5. 常见错误和陷阱

### 5.1 在 dispose 后调用 setState

```dart
// ❌ 错误
Future<void> _loadData() async {
  final data = await fetchData();
  setState(() {  // 可能在 dispose 后调用
    _data = data;
  });
}

// ✅ 正确
Future<void> _loadData() async {
  final data = await fetchData();
  if (mounted) {  // 检查是否还在树中
    setState(() {
      _data = data;
    });
  }
}
```

### 5.2 忘记取消订阅

```dart
// ❌ 错误：忘记取消订阅
@override
void initState() {
  super.initState();
  stream.listen((data) {
    setState(() {
      _data = data;
    });
  });
}

// ✅ 正确：在 dispose 中取消
StreamSubscription? _subscription;

@override
void initState() {
  super.initState();
  _subscription = stream.listen((data) {
    setState(() {
      _data = data;
    });
  });
}

@override
void dispose() {
  _subscription?.cancel();
  super.dispose();
}
```

### 5.3 在 initState 中访问 InheritedWidget

```dart
// ❌ 错误：在 initState 中访问
@override
void initState() {
  super.initState();
  final theme = Theme.of(context);  // 可能不工作
}

// ✅ 正确：在 didChangeDependencies 中访问
@override
void didChangeDependencies() {
  super.didChangeDependencies();
  final theme = Theme.of(context);
}
```

## 6. 总结

### 核心要点

1. **StatelessWidget**：简单的生命周期，只有 build
2. **StatefulWidget**：复杂的生命周期，需要正确管理资源
3. **资源管理**：在 initState 中初始化，在 dispose 中清理

### 最佳实践

- 在 initState 中初始化状态和资源
- 在 dispose 中清理所有资源
- 异步操作完成后检查 mounted
- 使用 didUpdateWidget 响应配置变化
- 避免在 build 中进行副作用操作

### 下一步

- [性能优化原理](performance-principles.md) - 学习性能优化技巧
- [基础组合型](../01-basic-composition/README.md) - 开始学习自定义 Widget

---

> ⚠️ **注意**：正确管理生命周期是避免内存泄漏和性能问题的关键。
