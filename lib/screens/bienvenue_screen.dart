import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'connexion_screen.dart';
import 'inscription_screen.dart';
import 'navigation_screen.dart';

class BienvenueScreen extends StatelessWidget {
  const BienvenueScreen({super.key});

  void _ouvrir(BuildContext context, Widget ecran) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => ecran));
  }

  // Un emoji de décoration placé à une position précise
  Widget _decor(String emoji, {double? haut, double? bas, double? gauche, double? droite}) {
    return Positioned(
      top: haut,
      bottom: bas,
      left: gauche,
      right: droite,
      child: Text(emoji, style: const TextStyle(fontSize: 72)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppTheme.fond, Color(0xFF2E8B84)],
          ),
        ),
        child: Stack(
          children: [
            _decor('\u{1F34E}', haut: 20, gauche: -10),
            _decor('\u{1F966}', haut: 60, droite: -10),
            _decor('\u{1F34C}', bas: 20, gauche: 0),
            _decor('\u{1F955}', bas: 30, droite: 0),
            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(32),
                        child: Image.asset('assets/images/logo.png', height: 160),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Bienvenue chez Maxi Guinea',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Chaque famille mérite le meilleur, au meilleur prix.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                      const SizedBox(height: 32),
                      ElevatedButton(
                        onPressed: () =>
                            _ouvrir(context, const NavigationScreen()),
                        child: const Text('Commencer mes achats'),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Colors.white,
                          minimumSize: const Size.fromHeight(48),
                        ),
                        onPressed: () =>
                            _ouvrir(context, const ConnexionScreen()),
                        child: const Text('Se connecter'),
                      ),
                      const SizedBox(height: 12),
                      TextButton(
                        style: TextButton.styleFrom(
                            foregroundColor: Colors.white),
                        onPressed: () =>
                            _ouvrir(context, const InscriptionScreen()),
                        child: const Text('Nouveau client ? Créer un compte'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}