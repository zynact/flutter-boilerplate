import 'package:flutter/material.dart';
import '../../common/enums/icon_position.dart';
import 'primary_button.dart';

class ErrorButton extends StatelessWidget {
  const ErrorButton({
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
    return PrimaryButton(
      onPressed: onPressed,
      label: label,
      isLoading: isLoading,
      isDisabled: isDisabled,
      width: width,
      height: height,
      borderRadius: borderRadius,
      backgroundColor: backgroundColor ?? Theme.of(context).colorScheme.error,
      textColor:
          textColor ??
          (isOutlined
              ? backgroundColor ?? Theme.of(context).colorScheme.error
              : Theme.of(context).colorScheme.onError),
      textStyle: textStyle,
      isOutlined: isOutlined,
      icon: icon,
      iconPosition: iconPosition,
    );
  }
}
