class Produit {
  final String nom;
  final String categorie;
  final int prix; // en francs guinéens (GNF)
  final String description;

  const Produit(this.nom, this.categorie, this.prix, this.description);
}

// Données en mémoire (prix fictifs)
const List<Produit> produits = [
  Produit('Bananes 1 kg', 'Fruits et légumes', 15000, 'Bananes mûres.'),
  Produit('Tomates 1 kg', 'Fruits et légumes', 20000, 'Tomates fraîches.'),
  Produit('Viande de bœuf 1 kg', 'Viande', 80000, 'Bœuf frais.'),
  Produit('Poisson frais 1 kg', 'Poisson', 50000, 'Poisson du jour.'),
  Produit('Lait 1 L', 'Produits laitiers', 18000, 'Lait entier.'),
  Produit('Pain', 'Boulangerie', 5000, 'Pain cuit du jour.'),
  Produit('Savon', 'Hygiène et entretien', 7000, 'Savon de toilette.'),
];