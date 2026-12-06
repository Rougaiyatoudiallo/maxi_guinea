import 'package:flutter/material.dart';
import '../services/favoris_service.dart';
import '../widgets/carte_produit.dart';

class FavorisScreen extends StatelessWidget {
  const FavorisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes favoris'),
        backgroundColor: Colors.transparent,
      ),
      body: ListenableBuilder(
        listenable: favoris,
        builder: (context, child) {
          final liste = favoris.produitsFavoris;
          if (liste.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Aucun favori pour le moment.\n'
                  'Appuyez sur le cœur d\'un produit pour l\'ajouter.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }
          return GridView.builder(
            padding: const EdgeInsets.all(8),
            gridDelegate: grilleProduits,
            itemCount: liste.length,
            itemBuilder: (_, i) => CarteProduit(produit: liste[i]),
          );
        },
      ),
    );
  }
}