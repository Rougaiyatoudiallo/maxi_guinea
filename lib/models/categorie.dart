class Categorie {
  final String nom;
  final String fichier;

  const Categorie(this.nom, this.fichier);

  String get image => 'assets/images/$fichier.png';
}

const List<Categorie> categories = [
  Categorie('Fruits et légumes', 'fruits'),
  Categorie('Viande', 'viande'),
  Categorie('Poisson', 'poisson'),
  Categorie('Produits laitiers', 'laitiers'),
  Categorie('Boulangerie', 'boulangerie'),
  Categorie('Hygiène et entretien', 'hygiene'),
];

String imageCategorie(String nom) =>
    categories.firstWhere((c) => c.nom == nom).image;