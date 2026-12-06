import 'package:flutter/material.dart';
import '../models/livraison.dart';
import '../services/panier_service.dart';
import 'confirmation_screen.dart';

class RecapitulatifScreen extends StatefulWidget {
  final Livraison livraison;

  const RecapitulatifScreen({super.key, required this.livraison});

  @override
  State<RecapitulatifScreen> createState() => _RecapitulatifScreenState();
}

class _RecapitulatifScreenState extends State<RecapitulatifScreen> {
  int get _frais => widget.livraison.ramassage ? 0 : 10000; // frais fictifs
  String _paiement = 'livraison';

  void _confirmer() {
    final numero = panier.confirmerCommande();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => ConfirmationScreen(numero: numero)),
      (route) => route.isFirst,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = widget.livraison;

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
            'Total : ${panier.total + _frais} GNF',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          const Text('Mode de paiement'),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'livraison', label: Text('À la livraison')),
              ButtonSegment(value: 'mobile', label: Text('Mobile')),
            ],
            selected: {_paiement},
            onSelectionChanged: (choix) =>
                setState(() => _paiement = choix.first),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _confirmer,
            child: const Text('Confirmer la commande'),
          ),
        ],
      ),
    );
  }
}