class Produit {
  final String nom;
  final String categorie;
  final int prix; // prix fictif en GNF
  final int? ancienPrix; // rempli seulement pour une promotion

  const Produit(this.nom, this.categorie, this.prix, [this.ancienPrix]);

  bool get enPromotion => ancienPrix != null;
  String get description => '$nom, disponible chez Maxi Guinea.';
}

const _fruits = 'Fruits & Légumes';
const _boucherie = 'Boucherie & Poisson';
const _laitiers = 'Produits laitiers';
const _boulangerie = 'Boulangerie';
const _epicerie = 'Épicerie';
const _boissons = 'Boissons';
const _hygiene = 'Hygiène & Beauté';
const _maison = 'Maison';
const _bebe = 'Bébé';
const _bio = 'Bio & Santé';

const List<Produit> produits = [
  Produit('Pommes 1 kg', _fruits, 25000, 30000),
  Produit('Bananes 1 kg', _fruits, 15000),
  Produit('Oranges 1 kg', _fruits, 18000),
  Produit('Mangues 1 kg', _fruits, 20000),
  Produit('Tomates 1 kg', _fruits, 20000),
  Produit('Oignons 1 kg', _fruits, 14000),
  Produit('Viande de bœuf 1 kg', _boucherie, 80000),
  Produit('Poulet entier', _boucherie, 60000, 70000),
  Produit('Poisson frais 1 kg', _boucherie, 50000),
  Produit('Crevettes 500 g', _boucherie, 65000),
  Produit('Lait 1 L', _laitiers, 18000),
  Produit('Yaourt nature', _laitiers, 6000),
  Produit('Fromage 250 g', _laitiers, 40000),
  Produit('Pain', _boulangerie, 5000),
  Produit('Croissant', _boulangerie, 7000),
  Produit('Riz 5 kg', _epicerie, 75000, 85000),
  Produit('Huile végétale 1 L', _epicerie, 25000),
  Produit('Sucre 1 kg', _epicerie, 15000),
  Produit('Pâtes 500 g', _epicerie, 10000),
  Produit('Eau minérale 1,5 L', _boissons, 6000),
  Produit('Jus de fruits 1 L', _boissons, 20000),
  Produit('Café 200 g', _boissons, 35000),
  Produit('Savon', _hygiene, 7000),
  Produit('Dentifrice', _hygiene, 15000),
  Produit('Shampooing', _hygiene, 30000),
  Produit('Lessive 1 kg', _maison, 28000, 33000),
  Produit('Papier hygiénique', _maison, 22000),
  Produit('Liquide vaisselle', _maison, 14000),
  Produit('Couches bébé', _bebe, 90000),
  Produit('Lingettes bébé', _bebe, 20000),
  Produit('Miel naturel 500 g', _bio, 45000),
  Produit('Flocons d avoine 500 g', _bio, 30000),
];