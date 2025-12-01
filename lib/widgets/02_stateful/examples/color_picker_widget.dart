import 'package:flutter/material.dart';

/// 颜色选择器组件 - StatefulWidget 示例
/// 演示复杂状态管理和交互
class ColorPickerWidget extends StatefulWidget {
  final Function(Color)? onColorChanged;

  const ColorPickerWidget({
    super.key,
    this.onColorChanged,
  });

  @override
  State<ColorPickerWidget> createState() => _ColorPickerWidgetState();
}

class _ColorPickerWidgetState extends State<ColorPickerWidget> {
  double _red = 128.0;
  double _green = 128.0;
  double _blue = 128.0;

  Color get _currentColor => Color.fromRGBO(
        _red.toInt(),
        _green.toInt(),
        _blue.toInt(),
        1.0,
      );

  @override
  void initState() {
    super.initState();
    debugPrint('ColorPickerWidget initState');
  }

  @override
  void dispose() {
    debugPrint('ColorPickerWidget dispose');
    super.dispose();
  }

  void _updateColor() {
    widget.onColorChanged?.call(_currentColor);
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
            '颜色选择器',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          // 颜色预览
          Center(
            child: Container(
              width: double.infinity,
              height: 100,
              decoration: BoxDecoration(
                color: _currentColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Theme.of(context).colorScheme.outline,
                  width: 2,
                ),
              ),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'RGB(${_red.toInt()}, ${_green.toInt()}, ${_blue.toInt()})',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          // 红色滑块
          _buildColorSlider(
            label: 'Red',
            value: _red,
            color: Colors.red,
            onChanged: (value) {
              setState(() {
                _red = value;
                _updateColor();
              });
            },
          ),
          const SizedBox(height: 12),
          // 绿色滑块
          _buildColorSlider(
            label: 'Green',
            value: _green,
            color: Colors.green,
            onChanged: (value) {
              setState(() {
                _green = value;
                _updateColor();
              });
            },
          ),
          const SizedBox(height: 12),
          // 蓝色滑块
          _buildColorSlider(
            label: 'Blue',
            value: _blue,
            color: Colors.blue,
            onChanged: (value) {
              setState(() {
                _blue = value;
                _updateColor();
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildColorSlider({
    required String label,
    required double value,
    required Color color,
    required ValueChanged<double> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            Text(
              value.toInt().toString(),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: color,
            thumbColor: color,
            inactiveTrackColor: color.withValues(alpha: 0.3),
          ),
          child: Slider(
            value: value,
            min: 0,
            max: 255,
            divisions: 255,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}
