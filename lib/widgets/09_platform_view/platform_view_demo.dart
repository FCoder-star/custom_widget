import 'package:flutter/material.dart';

/// Method 9: PlatformView（原生组件嵌入）演示
///
/// PlatformView 用于在 Flutter 中嵌入原生视图（Android View / iOS UIView）
///
/// 核心概念：
/// 1. AndroidView - Android 平台视图
///    - 使用 Hybrid Composition（默认，Flutter 3.0+）
///    - 使用 Virtual Display（旧方式）
///
/// 2. UiKitView - iOS 平台视图
///    - 使用 Hybrid Composition
///
/// 3. PlatformViewLink - 推荐方式（更灵活）
///    - 统一的跨平台接口
///    - 更好的性能控制
///
/// 使用场景：
/// - WebView（网页视图）
/// - MapView（地图视图）
/// - Camera（相机预览）
/// - VideoPlayer（原生播放器）
/// - 第三方 SDK 原生组件
///
/// 实现步骤：
/// 【Flutter 侧】
/// 1. 创建 PlatformView Widget
/// 2. 指定 viewType（与原生注册的类型名一致）
/// 3. 传递创建参数（creationParams）
/// 4. 设置手势识别（gestureRecognizers）
///
/// 【Android 侧】
/// 1. 实现 PlatformView 接口
/// 2. 实现 PlatformViewFactory
/// 3. 在 MainActivity 中注册 viewType
///
/// 【iOS 侧】
/// 1. 实现 FlutterPlatformView 协议
/// 2. 实现 FlutterPlatformViewFactory
/// 3. 在 AppDelegate 中注册 viewType
///
/// 注意：本演示展示 Flutter 侧实现结构和原生侧配置说明，
/// 完整实现需要编写原生代码。

class PlatformViewDemoScreen extends StatelessWidget {
  const PlatformViewDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Method 9: PlatformView'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSection(
            context,
            title: '1. AndroidView 示例结构',
            description: 'Android 平台视图的 Flutter 侧实现',
            child: _buildCodeExample(
              context,
              '''
// Flutter 侧代码
AndroidView(
  viewType: 'custom-android-view',
  creationParams: {
    'text': 'Hello from Flutter',
    'color': '#FF5722',
  },
  creationParamsCodec:
    const StandardMessageCodec(),
  onPlatformViewCreated: (int id) {
    print('View created: \$id');
  },
)''',
            ),
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            title: '2. UiKitView 示例结构',
            description: 'iOS 平台视图的 Flutter 侧实现',
            child: _buildCodeExample(
              context,
              '''
// Flutter 侧代码
UiKitView(
  viewType: 'custom-ios-view',
  creationParams: {
    'text': 'Hello from Flutter',
    'color': '#2196F3',
  },
  creationParamsCodec:
    const StandardMessageCodec(),
  onPlatformViewCreated: (int id) {
    print('View created: \$id');
  },
)''',
            ),
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            title: '3. PlatformViewLink 推荐方式',
            description: '跨平台统一接口，更灵活的实现方式',
            child: _buildCodeExample(
              context,
              '''
PlatformViewLink(
  viewType: 'my-custom-view',
  surfaceFactory: (context, controller) {
    return AndroidViewSurface(
      controller: controller
        as AndroidViewController,
      gestureRecognizers: const {},
      hitTestBehavior:
        PlatformViewHitTestBehavior.opaque,
    );
  },
  onCreatePlatformView: (params) {
    return PlatformViewsService
      .initAndroidView(
        id: params.id,
        viewType: 'my-custom-view',
        layoutDirection:
          TextDirection.ltr,
        creationParams: {'key': 'value'},
        creationParamsCodec:
          const StandardMessageCodec(),
        onFocus: () {
          params.onFocusChanged(true);
        },
      )..create();
  },
)''',
            ),
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            title: '4. 手势识别配置',
            description: '允许原生视图接收特定手势',
            child: _buildCodeExample(
              context,
              '''
// 配置可接收的手势
final gestureRecognizers = {
  Factory<VerticalDragGestureRecognizer>(
    () => VerticalDragGestureRecognizer(),
  ),
  Factory<TapGestureRecognizer>(
    () => TapGestureRecognizer(),
  ),
};

// 使用
AndroidView(
  viewType: 'scrollable-view',
  gestureRecognizers: gestureRecognizers,
)''',
            ),
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            title: '5. Android 原生侧实现',
            description: 'Android 平台的原生代码结构',
            child: _buildNativeCodeExample(
              'Kotlin',
              '''
// 1. 创建 PlatformView
class CustomAndroidView(
  context: Context,
  id: Int,
  params: Map<String, Any>?
) : PlatformView {
  private val textView = TextView(context)

  init {
    textView.text = params?.get("text") as? String
    // 配置视图...
  }

  override fun getView(): View = textView
  override fun dispose() {}
}

// 2. 创建 Factory
class CustomViewFactory
  : PlatformViewFactory(
    StandardMessageCodec.INSTANCE
  ) {
  override fun create(
    context: Context,
    id: Int,
    args: Any?
  ): PlatformView {
    val params = args as? Map<String, Any>
    return CustomAndroidView(context, id, params)
  }
}

// 3. 在 MainActivity 注册
override fun configureFlutterEngine(
  flutterEngine: FlutterEngine
) {
  flutterEngine
    .platformViewsController
    .registry
    .registerViewFactory(
      "custom-android-view",
      CustomViewFactory()
    )
}''',
            ),
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            title: '6. iOS 原生侧实现',
            description: 'iOS 平台的原生代码结构',
            child: _buildNativeCodeExample(
              'Swift',
              '''
// 1. 创建 PlatformView
class CustomIOSView: NSObject, FlutterPlatformView {
  private let label = UILabel()

  init(frame: CGRect,
       viewId: Int64,
       args: Any?) {
    super.init()

    if let params = args as? [String: Any],
       let text = params["text"] as? String {
      label.text = text
    }
    // 配置视图...
  }

  func view() -> UIView {
    return label
  }
}

// 2. 创建 Factory
class CustomViewFactory: NSObject,
  FlutterPlatformViewFactory {

  func create(
    withFrame frame: CGRect,
    viewIdentifier viewId: Int64,
    arguments args: Any?
  ) -> FlutterPlatformView {
    return CustomIOSView(
      frame: frame,
      viewId: viewId,
      args: args
    )
  }
}

// 3. 在 AppDelegate 注册
func application(
  _ application: UIApplication,
  didFinishLaunchingWithOptions: [...]
) -> Bool {
  let controller = window?.rootViewController
    as! FlutterViewController
  let registrar = controller.registrar(
    forPlugin: "CustomViewPlugin"
  )!

  registrar.register(
    CustomViewFactory(),
    withId: "custom-ios-view"
  )

  return super.application(...)
}''',
            ),
          ),
          const SizedBox(height: 24),
          _buildSection(
            context,
            title: '7. 实际应用示例',
            description: '常见的 PlatformView 使用场景',
            child: _buildUseCaseExample(context),
          ),
          const SizedBox(height: 24),
          _buildKeyPoints(),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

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
        const SizedBox(height: 8),
        Text(
          description,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey[700],
              ),
        ),
        const SizedBox(height: 16),
        child,
      ],
    );
  }

  Widget _buildCodeExample(BuildContext context, String code) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[700]!),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SelectableText(
          code,
          style: const TextStyle(
            fontFamily: 'monospace',
            fontSize: 13,
            color: Colors.white,
            height: 1.5,
          ),
        ),
      ),
    );
  }

  Widget _buildNativeCodeExample(String language, String code) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[700]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.blue[700],
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              language,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SelectableText(
              code,
              style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: 13,
                color: Colors.white,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUseCaseExample(BuildContext context) {
    final useCases = [
      {
        'title': 'WebView',
        'description': '嵌入网页视图',
        'package': 'webview_flutter',
        'icon': Icons.web,
        'color': Colors.blue,
      },
      {
        'title': 'Google Maps',
        'description': '嵌入谷歌地图',
        'package': 'google_maps_flutter',
        'icon': Icons.map,
        'color': Colors.green,
      },
      {
        'title': 'Camera',
        'description': '相机预览',
        'package': 'camera',
        'icon': Icons.camera_alt,
        'color': Colors.purple,
      },
      {
        'title': 'Video Player',
        'description': '原生视频播放',
        'package': 'video_player',
        'icon': Icons.play_circle,
        'color': Colors.red,
      },
    ];

    return Column(
      children: useCases.map((useCase) {
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: (useCase['color'] as Color).withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: (useCase['color'] as Color).withValues(alpha: 0.3),
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: useCase['color'] as Color,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  useCase['icon'] as IconData,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      useCase['title'] as String,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      useCase['description'] as String,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Package: ${useCase['package']}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildKeyPoints() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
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
            _buildKeyPoint(
              '1. 三种实现方式',
              'AndroidView（Android）、UiKitView（iOS）、PlatformViewLink（推荐）',
            ),
            _buildKeyPoint(
              '2. viewType 一致性',
              'Flutter 侧和原生侧的 viewType 必须完全一致',
            ),
            _buildKeyPoint(
              '3. 参数传递',
              '使用 creationParams 和 StandardMessageCodec 传递初始化参数',
            ),
            _buildKeyPoint(
              '4. 手势配置',
              'gestureRecognizers 控制哪些手势可以传递给原生视图',
            ),
            _buildKeyPoint(
              '5. Hybrid Composition',
              'Flutter 3.0+ 默认使用，性能更好，支持所有手势和动画',
            ),
            _buildKeyPoint(
              '6. 性能考虑',
              'PlatformView 有一定性能开销，应尽量使用 Flutter 原生组件',
            ),
            _buildKeyPoint(
              '7. 双向通信',
              '通常需要配合 MethodChannel 或 EventChannel 进行通信',
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '💡 使用场景：',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '• 需要使用原生 SDK（地图、相机、WebView）\n'
                    '• Flutter 无法实现的特定功能\n'
                    '• 复用现有原生组件\n'
                    '• 第三方 SDK 集成',
                    style: TextStyle(fontSize: 14, height: 1.5),
                  ),
                  SizedBox(height: 12),
                  Text(
                    '⚠️ 注意事项：',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '• PlatformView 有性能开销，应谨慎使用\n'
                    '• 需要编写和维护原生代码\n'
                    '• 不同平台需要分别实现\n'
                    '• 调试相对复杂',
                    style: TextStyle(fontSize: 14, height: 1.5),
                  ),
                  SizedBox(height: 12),
                  Text(
                    '📚 完整实现需要：',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '1. Flutter 侧：创建 PlatformView Widget\n'
                    '2. Android 侧：Kotlin/Java 实现 PlatformView 和 Factory\n'
                    '3. iOS 侧：Swift/ObjC 实现 FlutterPlatformView 和 Factory\n'
                    '4. 注册：在 MainActivity 和 AppDelegate 中注册\n'
                    '5. 通信：使用 MethodChannel/EventChannel（可选）',
                    style: TextStyle(fontSize: 14, height: 1.5),
                  ),
                ],
              ),
            ),
          ],
        ),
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
