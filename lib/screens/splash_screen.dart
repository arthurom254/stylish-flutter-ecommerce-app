import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stylish/const/colors.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/starvix-star.png", height: 100,), 
            Flexible(
              child: Text("Stylish", style: GoogleFonts.libreCaslonText(
                color: Color(StylishColors().primaryColor),
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ), textAlign: TextAlign.center,),
            )
            ],
        ),
      ),
    );
  }
}
