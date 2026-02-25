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

  bool isOn = false;

  void startPressed(){
    setState(() {
      isOn = true;
    });
  }

  void stopPressed(){
    setState(() {
      isOn = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tasbih Counter App"),),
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

                          const SizedBox(height: 20),

                          /// Timer Image
                          Text("Timer"),

                           SizedBox(height: 30),

                          /// Title
                          Center(
                            child: Text(
                              "Tasbih Counter",
                              style: AppTextStyle.titleWhite30
                            ),
                          ),
                          SizedBox(height: 40),
                          Text("Counter Value"),
                          SizedBox(height: 30),
                          CustomToggle(
                            onChanged: (value) {
                              print("Switch is $value");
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
                              SoftButton(
                                onPressed: () {
                                  print("Refresh pressed");
                                },
                                child: Image.asset("assets/images/restart_icon.png"),
                              ),

                              SoftButton(
                                width: 110,
                                onPressed: () {
                                  print("Stop pressed");
                                },
                                child:Text(
                                  "Start",
                                  style: TextStyle(
                                    color: Colors.deepPurple,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),

                              SoftButton(
                                onPressed: () {
                                  print("Pause pressed");
                                },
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
                    padding: const EdgeInsets.symmetric(horizontal: 58.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          height: 155,
                          width: 100,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            image: const DecorationImage(
                              image: AssetImage("assets/images/theme_2.png"),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(24),
                              color: Color(0xFF000000).withOpacity(0.72),
                            ),
                          ),
                        ),
                        Container(
                          height: 155,
                          width: 100,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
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
                        ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      )
    );
  }


}