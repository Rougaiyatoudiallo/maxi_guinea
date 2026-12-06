class Livraison {
  final String nom;
  final String telephone;
  final String adresse;
  final String ville;
  final String date;
  final bool ramassage;

  const Livraison({
    required this.nom,
    required this.telephone,
    required this.adresse,
    required this.ville,
    required this.date,
    this.ramassage = false,
  });
}