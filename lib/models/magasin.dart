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
  Magasin('Maxi Guinea Matam', 'Matam, Conakry', '8 h à 20 h'),
  Magasin('Maxi Guinea Matoto', 'Matoto, Conakry', '8 h à 21 h'),
  Magasin('Maxi Guinea Kipé', 'Kipé, Ratoma, Conakry', '9 h à 21 h'),
  Magasin('Maxi Guinea Lambanyi', 'Lambanyi, Sonfonia, Conakry', '9 h à 20 h'),
  Magasin('Maxi Guinea Coyah', 'Centre-ville, Coyah', '8 h à 19 h'),
  Magasin('Maxi Guinea Kamsar', 'Centre-ville, Kamsar', '8 h à 19 h'),
  Magasin('Maxi Guinea Labé', 'Centre-ville, Labé', '8 h à 19 h'),
  Magasin('Maxi Guinea Kankan', 'Centre-ville, Kankan', '8 h à 19 h'),
  Magasin('Maxi Guinea Nzérékoré', 'Centre-ville, Nzérékoré', '8 h à 19 h'),
];