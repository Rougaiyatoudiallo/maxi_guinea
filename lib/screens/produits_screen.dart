import 'package:flutter/material.dart';
import '../models/categorie.dart';
import '../models/produit.dart';
import 'details_screen.dart';

class ProduitsScreen extends StatefulWidget {
  final String? categorie; // null = tous les produits
  final bool promotions;

  const ProduitsScreen({super.key, this.categorie, this.promotions = false});

  @override
  State<ProduitsScreen> createState() => _ProduitsScreenState();
}

class _ProduitsScreenState extends State<ProduitsScreen> {
  String _recherche = '';

  // Ignore les majuscules et les accents
  String _simplifier(String texte) => texte
      .toLowerCase()
      .replaceAll(RegExp('[éèêë]'), 'e')
      .replaceAll(RegExp('[àâ]'), 'a')
      .replaceAll('œ', 'oe');

  List<Produit> get _resultats {
    // Quand on tape, on cherche dans tout le magasin
    if (_recherche.trim().isNotEmpty) {
      final mot = _simplifier(_recherche.trim());
      return produits.where((p) => _simplifier(p.nom).contains(mot)).toList();
    }
    return produits.where((p) {
      if (widget.promotions) return p.enPromotion;
      return widget.categorie == null || p.categorie == widget.categorie;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final resultats = _resultats;
    final titre =
        widget.promotions ? 'Promotions' : widget.categorie ?? 'Recherche';

    return Scaffold(
      appBar: AppBar(
        title: Text(titre),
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
                : ListView.builder(
                    itemCount: resultats.length,
                    itemBuilder: (context, i) {
                      final produit = resultats[i];
                      return Card(
                        color: Colors.white,
                        child: ListTile(
                          leading: Image.asset(imageCategorie(produit.categorie), width: 48),
                          title: Text(produit.nom),
                          subtitle: Text(produit.enPromotion
                              ? '${produit.prix} GNF (avant ${produit.ancienPrix} GNF)'
                              : '${produit.prix} GNF'),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DetailsScreen(produit: produit),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}