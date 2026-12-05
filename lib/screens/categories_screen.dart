import 'package:flutter/material.dart';
import '../models/categorie.dart';
import '../theme/app_theme.dart';
import 'produits_screen.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  void _voirProduits(BuildContext context, String? categorie) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProduitsScreen(categorie: categorie),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nos catégories'),
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => _voirProduits(context, null),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: categories.length,
        itemBuilder: (context, i) {
          final categorie = categories[i];
          return Card(
            color: Colors.white,
            child: ListTile(
              leading: Icon(categorie.icone, color: AppTheme.bleu),
              title: Text(categorie.nom),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _voirProduits(context, categorie.nom),
            ),
          );
        },
      ),
    );
  }
}