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
              const Icon(Icons.verified_user, size: 100, color: Colors.white),
              const SizedBox(height: 16),
              const Text(
                'Commande confirmée !',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text('Numéro de commande : $numero'),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () => Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const NavigationScreen()),
                  (route) => route.isFirst,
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