import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'connexion_screen.dart';
import 'navigation_screen.dart';

class BienvenueScreen extends StatelessWidget {
  const BienvenueScreen({super.key});

  void _ouvrir(BuildContext context, Widget ecran) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => ecran));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/images/logo.png', height: 160),
              const SizedBox(height: 24),
              const Text(
                'Bienvenue chez',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const Text(
                'Maxi Guinea',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.bleu,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Chaque famille mérite le meilleur, au meilleur prix.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () => _ouvrir(context, const NavigationScreen()),
                child: const Text('Commencer mes achats'),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => _ouvrir(context, const ConnexionScreen()),
                child: const Text('Se connecter'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}