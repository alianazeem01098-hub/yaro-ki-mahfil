import 'package:flutter/material.dart';

class AppDesign {
  static const Color bg = Color(0xFF2A1052);
  static const Color bg2 = Color(0xFF3A1A5E);
  static const Color card = Color(0xFFFFFFFF);
  static const Color pink = Color(0xFFFF4D8D);
  static const Color gold = Color(0xFFFFC233);
  static const Color purple = Color(0xFF7B2FF7);

  static TextStyle title(double s) => TextStyle(fontSize: s, fontWeight: FontWeight.bold, color: Colors.white);
  static TextStyle normal(double s) => TextStyle(fontSize: s, color: Colors.white);
  static TextStyle small(double s) => TextStyle(fontSize: s, color: Colors.white70);

  static BoxDecoration cardBox() => BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16));
  static BoxDecoration darkCard() => BoxDecoration(color: Colors.white12, borderRadius: BorderRadius.circular(16));
}