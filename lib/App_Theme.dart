import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'utils/SizeConfig.dart';

class AppTheme {
  AppTheme._();

  /* ---------------------------------------------------- */
  /*                    LIGHT COLORS                      */
  /* ---------------------------------------------------- */

  static const Color _lightPrimary = Colors.white;
  static const Color _lightOnPrimary = Colors.black;
  static const Color _lightSecondary = Colors.purple;
  static const Color _lightDivider = Colors.black12;
  static const Color _lightCard = Colors.white;
  static const Color _lightShadow = Colors.black26;
  static const Color _lightAppBarText = Colors.white;

  /* ---------------------------------------------------- */
  /*                    DARK COLORS                       */
  /* ---------------------------------------------------- */

  static const Color _darkPrimary = Colors.black;
  static const Color _darkOnPrimary = Colors.white;
  static const Color _darkSecondary = Colors.red;
  static const Color _darkDivider = Colors.white24;
  static const Color _darkCard = Colors.grey;
  static const Color _darkShadow = Colors.white24;

  /* ---------------------------------------------------- */
  /*                    TEXT THEMES                       */
  /* ---------------------------------------------------- */

  static final TextTheme lightTextTheme = TextTheme(
    displayLarge: GoogleFonts.oswald(
      fontSize: 2.8 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.bold,
      color: _lightOnPrimary,
    ),
    displayMedium: GoogleFonts.oswald(
      fontSize: 2.4 * SizeConfig.textMultiplier,
      color: _lightOnPrimary,
    ),
    displaySmall: GoogleFonts.oswald(
      fontSize: 2.1 * SizeConfig.textMultiplier,
      color: _lightOnPrimary,
    ),

    headlineLarge: GoogleFonts.ptSans(
      fontSize: 2.0 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.w600,
      color: _lightOnPrimary,
    ),
    headlineMedium: GoogleFonts.ptSans(
      fontSize: 1.8 * SizeConfig.textMultiplier,
      color: _lightOnPrimary,
    ),
    headlineSmall: GoogleFonts.ptSans(
      fontSize: 1.6 * SizeConfig.textMultiplier,
      color: _lightOnPrimary,
    ),

    titleLarge: GoogleFonts.ptSans(
      fontSize: 1.7 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.w600,
      color: _lightOnPrimary,
    ),
    titleMedium: GoogleFonts.ptSans(
      fontSize: 1.5 * SizeConfig.textMultiplier,
      color: _lightOnPrimary,
    ),
    titleSmall: GoogleFonts.ptSans(
      fontSize: 1.3 * SizeConfig.textMultiplier,
      color: _lightOnPrimary,
    ),

    bodyLarge: GoogleFonts.ptSans(
      fontSize: 1.4 * SizeConfig.textMultiplier,
      color: _lightOnPrimary,
    ),
    bodyMedium: GoogleFonts.ptSans(
      fontSize: 1.25 * SizeConfig.textMultiplier,
      color: _lightOnPrimary,
    ),
    bodySmall: GoogleFonts.ptSans(
      fontSize: 1.1 * SizeConfig.textMultiplier,
      color: _lightOnPrimary,
    ),

    labelLarge: GoogleFonts.ptSans(
      fontSize: 1.2 * SizeConfig.textMultiplier,
      fontWeight: FontWeight.w600,
      color: Colors.white,
    ),
    labelMedium: GoogleFonts.ptSans(),
    labelSmall: GoogleFonts.ptSans(),
  );

  static final TextTheme darkTextTheme =
      lightTextTheme.apply(bodyColor: _darkOnPrimary, displayColor: _darkOnPrimary);

  /* ---------------------------------------------------- */
  /*                    APP BAR                           */
  /* ---------------------------------------------------- */

  static final AppBarTheme lightAppBarTheme = AppBarTheme(
    backgroundColor: _lightSecondary,
    elevation: 4,
    centerTitle: true,
    titleTextStyle: GoogleFonts.lobster(
      fontSize: 22,
      color: _lightAppBarText,
    ),
    iconTheme: const IconThemeData(color: Colors.white),
  );

  static final AppBarTheme darkAppBarTheme = AppBarTheme(
    backgroundColor: _darkSecondary,
    elevation: 4,
    centerTitle: true,
    titleTextStyle: GoogleFonts.lobster(
      fontSize: 22,
      color: _darkOnPrimary,
    ),
    iconTheme: const IconThemeData(color: Colors.white),
  );

  /* ---------------------------------------------------- */
  /*                    CARD THEME                        */
  /* ---------------------------------------------------- */

  static final CardThemeData lightCardTheme = CardThemeData(
    color: _lightCard,
    elevation: 4,
    shadowColor: _lightShadow,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    ),
    margin: const EdgeInsets.all(8),
  );

  static final CardThemeData darkCardTheme = lightCardTheme.copyWith(
    color: _darkCard,
    shadowColor: _darkShadow,
  );

  /* ---------------------------------------------------- */
  /*                    BUTTON THEME                      */
  /* ---------------------------------------------------- */

  static final ElevatedButtonThemeData lightElevatedButtonTheme =
      ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.yellow,
      foregroundColor: Colors.black,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      textStyle: GoogleFonts.ptSans(
        fontSize: 1.3 * SizeConfig.textMultiplier,
        fontWeight: FontWeight.w600,
      ),
    ),
  );

  static final ElevatedButtonThemeData darkElevatedButtonTheme =
      ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.red,
      foregroundColor: Colors.white,
    ),
  );

  /* ---------------------------------------------------- */
  /*                    THEMES                            */
  /* ---------------------------------------------------- */

  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: _lightPrimary,
    dividerColor: _lightDivider,
    textTheme: lightTextTheme,
    appBarTheme: lightAppBarTheme,
    cardTheme: lightCardTheme,
    elevatedButtonTheme: lightElevatedButtonTheme,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _lightSecondary,
      brightness: Brightness.light,
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: _darkPrimary,
    dividerColor: _darkDivider,
    textTheme: darkTextTheme,
    appBarTheme: darkAppBarTheme,
    cardTheme: darkCardTheme,
    elevatedButtonTheme: darkElevatedButtonTheme,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _darkSecondary,
      brightness: Brightness.dark,
    ),
  );

  /* ---------------------------------------------------- */
  static Color hexToColor(String code) {
    return Color(int.parse(code.substring(1, 7), radix: 16) + 0xFF000000);
  }
}
