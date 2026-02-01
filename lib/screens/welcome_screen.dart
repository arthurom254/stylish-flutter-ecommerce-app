import 'package:flutter/material.dart';
import 'package:stylish/const/colors.dart';
import 'package:stylish/utils/fontstyle.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dim = MediaQuery.of(context).size;
    final montserratFontStyle = StylishFontStyle();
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
                  stops: [0.00, 0.24],
                  colors: [
                    Color.fromARGB(5, 0, 0, 0),
                    Color.fromARGB(162, 0, 0, 0),
                  ],
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 37),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 12,
                  children: [
                    Text(
                      "You want Authentic, here you go!",
                      style: montserratFontStyle.montserratStyle(
                        fontSize: 34,
                        color: Colors.white,
                        letterSpacing: 1,
                        fontWeight: FontWeight.w600
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      "Find it here, buy it now!",
                      style: montserratFontStyle.montserratStyle(
                        color: Color(StylishColors().accentColor),
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        letterSpacing: 1,
                      ),
                    ),
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: Material(
                        color: Color(StylishColors().primaryColor),
                        borderRadius: BorderRadius.circular(4),
                        child: InkWell(
                          radius: 100,
                          onTap: () {},
                          child: Center(
                            child: Text(
                              "Get Started",
                              style: montserratFontStyle.montserratStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 23,
                                letterSpacing: 1,
                                color: Colors.white
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

