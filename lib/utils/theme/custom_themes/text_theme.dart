import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TTextTheme {
  TTextTheme._();

  static TextTheme lightTextTheme = TextTheme(
    // Display - Small
    displaySmall: GoogleFonts.lexend( fontSize: 9, fontWeight: FontWeight.w500, color: Colors.black),

    // Body - Small
    bodySmall: GoogleFonts.lexend(  fontSize: 11, fontWeight: FontWeight.w400, color: Colors.black),

    // Body - Medium
    bodyMedium: GoogleFonts.lexend( fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black),

    // Body - Large
    bodyLarge: GoogleFonts.lexend( fontSize: 17, fontWeight: FontWeight.w600, color: Colors.black),

    // Title - Small
    titleSmall: GoogleFonts.lexend( fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),

    // Title - Medium
    titleMedium: GoogleFonts.lexend( fontSize: 23, fontWeight: FontWeight.bold, color: Colors.black),

    // Title - Large
    titleLarge: GoogleFonts.lexend(  fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black),
  
  );

  static TextTheme darkTextTheme = TextTheme(
    // Display - Small
    displaySmall: GoogleFonts.lexend(  fontSize: 9, fontWeight: FontWeight.w500, color: Colors.white),

    // Body - Small
    bodySmall: GoogleFonts.lexend( fontSize: 11, fontWeight: FontWeight.w400, color: Colors.white),

    // Body - Medium
    bodyMedium: GoogleFonts.lexend( fontSize: 14, fontWeight: FontWeight.w500, color: Colors.white),

    // Body - Large
    bodyLarge: GoogleFonts.lexend( fontSize: 17, fontWeight: FontWeight.w600, color: Colors.white),

    // Title - Small
    titleSmall: GoogleFonts.lexend( fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),

    // Title - Medium
    titleMedium: GoogleFonts.lexend(fontSize: 23, fontWeight: FontWeight.bold, color: Colors.white),

    // Title - Large
    titleLarge: GoogleFonts.lexend(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
  );
}




