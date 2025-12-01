import 'package:flutter/material.dart';
import '../models/widget_demo.dart';
import '../widgets/01_composition/composition_demo.dart';
import '../widgets/02_stateful/stateful_demo.dart';
import '../widgets/03_custom_painter/custom_painter_demo.dart';
import '../widgets/04_render_object/render_object_demo.dart';
import '../widgets/05_custom_layout/custom_layout_demo.dart';
import '../widgets/06_sliver/sliver_demo.dart';
import '../widgets/07_custom_clipper/custom_clipper_demo.dart';
import '../widgets/08_shader/shader_demo.dart';
import '../widgets/09_platform_view/platform_view_demo.dart';
import '../widgets/10_implicit_animation/implicit_animation_demo.dart';

/// Home screen displaying all custom widget demos
/// Provides navigation to each of the 10 demo methods
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  /// List of all 10 widget demos corresponding to formwork.md
  static final List<WidgetDemo> demos = [
    WidgetDemo(
      methodNumber: 1,
      title: 'Widget Composition',
      description: '通过组合已有 Widget 构建自定义组件',
      icon: Icons.widgets,
      demoScreen: const CompositionDemoScreen(),
    ),
    WidgetDemo(
      methodNumber: 2,
      title: 'StatefulWidget',
      description: '封装带状态的自定义组件，管理生命周期',
      icon: Icons.refresh,
      demoScreen: const StatefulDemoScreen(),
    ),
    WidgetDemo(
      methodNumber: 3,
      title: 'CustomPainter',
      description: '使用 Canvas API 自绘组件',
      icon: Icons.brush,
      demoScreen: const CustomPainterDemoScreen(),
    ),
    WidgetDemo(
      methodNumber: 4,
      title: 'RenderObject/RenderBox',
      description: '渲染层底层定制，完全控制布局和绘制',
      icon: Icons.code,
      demoScreen: const RenderObjectDemoScreen(),
    ),
    WidgetDemo(
      methodNumber: 5,
      title: 'CustomLayout',
      description: '自定义布局规则（Single/MultiChild）',
      icon: Icons.grid_on,
      demoScreen: const CustomLayoutDemoScreen(),
    ),
    WidgetDemo(
      methodNumber: 6,
      title: 'Sliver',
      description: '自定义滚动组件和高级滚动效果',
      icon: Icons.view_list,
      demoScreen: const SliverDemoScreen(),
    ),
    WidgetDemo(
      methodNumber: 7,
      title: 'CustomClipper',
      description: '自定义裁剪路径，实现非矩形组件',
      icon: Icons.crop,
      demoScreen: const CustomClipperDemoScreen(),
    ),
    WidgetDemo(
      methodNumber: 8,
      title: 'Shader',
      description: '自定义着色器效果（Flutter 3.10+）',
      icon: Icons.gradient,
      demoScreen: const ShaderDemoScreen(),
    ),
    WidgetDemo(
      methodNumber: 9,
      title: 'PlatformView',
      description: '嵌入原生平台组件（iOS/Android）',
      icon: Icons.phone_android,
      demoScreen: const PlatformViewDemoScreen(),
    ),
    WidgetDemo(
      methodNumber: 10,
      title: 'ImplicitlyAnimatedWidget',
      description: '隐式动画组件，无需手动控制器',
      icon: Icons.animation,
      demoScreen: const ImplicitAnimationDemoScreen(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter 自定义组件 10 种方式'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: demos.length,
        itemBuilder: (context, index) {
          final demo = demos[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
            elevation: 2.0,
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                child: Text(
                  '${demo.methodNumber}',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                demo.title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16.0,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Text(
                  demo.description,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    fontSize: 13.0,
                  ),
                ),
              ),
              trailing: Icon(
                demo.icon,
                color: Theme.of(context).colorScheme.primary,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => demo.demoScreen,
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
