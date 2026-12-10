import 'package:flutter/material.dart';

import '../services/devoir_service.dart';

class Progression extends StatelessWidget {
  final DevoirService service;

  const Progression({super.key, required this.service});

  // Widget pour afficher une statistique
  Widget carteStatistique(
    String titre,
    int nombre,
    Color couleur,
    IconData icone,
  ) {
    return Card(
      color: Colors.white,

      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            Icon(icone, color: couleur, size: 32),

            const SizedBox(height: 10),

            Text(
              '$nombre',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: couleur,
              ),
            ),

            const SizedBox(height: 5),

            Text(titre, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      appBar: AppBar(
        title: const Text('Progression'),
        backgroundColor: Colors.white,
      ),

      body: ListenableBuilder(
        listenable: service,

        builder: (context, child) {
          // Calcul automatique des statistiques
          final total = service.devoirs.length;

          final termines = service.devoirs
              .where((devoir) => devoir.termine)
              .length;

          final restants = total - termines;

          final progression = total == 0 ? 0.0 : termines / total;

          final pourcentage = (progression * 100).round();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),

            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 750),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,

                  children: [
                    const Text(
                      'Suis l’avancement de tes devoirs.',
                      style: TextStyle(fontSize: 16),
                    ),

                    const SizedBox(height: 20),

                    // Graphique circulaire de progression
                    Card(
                      color: Colors.white,

                      child: Padding(
                        padding: const EdgeInsets.all(24),

                        child: Column(
                          children: [
                            const Text(
                              'Progression générale',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 25),

                            SizedBox(
                              width: 180,
                              height: 180,

                              child: Stack(
                                alignment: Alignment.center,

                                children: [
                                  SizedBox(
                                    width: 180,
                                    height: 180,

                                    child: CircularProgressIndicator(
                                      value: progression,
                                      strokeWidth: 15,
                                      backgroundColor: const Color(0xFFE5E7EB),
                                      color: const Color(0xFF4263EB),
                                    ),
                                  ),

                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,

                                    children: [
                                      Text(
                                        '$pourcentage %',
                                        style: const TextStyle(
                                          fontSize: 36,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF4263EB),
                                        ),
                                      ),

                                      Text('$termines sur $total terminé(s)'),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Statistiques des devoirs
                    const Text(
                      'Mes statistiques',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Row(
                      children: [
                        Expanded(
                          child: carteStatistique(
                            'Total',
                            total,
                            const Color(0xFF4263EB),
                            Icons.assignment,
                          ),
                        ),

                        Expanded(
                          child: carteStatistique(
                            'Terminés',
                            termines,
                            Colors.green,
                            Icons.check_circle,
                          ),
                        ),

                        Expanded(
                          child: carteStatistique(
                            'Restants',
                            restants,
                            Colors.orange,
                            Icons.pending_actions,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Barre de progression
                    Card(
                      color: Colors.white,

                      child: Padding(
                        padding: const EdgeInsets.all(20),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            const Text(
                              'Objectif de réussite',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 15),

                            LinearProgressIndicator(
                              value: progression,
                              minHeight: 12,
                              backgroundColor: const Color(0xFFE5E7EB),
                              color: Colors.green,
                              borderRadius: BorderRadius.circular(10),
                            ),

                            const SizedBox(height: 10),

                            Text('$pourcentage % des devoirs terminés'),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Message de motivation
                    Card(
                      color: const Color(0xFF4263EB),

                      child: Padding(
                        padding: const EdgeInsets.all(20),

                        child: Row(
                          children: [
                            const Icon(
                              Icons.emoji_events,
                              color: Colors.white,
                              size: 40,
                            ),

                            const SizedBox(width: 15),

                            Expanded(
                              child: Text(
                                total == 0
                                    ? 'Ajoute des devoirs pour commencer !'
                                    : termines == total
                                    ? 'Bravo ! Tous tes devoirs sont terminés.'
                                    : 'Continue comme ça ! Chaque devoir terminé te rapproche de ton objectif.',

                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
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
