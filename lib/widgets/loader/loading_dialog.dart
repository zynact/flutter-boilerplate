import 'package:flutter/material.dart';

import 'bouncing_dots.dart';

class LoadingDialog {
  LoadingDialog(this.context, this.message);
  final BuildContext context;
  final String message;
  late OverlayEntry _overlayEntry;
  bool _isShowing = false;

  void show() {
    if (_isShowing || !context.mounted) return;

    _overlayEntry = OverlayEntry(
      builder: (context) => _LoadingDialogWidget(message: message),
    );

    Overlay.of(context).insert(_overlayEntry);
    _isShowing = true;
  }

  void dismiss() {
    if (!_isShowing) return;

    _overlayEntry.remove();
    _overlayEntry.dispose();
    _isShowing = false;
  }
}

class _LoadingDialogWidget extends StatefulWidget {
  const _LoadingDialogWidget({required this.message});
  final String message;

  @override
  State<_LoadingDialogWidget> createState() => _LoadingDialogWidgetState();
}

class _LoadingDialogWidgetState extends State<_LoadingDialogWidget>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: theme.colorScheme.scrim.withValues(alpha: 0.54),
      child: Center(
        child: ScaleTransition(
          scale: _animation,
          child: Container(
            padding: const EdgeInsets.all(32),
            margin: const EdgeInsets.symmetric(horizontal: 40),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: theme.colorScheme.shadow.withValues(alpha: 0.2),
                  blurRadius: 20,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 60, child: BouncingDots()),
                const SizedBox(height: 24),
                Text(
                  widget.message,
                  style: theme.textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
