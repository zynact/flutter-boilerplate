import 'package:flutter/material.dart';

class BouncingDots extends StatefulWidget {
  const BouncingDots({
    super.key,
    this.color,
    this.size = 10.0,
    this.numberOfDots = 3,
    this.duration = const Duration(milliseconds: 300),
  });
  final Color? color;
  final double size;
  final int numberOfDots;
  final Duration duration;

  @override
  State<BouncingDots> createState() => _BouncingDotsState();
}

class _BouncingDotsState extends State<BouncingDots>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();

    _controllers = List.generate(
      widget.numberOfDots,
      (i) => AnimationController(vsync: this, duration: widget.duration),
    );

    _animations = _controllers
        .map(
          (controller) => Tween(begin: 0.0, end: -8.0).animate(
            CurvedAnimation(parent: controller, curve: Curves.easeInOut),
          ),
        )
        .toList();

    _startAnimations();
  }

  Future<void> _startAnimations() async {
    if (context.mounted) {
      for (int i = 0; i < _controllers.length; i++) {
        await Future.delayed(
          Duration(milliseconds: i * (widget.duration.inMilliseconds ~/ 2)),
        );
        if (!mounted) return;
        _controllers[i].repeat(reverse: true);
      }
    }
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(widget.numberOfDots, (i) {
        return AnimatedBuilder(
          animation: _animations[i],
          builder: (_, _) => Transform.translate(
            offset: Offset(0, _animations[i].value),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: widget.size,
              height: widget.size,
              decoration: BoxDecoration(
                color: widget.color ?? Theme.of(context).colorScheme.primary,
                shape: BoxShape.circle,
              ),
            ),
          ),
        );
      }),
    );
  }
}
