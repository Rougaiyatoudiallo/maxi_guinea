import 'package:flutter/material.dart';
import '../models/produit.dart';

class BandeauNouveautes extends StatelessWidget {
  const BandeauNouveautes({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: catalogue,
      builder: (context, child) {
        final messages = catalogue.messages;
        if (messages.isEmpty) return const SizedBox.shrink();
        return Card(
          margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          color: Colors.amber[100],
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('\u{1F514} Nouveautés',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                for (final m in messages) Text('• $m'),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: catalogue.effacerMessages,
                    child: const Text('OK'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}