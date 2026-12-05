import 'package:flutter/foundation.dart';
import '../models/produit.dart';

class PanierService extends ChangeNotifier {
  // produit -> quantité (en mémoire)
  final Map<Produit, int> _articles = {};
  int _numeroCommande = 0;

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

  // Vide le panier et retourne le numéro de la commande
  String confirmerCommande() {
    _numeroCommande++;
    _articles.clear();
    notifyListeners();
    return 'MG-${_numeroCommande.toString().padLeft(4, '0')}';
  }
}

// Un seul panier partagé par toute l'application
final panier = PanierService();