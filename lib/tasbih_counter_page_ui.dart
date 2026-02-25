import 'dart:async';

import 'package:flutter/material.dart';
import 'package:tasbih_counter_app/widget/switch_widgets.dart';
import 'package:tasbih_counter_app/widget/toggle_Switch.dart';

import 'const/app_text_style.dart';

class TasbihCounterPage extends StatefulWidget {

  @override
  State<StatefulWidget> createState() {

    return TasbihCounterPageUI();
  }

}

class TasbihCounterPageUI extends State<TasbihCounterPage>{

  int counterNumber = 0;
  int seconds = 0;
  bool isRunning = false;
  Timer? timer;

  void toggleSwitch() {
    setState(() {
      isRunning = !isRunning;
    });

    if (isRunning) {
      startFunction();
    } else {
      pauseFunction();
    }
  }
  ///start function
  void startFunction() {
    timer = Timer.periodic(Duration(seconds: 1), (t) {
      setState(() {
        seconds++;
      });
    });
  }
  /// Pause Function
  void pauseFunction() {
    timer?.cancel();

    setState(() {
      isRunning = false;
    });
  }
  ///reset function

  void resetFunction() {
    timer?.cancel();

    setState(() {
      isRunning = false;
      counterNumber = 0;
      seconds = 0;
    });
  }

  String formatTime(int totalSeconds) {
    int hours = totalSeconds ~/ 3600;
    int minutes = (totalSeconds % 3600) ~/ 60;
    int seconds = totalSeconds % 60;

    return "$hours:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(actions: [

      ],),
      body: Container(
        child: Center(
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [

                  /// 🔹 Tasbih Card
                  Container(
                    height: 450,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      image: const DecorationImage(
                        image: AssetImage("assets/images/theme_3.png"),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        color: Color(0xFF764CA5).withOpacity(0.85),
                      ),
                      child: Column(
                        children: [

                          const SizedBox(height: 20),

                          /// Arabic Text
                          Center(
                            child: Text(
                              "الله أكبر",
                              style: AppTextStyle.titleWhite20,
                            ),
                          ),

                          SizedBox(height: 20),

                          /// Timer Image
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.8),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              formatTime(seconds),
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.purple,
                              ),
                            ),
                          ),

                           SizedBox(height: 20),

                          /// Title
                          Center(
                            child: Text(
                              "Tasbih Counter",
                              style: AppTextStyle.titleWhite30
                            ),
                          ),
                          SizedBox(height: 40),

                          Text(counterNumber.toString()),

                          SizedBox(height: 30),

                          /// Toggle Switch
                          CustomToggleSwitch(
                            isRunning: isRunning,
                            onCounterTap: () {
                              if (!isRunning) return;

                              setState(() {
                                counterNumber++;
                              });
                            },
                          ),

                          SizedBox(height: 40),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: Color(0xFFF5F5F5).withOpacity(0.9)
                                ),
                              ),

                              ///reset button
                              SoftButton(
                                onPressed: resetFunction,
                                child: Image.asset("assets/images/restart_icon.png"),
                              ),

                              ///start function

                              SoftButton(
                                onPressed:(){
                                  if(isRunning) return;

                                  setState(() {
                                    isRunning = true;
                                  });

                                  startFunction();
                                },
                                child: Text("Start"),
                              ),

                              /// Pause Function

                              SoftButton(
                                onPressed: pauseFunction,
                                child: Image.asset("assets/images/pause_button_icon.png"),
                              ),
                            ],

                          )

                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 25),

                  /// 🔹 Add Theme Title
                  Container(
                    alignment: Alignment.centerLeft,
                    child:  Text(
                      "Add Theme",
                      style: AppTextStyle.titleBlack16
                    ),
                  ),

                  SizedBox(height: 25),

                  /// 🔹 Theme List
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            height:155,
                            margin: EdgeInsets.symmetric(horizontal: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              image: const DecorationImage(
                                image: AssetImage("assets/images/theme_2.png"),
                                fit: BoxFit.cover,
                              ),
                            ),
                            foregroundDecoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.black.withOpacity(0.72),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            height: 155,
                            margin: EdgeInsets.symmetric(horizontal: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              image: const DecorationImage(
                                image: AssetImage("assets/images/theme_3.png"),
                                fit: BoxFit.cover,
                              ),
                            ),
                            foregroundDecoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: Color(0xFF183282).withOpacity(0.72),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }


}