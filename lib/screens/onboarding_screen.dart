import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stylish/const/colors.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size;
    TextStyle montserratStyle({
      Color contcolor = const Color(0xFF000000),
      double fontSize = 18,
      FontWeight fontWeight = FontWeight.w600,
      double letterSpacing = 0,
    }) {
      return GoogleFonts.montserrat(
        fontWeight: fontWeight,
        fontSize: fontSize,
        color: contcolor,
        letterSpacing: letterSpacing,
      );
    }

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsetsGeometry.symmetric(
                horizontal: 20,
                vertical: 5,
              ),
              child: Row(
                children: [
                  Row(
                    children: [
                      Text("1", style: montserratStyle()),
                      Text(
                        "/3",
                        style: montserratStyle(contcolor: Color(StylishColors().secodaryColor)),
                      ),
                    ],
                  ),

                  Expanded(child: SizedBox()),
                  SizedBox(child: Text("Skip", style: montserratStyle())),
                ],
              ),
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("assets/images/splash1.png", width: height.width),
                  Padding(
                    padding: EdgeInsetsGeometry.all(10),
                    child: Column(
                      children: [
                        Text(
                          "Choose Products",
                          textAlign: TextAlign.center,
                          style: montserratStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 5),
                          child: Text(
                            "Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.",
                            textAlign: TextAlign.center,
                            style: montserratStyle(
                              fontSize: 14,
                              contcolor: Color(0xFFA0A0A1),
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Text("Back", style: montserratStyle(contcolor: Color(StylishColors().secodaryColor))),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 4,
                      children: [                        
                        Container(
                          width: 40,
                          height: 8,
                          decoration: BoxDecoration(
                            color: Color(StylishColors().blackColor),
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: Color(StylishColors().secodaryColor),
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: Color(StylishColors().secodaryColor),
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text("Next", style: montserratStyle(contcolor: Color(StylishColors().primaryColor)),)
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
