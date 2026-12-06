import 'package:flutter/material.dart';
import '../models/profil.dart';
import '../services/compte_service.dart';
import 'adresses_screen.dart';
import 'aide_screen.dart';
import 'bienvenue_screen.dart';
import 'commandes_screen.dart';
import 'favoris_screen.dart';

class ProfilScreen extends StatefulWidget {
  const ProfilScreen({super.key});

  @override
  State<ProfilScreen> createState() => _ProfilScreenState();
}

class _ProfilScreenState extends State<ProfilScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nom = TextEditingController(text: profil.nom);
  final _telephone = TextEditingController(text: profil.telephone);

  @override
  void dispose() {
    _nom.dispose();
    _telephone.dispose();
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

  void _enregistrer() {
    if (!_formKey.currentState!.validate()) return;
    profil.nom = _nom.text;
    profil.telephone = _telephone.text;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profil mis à jour')),
    );
  }

  // Une ligne du menu qui ouvre un autre écran
  Widget _ligne(IconData icone, String titre, Widget ecran) {
    return ListTile(
      leading: Icon(icone),
      title: Text(titre),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ecran),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon profil'),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const Icon(Icons.account_circle, size: 90, color: Colors.white),
              const SizedBox(height: 16),
              _champ('Nom', _nom),
              _champ('Téléphone', _telephone),
              ElevatedButton(
                onPressed: _enregistrer,
                child: const Text('Enregistrer'),
              ),
              const SizedBox(height: 16),
              _ligne(Icons.receipt_long, 'Mes commandes',
                  const CommandesScreen()),
              _ligne(Icons.favorite, 'Mes favoris', const FavorisScreen()),
              _ligne(Icons.home, 'Mes adresses de livraison',
                  const AdressesScreen()),
              _ligne(Icons.help, 'Aide et assistance', const AideScreen()),
              ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('Se déconnecter'),
                onTap: () {
                  deconnecter();
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const BienvenueScreen()),
                    (route) => false,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}