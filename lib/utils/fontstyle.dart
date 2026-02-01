import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StylishFontStyle {
  TextStyle montserratStyle({
    Color color = const Color(0xFF000000),
    double fontSize = 36,
    FontWeight fontWeight = FontWeight.bold,
    double letterSpacing = 0
  }) {
    return GoogleFonts.montserrat(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      letterSpacing: letterSpacing
      
    );
  }
}
