import 'package:flutter/foundation.dart';
import '../models/produit.dart';
import 'base_de_donnees.dart';

List<String> _lire(String cle) =>
    List<String>.from(boite.get(cle, defaultValue: []) as List);

// Gère le catalogue : produits ajoutés, supprimés, disponibilité, alertes
class CatalogueService extends ChangeNotifier {
  List<Produit> _tous = [];
  final List<Map<String, dynamic>> _ajoutes = [];
  Set<String> _indisponibles = {};
  Set<String> _supprimes = {};
  Set<String> _alertes = {};
  List<String> _messages = [];

  CatalogueService() {
    _indisponibles = _lire('indisponibles').toSet();
    _supprimes = _lire('supprimes').toSet();
    _alertes = _lire('alertes').toSet();
    _messages = _lire('messages');
    for (final m in boite.get('ajoutes', defaultValue: []) as List) {
      _ajoutes.add(Map<String, dynamic>.from(m as Map));
    }
    _reconstruire();
  }

  void _reconstruire() {
    _tous = [
      ...produitsInitiaux.where((p) => !_supprimes.contains(p.nom)),
      for (final d in _ajoutes)
        Produit(
          d['nom'] as String,
          d['categorie'] as String,
          d['emoji'] as String,
          d['prix'] as int,
          d['ancienPrix'] as int?,
        ),
    ];
  }

  List<Produit> get tous => List.unmodifiable(_tous);
  List<String> get messages => List.unmodifiable(_messages);
  bool estDisponible(String nom) => !_indisponibles.contains(nom);
  bool alerteActive(String nom) => _alertes.contains(nom);

  void _sauvegarder() {
    boite.put('indisponibles', _indisponibles.toList());
    boite.put('supprimes', _supprimes.toList());
    boite.put('alertes', _alertes.toList());
    boite.put('messages', _messages);
    boite.put('ajoutes', _ajoutes);
    notifyListeners();
  }

  void definirDisponibilite(String nom, bool disponible) {
    if (disponible) {
      _indisponibles.remove(nom);
      // Le client qui avait demandé une alerte est prévenu
      if (_alertes.remove(nom)) {
        _messages.add('$nom est de nouveau disponible !');
      }
    } else {
      _indisponibles.add(nom);
    }
    _sauvegarder();
  }

  void demanderAlerte(String nom) {
    _alertes.add(nom);
    _sauvegarder();
  }

  // Retourne un message d'erreur, ou null si tout va bien
  String? ajouter({
    required String nom,
    required String categorie,
    required String emoji,
    required int prix,
    int? ancienPrix,
  }) {
    final n = nom.trim();
    if (_tous.any((p) => p.nom.toLowerCase() == n.toLowerCase())) {
      return 'Ce produit existe déjà';
    }
    _ajoutes.add({
      'nom': n,
      'categorie': categorie,
      'emoji': emoji,
      'prix': prix,
      'ancienPrix': ancienPrix,
    });
    _messages.add('Nouveau produit : $n');
    _reconstruire();
    _sauvegarder();
    return null;
  }

  void supprimer(String nom) {
    if (_ajoutes.any((d) => d['nom'] == nom)) {
      _ajoutes.removeWhere((d) => d['nom'] == nom);
    } else {
      _supprimes.add(nom);
    }
    _indisponibles.remove(nom);
    _alertes.remove(nom);
    _reconstruire();
    _sauvegarder();
  }

  void effacerMessages() {
    _messages.clear();
    _sauvegarder();
  }
}

final catalogue = CatalogueService();

// Liste utilisée partout dans l'application
List<Produit> get produits => catalogue.tous;