import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:maxi_guinea/models/produit.dart';
import 'package:maxi_guinea/services/base_de_donnees.dart';
import 'package:maxi_guinea/services/panier_service.dart';

void main() {
  setUpAll(() async {
    Hive.init(Directory.systemTemp.createTempSync('maxi_fact').path);
    boite = await Hive.openBox('test');
  });

  test('Seuls les articles préparés sont facturés', () {
    final a = produitsInitiaux[0];
    final b = produitsInitiaux[1];
    panier.ajouter(a, 2);
    panier.ajouter(b, 1);

    final numero = panier.confirmerCommande(
      paiement: 'Carte •••• 4242',
      total: a.prix * 2 + b.prix + 10000,
      livraison: 'Test',
      differe: true,
    );
    var c = panier.commandes.firstWhere((x) => x['numero'] == numero);
    expect(c['statut'], 'En préparation');
    expect(c['montantFinal'], isNull);

    panier.facturer(numero, {a.nom}); // b n'a pas pu être préparé
    c = panier.commandes.firstWhere((x) => x['numero'] == numero);
    expect(c['statut'], 'Prête');
    expect(c['montantFinal'], a.prix * 2 + 10000);
  });

  test('Une commande prête ne peut plus être annulée', () {
    final a = produitsInitiaux[2];
    panier.ajouter(a, 1);
    final numero = panier.confirmerCommande(
        paiement: 'Orange Money', total: a.prix, livraison: 'Test',
        differe: true);
    panier.facturer(numero, {a.nom});
    panier.annulerCommande(numero);
    final c = panier.commandes.firstWhere((x) => x['numero'] == numero);
    expect(c['statut'], 'Prête');
  });
}