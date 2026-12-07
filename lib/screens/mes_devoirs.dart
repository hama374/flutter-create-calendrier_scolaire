import 'package:flutter/material.dart';

import '../services/devoir_service.dart';

class MesDevoirs extends StatefulWidget {
  final DevoirService service;

  const MesDevoirs({super.key, required this.service});

  @override
  State<MesDevoirs> createState() => _MesDevoirsState();
}

class _MesDevoirsState extends State<MesDevoirs> {
  String filtre = 'Tous';

  @override
  Widget build(BuildContext context) {
    final devoirs = widget.service.devoirs.where((devoir) {
      if (filtre == 'À faire') return !devoir.termine;
      if (filtre == 'Terminés') return devoir.termine;
      return true;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text('Mes devoirs'),
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Tous mes travaux en un endroit'),
            const SizedBox(height: 20),

            // Filtrer les devoirs
            Wrap(
              spacing: 10,
              children: ['Tous', 'À faire', 'Terminés'].map((nom) {
                return ChoiceChip(
                  label: Text(nom),
                  selected: filtre == nom,
                  onSelected: (value) {
                    setState(() {
                      filtre = nom;
                    });
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 20),

            // Afficher les devoirs
            Expanded(
              child: devoirs.isEmpty
                  ? const Center(child: Text('Aucun devoir à afficher'))
                  : ListView.builder(
                      itemCount: devoirs.length,
                      itemBuilder: (context, index) {
                        final devoir = devoirs[index];

                        return Card(
                          color: Colors.white,
                          child: ListTile(
                            leading: Checkbox(
                              value: devoir.termine,
                              onChanged: (value) {
                                setState(() {
                                  devoir.termine = value ?? false;
                                });
                              },
                            ),
                            title: Text(devoir.titre),
                            subtitle: Text(
                              '${devoir.matiere}\n'
                              '${devoir.dateLimite.day}/'
                              '${devoir.dateLimite.month}/'
                              '${devoir.dateLimite.year}',
                            ),
                            trailing: IconButton(
                              icon: const Icon(
                                Icons.delete_outline,
                                color: Colors.red,
                              ),
                              onPressed: () {
                                setState(() {
                                  widget.service.supprimerDevoir(
                                    widget.service.devoirs.indexOf(devoir),
                                  );
                                });
                              },
                            ),
                          ),
                        );
                      },
                    ),
            ),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4263EB),
                  foregroundColor: Colors.white,
                ),
                onPressed: null,
                child: const Text('+ Ajouter un devoir'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
