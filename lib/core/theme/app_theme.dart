import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

ThemeData appTheme() {
  const Color primaryGreen = Color.fromARGB(255, 5, 43, 3);

  return ThemeData(
    scaffoldBackgroundColor: Colors.white,
    primaryColor: const Color.fromARGB(185, 7, 142, 5),

    // ✅ APPBAR
    appBarTheme: AppBarTheme(
      backgroundColor: primaryGreen,
      elevation: 20,
      centerTitle: true,
      titleTextStyle: GoogleFonts.poppins(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: const Color.fromARGB(255, 255, 255, 255),
        letterSpacing: 1.2,
      ),
      iconTheme: const IconThemeData(color: Colors.white),
    ),

    // ✅ BOTTOM NAV
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: primaryGreen,
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.white70,
      type: BottomNavigationBarType.fixed,
      elevation: 20,
    ),

    textTheme: GoogleFonts.poppinsTextTheme(),
  );
}
