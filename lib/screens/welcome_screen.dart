import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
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
            )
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
                      style: montserratStyle(),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      "Find it here, buy it now!",
                      style: montserratStyle(
                        color: Color(StylishColors().accentColor),
                        fontSize: 14,
                        fontWeight: FontWeight.w400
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
                          child: Center(child: Text("Get Started", style: montserratStyle(fontWeight: FontWeight.w600, fontSize: 23),)),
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

TextStyle montserratStyle({
  Color color = Colors.white,
  double letterSpacing = 1,
  double fontSize = 34,
  FontWeight fontWeight = FontWeight.w600,
}) {
  return GoogleFonts.montserrat(
    fontSize: fontSize,
    fontWeight: fontWeight,
    letterSpacing: letterSpacing,
    color: color,
  );
}
