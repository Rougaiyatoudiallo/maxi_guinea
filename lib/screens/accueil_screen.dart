import 'package:flutter/material.dart';
import '../models/categorie.dart';
import '../theme/app_theme.dart';
import 'magasins_screen.dart';
import 'produits_screen.dart';

class AccueilScreen extends StatelessWidget {
  const AccueilScreen({super.key});

  void _ouvrir(BuildContext context, Widget ecran) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => ecran));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Maxi Guinea'),
        actions: [
          IconButton(
            icon: const Icon(Icons.store),
            tooltip: 'Nos magasins',
            onPressed: () => _ouvrir(context, const MagasinsScreen()),
          ),
        ],
        backgroundColor: Colors.transparent,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            readOnly: true,
            onTap: () => _ouvrir(context, const ProduitsScreen()),
            decoration: const InputDecoration(
              hintText: 'Rechercher un produit',
              prefixIcon: Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Nos catégories',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          GridView.extent(
            maxCrossAxisExtent: 160,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              for (final categorie in categories)
                Card(
                  color: Colors.white,
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => _ouvrir(
                      context,
                      ProduitsScreen(categorie: categorie.nom),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(child: Image.asset(categorie.image)),
                        const SizedBox(height: 8),
                        Text(categorie.nom, textAlign: TextAlign.center),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            color: Colors.white,
            child: ListTile(
              leading: const Icon(Icons.local_offer, color: AppTheme.bleu),
              title: const Text('Nos promotions'),
              subtitle: const Text('Découvrez les offres du moment'),
              onTap: () => _ouvrir(
                context,
                const ProduitsScreen(promotions: true),
              ),
            ),
          ),
        ],
      ),
    );
  }
}