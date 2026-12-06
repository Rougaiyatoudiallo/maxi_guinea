import 'package:flutter/material.dart';

class AideScreen extends StatelessWidget {
  const AideScreen({super.key});

  static const _questions = {
    'Comment passer une commande ?':
        'Ajoutez des produits au panier, ouvrez l\'onglet Panier, choisissez '
            'la livraison ou le ramassage, puis payez.',
    'Quels modes de paiement sont proposés ?':
        'Carte, Orange Money, ou paiement à la livraison ou au magasin.',
    'Comment annuler une commande ?':
        'Ouvrez Profil, puis Mes commandes, et appuyez sur Annuler la '
            'commande. Seule une commande En préparation peut être annulée.',
    'Un produit est indisponible, que faire ?':
        'Appuyez sur Me prévenir : vous serez averti sur l\'accueil dès '
            'qu\'il est de nouveau disponible.',
    'Comment changer de magasin ?':
        'Sur l\'accueil, appuyez sur la barre du magasin, puis choisissez-en '
            'un autre. Le catalogue est le même partout.',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aide et assistance'),
        backgroundColor: Colors.transparent,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final q in _questions.entries)
            Card(
              color: Colors.white,
              child: ExpansionTile(
                title: Text(q.key),
                childrenPadding: const EdgeInsets.all(16),
                expandedAlignment: Alignment.centerLeft,
                children: [Text(q.value)],
              ),
            ),
          const Card(
            color: Colors.white,
            child: ListTile(
              leading: Icon(Icons.mail),
              title: Text('Nous contacter'),
              subtitle: Text('contact@maxiguinee.com'),
            ),
          ),
        ],
      ),
    );
  }
}