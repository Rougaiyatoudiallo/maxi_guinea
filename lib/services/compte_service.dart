import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'base_de_donnees.dart';

// Mot de passe transformé en empreinte : jamais enregistré en clair
String _empreinte(String email, String motDePasse) =>
    sha256.convert(utf8.encode('$email:$motDePasse')).toString();

bool get estConnecte => boite.get('connecte', defaultValue: false) as bool;

Map<String, dynamic> _comptes() =>
    Map<String, dynamic>.from(boite.get('comptes', defaultValue: {}) as Map);

void _ouvrirSession(String nom) {
  boite.put('nom', nom);
  boite.put('connecte', true);
}

// Retourne un message d'erreur, ou null si tout va bien
String? creerCompte(String nom, String email, String motDePasse) {
  final cle = email.trim().toLowerCase();
  final comptes = _comptes();
  if (comptes.containsKey(cle)) return 'Un compte existe déjà avec cet e-mail';
  comptes[cle] = {'nom': nom.trim(), 'mdp': _empreinte(cle, motDePasse)};
  boite.put('comptes', comptes);
  _ouvrirSession(nom.trim());
  return null;
}

String? connecter(String email, String motDePasse) {
  final cle = email.trim().toLowerCase();
  final compte = _comptes()[cle] as Map?;
  if (compte == null || compte['mdp'] != _empreinte(cle, motDePasse)) {
    return 'E-mail ou mot de passe incorrect';
  }
  _ouvrirSession(compte['nom'] as String);
  return null;
}

void deconnecter() => boite.put('connecte', false);