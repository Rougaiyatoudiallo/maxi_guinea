import 'package:flutter/material.dart';
import '../models/produit.dart';
import '../screens/details_screen.dart';
import '../services/panier_service.dart';
import 'bouton_favori.dart';

class CarteProduit extends StatelessWidget {
  final Produit produit;

  const CarteProduit({super.key, required this.produit});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: catalogue,
      builder: (context, child) {
        final dispo = produit.disponible;
        final alerte = catalogue.alerteActive(produit.nom);

        return Card(
          color: Colors.white,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => DetailsScreen(produit: produit)),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Column(
                    children: [
                      Expanded(
                        child: Center(
                          child: Opacity(
                            opacity: dispo ? 1 : 0.4,
                            child: Text(produit.emoji,
                                style: const TextStyle(fontSize: 56)),
                          ),
                        ),
                      ),
                      Text(produit.nom,
                          maxLines: 2,
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis),
                      Text('${produit.prix} GNF',
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      if (!dispo)
                        const Text('Indisponible',
                            style: TextStyle(
                                color: Colors.red,
                                fontWeight: FontWeight.bold))
                      else if (produit.enPromotion)
                        Text('${produit.ancienPrix} GNF',
                            style: const TextStyle(
                                color: Colors.red,
                                decoration: TextDecoration.lineThrough)),
                      if (dispo)
                        IconButton.filled(
                          icon: const Icon(Icons.add),
                          tooltip: 'Ajouter au panier',
                          onPressed: () {
                            panier.ajouter(produit, 1);
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(SnackBar(
                                  content: Text(
                                      '${produit.nom} ajouté au panier')));
                          },
                        )
                      else
                        TextButton(
                          onPressed: alerte
                              ? null
                              : () {
                                  catalogue.demanderAlerte(produit.nom);
                                  ScaffoldMessenger.of(context)
                                    ..hideCurrentSnackBar()
                                    ..showSnackBar(const SnackBar(
                                        content: Text(
                                            'Vous serez prévenu dès son retour')));
                                },
                          child: Text(
                              alerte ? 'Alerte activée' : 'Me prévenir'),
                        ),
                    ],
                  ),
                  Positioned(
                    top: -8,
                    right: -8,
                    child: BoutonFavori(produit: produit),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// Grille réutilisable
const grilleProduits = SliverGridDelegateWithMaxCrossAxisExtent(
  maxCrossAxisExtent: 180,
  childAspectRatio: 0.65,
);