import 'package:flutter/material.dart';
import 'screens/bienvenue_screen.dart';
import 'screens/navigation_screen.dart';
import 'services/base_de_donnees.dart';
import 'services/compte_service.dart';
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
      builder: (context, child) => ColoredBox(
        color: const Color(0xFF12343B),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 430),
            child: child,
          ),
        ),
      ),
      // Client déjà connecté : accueil. Sinon : écran de bienvenue
      home: estConnecte ? const NavigationScreen() : const BienvenueScreen(),
    );
  }
}