import 'package:flutter/material.dart';
import '../models/livraison.dart';
import 'recapitulatif_screen.dart';

class LivraisonScreen extends StatefulWidget {
  const LivraisonScreen({super.key});

  @override
  State<LivraisonScreen> createState() => _LivraisonScreenState();
}

class _LivraisonScreenState extends State<LivraisonScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nom = TextEditingController();
  final _telephone = TextEditingController();
  final _adresse = TextEditingController();
  final _ville = TextEditingController();
  final _date = TextEditingController();

  @override
  void dispose() {
    _nom.dispose();
    _telephone.dispose();
    _adresse.dispose();
    _ville.dispose();
    _date.dispose();
    super.dispose();
  }

  Widget _champ(String libelle, TextEditingController controleur) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controleur,
        decoration: InputDecoration(
          labelText: libelle,
          filled: true,
          fillColor: Colors.white,
        ),
        validator: (v) =>
            v == null || v.trim().isEmpty ? 'Champ obligatoire' : null,
      ),
    );
  }

  void _continuer() {
    if (!_formKey.currentState!.validate()) return;

    final livraison = Livraison(
      nom: _nom.text,
      telephone: _telephone.text,
      adresse: _adresse.text,
      ville: _ville.text,
      date: _date.text,
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RecapitulatifScreen(livraison: livraison),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Informations de livraison'),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _champ('Nom complet du destinataire', _nom),
              _champ('Numéro de téléphone', _telephone),
              _champ('Adresse de livraison', _adresse),
              _champ('Ville et quartier', _ville),
              _champ('Date et heure souhaitées', _date),
              ElevatedButton(
                onPressed: _continuer,
                child: const Text('Continuer'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}