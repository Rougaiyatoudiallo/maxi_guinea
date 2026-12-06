import 'package:flutter/material.dart';
import 'screens/bienvenue_screen.dart';
import 'services/base_de_donnees.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ouvrirBase();
  runApp(const MaxiGuineaApp());
}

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