
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppThemeConfig {
  AppThemeConfig._();

  static ThemeData get myTheme => ThemeData(
    useMaterial3: true,
    textTheme: GoogleFonts.interTextTheme(),
    colorScheme: ColorScheme.fromSeed(seedColor: Color(0xff5c77ce)) 
  );
}

extension Tema on BuildContext{

  Color get primary => Theme.of(this).colorScheme.primary;
  
}