import 'package:flutter/material.dart';
import '../models/magasin.dart';

class MagasinsScreen extends StatelessWidget {
  const MagasinsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nos magasins'),
        backgroundColor: Colors.transparent,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final magasin in magasins)
            Card(
              color: Colors.white,
              child: ListTile(
                leading: const Icon(Icons.store),
                title: Text(magasin.nom),
                subtitle: Text('${magasin.quartier}\n${magasin.heures}'),
              ),
            ),
        ],
      ),
    );
  }
}