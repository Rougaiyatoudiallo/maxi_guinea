import 'package:flutter/material.dart';
import '../models/livraison.dart';
import '../models/magasin.dart';
import '../services/magasin_service.dart';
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
  bool _ramassage = false;
  Magasin _magasin = magasinChoisi.actuel;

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
      adresse: _ramassage ? 'Ramassage : ${_magasin.nom}' : _adresse.text,
      ville: _ramassage ? _magasin.quartier : _ville.text,
      date: _date.text,
      ramassage: _ramassage,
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
        title: const Text('Réception de la commande'),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(value: false, label: Text('Livraison')),
                  ButtonSegment(value: true, label: Text('Ramassage')),
                ],
                selected: {_ramassage},
                onSelectionChanged: (choix) =>
                    setState(() => _ramassage = choix.first),
              ),
              const SizedBox(height: 16),
              _champ('Nom complet', _nom),
              _champ('Numéro de téléphone', _telephone),
              if (_ramassage)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: DropdownButtonFormField<Magasin>(
                    initialValue: _magasin,
                    decoration: const InputDecoration(
                      labelText: 'Magasin',
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    items: [
                      for (final m in magasins)
                        DropdownMenuItem(value: m, child: Text(m.nom)),
                    ],
                    onChanged: (m) => setState(() => _magasin = m!),
                  ),
                )
              else ...[
                _champ('Adresse de livraison', _adresse),
                _champ('Ville et quartier', _ville),
              ],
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