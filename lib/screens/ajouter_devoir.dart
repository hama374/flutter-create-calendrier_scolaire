import 'package:flutter/material.dart';

import '../models/devoir.dart';
import '../services/devoir_service.dart';

class AjouterDevoir extends StatefulWidget {
  final DevoirService service;
  final Devoir? devoir;

  const AjouterDevoir({super.key, required this.service, this.devoir});

  @override
  State<AjouterDevoir> createState() => _AjouterDevoirState();
}

class _AjouterDevoirState extends State<AjouterDevoir> {
  final formulaire = GlobalKey<FormState>();

  final titre = TextEditingController();
  final matiere = TextEditingController();
  final description = TextEditingController();

  DateTime dateLimite = DateTime.now();
  String priorite = 'Moyenne';

  @override
  void initState() {
    super.initState();

    if (widget.devoir != null) {
      titre.text = widget.devoir!.titre;
      matiere.text = widget.devoir!.matiere;
      description.text = widget.devoir!.description;
      dateLimite = widget.devoir!.dateLimite;
      priorite = widget.devoir!.priorite;
    }
  }

  @override
  void dispose() {
    titre.dispose();
    matiere.dispose();
    description.dispose();
    super.dispose();
  }

  Future<void> choisirDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: dateLimite,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (date != null && mounted) {
      setState(() {
        dateLimite = date;
      });
    }
  }

  void enregistrer() {
    if (formulaire.currentState!.validate()) {
      final devoir = Devoir(
        titre: titre.text.trim(),
        matiere: matiere.text.trim(),
        dateLimite: dateLimite,
        priorite: priorite,
        description: description.text.trim(),
        termine: widget.devoir?.termine ?? false,
      );

      if (widget.devoir == null) {
        widget.service.ajouterDevoir(devoir);
      } else {
        final index = widget.service.devoirs.indexOf(widget.devoir!);
        widget.service.modifierDevoir(index, devoir);
      }

      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          widget.devoir == null ? 'Ajouter un devoir' : 'Modifier un devoir',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formulaire,
          child: ListView(
            children: [
              const Text('Gère tes travaux scolaires'),
              const SizedBox(height: 20),

              TextFormField(
                controller: titre,
                decoration: const InputDecoration(
                  labelText: 'Nom du devoir',
                  hintText: 'Ex : TP MySQL',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Entre le nom du devoir';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: matiere,
                decoration: const InputDecoration(
                  labelText: 'Matière',
                  hintText: 'Ex : INF1096',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Entre la matière';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              const Text('Date limite'),

              Card(
                child: ListTile(
                  title: Text(
                    '${dateLimite.day}/${dateLimite.month}/${dateLimite.year}',
                  ),
                  trailing: const Icon(Icons.calendar_month),
                  onTap: choisirDate,
                ),
              ),

              const SizedBox(height: 20),

              const Text('Priorité'),

              Wrap(
                spacing: 10,
                children: ['Faible', 'Moyenne', 'Élevée'].map((niveau) {
                  return ChoiceChip(
                    label: Text(niveau),
                    selected: priorite == niveau,
                    onSelected: (value) {
                      setState(() {
                        priorite = niveau;
                      });
                    },
                  );
                }).toList(),
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: description,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Description (optionnel)',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 25),

              SizedBox(
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4263EB),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: enregistrer,
                  child: Text(
                    widget.devoir == null
                        ? 'Ajouter le devoir'
                        : 'Enregistrer les modifications',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
