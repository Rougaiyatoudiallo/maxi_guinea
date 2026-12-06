import 'package:flutter/material.dart';
import '../services/compte_service.dart';
import 'navigation_screen.dart';

class InscriptionScreen extends StatefulWidget {
  const InscriptionScreen({super.key});

  @override
  State<InscriptionScreen> createState() => _InscriptionScreenState();
}

class _InscriptionScreenState extends State<InscriptionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nom = TextEditingController();
  final _email = TextEditingController();
  final _motDePasse = TextEditingController();

  @override
  void dispose() {
    _nom.dispose();
    _email.dispose();
    _motDePasse.dispose();
    super.dispose();
  }

  Widget _champ(
    String libelle,
    IconData icone,
    String? Function(String?) validation, {
    required TextEditingController controleur,
    bool cache = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controleur,
        obscureText: cache,
        validator: validation,
        decoration: InputDecoration(
          labelText: libelle,
          prefixIcon: Icon(icone),
          filled: true,
          fillColor: Colors.white,
        ),
      ),
    );
  }

  void _creerCompte() {
    if (!_formKey.currentState!.validate()) return;
    final erreur = creerCompte(_nom.text, _email.text, _motDePasse.text);
    if (erreur != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(erreur)));
      return;
    }
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const NavigationScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Créer votre compte'),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _champ('Nom complet', Icons.person,
                  (v) => v == null || v.trim().isEmpty ? 'Entrez votre nom' : null,
                  controleur: _nom),
              _champ('Adresse e-mail', Icons.email,
                  (v) => v == null || !v.contains('@') ? 'E-mail invalide' : null,
                  controleur: _email),
              _champ('Mot de passe', Icons.lock,
                  (v) => v == null || v.length < 6 ? 'Au moins 6 caractères' : null,
                  controleur: _motDePasse, cache: true),
              _champ(
                'Confirmer le mot de passe',
                Icons.lock_outline,
                (v) => v != _motDePasse.text
                    ? 'Les mots de passe sont différents'
                    : null,
                controleur: TextEditingController(),
                cache: true,
              ),
              ElevatedButton(
                onPressed: _creerCompte,
                child: const Text('Créer mon compte'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}