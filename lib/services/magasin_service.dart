import 'package:flutter/foundation.dart';
import '../models/magasin.dart';
import 'base_de_donnees.dart';

// Garde en mémoire le magasin choisi par le client
class MagasinService extends ChangeNotifier {
  Magasin _actuel = magasins.firstWhere(
    (m) => m.nom == boite.get('magasin'),
    orElse: () => magasins.first,
  );

  Magasin get actuel => _actuel;

  void choisir(Magasin magasin) {
    _actuel = magasin;
    boite.put('magasin', magasin.nom);
    notifyListeners();
  }
}

final magasinChoisi = MagasinService();