import 'package:flutter/material.dart';
import 'navigation_screen.dart';

class ConfirmationScreen extends StatelessWidget {
  final String numero;

  const ConfirmationScreen({super.key, required this.numero});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle, size: 100, color: Colors.white),
              const SizedBox(height: 16),
              const Text(
                'Paiement réussi, commande confirmée !',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text('Numéro de commande : $numero'),
              const SizedBox(height: 8),
              const Text('Vous pouvez l\'annuler depuis Profil → Mes commandes.',
                  textAlign: TextAlign.center),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () => Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const NavigationScreen()),
                  (route) => false,
                ),
                child: const Text("Retour à l'accueil"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}