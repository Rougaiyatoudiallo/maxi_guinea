class Magasin {
  final String nom;
  final String quartier;
  final String heures;

  const Magasin(this.nom, this.quartier, this.heures);
}

// Exemples fictifs
const List<Magasin> magasins = [
  Magasin('Maxi Guinea Kaloum', 'Kaloum, Conakry', '8 h à 20 h'),
  Magasin('Maxi Guinea Dixinn', 'Dixinn, Conakry', '8 h à 21 h'),
  Magasin('Maxi Guinea Ratoma', 'Ratoma, Conakry', '9 h à 20 h'),
];