import 'package:flutter/material.dart';
import '../models/categorie.dart';
import '../models/produit.dart';
import '../services/magasin_service.dart';
import '../theme/app_theme.dart';
import '../widgets/carte_produit.dart';
import '../widgets/bandeau_nouveautes.dart';
import 'gestion_screen.dart';
import 'magasins_screen.dart';
import 'produits_screen.dart';

class AccueilScreen extends StatelessWidget {
  const AccueilScreen({super.key});

  void _ouvrir(BuildContext context, Widget ecran) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => ecran));
  }

  Widget _titre(String texte) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: Text(texte,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      );

  @override
  Widget build(BuildContext context) {
    final promos = produits.where((p) => p.enPromotion).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Maxi Guinea'),
        backgroundColor: AppTheme.bleu,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.inventory_2),
            tooltip: 'Gestion du catalogue',
            onPressed: () => ouvrirGestion(context),
          ),
        ],
      ),
      body: ListView(
        children: [
          Container(
            color: AppTheme.bleu,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: TextField(
              readOnly: true,
              onTap: () => _ouvrir(context, const ProduitsScreen()),
              decoration: const InputDecoration(
                hintText: 'Rechercher chez Maxi Guinea',
                prefixIcon: Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
          ),
          // Magasin choisi : un clic pour en changer
          ListenableBuilder(
            listenable: magasinChoisi,
            builder: (context, child) => ListTile(
              tileColor: Colors.white,
              leading: const Icon(Icons.location_on, color: AppTheme.bleu),
              title: Text(magasinChoisi.actuel.nom,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(
                  '${magasinChoisi.actuel.quartier} • ${magasinChoisi.actuel.heures}'),
              trailing: const Text('Changer'),
              onTap: () => _ouvrir(context, const MagasinsScreen()),
            ),
          ),
          Card(
            margin: const EdgeInsets.all(16),
            color: Colors.amber,
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: const Icon(Icons.local_offer, size: 40),
              title: const Text('Promotions de la semaine',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text('Voir toutes les offres'),
              onTap: () =>
                  _ouvrir(context, const ProduitsScreen(promotions: true)),
            ),
          ),
          const BandeauNouveautes(),
          _titre('Nos catégories'),
          Wrap(
            alignment: WrapAlignment.center,
            children: [
              for (final c in categories)
                SizedBox(
                  width: 110,
                  height: 130,
                  child: Card(
                    color: Colors.white,
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () => _ouvrir(
                          context, ProduitsScreen(categorie: c.nom)),
                      child: Padding(
                        padding: const EdgeInsets.all(6),
                        child: Column(
                          children: [
                            Expanded(child: Image.asset(c.image)),
                            Text(c.nom,
                                maxLines: 2,
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 12)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          _titre('En promotion'),
          GridView.builder(
            padding: const EdgeInsets.all(8),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: grilleProduits,
            itemCount: promos.length,
            itemBuilder: (_, i) => CarteProduit(produit: promos[i]),
          ),
        ],
      ),
    );
  }
}