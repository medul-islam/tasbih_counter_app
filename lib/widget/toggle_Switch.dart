import 'package:flutter/material.dart';

class CustomToggleSwitch extends  StatelessWidget {
  final bool isRunning;
  final VoidCallback onCounterTap;

  const CustomToggleSwitch({
    super.key,
    required this.isRunning,
    required this.onCounterTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      width: 120,
      height: 60,
      padding: EdgeInsets.all(6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40),
        color: isRunning ? Colors.purple : Colors.black54,
      ),
      child: AnimatedAlign(
        duration: Duration(milliseconds: 300),
        alignment:
        isRunning ? Alignment.centerRight : Alignment.centerLeft,
        child: GestureDetector(
          onTap: onCounterTap,   // 👈 এখানে change
          child: Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}