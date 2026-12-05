import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'connexion_screen.dart';

class BienvenueScreen extends StatelessWidget {
  const BienvenueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.shopping_basket, size: 100, color: Colors.white),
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
                'Votre supermarché en ligne pour des produits frais, '
                'de qualité et à prix accessibles.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {}, // sera relié à l'étape 3
                child: const Text('Commencer mes achats'),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ConnexionScreen(),
                    ),
                  );
                },
                child: const Text('Se connecter'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}