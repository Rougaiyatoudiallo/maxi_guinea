import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/livraison.dart';
import '../services/magasin_service.dart';
import '../services/panier_service.dart';
import 'confirmation_screen.dart';

class PaiementScreen extends StatefulWidget {
  final Livraison livraison;
  final int total;

  const PaiementScreen({
    super.key,
    required this.livraison,
    required this.total,
  });

  @override
  State<PaiementScreen> createState() => _PaiementScreenState();
}

class _PaiementScreenState extends State<PaiementScreen> {
  final _formKey = GlobalKey<FormState>();
  String _mode = 'carte'; // carte, orange ou livraison

  final _titulaire = TextEditingController();
  final _numero = TextEditingController();
  final _expiration = TextEditingController();
  final _cvv = TextEditingController();
  final _telephone = TextEditingController();
  final _code = TextEditingController();

  @override
  void dispose() {
    _titulaire.dispose();
    _numero.dispose();
    _expiration.dispose();
    _cvv.dispose();
    _telephone.dispose();
    _code.dispose();
    super.dispose();
  }

  // Vérifie qu'un numéro de carte est plausible (algorithme de Luhn)
  bool _luhn(String n) {
    var somme = 0;
    var doubler = false;
    for (var i = n.length - 1; i >= 0; i--) {
      var chiffre = int.parse(n[i]);
      if (doubler) {
        chiffre *= 2;
        if (chiffre > 9) chiffre -= 9;
      }
      somme += chiffre;
      doubler = !doubler;
    }
    return somme % 10 == 0;
  }

  String? _verifierNumero(String? v) {
    final n = (v ?? '').replaceAll(' ', '');
    if (!RegExp(r'^\d{16}$').hasMatch(n) || !_luhn(n)) {
      return 'Numéro de carte invalide';
    }
    return null;
  }

  String? _verifierExpiration(String? v) {
    final m = RegExp(r'^(0[1-9]|1[0-2])/(\d{2})$').firstMatch(v ?? '');
    if (m == null) return 'Format MM/AA';
    final mois = int.parse(m.group(1)!);
    final annee = 2000 + int.parse(m.group(2)!);
    final maintenant = DateTime.now();
    if (annee < maintenant.year ||
        (annee == maintenant.year && mois < maintenant.month)) {
      return 'Carte expirée';
    }
    return null;
  }

  String _libelle() {
    if (_mode == 'carte') {
      final n = _numero.text.replaceAll(' ', '');
      return 'Carte •••• ${n.substring(n.length - 4)}';
    }
    if (_mode == 'orange') return 'Orange Money';
    return widget.livraison.ramassage
        ? 'Paiement au magasin'
        : 'Paiement à la livraison';
  }

  Future<void> _payer() async {
    if (_mode != 'livraison' && !_formKey.currentState!.validate()) return;

    // Le libellé ne garde que les 4 derniers chiffres de la carte
    final libelle = _libelle();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const PopScope(
        canPop: false,
        child: Center(child: CircularProgressIndicator()),
      ),
    );
    await Future.delayed(const Duration(seconds: 2)); // paiement simulé
    if (!mounted) return;
    Navigator.pop(context);

    final l = widget.livraison;
    final numero = panier.confirmerCommande(
      paiement: libelle,
      total: widget.total,
      differe: _mode != 'livraison',
      livraison: '${l.adresse}, ${l.ville} (${l.nom}, ${l.telephone})${l.ramassage ? '' : ' - Magasin : ${magasinChoisi.actuel.nom}'}',
    );
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => ConfirmationScreen(numero: numero)),
      (route) => route.isFirst,
    );
  }

  InputDecoration _deco(String libelle) => InputDecoration(
        labelText: libelle,
        filled: true,
        fillColor: Colors.white,
      );

  Widget _champ(String libelle, TextEditingController c,
      String? Function(String?) validation,
      {bool cache = false, int? max}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: c,
        obscureText: cache,
        keyboardType: TextInputType.number,
        maxLength: max,
        inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9 /]'))],
        decoration: _deco(libelle).copyWith(counterText: ''),
        validator: validation,
      ),
    );
  }

  List<Widget> _formulaire() {
    if (_mode == 'carte') {
      return [
        Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: TextFormField(
            controller: _titulaire,
            decoration: _deco('Nom sur la carte'),
            validator: (v) =>
                v == null || v.trim().isEmpty ? 'Champ obligatoire' : null,
          ),
        ),
        _champ('Numéro de carte', _numero, _verifierNumero, max: 19),
        _champ('Expiration (MM/AA)', _expiration, _verifierExpiration, max: 5),
        _champ(
          'CVV',
          _cvv,
          (v) => RegExp(r'^\d{3}$').hasMatch(v ?? '') ? null : '3 chiffres',
          cache: true,
          max: 3,
        ),
      ];
    }
    if (_mode == 'orange') {
      return [
        const Padding(
          padding: EdgeInsets.only(bottom: 16),
          child: Text('Entrez votre numéro Orange Money et votre code secret '
              'pour réserver le paiement (débité après la préparation).'),
        ),
        _champ(
          'Numéro Orange Money (9 chiffres)',
          _telephone,
          (v) => RegExp(r'^\d{9}$').hasMatch((v ?? '').replaceAll(' ', ''))
              ? null
              : '9 chiffres',
          max: 11,
        ),
        _champ(
          'Code secret (4 chiffres)',
          _code,
          (v) => RegExp(r'^\d{4}$').hasMatch(v ?? '') ? null : '4 chiffres',
          cache: true,
          max: 4,
        ),
      ];
    }
    return [
      Text(widget.livraison.ramassage
          ? 'Vous paierez en magasin lors du ramassage.'
          : 'Vous paierez au livreur à la réception.'),
      const SizedBox(height: 16),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Paiement'),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Montant estimé : ${widget.total} GNF',
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Votre paiement est seulement réservé : le montant réel est débité après la préparation de votre commande, selon les articles réellement préparés. '
                  'Mode démonstration : aucun vrai paiement. '
                  'N\'entrez jamais votre vraie carte.'),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                children: [
                  for (final choix in const {
                    'carte': 'Carte',
                    'orange': 'Orange Money',
                    'livraison': 'À la livraison',
                  }.entries)
                    ChoiceChip(
                      label: Text(choix.value),
                      selected: _mode == choix.key,
                      onSelected: (_) => setState(() => _mode = choix.key),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              ..._formulaire(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _payer,
                  child: Text(_mode == 'livraison'
                      ? 'Confirmer la commande'
                      : 'Réserver mon paiement et commander'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}