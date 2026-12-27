import 'package:flutter/material.dart';

class AppTheme {
  static const Color gold = Color(0xFFFFD700);
  static const Color bg = Color(0xFF14082A);
  static const Color card = Color(0xFF2A1650);
  static const Color darkCard = Color(0xFF1A0B30);

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: bg,
    primaryColor: gold,
    appBarTheme: const AppBarTheme(
      backgroundColor: bg,
      elevation: 0,
      titleTextStyle: TextStyle(
        color: gold,
        fontWeight: FontWeight.bold,
        fontSize: 22,
      ),
      iconTheme: IconThemeData(color: Colors.white),
    ),
    cardTheme: CardTheme(
      color: card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      elevation: 4,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: gold,
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        textStyle: const TextStyle(fontWeight: FontWeight.bold),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: gold,
      foregroundColor: Colors.black,
    ),
    textTheme: const TextTheme(
      titleLarge: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      bodyMedium: TextStyle(color: Colors.white),
      bodySmall: TextStyle(color: Colors.white60),
    ),
  );

  // Card ka Premium Design - har jagah yahi lagega
  static BoxDecoration cardDesign = BoxDecoration(
    color: card,
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: gold.withOpacity(0.3)),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.3),
        blurRadius: 10,
        offset: const Offset(0, 4),
      ),
    ],
  );

  // Gold Button ka Premium Design
  static BoxDecoration goldButton = BoxDecoration(
    color: gold,
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: gold.withOpacity(0.4),
        blurRadius: 8,
        offset: const Offset(0, 3),
      ),
    ],
  );

  // Gol DP ka Premium Design
  static BoxDecoration goldCircle = BoxDecoration(
    shape: BoxShape.circle,
    border: Border.all(color: gold, width: 2),
    boxShadow: [
      BoxShadow(
        color: gold.withOpacity(0.3),
        blurRadius: 8,
        offset: const Offset(0, 2),
      ),
    ],
  );
}