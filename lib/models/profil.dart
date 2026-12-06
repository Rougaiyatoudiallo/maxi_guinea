import '../services/base_de_donnees.dart';

class Profil {
  String get nom => boite.get('nom', defaultValue: 'Client') as String;
  set nom(String valeur) => boite.put('nom', valeur);

  String get telephone =>
      boite.get('telephone', defaultValue: '000 000 000') as String;
  set telephone(String valeur) => boite.put('telephone', valeur);
}

final profil = Profil();