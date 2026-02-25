import 'package:flutter/material.dart';

class CustomToggle extends StatefulWidget {
  final Function(bool)? onChanged;

  const CustomToggle({super.key, this.onChanged});

  @override
  State<CustomToggle> createState() => _CustomToggleState();
}

class _CustomToggleState extends State<CustomToggle> {
  bool isOn = false;

  void toggle() {
    setState(() {
      isOn = !isOn;
    });

    widget.onChanged?.call(isOn); // value return করবে
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 170,
              height: 70,
              padding: const EdgeInsets.all(6),

              decoration: BoxDecoration(
                color: isOn ? Colors.green : Colors.deepPurple,
                borderRadius: BorderRadius.circular(40),
              ),

              child: Stack(
                children: [

                  /// ⚪ Sliding Circle
                  AnimatedAlign(
                    duration: const Duration(milliseconds: 300),
                    alignment:
                    isOn ? Alignment.centerRight : Alignment.centerLeft,

                    child: Container(
                      width: 58,
                      height: 58,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),

                  /// 🔥 Text inside switch
                  Center(
                    child: Text(
                      isOn ? "Stop" : "Start",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}