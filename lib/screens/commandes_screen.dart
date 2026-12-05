import 'package:flutter/material.dart';
import '../services/panier_service.dart';

class CommandesScreen extends StatelessWidget {
  const CommandesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final commandes = panier.commandes;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes commandes'),
        backgroundColor: Colors.transparent,
      ),
      body: commandes.isEmpty
          ? const Center(child: Text('Aucune commande'))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                for (final commande in commandes)
                  Card(
                    color: Colors.white,
                    child: ListTile(
                      leading: const Icon(Icons.receipt_long),
                      title: Text(commande),
                    ),
                  ),
              ],
            ),
    );
  }
}