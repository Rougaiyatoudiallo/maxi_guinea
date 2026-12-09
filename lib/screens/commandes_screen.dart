import 'package:flutter/material.dart';
import '../services/panier_service.dart';

class CommandesScreen extends StatelessWidget {
  const CommandesScreen({super.key});

  Future<void> _annuler(BuildContext context, String numero) async {
    final confirme = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Annuler la commande $numero ?'),
        content: const Text('Cette action ne peut pas être défaite.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Non'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Oui, annuler'),
          ),
        ],
      ),
    );
    if (confirme == true) panier.annulerCommande(numero);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes commandes'),
        backgroundColor: Colors.transparent,
      ),
      body: ListenableBuilder(
        listenable: panier,
        builder: (context, _) {
          final commandes = panier.commandes.reversed.toList();
          if (commandes.isEmpty) {
            return const Center(child: Text('Aucune commande'));
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              for (final c in commandes) _carte(context, c),
            ],
          );
        },
      ),
    );
  }

  Widget _carte(BuildContext context, Map<String, dynamic> c) {
    final montantFinal = c['montantFinal'];
    final nonPrepares = PanierService.lignesDe(c)
        .where((l) => l['prepare'] == false)
        .map((l) => l['nom'])
        .toList();

    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${c['numero']} • ${c['date']}',
                style: const TextStyle(fontWeight: FontWeight.bold)),
            Text('${c['articles']}'),
            Text(montantFinal == null
                ? 'Montant estimé : ${c['total']} GNF • ${c['paiement']}'
                : 'Montant final : $montantFinal GNF '
                    '(estimé : ${c['total']} GNF) • ${c['paiement']}'),
            if (c['etatPaiement'] != null) Text('${c['etatPaiement']}'),
            if (nonPrepares.isNotEmpty)
              Text('Non préparés (non facturés) : ${nonPrepares.join(', ')}',
                  style: const TextStyle(color: Colors.deepOrange)),
            Text('Réception : ${c['livraison']}'),
            const SizedBox(height: 4),
            Text(
              'Statut : ${c['statut']}',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: c['statut'] == 'Annulée'
                    ? Colors.red
                    : Colors.green[800],
              ),
            ),
            if (c['statut'] == 'En préparation')
              TextButton.icon(
                icon: const Icon(Icons.cancel, color: Colors.red),
                label: const Text('Annuler la commande',
                    style: TextStyle(color: Colors.red)),
                onPressed: () => _annuler(context, c['numero'] as String),
              ),
          ],
        ),
      ),
    );
  }
}