import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SvgAnimation extends StatefulWidget {
  final String assetPath;
  final double width;
  final double height;
  final Duration duration;

  const SvgAnimation({
    super.key,
    required this.assetPath,
    this.width = 200,
    this.height = 15,
    this.duration = const Duration(seconds: 2),
  });

  @override
  State<SvgAnimation> createState() => _SvgFillAnimationState();
}

class _SvgFillAnimationState extends State<SvgAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.duration,
  )..forward();

  late final Animation<double> _animation = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeInOutQuart,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Center(
        child: FadeTransition(
          opacity: _animation,
          child: SizeTransition(
            sizeFactor: _animation,
            axis: Axis.horizontal,
            axisAlignment: 0.0, // يكبر من المنتصف للطرفين
            child: SvgPicture.asset(
              widget.assetPath,
              width: widget.width,
              height: widget.height,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}
