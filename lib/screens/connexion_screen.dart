import 'package:flutter/material.dart';
import '../services/compte_service.dart';
import 'inscription_screen.dart';
import 'navigation_screen.dart';

class ConnexionScreen extends StatefulWidget {
  const ConnexionScreen({super.key});

  @override
  State<ConnexionScreen> createState() => _ConnexionScreenState();
}

class _ConnexionScreenState extends State<ConnexionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _motDePasse = TextEditingController();
  bool _cache = true;

  @override
  void dispose() {
    _email.dispose();
    _motDePasse.dispose();
    super.dispose();
  }

  void _validerConnexion() {
    if (!_formKey.currentState!.validate()) return;
    final erreur = connecter(_email.text, _motDePasse.text);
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
        title: const Text('Connexion'),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const Text(
                'Bienvenue chez Maxi Guinea',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text('Connectez-vous pour commencer vos achats.'),
              const SizedBox(height: 24),
              TextFormField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Adresse e-mail',
                  prefixIcon: Icon(Icons.email),
                  filled: true,
                  fillColor: Colors.white,
                ),
                validator: (v) => v == null || !v.contains('@')
                    ? 'Entrez une adresse e-mail valide'
                    : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _motDePasse,
                obscureText: _cache,
                decoration: InputDecoration(
                  labelText: 'Mot de passe',
                  prefixIcon: const Icon(Icons.lock),
                  filled: true,
                  fillColor: Colors.white,
                  suffixIcon: IconButton(
                    icon: Icon(
                        _cache ? Icons.visibility : Icons.visibility_off),
                    onPressed: () => setState(() => _cache = !_cache),
                  ),
                ),
                validator: (v) =>
                    v == null || v.length < 6 ? 'Au moins 6 caractères' : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _validerConnexion,
                child: const Text('Se connecter'),
              ),
              TextButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const InscriptionScreen()),
                ),
                child: const Text('Créer un compte'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}