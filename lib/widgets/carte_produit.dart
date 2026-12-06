import 'package:flutter/material.dart';
import '../models/produit.dart';
import '../screens/details_screen.dart';
import '../services/panier_service.dart';

class CarteProduit extends StatelessWidget {
  final Produit produit;

  const CarteProduit({super.key, required this.produit});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => DetailsScreen(produit: produit)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: Text(produit.emoji,
                      style: const TextStyle(fontSize: 56)),
                ),
              ),
              Text(produit.nom,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis),
              Text('${produit.prix} GNF',
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              if (produit.enPromotion)
                Text('${produit.ancienPrix} GNF',
                    style: const TextStyle(
                        color: Colors.red,
                        decoration: TextDecoration.lineThrough)),
              IconButton.filled(
                icon: const Icon(Icons.add),
                tooltip: 'Ajouter au panier',
                onPressed: () {
                  panier.ajouter(produit, 1);
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(SnackBar(
                        content: Text('${produit.nom} ajouté au panier')));
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Grille réutilisable
const grilleProduits = SliverGridDelegateWithMaxCrossAxisExtent(
  maxCrossAxisExtent: 180,
  childAspectRatio: 0.7,
);