import 'package:flutter/material.dart';
import 'package:stylish/const/colors.dart';
import 'package:stylish/utils/fontstyle.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var dim = MediaQuery.of(context).size;
    final stylishColors = StylishColors();
    final fontStyle = StylishFontStyle();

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
                      Text(
                        "1",
                        style: fontStyle.montserratStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        "/3",
                        style: fontStyle.montserratStyle(
                          color: Color(stylishColors.secodaryColor),
                          fontSize: 18,
                          fontWeight: FontWeight.w600
                        ),
                      ),
                    ],
                  ),

                  Expanded(child: SizedBox()),
                  SizedBox(
                    child: Text(
                      "Skip",
                      style: fontStyle.montserratStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("assets/images/splash1.png", width: dim.width),
                  Padding(
                    padding: EdgeInsetsGeometry.all(10),
                    child: Column(
                      children: [
                        Text(
                          "Choose Products",
                          textAlign: TextAlign.center,
                          style: fontStyle.montserratStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 5),
                          child: Text(
                            "Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.",
                            textAlign: TextAlign.center,
                            style: fontStyle.montserratStyle(
                              fontSize: 14,
                              color: Color(stylishColors.secodaryColor),
                              letterSpacing: 1,
                              fontWeight: FontWeight.w600,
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
                  Text(
                    "Back",
                    style: fontStyle.montserratStyle(
                      color: Color(stylishColors.secodaryColor),
                      fontWeight: FontWeight.w600,
                      fontSize: 18,
                    ),
                  ),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 4,
                      children: [
                        Container(
                          width: 40,
                          height: 8,
                          decoration: BoxDecoration(
                            color: Color(stylishColors.blackColor),
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: Color(stylishColors.secodaryColor),
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: Color(stylishColors.secodaryColor),
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    "Next",
                    style: fontStyle.montserratStyle(
                      color: Color(stylishColors.primaryColor),
                      fontWeight: FontWeight.w600,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
