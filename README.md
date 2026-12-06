# Maxi Guinea

Application mobile et web de supermarché en ligne, réalisée avec Flutter dans le cadre du cours **Développement d'applications** (Collège Boréal), d'après un prototype Figma.

- Auteure : Rougaiyatou Diallo
- Professeur : Youness Boukouchi
- Version en ligne : https://rougaiyatoudiallo.github.io/maxi_guinea/
- Dépôt : https://github.com/Rougaiyatoudiallo/maxi_guinea

## Fonctionnalités

- Création de compte et connexion obligatoires avant les achats (mot de passe haché en SHA-256)
- Catalogue d'environ 70 produits dans 10 catégories, avec recherche et promotions
- Choix du magasin (3 magasins fictifs : Kaloum, Dixinn, Ratoma)
- Panier : ajout, modification des quantités, suppression
- Livraison ou ramassage en magasin (formulaire validé)
- Paiement simulé : carte (vérification de Luhn, date, CVV) ou Orange Money
- Commandes : historique, statut, annulation
- Favoris, carnet d'adresses (ajouter, modifier, supprimer), aide (FAQ)
- Gestion du catalogue (écran protégé par un code) : ajouter, supprimer, rendre indisponible
- Alertes « Me prévenir » pour les produits indisponibles
- Toutes les données sont conservées sur l'appareil (base locale Hive)

## Écrans principaux

Bienvenue, Connexion, Inscription, Accueil, Catégories, Produits, Détails du produit, Panier, Livraison, Récapitulatif, Paiement, Confirmation, Mes commandes, Magasins, Gestion du catalogue, Favoris, Mes adresses, Aide, Profil.

## Architecture

    lib/
      main.dart          point d'entrée, thème, premier écran
      theme/             couleurs et style global
      models/            classes de données (Produit, Categorie, Magasin, Livraison, Profil)
      services/          logique et sauvegarde (compte, panier, catalogue, favoris, adresses, magasin)
      screens/           les écrans de l'application
      widgets/           éléments réutilisables (carte produit, bouton favori, bandeau)
    test/                tests automatiques
    assets/images/       images des catégories et logo

Les services héritent de `ChangeNotifier` : l'interface se met à jour automatiquement quand les données changent.

## Lancer le projet

    flutter pub get
    flutter run -d web-server --web-port 5050

Puis ouvrir http://localhost:5050. Autres cibles testées : Android et Windows.

## Tests

    flutter test
    flutter analyze

## Limites et suite prévue

- Les données restent sur l'appareil ou le navigateur : pas de partage entre appareils.
- Le paiement est simulé : aucune somme réelle n'est prélevée.
- Suite prévue : Firebase (comptes et commandes en ligne, catalogue en direct), paiement réel avec un fournisseur agréé, publication sur les stores.