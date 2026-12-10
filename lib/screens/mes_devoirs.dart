import 'package:flutter/material.dart';

import '../models/devoir.dart';
import '../services/devoir_service.dart';
import 'ajouter_devoir.dart';

class MesDevoirs extends StatefulWidget {
  final DevoirService service;

  const MesDevoirs({super.key, required this.service});

  @override
  State<MesDevoirs> createState() => _MesDevoirsState();
}

class _MesDevoirsState extends State<MesDevoirs> {
  String filtre = 'Tous';

  // Ajouter un devoir
  Future<void> ajouter() async {
    final resultat = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AjouterDevoir(service: widget.service),
      ),
    );

    if (resultat == true && mounted) {
      setState(() {});
    }
  }

  // Modifier un devoir
  Future<void> modifier(Devoir devoir) async {
    final resultat = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            AjouterDevoir(service: widget.service, devoir: devoir),
      ),
    );

    if (resultat == true && mounted) {
      setState(() {});
    }
  }

  // Supprimer un devoir
  void supprimer(int index) {
    setState(() {
      widget.service.supprimerDevoir(index);
    });
  }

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
            const Text(
              'Tous mes travaux en un endroit',
              style: TextStyle(fontSize: 15),
            ),

            const SizedBox(height: 20),

            // Filtres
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

            // Nombre de devoirs
            Text(
              '${devoirs.length} devoir(s)',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),

            const SizedBox(height: 10),

            // Liste des devoirs
            Expanded(
              child: devoirs.isEmpty
                  ? const Center(
                      child: Text(
                        'Aucun devoir à afficher',
                        style: TextStyle(fontSize: 16),
                      ),
                    )
                  : ListView.builder(
                      itemCount: devoirs.length,
                      itemBuilder: (context, index) {
                        final devoir = devoirs[index];

                        final indexOriginal = widget.service.devoirs.indexOf(
                          devoir,
                        );

                        return Card(
                          color: Colors.white,
                          margin: const EdgeInsets.only(bottom: 12),

                          child: ListTile(
                            leading: Checkbox(
                              value: devoir.termine,
                              onChanged: (value) {
                                setState(() {
                                  devoir.termine = value ?? false;
                                });
                              },
                            ),

                            title: Text(
                              devoir.titre,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                decoration: devoir.termine
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                              ),
                            ),

                            subtitle: Text(
                              '${devoir.matiere}\n'
                              'Date : ${devoir.dateLimite.day}/'
                              '${devoir.dateLimite.month}/'
                              '${devoir.dateLimite.year}\n'
                              'Priorité : ${devoir.priorite}',
                            ),

                            isThreeLine: true,

                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Modifier
                                IconButton(
                                  icon: const Icon(
                                    Icons.edit,
                                    color: Color(0xFF4263EB),
                                  ),
                                  onPressed: () {
                                    modifier(devoir);
                                  },
                                ),

                                // Supprimer
                                IconButton(
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    color: Colors.red,
                                  ),
                                  onPressed: () {
                                    supprimer(indexOriginal);
                                  },
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),

            // Bouton Ajouter
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4263EB),
                  foregroundColor: Colors.white,
                ),
                onPressed: ajouter,
                icon: const Icon(Icons.add),
                label: const Text('Ajouter un devoir'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
