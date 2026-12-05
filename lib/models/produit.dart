class Produit {
  final String nom;
  final String categorie;
  final int prix; // prix fictif en GNF
  final int? ancienPrix; // rempli seulement pour une promotion

  const Produit(this.nom, this.categorie, this.prix, {this.ancienPrix});

  bool get enPromotion => ancienPrix != null;
  String get description => '$nom, disponible chez Maxi Guinea.';
}

const _fruits = 'Fruits et légumes';
const _viande = 'Viande';
const _poisson = 'Poisson';
const _laitiers = 'Produits laitiers';
const _boulangerie = 'Boulangerie';
const _hygiene = 'Hygiène et entretien';

const List<Produit> produits = [
  Produit('Pommes 1 kg', _fruits, 25000, ancienPrix: 30000),
  Produit('Bananes 1 kg', _fruits, 15000),
  Produit('Oranges 1 kg', _fruits, 18000),
  Produit('Mangues 1 kg', _fruits, 20000),
  Produit('Tomates 1 kg', _fruits, 20000),
  Produit('Oignons 1 kg', _fruits, 14000),
  Produit('Pommes de terre 1 kg', _fruits, 16000),
  Produit('Viande de bœuf 1 kg', _viande, 80000),
  Produit('Poulet entier', _viande, 60000, ancienPrix: 70000),
  Produit('Viande de mouton 1 kg', _viande, 90000),
  Produit('Poisson frais 1 kg', _poisson, 50000),
  Produit('Poisson fumé 500 g', _poisson, 35000),
  Produit('Crevettes 500 g', _poisson, 65000),
  Produit('Lait 1 L', _laitiers, 18000),
  Produit('Yaourt nature', _laitiers, 6000),
  Produit('Fromage 250 g', _laitiers, 40000),
  Produit('Beurre 250 g', _laitiers, 30000, ancienPrix: 35000),
  Produit('Pain', _boulangerie, 5000),
  Produit('Croissant', _boulangerie, 7000),
  Produit('Gâteau', _boulangerie, 45000),
  Produit('Savon', _hygiene, 7000),
  Produit('Dentifrice', _hygiene, 15000),
  Produit('Lessive 1 kg', _hygiene, 28000, ancienPrix: 33000),
  Produit('Papier hygiénique', _hygiene, 22000),
];