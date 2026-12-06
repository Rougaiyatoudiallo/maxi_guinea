import '../services/catalogue_service.dart';
export '../services/catalogue_service.dart';

class Produit {
  final String nom;
  final String categorie;
  final String emoji;
  final int prix; // prix fictif en GNF
  final int? ancienPrix; // rempli seulement pour une promotion

  const Produit(this.nom, this.categorie, this.emoji, this.prix,
      [this.ancienPrix]);

  bool get enPromotion => ancienPrix != null;
  bool get disponible => catalogue.estDisponible(nom);

  @override
  bool operator ==(Object other) => other is Produit && other.nom == nom;

  @override
  int get hashCode => nom.hashCode;
  String get description => '$nom, disponible chez Maxi Guinea.';
}

const List<Produit> produitsInitiaux = [
  Produit('Pommes rouges', 'Fruits & Légumes', '\u{1F34E}', 25000, 30000),
  Produit('Pommes vertes', 'Fruits & Légumes', '\u{1F34F}', 26000),
  Produit('Bananes', 'Fruits & Légumes', '\u{1F34C}', 15000),
  Produit('Oranges', 'Fruits & Légumes', '\u{1F34A}', 18000),
  Produit('Mangues', 'Fruits & Légumes', '\u{1F96D}', 20000),
  Produit('Ananas', 'Fruits & Légumes', '\u{1F34D}', 15000),
  Produit('Pastèque', 'Fruits & Légumes', '\u{1F349}', 30000),
  Produit('Raisins', 'Fruits & Légumes', '\u{1F347}', 45000),
  Produit('Fraises', 'Fruits & Légumes', '\u{1F353}', 40000),
  Produit('Citrons', 'Fruits & Légumes', '\u{1F34B}', 12000),
  Produit('Poires', 'Fruits & Légumes', '\u{1F350}', 28000),
  Produit('Avocats', 'Fruits & Légumes', '\u{1F951}', 22000),
  Produit('Tomates', 'Fruits & Légumes', '\u{1F345}', 20000),
  Produit('Oignons', 'Fruits & Légumes', '\u{1F9C5}', 14000),
  Produit('Pommes de terre', 'Fruits & Légumes', '\u{1F954}', 16000),
  Produit('Carottes', 'Fruits & Légumes', '\u{1F955}', 12000),
  Produit('Concombres', 'Fruits & Légumes', '\u{1F952}', 10000),
  Produit('Poivrons', 'Fruits & Légumes', '\u{1FAD1}', 18000),
  Produit('Aubergines', 'Fruits & Légumes', '\u{1F346}', 12000),
  Produit('Ail', 'Fruits & Légumes', '\u{1F9C4}', 8000),
  Produit('Maïs', 'Fruits & Légumes', '\u{1F33D}', 10000),
  Produit('Laitue', 'Fruits & Légumes', '\u{1F96C}', 9000),
  Produit('Piments', 'Fruits & Légumes', '\u{1F336}', 7000),
  Produit('Patates douces', 'Fruits & Légumes', '\u{1F360}', 14000),
  Produit('Brocoli', 'Fruits & Légumes', '\u{1F966}', 25000),
  Produit('Viande de bœuf', 'Boucherie & Poisson', '\u{1F969}', 80000),
  Produit('Poulet entier', 'Boucherie & Poisson', '\u{1F357}', 60000, 70000),
  Produit('Viande de mouton', 'Boucherie & Poisson', '\u{1F356}', 90000),
  Produit('Saucisses', 'Boucherie & Poisson', '\u{1F32D}', 45000),
  Produit('Poisson frais', 'Boucherie & Poisson', '\u{1F41F}', 50000),
  Produit('Crevettes', 'Boucherie & Poisson', '\u{1F990}', 65000),
  Produit('Crabes', 'Boucherie & Poisson', '\u{1F980}', 70000),
  Produit('Lait', 'Produits laitiers', '\u{1F95B}', 18000),
  Produit('Fromage', 'Produits laitiers', '\u{1F9C0}', 40000),
  Produit('Beurre', 'Produits laitiers', '\u{1F9C8}', 30000, 35000),
  Produit('Oeufs', 'Produits laitiers', '\u{1F95A}', 35000),
  Produit('Yaourt', 'Produits laitiers', '\u{1F366}', 6000),
  Produit('Crème glacée', 'Produits laitiers', '\u{1F368}', 30000),
  Produit('Pain', 'Boulangerie', '\u{1F35E}', 5000),
  Produit('Baguette', 'Boulangerie', '\u{1F956}', 6000),
  Produit('Croissants', 'Boulangerie', '\u{1F950}', 7000),
  Produit('Gâteau', 'Boulangerie', '\u{1F382}', 45000),
  Produit('Biscuits', 'Boulangerie', '\u{1F36A}', 12000),
  Produit('Beignets', 'Boulangerie', '\u{1F369}', 8000),
  Produit('Crêpes', 'Boulangerie', '\u{1F95E}', 15000),
  Produit('Riz', 'Épicerie', '\u{1F35A}', 75000, 85000),
  Produit('Pâtes', 'Épicerie', '\u{1F35D}', 10000),
  Produit('Huile végétale', 'Épicerie', '\u{1FAD2}', 25000),
  Produit('Sucre', 'Épicerie', '\u{1F36C}', 15000),
  Produit('Sel', 'Épicerie', '\u{1F9C2}', 5000),
  Produit('Farine', 'Épicerie', '\u{1F33E}', 14000),
  Produit('Tomate en conserve', 'Épicerie', '\u{1F96B}', 9000),
  Produit('Arachides', 'Épicerie', '\u{1F95C}', 18000),
  Produit('Chocolat', 'Épicerie', '\u{1F36B}', 20000),
  Produit('Haricots', 'Épicerie', '\u{1FAD8}', 22000),
  Produit('Eau minérale', 'Boissons', '\u{1F4A7}', 6000),
  Produit('Jus de fruits', 'Boissons', '\u{1F9C3}', 20000),
  Produit('Café', 'Boissons', '\u{2615}', 35000),
  Produit('Thé', 'Boissons', '\u{1F375}', 18000),
  Produit('Soda', 'Boissons', '\u{1F964}', 10000),
  Produit('Savon', 'Hygiène & Beauté', '\u{1F9FC}', 7000),
  Produit('Brosse à dents', 'Hygiène & Beauté', '\u{1FAA5}', 8000),
  Produit('Dentifrice', 'Hygiène & Beauté', '\u{1F9B7}', 15000),
  Produit('Shampooing', 'Hygiène & Beauté', '\u{1F9F4}', 30000),
  Produit('Rasoirs', 'Hygiène & Beauté', '\u{1FA92}', 16000),
  Produit('Lessive', 'Maison', '\u{1F9FA}', 28000, 33000),
  Produit('Papier hygiénique', 'Maison', '\u{1F9FB}', 22000),
  Produit('Éponges', 'Maison', '\u{1F9FD}', 6000),
  Produit('Balai', 'Maison', '\u{1F9F9}', 25000),
  Produit('Ampoule', 'Maison', '\u{1F4A1}', 12000),
  Produit('Bougies', 'Maison', '\u{1F56F}', 9000),
  Produit('Couches', 'Bébé', '\u{1F476}', 90000),
  Produit('Biberon', 'Bébé', '\u{1F37C}', 25000),
  Produit('Lingettes', 'Bébé', '\u{1F9F7}', 20000),
  Produit('Miel naturel', 'Bio & Santé', '\u{1F36F}', 45000),
  Produit('Flocons avoine', 'Bio & Santé', '\u{1F963}', 30000),
  Produit('Vitamines', 'Bio & Santé', '\u{1F48A}', 60000),
  Produit('Infusion', 'Bio & Santé', '\u{1F33F}', 20000),
];
