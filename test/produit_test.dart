import 'package:flutter_test/flutter_test.dart';
import 'package:maxi_guinea/models/categorie.dart';
import 'package:maxi_guinea/models/produit.dart';

void main() {
  test('Un produit avec ancien prix est en promotion', () {
    final p = Produit('Pomme', 'Fruits & Légumes', 'x', 1000, 1500);
    expect(p.enPromotion, isTrue);
  });

  test('Un produit sans ancien prix n\'est pas en promotion', () {
    final p = Produit('Pomme', 'Fruits & Légumes', 'x', 1000);
    expect(p.enPromotion, isFalse);
  });

  test('Deux produits de même nom sont égaux', () {
    final a = Produit('Lait', 'Produits laitiers', 'x', 500);
    final b = Produit('Lait', 'Produits laitiers', 'y', 900);
    expect(a == b, isTrue);
    expect(a.hashCode, b.hashCode);
  });

  test('Le catalogue de départ est assez fourni', () {
    expect(produitsInitiaux.length, greaterThanOrEqualTo(60));
  });

  test('Aucun nom de produit en double', () {
    final noms = produitsInitiaux.map((p) => p.nom).toSet();
    expect(noms.length, produitsInitiaux.length);
  });

  test('Chaque produit a un prix positif et une image de catégorie', () {
    for (final p in produitsInitiaux) {
      expect(p.prix, greaterThan(0), reason: p.nom);
      expect(imageCategorie(p.categorie), endsWith('.png'), reason: p.nom);
    }
  });
}