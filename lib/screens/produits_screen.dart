import 'package:flutter/material.dart';
import '../models/produit.dart';
import 'details_screen.dart';

class ProduitsScreen extends StatefulWidget {
  // null = tous les produits
  final String? categorie;

  const ProduitsScreen({super.key, this.categorie});

  @override
  State<ProduitsScreen> createState() => _ProduitsScreenState();
}

class _ProduitsScreenState extends State<ProduitsScreen> {
  String _recherche = '';

  @override
  Widget build(BuildContext context) {
    final resultats = produits.where((p) {
      final bonneCategorie =
          widget.categorie == null || p.categorie == widget.categorie;
      final bonNom = p.nom.toLowerCase().contains(_recherche.toLowerCase());
      return bonneCategorie && bonNom;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.categorie ?? 'Recherche'),
        backgroundColor: Colors.transparent,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (texte) => setState(() => _recherche = texte),
              decoration: const InputDecoration(
                hintText: 'Rechercher un produit',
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
                          leading: const Icon(Icons.shopping_bag),
                          title: Text(produit.nom),
                          subtitle: Text('${produit.prix} GNF'),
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