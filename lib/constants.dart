import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const COLOR_BLACK = Colors.black;
const COLOR_ORANGE = Colors.deepOrange;
const COLOR_GREY = Color(0xff9E9E9E);
const COLOR_WHITE = Color(0xffFFA801);
const COLOR_GREEN = Color(0xff7BB655);

final TextTheme defaultText = TextTheme(
  displayLarge: GoogleFonts.nunito(
      fontWeight: FontWeight.bold, fontSize: 96),
  displayMedium: GoogleFonts.nunito(
      fontWeight: FontWeight.bold, fontSize: 60),
  displaySmall: GoogleFonts.nunito(
      fontWeight: FontWeight.bold, fontSize: 48),

  headlineLarge: GoogleFonts.nunito(
      fontWeight: FontWeight.bold, fontSize: 34),
  headlineMedium: GoogleFonts.nunito(
      fontWeight: FontWeight.bold, fontSize: 24),
  headlineSmall: GoogleFonts.nunito(
      fontWeight: FontWeight.bold, fontSize: 20),

  bodyLarge: GoogleFonts.nunito(
      fontSize: 16),

  bodyMedium: GoogleFonts.nunito(
      fontSize: 14),

  titleMedium: GoogleFonts.nunito(
      fontSize: 16),

  titleSmall: GoogleFonts.nunito(
      fontSize: 14),

  labelLarge: GoogleFonts.nunito(
      fontSize: 14),

  bodySmall: GoogleFonts.nunito(
      fontSize: 12),
);