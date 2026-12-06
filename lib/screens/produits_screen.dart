import 'package:flutter/material.dart';
import '../models/produit.dart';
import '../widgets/carte_produit.dart';

class ProduitsScreen extends StatefulWidget {
  final String? categorie; // null = tous les produits
  final bool promotions;

  const ProduitsScreen({super.key, this.categorie, this.promotions = false});

  @override
  State<ProduitsScreen> createState() => _ProduitsScreenState();
}

class _ProduitsScreenState extends State<ProduitsScreen> {
  String _recherche = '';

  String _simplifier(String texte) => texte
      .toLowerCase()
      .replaceAll(RegExp('[éèêë]'), 'e')
      .replaceAll(RegExp('[àâ]'), 'a')
      .replaceAll('œ', 'oe');

  List<Produit> get _resultats {
    final mot = _simplifier(_recherche.trim());
    if (mot.isNotEmpty) {
      // Recherche dans tout le magasin : nom ou catégorie
      return produits
          .where((p) => _simplifier('${p.nom} ${p.categorie}').contains(mot))
          .toList();
    }
    return produits.where((p) {
      if (widget.promotions) return p.enPromotion;
      return widget.categorie == null || p.categorie == widget.categorie;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final resultats = _resultats;

    return Scaffold(
      appBar: AppBar(
        title: Text(
            widget.promotions ? 'Promotions' : widget.categorie ?? 'Recherche'),
        backgroundColor: Colors.transparent,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (texte) => setState(() => _recherche = texte),
              decoration: const InputDecoration(
                hintText: 'Rechercher dans tout le magasin',
                prefixIcon: Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
          ),
          Expanded(
            child: resultats.isEmpty
                ? const Center(child: Text('Aucun produit trouvé'))
                : GridView.builder(
                    padding: const EdgeInsets.all(8),
                    gridDelegate: grilleProduits,
                    itemCount: resultats.length,
                    itemBuilder: (_, i) => CarteProduit(produit: resultats[i]),
                  ),
          ),
        ],
      ),
    );
  }
}