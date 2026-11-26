import 'package:flutter/material.dart';
import 'package:list_pass_func_lift_states_up/EXERCISE-2/ui/screens/temperature_screen.dart';

import 'ui/screens/welcome_screen.dart';
 
class TemperatureApp extends StatefulWidget {
  const TemperatureApp({super.key});

  @override
  State<TemperatureApp> createState() {
    return _TemperatureAppState();
  }
}

class _TemperatureAppState extends State<TemperatureApp> {
  
  bool isStart = false;
  void start() {
    setState(() {
      isStart = !isStart;
    });
  }

  @override
  Widget build(context) {

    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xff16C062),
                Color(0xff00BCDC),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: isStart?  TemperatureScreen() : WelcomeScreen(onPressed: start,) ,
        ),
      ),
    );
  }
}

void main() {
  runApp(const TemperatureApp());
}
