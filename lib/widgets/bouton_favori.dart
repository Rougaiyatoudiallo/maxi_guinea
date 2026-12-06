import 'package:flutter/material.dart';
import '../models/produit.dart';
import '../services/favoris_service.dart';

class BoutonFavori extends StatelessWidget {
  final Produit produit;

  const BoutonFavori({super.key, required this.produit});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: favoris,
      builder: (context, child) {
        final actif = favoris.contient(produit.nom);
        return IconButton(
          tooltip: actif ? 'Retirer des favoris' : 'Ajouter aux favoris',
          icon: Icon(actif ? Icons.favorite : Icons.favorite_border,
              color: Colors.red),
          onPressed: () => favoris.basculer(produit.nom),
        );
      },
    );
  }
}