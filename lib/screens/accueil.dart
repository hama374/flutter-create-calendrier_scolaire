import 'package:flutter/material.dart';

import '../services/devoir_service.dart';

class Accueil extends StatelessWidget {
  final DevoirService service;
  final ValueChanged<int> onNavigation;

  const Accueil({super.key, required this.service, required this.onNavigation});

  static const bleu = Color(0xFF4263EB);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text('Accueil'),
        backgroundColor: Colors.white,
      ),
      body: ListenableBuilder(
        listenable: service,
        builder: (context, child) {
          final total = service.devoirs.length;

          final termines = service.devoirs
              .where((devoir) => devoir.termine)
              .length;

          final restants = total - termines;

          final maintenant = DateTime.now();

          final aujourdHui = DateTime(
            maintenant.year,
            maintenant.month,
            maintenant.day,
          );

          final devoirsAujourdhui = service.devoirs.where((devoir) {
            return !devoir.termine &&
                DateUtils.isSameDay(devoir.dateLimite, aujourdHui);
          }).toList();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 900),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Message de bienvenue
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF4263EB), Color(0xFF748FFC)],
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Bonjour 👋',
                            style: TextStyle(color: Colors.white, fontSize: 17),
                          ),
                          SizedBox(height: 12),
                          Text(
                            'Prêt à avancer aujourd’hui ?',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Organise ton semestre facilement.',
                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    const Text(
                      'Mes statistiques',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Row(
                      children: [
                        Expanded(
                          child: statistique(
                            Icons.assignment,
                            'Total',
                            total,
                            bleu,
                          ),
                        ),
                        Expanded(
                          child: statistique(
                            Icons.check_circle,
                            'Terminés',
                            termines,
                            Colors.green,
                          ),
                        ),
                        Expanded(
                          child: statistique(
                            Icons.pending_actions,
                            'Restants',
                            restants,
                            Colors.orange,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    const Text(
                      'Accès rapide',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Boutons de navigation
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      mainAxisExtent: 105,
                      children: [
                        carte(Icons.assignment, 'Mes devoirs', bleu, 1),
                        carte(Icons.calendar_month, 'Calendrier', bleu, 2),
                        carte(Icons.notifications, 'Rappels', Colors.orange, 3),
                        carte(Icons.bar_chart, 'Progression', bleu, 4),
                        carte(
                          Icons.check_circle,
                          'Devoirs terminés',
                          Colors.green,
                          5,
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    const Text(
                      'Aujourd’hui',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    if (devoirsAujourdhui.isEmpty)
                      const Card(
                        color: Colors.white,
                        child: Padding(
                          padding: EdgeInsets.all(20),
                          child: Center(
                            child: Text('Aucun devoir à rendre aujourd’hui.'),
                          ),
                        ),
                      ),

                    ...devoirsAujourdhui.map((devoir) {
                      return Card(
                        color: Colors.white,
                        child: ListTile(
                          leading: const Icon(
                            Icons.assignment,
                            color: Colors.orange,
                          ),
                          title: Text(devoir.titre),
                          subtitle: Text(devoir.matiere),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => onNavigation(1),
                        ),
                      );
                    }),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // Carte des statistiques
  Widget statistique(IconData icone, String titre, int nombre, Color couleur) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 4),
        child: Column(
          children: [
            Icon(icone, color: couleur, size: 28),
            const SizedBox(height: 8),
            Text(
              '$nombre',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: couleur,
              ),
            ),
            const SizedBox(height: 5),
            Text(titre),
          ],
        ),
      ),
    );
  }

  // Carte cliquable pour accéder aux interfaces
  Widget carte(IconData icone, String titre, Color couleur, int index) {
    return Card(
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => onNavigation(index),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icone, color: couleur, size: 30),
            const SizedBox(height: 10),
            Text(
              titre,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
