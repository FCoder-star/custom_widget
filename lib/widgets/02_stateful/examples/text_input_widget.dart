import 'package:flutter/material.dart';

/// 文本输入组件 - StatefulWidget 示例
/// 演示 TextEditingController 和表单状态管理
class TextInputWidget extends StatefulWidget {
  const TextInputWidget({super.key});

  @override
  State<TextInputWidget> createState() => _TextInputWidgetState();
}

class _TextInputWidgetState extends State<TextInputWidget> {
  late TextEditingController _controller;
  String _displayText = '';
  int _characterCount = 0;

  @override
  void initState() {
    super.initState();
    // 初始化 TextEditingController
    _controller = TextEditingController();
    // 添加监听器
    _controller.addListener(_onTextChanged);
    debugPrint('TextInputWidget initState: TextEditingController created');
  }

  @override
  void dispose() {
    // 必须先移除监听器，再释放 controller
    _controller.removeListener(_onTextChanged);
    _controller.dispose();
    debugPrint('TextInputWidget dispose: TextEditingController disposed');
    super.dispose();
  }

  void _onTextChanged() {
    setState(() {
      _characterCount = _controller.text.length;
    });
  }

  void _submitText() {
    setState(() {
      _displayText = _controller.text;
    });
    // 清空输入框
    _controller.clear();
    // 收起键盘
    FocusScope.of(context).unfocus();
  }

  void _clearText() {
    setState(() {
      _displayText = '';
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Theme.of(context).colorScheme.outlineVariant,
          width: 1,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 标题
          Text(
            '文本输入',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          // 输入框
          TextField(
            controller: _controller,
            decoration: InputDecoration(
              labelText: '输入文本',
              hintText: '请输入一些文字...',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              suffixIcon: _characterCount > 0
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _controller.clear();
                      },
                    )
                  : null,
            ),
            maxLength: 100,
            onSubmitted: (_) => _submitText(),
          ),
          const SizedBox(height: 8),
          // 字符计数
          Text(
            '字符数: $_characterCount / 100',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 16),
          // 提交按钮
          Row(
            children: [
              Expanded(
                child: FilledButton(
                  onPressed: _characterCount > 0 ? _submitText : null,
                  child: const Text('提交'),
                ),
              ),
              const SizedBox(width: 8),
              OutlinedButton(
                onPressed: _displayText.isNotEmpty ? _clearText : null,
                child: const Text('清空'),
              ),
            ],
          ),
          // 显示提交的文本
          if (_displayText.isNotEmpty) ...[
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 16),
            Text(
              '已提交的内容:',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Theme.of(context)
                    .colorScheme
                    .primaryContainer
                    .withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                _displayText,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
