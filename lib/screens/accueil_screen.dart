import 'package:flutter/material.dart';
import '../models/categorie.dart';
import '../theme/app_theme.dart';

class AccueilScreen extends StatelessWidget {
  const AccueilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Maxi Guinea'),
        backgroundColor: Colors.transparent,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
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
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(categorie.icone, size: 40, color: AppTheme.bleu),
                      const SizedBox(height: 8),
                      Text(categorie.nom, textAlign: TextAlign.center),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          const Card(
            color: Colors.white,
            child: ListTile(
              leading: Icon(Icons.local_offer, color: AppTheme.bleu),
              title: Text('Nos promotions'),
              subtitle: Text('Découvrez les offres du moment'),
            ),
          ),
        ],
      ),
    );
  }
}