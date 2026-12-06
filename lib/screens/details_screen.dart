import 'package:flutter/material.dart';
import '../models/produit.dart';
import '../services/panier_service.dart';
import '../widgets/bouton_favori.dart';

class DetailsScreen extends StatefulWidget {
  final Produit produit;

  const DetailsScreen({super.key, required this.produit});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  int _quantite = 1;

  void _ajouterAuPanier() {
    panier.ajouter(widget.produit, _quantite);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Produit ajouté au panier')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final produit = widget.produit;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Détails du produit'),
        backgroundColor: Colors.transparent,
        actions: [BoutonFavori(produit: widget.produit)],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ListenableBuilder(
          listenable: catalogue,
          builder: (context, child) {
            final dispo = produit.disponible;
            final alerte = catalogue.alerteActive(produit.nom);
            return Column(
              children: [
                Text(produit.emoji, style: const TextStyle(fontSize: 120)),
                const SizedBox(height: 16),
                Text(produit.nom,
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold)),
                Text('${produit.prix} GNF',
                    style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 12),
                Text(produit.description),
                const SizedBox(height: 24),
                if (dispo) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove),
                        onPressed: _quantite > 1
                            ? () => setState(() => _quantite--)
                            : null,
                      ),
                      Text('$_quantite', style: const TextStyle(fontSize: 20)),
                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () => setState(() => _quantite++),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: _ajouterAuPanier,
                    child: const Text('Ajouter au panier'),
                  ),
                ] else ...[
                  const Text('Produit actuellement indisponible',
                      style: TextStyle(
                          color: Colors.red, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  OutlinedButton(
                    onPressed: alerte
                        ? null
                        : () => catalogue.demanderAlerte(produit.nom),
                    child: Text(alerte
                        ? 'Alerte activée : vous serez prévenu'
                        : 'Me prévenir quand il sera disponible'),
                  ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}