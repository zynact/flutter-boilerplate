import 'package:flutter/material.dart';

class PrimaryShimmer extends StatefulWidget {
  const PrimaryShimmer({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 1500),
    this.baseColor,
    this.highlightColor,
    this.enabled = true,
  });

  final Widget child;
  final Duration duration;
  final Color? baseColor;
  final Color? highlightColor;
  final bool enabled;

  @override
  State<PrimaryShimmer> createState() => _PrimaryShimmerState();
}

class _PrimaryShimmerState extends State<PrimaryShimmer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.duration,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updateAnimation();
  }

  @override
  void didUpdateWidget(covariant PrimaryShimmer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.duration != widget.duration ||
        oldWidget.enabled != widget.enabled) {
      _updateAnimation();
    }
  }

  void _updateAnimation() {
    _controller.duration = widget.duration;
    if (widget.enabled &&
        widget.duration > Duration.zero &&
        !MediaQuery.disableAnimationsOf(context)) {
      _controller.repeat();
    } else {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final animate =
        widget.enabled &&
        widget.duration > Duration.zero &&
        !MediaQuery.disableAnimationsOf(context);
    final base = widget.baseColor ?? scheme.surfaceContainerHighest;
    final highlight = widget.highlightColor ?? scheme.surfaceContainerLow;
    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (context, child) => ShaderMask(
        blendMode: BlendMode.srcIn,
        shaderCallback: (bounds) {
          if (!animate) {
            return LinearGradient(colors: [base, base]).createShader(bounds);
          }
          final position = _controller.value * 4 - 2;
          return LinearGradient(
            begin: Alignment(position - 1, 0),
            end: Alignment(position + 1, 0),
            colors: [base, highlight, base],
          ).createShader(bounds);
        },
        child: child,
      ),
    );
  }
}
