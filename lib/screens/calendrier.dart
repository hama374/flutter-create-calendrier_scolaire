import 'package:flutter/material.dart';

import '../models/devoir.dart';
import '../services/devoir_service.dart';

class Calendrier extends StatefulWidget {
  final DevoirService service;

  const Calendrier({super.key, required this.service});

  @override
  State<Calendrier> createState() => _CalendrierState();
}

class _CalendrierState extends State<Calendrier> {
  DateTime moisActuel = DateTime.now();
  DateTime dateSelectionnee = DateTime.now();

  @override
  void initState() {
    super.initState();
    widget.service.addListener(actualiser);
  }

  @override
  void didUpdateWidget(covariant Calendrier oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.service != widget.service) {
      oldWidget.service.removeListener(actualiser);
      widget.service.addListener(actualiser);
    }
  }

  @override
  void dispose() {
    widget.service.removeListener(actualiser);
    super.dispose();
  }

  void actualiser() {
    if (mounted) {
      setState(() {});
    }
  }

  // Navigation entre les mois
  void changerMois(int difference) {
    setState(() {
      moisActuel = DateTime(moisActuel.year, moisActuel.month + difference);

      dateSelectionnee = moisActuel;
    });
  }

  // Récupération des devoirs du jour sélectionné
  List<Devoir> devoirsDuJour() {
    return widget.service.devoirs.where((devoir) {
      return DateUtils.isSameDay(devoir.dateLimite, dateSelectionnee);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final jours = ['Lun', 'Mar', 'Mer', 'Jeu', 'Ven', 'Sam', 'Dim'];

    final mois = [
      'Janvier',
      'Février',
      'Mars',
      'Avril',
      'Mai',
      'Juin',
      'Juillet',
      'Août',
      'Septembre',
      'Octobre',
      'Novembre',
      'Décembre',
    ];

    final premierJour = DateTime(moisActuel.year, moisActuel.month, 1);

    final nombreJours = DateUtils.getDaysInMonth(
      moisActuel.year,
      moisActuel.month,
    );

    final decalage = premierJour.weekday - 1;

    final nombreCases = ((decalage + nombreJours + 6) ~/ 7) * 7;

    final devoirs = devoirsDuJour();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      appBar: AppBar(
        title: const Text('Calendrier'),
        backgroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 750),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const Text(
                  'Organise ton emploi du temps',
                  style: TextStyle(fontSize: 16),
                ),

                const SizedBox(height: 20),

                Card(
                  color: Colors.white,

                  child: Padding(
                    padding: const EdgeInsets.all(12),

                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,

                          children: [
                            IconButton(
                              onPressed: () => changerMois(-1),
                              icon: const Icon(Icons.chevron_left),
                            ),

                            Text(
                              '${mois[moisActuel.month - 1]} '
                              '${moisActuel.year}',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            IconButton(
                              onPressed: () => changerMois(1),
                              icon: const Icon(Icons.chevron_right),
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        Row(
                          children: jours.map((jour) {
                            return Expanded(
                              child: Center(
                                child: Text(
                                  jour,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),

                        const SizedBox(height: 12),

                        // Affichage compact du calendrier
                        GridView.builder(
                          shrinkWrap: true,

                          physics: const NeverScrollableScrollPhysics(),

                          itemCount: nombreCases,

                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 7,
                                mainAxisExtent: 45,
                                mainAxisSpacing: 4,
                                crossAxisSpacing: 4,
                              ),

                          itemBuilder: (context, index) {
                            final jour = index - decalage + 1;

                            if (jour < 1 || jour > nombreJours) {
                              return const SizedBox();
                            }

                            final date = DateTime(
                              moisActuel.year,
                              moisActuel.month,
                              jour,
                            );

                            final selectionne = DateUtils.isSameDay(
                              date,
                              dateSelectionnee,
                            );

                            final contientDevoir = widget.service.devoirs.any(
                              (devoir) =>
                                  DateUtils.isSameDay(devoir.dateLimite, date),
                            );

                            return InkWell(
                              borderRadius: BorderRadius.circular(25),

                              onTap: () {
                                setState(() {
                                  dateSelectionnee = date;
                                });
                              },

                              child: Center(
                                child: Container(
                                  width: 40,
                                  height: 40,

                                  decoration: BoxDecoration(
                                    color: selectionne
                                        ? const Color(0xFF4263EB)
                                        : Colors.transparent,
                                    shape: BoxShape.circle,
                                  ),

                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,

                                    children: [
                                      Text(
                                        '$jour',
                                        style: TextStyle(
                                          color: selectionne
                                              ? Colors.white
                                              : Colors.black,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),

                                      if (contientDevoir)
                                        Container(
                                          width: 5,
                                          height: 5,

                                          decoration: BoxDecoration(
                                            color: selectionne
                                                ? Colors.white
                                                : const Color(0xFF4263EB),
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                const Text(
                  'Événements du jour',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 12),

                Text(
                  '${dateSelectionnee.day}/'
                  '${dateSelectionnee.month}/'
                  '${dateSelectionnee.year}',
                ),

                const SizedBox(height: 12),

                if (devoirs.isEmpty)
                  const Card(
                    color: Colors.white,

                    child: Padding(
                      padding: EdgeInsets.all(20),

                      child: Center(
                        child: Text('Aucun devoir prévu pour cette journée.'),
                      ),
                    ),
                  ),

                ...devoirs.map((devoir) {
                  return Card(
                    color: Colors.white,

                    child: ListTile(
                      leading: const Icon(
                        Icons.assignment,
                        color: Color(0xFF4263EB),
                      ),

                      title: Text(devoir.titre),

                      subtitle: Text(
                        '${devoir.matiere}\n'
                        'Date : ${devoir.dateLimite.day}/'
                        '${devoir.dateLimite.month}/'
                        '${devoir.dateLimite.year}',
                      ),

                      trailing: devoir.termine
                          ? const Icon(Icons.check_circle, color: Colors.green)
                          : const Icon(
                              Icons.pending_actions,
                              color: Colors.orange,
                            ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
