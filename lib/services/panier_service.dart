import 'package:flutter/foundation.dart';
import '../models/produit.dart';

class PanierService extends ChangeNotifier {
  // produit -> quantité (en mémoire)
  final Map<Produit, int> _articles = {};
  final List<String> _commandes = [];

  Map<Produit, int> get articles => Map.unmodifiable(_articles);
  List<String> get commandes => List.unmodifiable(_commandes);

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

  // Enregistre la commande, vide le panier et retourne le numéro
  String confirmerCommande() {
    final numero =
        'MG-${(_commandes.length + 1).toString().padLeft(4, '0')}';
    _commandes.add('$numero : articles pour $total GNF');
    _articles.clear();
    notifyListeners();
    return numero;
  }
}

// Un seul panier partagé par toute l'application
final panier = PanierService();