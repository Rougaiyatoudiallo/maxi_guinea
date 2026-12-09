import 'package:flutter/foundation.dart';
import '../models/produit.dart';
import 'base_de_donnees.dart';

class PanierService extends ChangeNotifier {
  final Map<Produit, int> _articles = {};
  final List<Map<String, dynamic>> _commandes = [];

  // Au démarrage, on relit les données sauvegardées
  PanierService() {
    final sauvegarde = boite.get('panier', defaultValue: {}) as Map;
    for (final produit in produits) {
      final quantite = sauvegarde[produit.nom];
      if (quantite != null) _articles[produit] = quantite as int;
    }
    final anciennes = boite.get('commandes', defaultValue: []) as List;
    for (final c in anciennes) {
      if (c is Map) _commandes.add(Map<String, dynamic>.from(c));
    }
  }

  Map<Produit, int> get articles => Map.unmodifiable(_articles);
  List<Map<String, dynamic>> get commandes => List.unmodifiable(_commandes);

  int get total => _articles.entries
      .fold(0, (somme, e) => somme + e.key.prix * e.value);

  // Les lignes (produit, quantité, prix) d'une commande
  static List<Map<String, dynamic>> lignesDe(Map<String, dynamic> commande) {
    final brut = (commande['lignes'] as List?) ?? [];
    return [for (final l in brut) Map<String, dynamic>.from(l as Map)];
  }

  void _sauvegarder() {
    boite.put('panier', {
      for (final e in _articles.entries) e.key.nom: e.value,
    });
    boite.put('commandes', _commandes);
    notifyListeners();
  }

  void ajouter(Produit produit, int quantite) {
    if (!produit.disponible) return;
    _articles[produit] = (_articles[produit] ?? 0) + quantite;
    _sauvegarder();
  }

  void modifierQuantite(Produit produit, int quantite) {
    if (quantite < 1) return;
    _articles[produit] = quantite;
    _sauvegarder();
  }

  void supprimer(Produit produit) {
    _articles.remove(produit);
    _sauvegarder();
  }

  // Enregistre la commande et vide le panier, retourne le numéro.
  // Si differe est vrai (carte, Orange Money), rien n'est débité maintenant :
  // le montant réel sera facturé après la préparation (modèle PC Express).
  String confirmerCommande({
    required String paiement,
    required int total,
    required String livraison,
    bool differe = false,
  }) {
    final numero =
        'MG-${(_commandes.length + 1).toString().padLeft(4, '0')}';
    final montantArticles = this.total;
    _commandes.add({
      'numero': numero,
      'total': total,
      'frais': total - montantArticles,
      'paiement': paiement,
      'differe': differe,
      'etatPaiement': differe
          ? 'Paiement réservé : débité après la préparation'
          : 'À payer à la réception',
      'montantFinal': null,
      'livraison': livraison,
      'statut': 'En préparation',
      'date': DateTime.now().toString().substring(0, 16),
      'articles': _articles.entries
          .map((e) => '${e.value} × ${e.key.nom}')
          .join(', '),
      'lignes': [
        for (final e in _articles.entries)
          <String, dynamic>{
            'nom': e.key.nom,
            'quantite': e.value,
            'prix': e.key.prix,
            'prepare': true,
          },
      ],
    });
    _articles.clear();
    _sauvegarder();
    return numero;
  }

  // Seule une commande « En préparation » peut être annulée
  void annulerCommande(String numero) {
    for (final c in _commandes) {
      if (c['numero'] == numero && c['statut'] == 'En préparation') {
        c['statut'] = 'Annulée';
        c['etatPaiement'] = 'Aucun débit';
      }
    }
    _sauvegarder();
  }

  // Après la préparation : on facture seulement les articles préparés
  void facturer(String numero, Set<String> nomsPrepares) {
    for (final c in _commandes) {
      if (c['numero'] != numero || c['statut'] != 'En préparation') continue;
      final lignes = lignesDe(c);
      var montant = c['total'] as int;
      if (lignes.isNotEmpty) {
        var somme = 0;
        for (final l in lignes) {
          final ok = nomsPrepares.contains(l['nom']);
          l['prepare'] = ok;
          if (ok) somme += (l['prix'] as int) * (l['quantite'] as int);
        }
        montant = somme + ((c['frais'] as int?) ?? 0);
        c['lignes'] = lignes;
      }
      c['montantFinal'] = montant;
      c['statut'] = 'Prête';
      c['etatPaiement'] = c['differe'] == true
          ? 'Payée : $montant GNF'
          : 'À payer à la réception : $montant GNF';
    }
    _sauvegarder();
  }
}

final panier = PanierService();