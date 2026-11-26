import 'package:flutter/material.dart';
import 'package:list_pass_func_lift_states_up/EXERCISE-4/data/jokes.dart';
import 'package:list_pass_func_lift_states_up/EXERCISE-4/ui/jokes_menu.dart';

Color appColor = Colors.green[300] as Color;

void main() => runApp(MaterialApp(home: JokesMenu(jokes: jokes,)));
