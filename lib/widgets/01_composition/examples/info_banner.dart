import 'package:flutter/material.dart';

/// 信息横幅组件 - Widget 组合示例
/// 组合 Icon、Text、Container 创建信息提示横幅
class InfoBanner extends StatelessWidget {
  final String message;
  final InfoBannerType type;
  final VoidCallback? onClose;

  const InfoBanner({
    super.key,
    required this.message,
    this.type = InfoBannerType.info,
    this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final config = _getConfig(context);

    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: config.backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: config.borderColor,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // 图标
          Icon(
            config.icon,
            color: config.iconColor,
            size: 24,
          ),
          const SizedBox(width: 12),
          // 消息文本
          Expanded(
            child: Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: config.textColor,
                  ),
            ),
          ),
          // 关闭按钮
          if (onClose != null) ...[
            const SizedBox(width: 8),
            InkWell(
              onTap: onClose,
              borderRadius: BorderRadius.circular(4),
              child: Icon(
                Icons.close,
                color: config.iconColor,
                size: 20,
              ),
            ),
          ],
        ],
      ),
    );
  }

  /// 根据类型获取配置
  _BannerConfig _getConfig(BuildContext context) {
    switch (type) {
      case InfoBannerType.success:
        return _BannerConfig(
          icon: Icons.check_circle_outline,
          iconColor: Colors.green[700]!,
          backgroundColor: Colors.green[50]!,
          borderColor: Colors.green[200]!,
          textColor: Colors.green[900]!,
        );
      case InfoBannerType.warning:
        return _BannerConfig(
          icon: Icons.warning_amber_outlined,
          iconColor: Colors.orange[700]!,
          backgroundColor: Colors.orange[50]!,
          borderColor: Colors.orange[200]!,
          textColor: Colors.orange[900]!,
        );
      case InfoBannerType.error:
        return _BannerConfig(
          icon: Icons.error_outline,
          iconColor: Colors.red[700]!,
          backgroundColor: Colors.red[50]!,
          borderColor: Colors.red[200]!,
          textColor: Colors.red[900]!,
        );
      case InfoBannerType.info:
        return _BannerConfig(
          icon: Icons.info_outline,
          iconColor: Colors.blue[700]!,
          backgroundColor: Colors.blue[50]!,
          borderColor: Colors.blue[200]!,
          textColor: Colors.blue[900]!,
        );
    }
  }
}

/// 横幅类型
enum InfoBannerType {
  info,
  success,
  warning,
  error,
}

/// 横幅配置
class _BannerConfig {
  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;
  final Color borderColor;
  final Color textColor;

  _BannerConfig({
    required this.icon,
    required this.iconColor,
    required this.backgroundColor,
    required this.borderColor,
    required this.textColor,
  });
}
