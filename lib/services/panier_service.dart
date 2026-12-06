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

  // Enregistre la commande payée, vide le panier, retourne le numéro
  String confirmerCommande({
    required String paiement,
    required int total,
    required String livraison,
  }) {
    final numero =
        'MG-${(_commandes.length + 1).toString().padLeft(4, '0')}';
    _commandes.add({
      'numero': numero,
      'total': total,
      'paiement': paiement,
      'livraison': livraison,
      'statut': 'En préparation',
      'date': DateTime.now().toString().substring(0, 16),
      'articles': _articles.entries
          .map((e) => '${e.value} × ${e.key.nom}')
          .join(', '),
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
      }
    }
    _sauvegarder();
  }
}

final panier = PanierService();