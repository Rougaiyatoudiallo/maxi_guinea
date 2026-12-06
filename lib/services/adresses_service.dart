import 'package:flutter/foundation.dart';
import 'base_de_donnees.dart';

// Carnet d'adresses de livraison du client
class AdressesService extends ChangeNotifier {
  final List<Map<String, String>> _liste = [];

  AdressesService() {
    for (final m in boite.get('adresses', defaultValue: []) as List) {
      _liste.add(Map<String, String>.from(m as Map));
    }
  }

  List<Map<String, String>> get liste => List.unmodifiable(_liste);

  void _sauvegarder() {
    boite.put('adresses', _liste);
    notifyListeners();
  }

  Map<String, String> _creer(String libelle, String adresse, String ville) => {
        'libelle': libelle.trim(),
        'adresse': adresse.trim(),
        'ville': ville.trim(),
      };

  void ajouter(String libelle, String adresse, String ville) {
    _liste.add(_creer(libelle, adresse, ville));
    _sauvegarder();
  }

  void modifier(int index, String libelle, String adresse, String ville) {
    _liste[index] = _creer(libelle, adresse, ville);
    _sauvegarder();
  }

  void supprimer(int index) {
    _liste.removeAt(index);
    _sauvegarder();
  }
}

final adresses = AdressesService();