import 'package:flutter/material.dart';

class Categorie {
  final String nom;
  final IconData icone;

  const Categorie(this.nom, this.icone);
}

// Données en mémoire
const List<Categorie> categories = [
  Categorie('Fruits et légumes', Icons.eco),
  Categorie('Viande', Icons.restaurant),
  Categorie('Poisson', Icons.set_meal),
  Categorie('Produits laitiers', Icons.local_drink),
  Categorie('Boulangerie', Icons.bakery_dining),
  Categorie('Hygiène et entretien', Icons.cleaning_services),
];