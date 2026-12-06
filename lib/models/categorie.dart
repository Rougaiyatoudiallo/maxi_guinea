class Categorie {
  final String nom;
  final String fichier;

  const Categorie(this.nom, this.fichier);

  String get image => 'assets/images/$fichier.png';
}

const List<Categorie> categories = [
  Categorie('Fruits & Légumes', 'fruits'),
  Categorie('Boucherie & Poisson', 'viande'),
  Categorie('Produits laitiers', 'laitiers'),
  Categorie('Boulangerie', 'boulangerie'),
  Categorie('Épicerie', 'epicerie'),
  Categorie('Boissons', 'boissons'),
  Categorie('Hygiène & Beauté', 'hygiene'),
  Categorie('Maison', 'maison'),
  Categorie('Bébé', 'bebe'),
  Categorie('Bio & Santé', 'bio'),
];

String imageCategorie(String nom) =>
    categories.firstWhere((c) => c.nom == nom).image;