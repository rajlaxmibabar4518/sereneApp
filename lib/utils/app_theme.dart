import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // 🌸 Colors
  static const Color rose = Color(0xFFE8637A);
  static const Color roseLight = Color(0xFFFDEEF1);
  static const Color roseMid = Color(0xFFF5B8C4);

  static const Color sage = Color(0xFF5A8A6B);
  static const Color sageLight = Color(0xFFEAF3EE);
  static const Color sageMid = Color(0xFFA8CDB5);

  static const Color lavender = Color(0xFF7B6EA8);
  static const Color lavLight = Color(0xFFF0EDF8);
  static const Color lavMid = Color(0xFFC4BAE0);

  static const Color peach = Color(0xFFE8956A);
  static const Color peachLight = Color(0xFFFEF3ED);
  static const Color peachMid = Color(0xFFF5C9AD); // ✅ FIXED

  static const Color sky = Color(0xFF4A90C4);
  static const Color skyLight = Color(0xFFEBF4FB);

  static const Color cream = Color(0xFFFEFAF7);
  static const Color white = Color(0xFFFFFFFF);

  static const Color textDark = Color(0xFF2D2A35);
  static const Color textMid = Color(0xFF6B6678);
  static const Color textLight = Color(0xFFA09AAD);

  static const Color border = Color(0xFFEDE8F2);
  static const Color shadow = Color(0x1A7B6EA8);

  // 🎨 Theme
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,

      colorScheme: ColorScheme.fromSeed(
        seedColor: rose,
        primary: rose,
        secondary: lavender,
        surface: white,
      ),

      scaffoldBackgroundColor: cream,

      fontFamily: GoogleFonts.dmSans().fontFamily,

      textTheme: TextTheme(
        displayLarge: GoogleFonts.playfairDisplay(
          fontSize: 32,
          fontWeight: FontWeight.w600,
          color: textDark,
        ),
        displaySmall: GoogleFonts.playfairDisplay(
          fontSize: 22,
          fontWeight: FontWeight.w500,
          color: textDark,
        ),
        bodyMedium: GoogleFonts.dmSans(
          fontSize: 14,
          color: textDark,
        ),
        bodySmall: GoogleFonts.dmSans(
          fontSize: 12,
          color: textMid,
        ),
        labelLarge: GoogleFonts.dmSans(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: textDark,
        ),
        labelSmall: GoogleFonts.dmSans(
          fontSize: 10,
          color: textLight,
        ),
      ),

      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: textDark),
        titleTextStyle: GoogleFonts.playfairDisplay(
          fontSize: 20,
          fontWeight: FontWeight.w500,
          color: textDark,
        ),
      ),

      // ✅ FIXED (Flutter 3.16+)
      cardTheme: CardThemeData(
        color: white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: border),
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: rose,
          foregroundColor: white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 14,
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: textMid,
          side: const BorderSide(color: border),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }

  // 🌈 Gradients
  static LinearGradient get roseGradient => const LinearGradient(
    colors: [rose, lavender],
  );

  static LinearGradient get creamGradient => const LinearGradient(
    colors: [roseLight, lavLight, sageLight],
  );

  // 🌫 Shadows
  static List<BoxShadow> get cardShadow => const [
    BoxShadow(
      color: shadow,
      blurRadius: 12,
      offset: Offset(0, 4),
    ),
  ];

  // 🔲 Radius
  static BorderRadius get cardRadius => BorderRadius.circular(20);
  static BorderRadius get buttonRadius => BorderRadius.circular(16); // ✅ FIXED
  static BorderRadius get chipRadius => BorderRadius.circular(12);
}