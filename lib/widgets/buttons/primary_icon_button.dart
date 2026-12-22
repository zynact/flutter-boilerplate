import 'package:flutter/material.dart';

class PrimaryIconButton extends StatelessWidget {
  const PrimaryIconButton({
    super.key,
    required this.onPressed,
    required this.icon,
    this.isLoading = false,
    this.isDisabled = false,
    this.size = 48,
    this.borderRadius,
    this.backgroundColor,
    this.iconColor,
    this.isOutlined = false,
    this.iconSize = 24,
    this.tooltip,
  });

  final VoidCallback? onPressed;
  final IconData icon;
  final bool isLoading;
  final bool isDisabled;
  final double size;
  final double? borderRadius;
  final Color? backgroundColor;
  final Color? iconColor;
  final bool isOutlined;
  final double iconSize;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final callback = isDisabled || isLoading ? null : onPressed;
    final style = IconButton.styleFrom(
      fixedSize: Size.square(size),
      backgroundColor: isOutlined ? null : backgroundColor,
      foregroundColor: iconColor ?? (isOutlined ? backgroundColor : null),
      shape: borderRadius == null
          ? null
          : RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius!),
            ),
      side: isOutlined && backgroundColor != null
          ? BorderSide(color: backgroundColor!)
          : null,
    );
    final child = isLoading
        ? SizedBox.square(
            dimension: iconSize * .8,
            child: const CircularProgressIndicator(strokeWidth: 2),
          )
        : Icon(icon, size: iconSize);
    return isOutlined
        ? IconButton.outlined(
            onPressed: callback,
            style: style,
            tooltip: tooltip,
            icon: child,
          )
        : IconButton.filled(
            onPressed: callback,
            style: style,
            tooltip: tooltip,
            icon: child,
          );
  }
}
