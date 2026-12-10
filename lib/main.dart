import 'package:flutter/material.dart';

import 'screens/accueil.dart';
import 'screens/mes_devoirs.dart';
import 'services/devoir_service.dart';

void main() {
  runApp(const MonApplication());
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calendrier scolaire',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4263EB)),
      ),
      home: const NavigationPrincipale(),
    );
  }
}

class NavigationPrincipale extends StatefulWidget {
  const NavigationPrincipale({super.key});

  @override
  State<NavigationPrincipale> createState() => _NavigationPrincipaleState();
}

class _NavigationPrincipaleState extends State<NavigationPrincipale> {
  int pageActuelle = 0;

  final DevoirService service = DevoirService();

  @override
  Widget build(BuildContext context) {
    final pages = [const Accueil(), MesDevoirs(service: service)];

    return Scaffold(
      body: IndexedStack(index: pageActuelle, children: pages),

      bottomNavigationBar: NavigationBar(
        selectedIndex: pageActuelle,

        onDestinationSelected: (index) {
          setState(() {
            pageActuelle = index;
          });
        },

        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Accueil',
          ),

          NavigationDestination(
            icon: Icon(Icons.assignment_outlined),
            selectedIcon: Icon(Icons.assignment),
            label: 'Devoirs',
          ),
        ],
      ),
    );
  }
}

