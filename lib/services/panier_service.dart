import 'package:flutter/foundation.dart';
import '../models/produit.dart';
import 'base_de_donnees.dart';

class PanierService extends ChangeNotifier {
  final Map<Produit, int> _articles = {};
  final List<String> _commandes = [];

  // Au démarrage, on relit les données sauvegardées
  PanierService() {
    final sauvegarde = boite.get('panier', defaultValue: {}) as Map;
    for (final produit in produits) {
      final quantite = sauvegarde[produit.nom];
      if (quantite != null) _articles[produit] = quantite as int;
    }
    final anciennes = boite.get('commandes', defaultValue: []) as List;
    _commandes.addAll(anciennes.cast<String>());
  }

  Map<Produit, int> get articles => Map.unmodifiable(_articles);
  List<String> get commandes => List.unmodifiable(_commandes);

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

  String confirmerCommande() {
    final numero =
        'MG-${(_commandes.length + 1).toString().padLeft(4, '0')}';
    _commandes.add('$numero : articles pour $total GNF');
    _articles.clear();
    _sauvegarder();
    return numero;
  }
}

final panier = PanierService();