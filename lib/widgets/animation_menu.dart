import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';

class AnimatedMenuItem extends StatelessWidget {
  final int index;
  final int totalItems;
  final Widget child;
  final AnimationController controller;

  const AnimatedMenuItem({
    super.key,
    required this.index,
    required this.totalItems,
    required this.child,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final double step = 1.0 / (totalItems + 1);
    final double start = step * index;
    final double end = (start + 0.5).clamp(0.0, 1.0);

    final Animation<double> fadeAnimation = CurvedAnimation(
      parent: controller,
      curve: Interval(start, end, curve: Curves.easeInOut),
    );

    final Animation<double> slideAnimation = CurvedAnimation(
      parent: controller,
      curve: Interval(start, end, curve: Curves.fastOutSlowIn),
    );

    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return Opacity(
          opacity: fadeAnimation.value,
          child: Transform.translate(
            offset: Offset(
              0,
              20 * (1 - slideAnimation.value), // smooth top → bottom
            ),
            child: child,
          ),
        );
      },
    );
  }
}

class ScrollFadeIn extends StatefulWidget {
  final Widget child;
  final double offset;
  final Duration duration;

  const ScrollFadeIn({
    super.key,
    required this.child,
    this.offset = 20,
    this.duration = const Duration(milliseconds: 600),
  });

  @override
  State<ScrollFadeIn> createState() => _ScrollFadeInState();
}

class _ScrollFadeInState extends State<ScrollFadeIn>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fade;
  late Animation<double> _slide;
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);

    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);

    _slide = CurvedAnimation(parent: _controller, curve: Curves.fastOutSlowIn);
  }

  void _onVisibilityChanged(VisibilityInfo info) {
    if (!_visible && info.visibleFraction > 0.2) {
      _visible = true;
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: UniqueKey(),
      onVisibilityChanged: _onVisibilityChanged,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (_, __) {
          return Opacity(
            opacity: _fade.value,
            child: Transform.translate(
              offset: Offset(0, widget.offset * (1 - _slide.value)),
              child: widget.child,
            ),
          );
        },
      ),
    );
  }
}

class FadeIn extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final Duration delay;
  final Curve curve;

  const FadeIn({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 1600),
    this.delay = Duration.zero,
    this.curve = Curves.easeInOut,
  });

  @override
  State<FadeIn> createState() => _FadeInState();
}

class _FadeInState extends State<FadeIn> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: widget.duration);

    _fade = CurvedAnimation(parent: _controller, curve: widget.curve);

    if (widget.delay == Duration.zero) {
      _controller.forward();
    } else {
      Future.delayed(widget.delay, () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(opacity: _fade, child: widget.child);
  }
}
