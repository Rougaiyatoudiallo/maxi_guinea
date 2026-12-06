import 'package:flutter/material.dart';
import '../services/adresses_service.dart';

class AdressesScreen extends StatelessWidget {
  const AdressesScreen({super.key});

  void _formulaire(BuildContext context, {int? index}) {
    showDialog(
      context: context,
      builder: (_) => _FormulaireAdresse(index: index),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes adresses'),
        backgroundColor: Colors.transparent,
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: const Text('Ajouter une adresse'),
        onPressed: () => _formulaire(context),
      ),
      body: ListenableBuilder(
        listenable: adresses,
        builder: (context, child) {
          final liste = adresses.liste;
          if (liste.isEmpty) {
            return const Center(child: Text('Aucune adresse enregistrée'));
          }
          return ListView.builder(
            padding: const EdgeInsets.only(bottom: 90),
            itemCount: liste.length,
            itemBuilder: (context, i) {
              final a = liste[i];
              return Card(
                color: Colors.white,
                child: ListTile(
                  leading: const Icon(Icons.home),
                  title: Text(a['libelle']!),
                  subtitle: Text('${a['adresse']}, ${a['ville']}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () => _formulaire(context, index: i),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => adresses.supprimer(i),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

// Sert à ajouter une adresse, ou à en modifier une si index est donné
class _FormulaireAdresse extends StatefulWidget {
  final int? index;

  const _FormulaireAdresse({this.index});

  @override
  State<_FormulaireAdresse> createState() => _FormulaireAdresseState();
}

class _FormulaireAdresseState extends State<_FormulaireAdresse> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _libelle;
  late final TextEditingController _adresse;
  late final TextEditingController _ville;

  @override
  void initState() {
    super.initState();
    final existante =
        widget.index == null ? null : adresses.liste[widget.index!];
    _libelle = TextEditingController(text: existante?['libelle'] ?? '');
    _adresse = TextEditingController(text: existante?['adresse'] ?? '');
    _ville = TextEditingController(text: existante?['ville'] ?? '');
  }

  @override
  void dispose() {
    _libelle.dispose();
    _adresse.dispose();
    _ville.dispose();
    super.dispose();
  }

  String? _obligatoire(String? v) =>
      v == null || v.trim().isEmpty ? 'Champ obligatoire' : null;

  void _enregistrer() {
    if (!_formKey.currentState!.validate()) return;
    if (widget.index == null) {
      adresses.ajouter(_libelle.text, _adresse.text, _ville.text);
    } else {
      adresses.modifier(
          widget.index!, _libelle.text, _adresse.text, _ville.text);
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.index == null ? 'Nouvelle adresse' : 'Modifier'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _libelle,
                decoration:
                    const InputDecoration(labelText: 'Nom (Maison, Travail...)'),
                validator: _obligatoire,
              ),
              TextFormField(
                controller: _adresse,
                decoration: const InputDecoration(labelText: 'Adresse'),
                validator: _obligatoire,
              ),
              TextFormField(
                controller: _ville,
                decoration:
                    const InputDecoration(labelText: 'Ville et quartier'),
                validator: _obligatoire,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler')),
        TextButton(onPressed: _enregistrer, child: const Text('Enregistrer')),
      ],
    );
  }
}