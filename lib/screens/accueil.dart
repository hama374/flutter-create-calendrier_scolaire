import 'package:flutter/material.dart';

class Accueil extends StatelessWidget {
  const Accueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text('Accueil'),
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF4263EB),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Bonjour 👋', style: TextStyle(color: Colors.white)),
                  SizedBox(height: 10),
                  Text(
                    'Prêt à avancer aujourd’hui ?',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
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
            const SizedBox(height: 25),
            const Text(
              'Accès rapide',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.5,
              children: [
                carte(Icons.assignment, 'Mes devoirs'),
                carte(Icons.calendar_month, 'Calendrier'),
                carte(Icons.bar_chart, 'Progression'),
                carte(Icons.notifications, 'Rappels'),
              ],
            ),
            const SizedBox(height: 25),
            const Text(
              'Aujourd’hui',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const Card(
              child: ListTile(
                leading: Icon(Icons.assignment),
                title: Text('Mes devoirs à venir'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget carte(IconData icone, String titre) {
    return Card(
      color: Colors.white,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icone, color: const Color(0xFF4263EB), size: 30),
          const SizedBox(height: 10),
          Text(titre),
        ],
      ),
    );
  }
}
