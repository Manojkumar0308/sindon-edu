import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final double? height;
  final double? width;
  final Gradient? gradient;
  final Widget child;
  final VoidCallback? onTap;
  final double borderRadius;
  final Color? color;

  const CustomButton({
    super.key,
    this.height,
    this.width,
    this.gradient,
    required this.child,
    this.onTap,
    this.borderRadius = 12,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        height: height ?? 50,
        width: width ?? double.infinity,
        decoration: BoxDecoration(
          color: color,
          gradient: gradient,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        alignment: Alignment.center,
        child: child,
      ),
    );
  }
}
