import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AnimationText extends StatelessWidget {
  const AnimationText({super.key, required this.assetpath});
  final String assetpath;
  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0.5, end: 1.0),
      duration: const Duration(milliseconds: 1500),
      curve: Curves.easeOutBack,
      builder: (context, scale, child) {
        return Transform.scale(scale: scale, child: child);
      },
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0.0, end: 1.0),
        duration: const Duration(milliseconds: 1200),
        curve: Curves.easeIn,
        builder: (context, opacity, child) {
          return Opacity(opacity: opacity, child: child);
        },
        child: Center(child: SvgPicture.asset(assetpath)),
      ),
    );
  }
}
