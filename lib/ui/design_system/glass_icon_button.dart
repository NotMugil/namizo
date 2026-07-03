import 'dart:ui';
import 'package:flutter/material.dart';

/// A reusable glassmorphic icon button with CircleBorder shape and custom blur/colors.
class GlassIconButton extends StatelessWidget {
  final Widget icon;
  final VoidCallback onTap;
  final double size;
  final double blur;
  final Color color;
  final OutlinedBorder? shape;

  const GlassIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.size = 44,
    this.blur = 9,
    this.color = const Color(0x26FFFFFF),
    this.shape = const CircleBorder(
      side: BorderSide(color: Color(0x33FFFFFF), width: 1),
    ),
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(size / 2),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Material(
          color: color,
          shape: shape,
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: SizedBox(
              width: size,
              height: size,
              child: Center(child: icon),
            ),
          ),
        ),
      ),
    );
  }
}
