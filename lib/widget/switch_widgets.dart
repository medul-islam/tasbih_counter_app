import 'package:flutter/material.dart';

class SoftButton extends StatelessWidget {
  final Widget child;
  final VoidCallback onPressed;
  final double width;
  final double height;

  const SoftButton({
    super.key,
    required this.child,
    required this.onPressed,
    this.width = 90,
    this.height = 50,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,

      child: Container(
        width: width,
        height: height,
        alignment: Alignment.center,

        decoration: BoxDecoration(
          color: const Color(0xFFE9E6F2),
          borderRadius: BorderRadius.circular(14),

        ),

        child: child,
      ),
    );
  }
}