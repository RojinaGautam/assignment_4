import 'package:assignment_4/views/dashboard_screen_view.dart';
import 'package:assignment_4/views/employee_screen_view.dart';
import 'package:assignment_4/views/grid_screen_view.dart';
import 'package:flutter/material.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:DashboardScreen() ,
    );

  }
}
