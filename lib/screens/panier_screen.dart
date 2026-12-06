import 'package:flutter/material.dart';
import '../services/panier_service.dart';
import 'livraison_screen.dart';

class PanierScreen extends StatelessWidget {
  const PanierScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon panier'),
        backgroundColor: Colors.transparent,
      ),
      body: ListenableBuilder(
        listenable: panier,
        builder: (context, _) {
          final lignes = panier.articles.entries.toList();

          if (lignes.isEmpty) {
            return const Center(child: Text('Votre panier est vide'));
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              for (final ligne in lignes)
                Card(
                  color: Colors.white,
                  child: ListTile(
                    leading: Text(ligne.key.emoji, style: const TextStyle(fontSize: 32)),
                    title: Text(ligne.key.nom),
                    subtitle: Text('${ligne.key.prix} GNF'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove),
                          onPressed: () => panier.modifierQuantite(
                              ligne.key, ligne.value - 1),
                        ),
                        Text('${ligne.value}'),
                        IconButton(
                          icon: const Icon(Icons.add),
                          onPressed: () => panier.modifierQuantite(
                              ligne.key, ligne.value + 1),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => panier.supprimer(ligne.key),
                        ),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 16),
              Text(
                'Total : ${panier.total} GNF',
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LivraisonScreen()),
                ),
                child: const Text('Passer la commande'),
              ),
            ],
          );
        },
      ),
    );
  }
}