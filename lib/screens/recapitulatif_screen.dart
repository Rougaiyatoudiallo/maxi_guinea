import 'package:flutter/material.dart';
import '../models/livraison.dart';
import '../services/panier_service.dart';
import 'paiement_screen.dart';

class RecapitulatifScreen extends StatelessWidget {
  final Livraison livraison;

  const RecapitulatifScreen({super.key, required this.livraison});

  int get _frais => livraison.ramassage ? 0 : 10000; // frais fictifs

  @override
  Widget build(BuildContext context) {
    final l = livraison;
    final total = panier.total + _frais;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Récapitulatif'),
        backgroundColor: Colors.transparent,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final ligne in panier.articles.entries)
            Card(
              color: Colors.white,
              child: ListTile(
                leading:
                    Text(ligne.key.emoji, style: const TextStyle(fontSize: 30)),
                title: Text(ligne.key.nom),
                subtitle: Text('Quantité : ${ligne.value}'),
                trailing: Text('${ligne.key.prix * ligne.value} GNF'),
              ),
            ),
          Card(
            color: Colors.white,
            child: ListTile(
              title: Text('${l.nom} - ${l.telephone}'),
              subtitle: Text('${l.adresse}, ${l.ville}\n${l.date}'),
            ),
          ),
          const SizedBox(height: 12),
          Text('Sous-total : ${panier.total} GNF'),
          Text('Frais de livraison : $_frais GNF'),
          Text(
            'Total : $total GNF',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    PaiementScreen(livraison: livraison, total: total),
              ),
            ),
            child: const Text('Passer au paiement'),
          ),
        ],
      ),
    );
  }
}