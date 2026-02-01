import 'package:flutter/material.dart';
import 'package:stylish/screens/welcome_screen.dart';
// import 'package:stylish/screens/auth_screen.dart';
// import 'package:stylish/screens/onboarding_screen.dart';
// import 'package:stylish/screens/splash_screen.dart';

void main() {
  runApp(const Stylish());
}

class Stylish extends StatelessWidget {
  const Stylish({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color(0xFFA8A8A9),
          brightness: Brightness.light,
          
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: WelcomeScreen(),
    );
  }
}
