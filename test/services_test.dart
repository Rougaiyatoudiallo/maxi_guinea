import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:maxi_guinea/services/adresses_service.dart';
import 'package:maxi_guinea/services/base_de_donnees.dart';
import 'package:maxi_guinea/services/compte_service.dart';
import 'package:maxi_guinea/services/favoris_service.dart';

void main() {
  // Base temporaire : les tests ne touchent pas aux vraies données
  setUpAll(() async {
    Hive.init(Directory.systemTemp.createTempSync('maxi_test').path);
    boite = await Hive.openBox('test');
  });

  group('Comptes', () {
    test('Création puis connexion avec le bon mot de passe', () {
      expect(creerCompte('Awa', 'awa@test.com', 'secret123'), isNull);
      expect(connecter('awa@test.com', 'secret123'), isNull);
    });

    test('Connexion refusée avec un mauvais mot de passe', () {
      creerCompte('Bob', 'bob@test.com', 'secret123');
      expect(connecter('bob@test.com', 'faux-mot-de-passe'), isNotNull);
    });

    test('Un courriel déjà utilisé est refusé', () {
      creerCompte('Cathy', 'cathy@test.com', 'secret123');
      expect(creerCompte('Autre', 'cathy@test.com', 'secret123'), isNotNull);
    });
  });

  group('Favoris', () {
    test('Ajouter puis retirer un favori', () {
      favoris.basculer('Pomme');
      expect(favoris.contient('Pomme'), isTrue);
      favoris.basculer('Pomme');
      expect(favoris.contient('Pomme'), isFalse);
    });
  });

  group('Adresses', () {
    test('Ajouter, modifier et supprimer une adresse', () {
      final avant = adresses.liste.length;

      adresses.ajouter('Maison', '12 rue A', 'Kaloum');
      expect(adresses.liste.length, avant + 1);

      adresses.modifier(avant, 'Travail', '5 rue B', 'Ratoma');
      expect(adresses.liste[avant]['libelle'], 'Travail');
      expect(adresses.liste[avant]['ville'], 'Ratoma');

      adresses.supprimer(avant);
      expect(adresses.liste.length, avant);
    });
  });
}