import 'package:flutter/material.dart';
import 'screens/bienvenue_screen.dart';
import 'theme/app_theme.dart';

void main() => runApp(const MaxiGuineaApp());

class MaxiGuineaApp extends StatelessWidget {
  const MaxiGuineaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Maxi Guinea',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: const BienvenueScreen(),
    );
  }
}