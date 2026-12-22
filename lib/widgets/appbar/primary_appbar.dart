import 'package:flutter/material.dart';

class PrimaryAppBar extends StatelessWidget implements PreferredSizeWidget {
  const PrimaryAppBar({
    super.key,
    this.titleText,
    this.title,
    this.leading,
    this.showBackButton = true,
    this.onBackTap,
    this.actions,
    this.bottom,
    this.centerTitle,
  }) : assert(titleText == null || title == null);

  final String? titleText;
  final Widget? title;
  final Widget? leading;
  final bool showBackButton;
  final VoidCallback? onBackTap;
  final List<Widget>? actions;
  final PreferredSizeWidget? bottom;
  final bool? centerTitle;

  @override
  Widget build(BuildContext context) => AppBar(
    title: title ?? (titleText == null ? null : Text(titleText!)),
    leading:
        leading ??
        (onBackTap == null ? null : BackButton(onPressed: onBackTap)),
    automaticallyImplyLeading: showBackButton,
    actions: actions,
    bottom: bottom,
    centerTitle: centerTitle,
  );

  @override
  Size get preferredSize =>
      Size.fromHeight(kToolbarHeight + (bottom?.preferredSize.height ?? 0));
}
