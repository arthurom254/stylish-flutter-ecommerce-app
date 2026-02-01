import 'package:flutter/material.dart';
import 'package:stylish/const/colors.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dim = MediaQuery.of(context).size;
    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/get-started.jpeg"),
                fit: BoxFit.cover,
              ),
            ),
            child: Center(child: Text("data")),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: dim.height / 2.5,
            child: Container(
              height: 20,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: AlignmentGeometry.topCenter,
                  end: AlignmentGeometry.bottomCenter,
                  stops:[0.00, 0.24],
                  colors: [
                    Color.fromARGB(162, 0, 0, 0),
                    Color.fromARGB(255, 0, 0, 0),
                  ],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [Text("data"), Text("data")],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
