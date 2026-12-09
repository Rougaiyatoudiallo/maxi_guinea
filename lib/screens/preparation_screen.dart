import 'package:flutter/material.dart';
import '../services/panier_service.dart';

// Écran de l'employé : prépare les commandes, « scanne » les articles
// puis facture le montant réel.
class PreparationScreen extends StatelessWidget {
  const PreparationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Commandes à préparer'),
        backgroundColor: Colors.transparent,
      ),
      body: ListenableBuilder(
        listenable: panier,
        builder: (context, child) {
          final aPreparer = panier.commandes
              .where((c) => c['statut'] == 'En préparation')
              .toList();
          if (aPreparer.isEmpty) {
            return const Center(child: Text('Aucune commande à préparer'));
          }
          return ListView(
            padding: const EdgeInsets.all(12),
            children: [
              for (final c in aPreparer)
                _CarteCommande(
                    key: ValueKey(c['numero']), commande: c),
            ],
          );
        },
      ),
    );
  }
}

class _CarteCommande extends StatefulWidget {
  final Map<String, dynamic> commande;

  const _CarteCommande({super.key, required this.commande});

  @override
  State<_CarteCommande> createState() => _CarteCommandeState();
}

class _CarteCommandeState extends State<_CarteCommande> {
  late final List<Map<String, dynamic>> _lignes;
  late final Set<String> _prepares;

  @override
  void initState() {
    super.initState();
    _lignes = PanierService.lignesDe(widget.commande);
    _prepares = {for (final l in _lignes) l['nom'] as String};
  }

  int get _frais => (widget.commande['frais'] as int?) ?? 0;

  int get _montant {
    if (_lignes.isEmpty) return widget.commande['total'] as int;
    var somme = 0;
    for (final l in _lignes) {
      if (_prepares.contains(l['nom'])) {
        somme += (l['prix'] as int) * (l['quantite'] as int);
      }
    }
    return somme + _frais;
  }

  void _facturer() {
    final numero = widget.commande['numero'] as String;
    panier.facturer(numero, _prepares);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Commande $numero facturée : $_montant GNF')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.commande;
    final peutFacturer = _lignes.isEmpty || _prepares.isNotEmpty;
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${c['numero']} • ${c['date']}',
                style: const TextStyle(fontWeight: FontWeight.bold)),
            Text('Réception : ${c['livraison']}'),
            Text('Paiement : ${c['paiement']}'),
            const Divider(),
            if (_lignes.isEmpty) Text('${c['articles']}'),
            for (final l in _lignes)
              CheckboxListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: Text('${l['quantite']} × ${l['nom']}'),
                subtitle: Text(
                    '${(l['prix'] as int) * (l['quantite'] as int)} GNF'),
                value: _prepares.contains(l['nom']),
                onChanged: (v) => setState(() {
                  if (v == true) {
                    _prepares.add(l['nom'] as String);
                  } else {
                    _prepares.remove(l['nom']);
                  }
                }),
              ),
            if (_frais > 0) Text('Frais de livraison : $_frais GNF'),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: peutFacturer ? _facturer : null,
                child: Text('Facturer $_montant GNF'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}