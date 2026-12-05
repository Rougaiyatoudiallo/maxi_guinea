import 'package:flutter/foundation.dart';
import '../models/produit.dart';

class PanierService extends ChangeNotifier {
  // produit -> quantité (en mémoire)
  final Map<Produit, int> _articles = {};

  Map<Produit, int> get articles => Map.unmodifiable(_articles);

  int get total => _articles.entries
      .fold(0, (somme, e) => somme + e.key.prix * e.value);

  void ajouter(Produit produit, int quantite) {
    _articles[produit] = (_articles[produit] ?? 0) + quantite;
    notifyListeners();
  }

  void modifierQuantite(Produit produit, int quantite) {
    if (quantite < 1) return;
    _articles[produit] = quantite;
    notifyListeners();
  }

  void supprimer(Produit produit) {
    _articles.remove(produit);
    notifyListeners();
  }
}

// Un seul panier partagé par toute l'application
final panier = PanierService();