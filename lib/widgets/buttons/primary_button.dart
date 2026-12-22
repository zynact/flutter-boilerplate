import 'package:flutter/material.dart';

import '../../common/enums/icon_position.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.onPressed,
    required this.label,
    this.isLoading = false,
    this.isDisabled = false,
    this.width = double.infinity,
    this.height = 48,
    this.borderRadius,
    this.backgroundColor,
    this.textColor,
    this.textStyle,
    this.isOutlined = false,
    this.icon,
    this.iconPosition = IconPosition.start,
  });

  final VoidCallback? onPressed;
  final String label;
  final bool isLoading;
  final bool isDisabled;
  final double width;
  final double height;
  final double? borderRadius;
  final Color? backgroundColor;
  final Color? textColor;
  final TextStyle? textStyle;
  final bool isOutlined;
  final Widget? icon;
  final IconPosition iconPosition;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final foreground =
        textColor ??
        (isOutlined ? backgroundColor ?? scheme.primary : scheme.onPrimary);
    final shape = borderRadius == null
        ? null
        : RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius!),
          );
    final VoidCallback? callback = isDisabled || isLoading ? null : onPressed;
    final child = isLoading
        ? SizedBox.square(
            dimension: 20,
            child: CircularProgressIndicator(
              color: isOutlined ? foreground : scheme.onSurfaceVariant,
              strokeWidth: 2,
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null && iconPosition == IconPosition.start) ...[
                icon!,
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (icon != null && iconPosition == IconPosition.end) ...[
                const SizedBox(width: 8),
                icon!,
              ],
            ],
          );

    return SizedBox(
      width: width,
      height: height,
      child: isOutlined
          ? OutlinedButton(
              onPressed: callback,
              style: OutlinedButton.styleFrom(
                foregroundColor: textColor ?? backgroundColor,
                side: backgroundColor == null
                    ? null
                    : BorderSide(color: backgroundColor!),
                shape: shape,
                textStyle: textStyle,
              ),
              child: child,
            )
          : FilledButton(
              onPressed: callback,
              style: FilledButton.styleFrom(
                backgroundColor: backgroundColor,
                foregroundColor: textColor,
                shape: shape,
                textStyle: textStyle,
              ),
              child: child,
            ),
    );
  }
}
