import 'package:flutter/material.dart';

import '../models/devoir.dart';
import '../services/devoir_service.dart';

class Rappels extends StatelessWidget {
  final DevoirService service;

  const Rappels({super.key, required this.service});

  // Calcul du nombre de jours avant la date limite
  int joursRestants(Devoir devoir) {
    final maintenant = DateTime.now();

    final aujourdHui = DateTime.utc(
      maintenant.year,
      maintenant.month,
      maintenant.day,
    );

    final limite = DateTime.utc(
      devoir.dateLimite.year,
      devoir.dateLimite.month,
      devoir.dateLimite.day,
    );

    return limite.difference(aujourdHui).inDays;
  }

  // Affichage d'une catégorie de rappels
  Widget sectionRappels(
    String titre,
    List<Devoir> devoirs,
    Color couleur,
    IconData icone,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icone, color: couleur),

            const SizedBox(width: 8),

            Text(
              '$titre (${devoirs.length})',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: couleur,
              ),
            ),
          ],
        ),

        const SizedBox(height: 10),

        if (devoirs.isEmpty)
          const Card(
            color: Colors.white,
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: Text('Aucun devoir dans cette catégorie.')),
            ),
          ),

        ...devoirs.map((devoir) {
          final jours = joursRestants(devoir);

          String message;

          if (jours < 0) {
            message = 'En retard de ${jours.abs()} jour(s)';
          } else if (jours == 0) {
            message = 'À rendre aujourd’hui';
          } else {
            message = 'Dans $jours jour(s)';
          }

          return Card(
            color: Colors.white,

            child: ListTile(
              leading: Icon(Icons.assignment, color: couleur),

              title: Text(
                devoir.titre,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),

              subtitle: Text(
                '${devoir.matiere}\n'
                'Date limite : ${devoir.dateLimite.day}/'
                '${devoir.dateLimite.month}/'
                '${devoir.dateLimite.year}\n'
                '$message',
              ),

              isThreeLine: true,

              trailing: Icon(Icons.notifications_active, color: couleur),
            ),
          );
        }),

        const SizedBox(height: 25),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      appBar: AppBar(
        title: const Text('Rappels'),
        backgroundColor: Colors.white,
      ),

      body: ListenableBuilder(
        listenable: service,

        builder: (context, child) {
          final devoirs = service.devoirs
              .where((devoir) => !devoir.termine)
              .toList();

          devoirs.sort((a, b) => a.dateLimite.compareTo(b.dateLimite));

          final enRetard = devoirs.where((devoir) {
            return joursRestants(devoir) < 0;
          }).toList();

          final aujourdHui = devoirs.where((devoir) {
            return joursRestants(devoir) == 0;
          }).toList();

          final prochains = devoirs.where((devoir) {
            final jours = joursRestants(devoir);
            return jours > 0 && jours <= 7;
          }).toList();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),

            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 750),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Text(
                      'Ne manque plus tes dates limites !',
                      style: TextStyle(fontSize: 16),
                    ),

                    const SizedBox(height: 20),

                    Card(
                      color: const Color(0xFF4263EB),

                      child: Padding(
                        padding: const EdgeInsets.all(20),

                        child: Row(
                          children: [
                            const Icon(
                              Icons.notifications_active,
                              color: Colors.white,
                              size: 35,
                            ),

                            const SizedBox(width: 15),

                            Expanded(
                              child: Text(
                                '${enRetard.length + aujourdHui.length + prochains.length} rappel(s) actif(s)',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    sectionRappels(
                      'En retard',
                      enRetard,
                      Colors.red,
                      Icons.warning_amber,
                    ),

                    sectionRappels(
                      "Aujourd'hui",
                      aujourdHui,
                      Colors.orange,
                      Icons.access_time,
                    ),

                    sectionRappels(
                      'Prochains 7 jours',
                      prochains,
                      const Color(0xFF4263EB),
                      Icons.calendar_today,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
