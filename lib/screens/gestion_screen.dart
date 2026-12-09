import 'package:flutter/material.dart';
import '../models/categorie.dart';
import '../models/produit.dart';
import 'preparation_screen.dart';

// Code de démonstration : à remplacer par un vrai rôle administrateur
const _codeGestion = 'maxi2026';

Future<void> ouvrirGestion(BuildContext context) async {
  final champ = TextEditingController();
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Gestion du catalogue'),
      content: TextField(
        controller: champ,
        obscureText: true,
        decoration: const InputDecoration(labelText: 'Code de gestion'),
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Annuler')),
        TextButton(
            onPressed: () => Navigator.pop(ctx, champ.text == _codeGestion),
            child: const Text('Entrer')),
      ],
    ),
  );
  champ.dispose();
  if (!context.mounted) return;
  if (ok == true) {
    Navigator.push(
        context, MaterialPageRoute(builder: (_) => const GestionScreen()));
  } else if (ok == false) {
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Code incorrect')));
  }
}

class GestionScreen extends StatelessWidget {
  const GestionScreen({super.key});

  Future<void> _supprimer(BuildContext context, Produit p) async {
    final confirme = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Supprimer ${p.nom} ?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Non')),
          TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Oui')),
        ],
      ),
    );
    if (confirme == true) catalogue.supprimer(p.nom);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestion du catalogue'),
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            tooltip: 'Commandes à préparer',
            icon: const Icon(Icons.shopping_basket),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const PreparationScreen()),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: const Text('Nouveau produit'),
        onPressed: () => showDialog(
          context: context,
          builder: (_) => const _FormulaireProduit(),
        ),
      ),
      body: ListenableBuilder(
        listenable: catalogue,
        builder: (context, child) {
          final liste = catalogue.tous;
          return ListView.builder(
            padding: const EdgeInsets.only(bottom: 90),
            itemCount: liste.length,
            itemBuilder: (context, i) {
              final p = liste[i];
              return Card(
                color: Colors.white,
                child: ListTile(
                  leading:
                      Text(p.emoji, style: const TextStyle(fontSize: 30)),
                  title: Text(p.nom),
                  subtitle: Text(
                      '${p.categorie} • ${p.prix} GNF\n${p.disponible ? 'Disponible' : 'Indisponible'}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Switch(
                        value: p.disponible,
                        onChanged: (v) =>
                            catalogue.definirDisponibilite(p.nom, v),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _supprimer(context, p),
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

class _FormulaireProduit extends StatefulWidget {
  const _FormulaireProduit();

  @override
  State<_FormulaireProduit> createState() => _FormulaireProduitState();
}

class _FormulaireProduitState extends State<_FormulaireProduit> {
  final _formKey = GlobalKey<FormState>();
  final _nom = TextEditingController();
  final _prix = TextEditingController();
  final _ancien = TextEditingController();
  final _emoji = TextEditingController(text: '\u{1F6D2}');
  String _categorie = categories.first.nom;
  String? _erreur;

  @override
  void dispose() {
    _nom.dispose();
    _prix.dispose();
    _ancien.dispose();
    _emoji.dispose();
    super.dispose();
  }

  void _enregistrer() {
    if (!_formKey.currentState!.validate()) return;
    final emoji = _emoji.text.trim();
    final erreur = catalogue.ajouter(
      nom: _nom.text,
      categorie: _categorie,
      emoji: emoji.isEmpty ? '\u{1F6D2}' : emoji,
      prix: int.parse(_prix.text.trim()),
      ancienPrix:
          _ancien.text.trim().isEmpty ? null : int.parse(_ancien.text.trim()),
    );
    if (erreur != null) {
      setState(() => _erreur = erreur);
      return;
    }
    Navigator.pop(context);
  }

  String? _nombre(String? v) =>
      int.tryParse((v ?? '').trim()) == null ? 'Nombre entier' : null;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Nouveau produit'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _nom,
                decoration: const InputDecoration(labelText: 'Nom'),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Champ obligatoire' : null,
              ),
              DropdownButtonFormField<String>(
                initialValue: _categorie,
                decoration: const InputDecoration(labelText: 'Catégorie'),
                items: [
                  for (final c in categories)
                    DropdownMenuItem(value: c.nom, child: Text(c.nom)),
                ],
                onChanged: (v) => setState(() => _categorie = v!),
              ),
              TextFormField(
                controller: _prix,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Prix (GNF)'),
                validator: _nombre,
              ),
              TextFormField(
                controller: _ancien,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                    labelText: 'Ancien prix (promotion, facultatif)'),
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? null : _nombre(v),
              ),
              TextFormField(
                controller: _emoji,
                decoration: const InputDecoration(labelText: 'Emoji du produit'),
              ),
              if (_erreur != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(_erreur!,
                      style: const TextStyle(color: Colors.red)),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler')),
        TextButton(onPressed: _enregistrer, child: const Text('Ajouter')),
      ],
    );
  }
}