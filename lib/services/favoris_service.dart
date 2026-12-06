import 'package:flutter/foundation.dart';
import '../models/produit.dart';
import 'base_de_donnees.dart';

// Garde la liste des produits favoris du client
class FavorisService extends ChangeNotifier {
  final Set<String> _noms =
      List<String>.from(boite.get('favoris', defaultValue: []) as List)
          .toSet();

  bool contient(String nom) => _noms.contains(nom);

  List<Produit> get produitsFavoris =>
      produits.where((p) => _noms.contains(p.nom)).toList();

  void basculer(String nom) {
    if (!_noms.remove(nom)) _noms.add(nom);
    boite.put('favoris', _noms.toList());
    notifyListeners();
  }
}

final favoris = FavorisService();