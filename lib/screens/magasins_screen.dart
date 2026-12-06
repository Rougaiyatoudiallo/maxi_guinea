import 'package:flutter/material.dart';
import '../models/magasin.dart';
import '../services/magasin_service.dart';

class MagasinsScreen extends StatelessWidget {
  const MagasinsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Choisir un magasin'),
        backgroundColor: Colors.transparent,
      ),
      body: ListenableBuilder(
        listenable: magasinChoisi,
        builder: (context, child) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: Text('Tous nos magasins proposent le même catalogue.'),
              ),
              for (final Magasin m in magasins)
                Card(
                  color: Colors.white,
                  child: ListTile(
                    leading: const Icon(Icons.store),
                    title: Text(m.nom),
                    subtitle: Text('${m.quartier}\n${m.heures}'),
                    trailing: m.nom == magasinChoisi.actuel.nom
                        ? const Icon(Icons.check_circle, color: Colors.green)
                        : null,
                    onTap: () {
                      magasinChoisi.choisir(m);
                      Navigator.pop(context);
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}