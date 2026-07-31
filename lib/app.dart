import 'package:flutter/material.dart';
import 'package:assignment_2/screens/home_screen.dart';

class assignment_2 extends StatelessWidget {
  const assignment_2({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeScreen(),
      title: "assignment_2",
      debugShowCheckedModeBanner: false,
    );
  }
}