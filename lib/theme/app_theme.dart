import 'package:flutter/material.dart';

class AppTheme {
  static const Color fond = Color(0xFF85C9C1);
  static const Color bleu = Color(0xFF2B22D0);

  static ThemeData get theme => ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: bleu),
        scaffoldBackgroundColor: fond,
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: bleu,
            foregroundColor: Colors.white,
            minimumSize: const Size.fromHeight(48),
          ),
        ),
      );
}
