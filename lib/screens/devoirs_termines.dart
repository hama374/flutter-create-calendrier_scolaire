import 'package:flutter/material.dart';

import '../services/devoir_service.dart';

class DevoirsTermines extends StatelessWidget {
  final DevoirService service;

  const DevoirsTermines({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      appBar: AppBar(
        title: const Text('Devoirs terminés'),
        backgroundColor: Colors.white,
      ),

      body: ListenableBuilder(
        listenable: service,

        builder: (context, child) {
          // Récupérer uniquement les devoirs terminés
          final termines = service.devoirs
              .where((devoir) => devoir.termine)
              .toList();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),

            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 750),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,

                  children: [
                    const Text(
                      'Retrouve tous tes devoirs accomplis.',
                      style: TextStyle(fontSize: 16),
                    ),

                    const SizedBox(height: 20),

                    // Résumé des devoirs terminés
                    Card(
                      color: const Color(0xFF16A34A),

                      child: Padding(
                        padding: const EdgeInsets.all(24),

                        child: Row(
                          children: [
                            const Icon(
                              Icons.emoji_events,
                              color: Colors.white,
                              size: 50,
                            ),

                            const SizedBox(width: 20),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Text(
                                    '${termines.length} devoir(s) terminé(s)',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 8),

                                  const Text(
                                    'Bravo pour tes efforts !',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    const Text(
                      'Mes devoirs terminés',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    // Message si aucun devoir n'est terminé
                    if (termines.isEmpty)
                      const Card(
                        color: Colors.white,

                        child: Padding(
                          padding: EdgeInsets.all(30),

                          child: Column(
                            children: [
                              Icon(
                                Icons.assignment_turned_in_outlined,
                                size: 60,
                                color: Colors.grey,
                              ),

                              SizedBox(height: 15),

                              Text(
                                'Aucun devoir terminé pour le moment.',
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 16),
                              ),

                              SizedBox(height: 8),

                              Text(
                                'Continue tes efforts !',
                                style: TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                      ),

                    // Affichage dynamique des devoirs terminés
                    ...termines.map((devoir) {
                      return Card(
                        color: Colors.white,
                        margin: const EdgeInsets.only(bottom: 12),

                        child: Padding(
                          padding: const EdgeInsets.all(16),

                          child: Row(
                            children: [
                              const CircleAvatar(
                                radius: 25,
                                backgroundColor: Color(0xFFDCFCE7),

                                child: Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                  size: 30,
                                ),
                              ),

                              const SizedBox(width: 16),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,

                                  children: [
                                    Text(
                                      devoir.titre,
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    const SizedBox(height: 5),

                                    Text(devoir.matiere),

                                    const SizedBox(height: 5),

                                    Text(
                                      'Date limite : '
                                      '${devoir.dateLimite.day}/'
                                      '${devoir.dateLimite.month}/'
                                      '${devoir.dateLimite.year}',
                                    ),

                                    const SizedBox(height: 8),

                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 5,
                                      ),

                                      decoration: BoxDecoration(
                                        color: const Color(0xFFDCFCE7),
                                        borderRadius: BorderRadius.circular(20),
                                      ),

                                      child: const Text(
                                        'Terminé',
                                        style: TextStyle(
                                          color: Colors.green,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const Icon(Icons.verified, color: Colors.green),
                            ],
                          ),
                        ),
                      );
                    }),

                    const SizedBox(height: 20),

                    const Card(
                      color: Color(0xFF4263EB),

                      child: Padding(
                        padding: EdgeInsets.all(20),

                        child: Row(
                          children: [
                            Icon(Icons.star, color: Colors.white, size: 35),

                            SizedBox(width: 15),

                            Expanded(
                              child: Text(
                                'Chaque devoir terminé est une nouvelle réussite. Continue comme ça !',

                                style: TextStyle(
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
