import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tasbih_counter_app/tasbih_counter_page_ui.dart';


void main(){
  runApp( MyApp());
}
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Counter App",
      home: TasbihCounterPage(),
    );
  }
}

