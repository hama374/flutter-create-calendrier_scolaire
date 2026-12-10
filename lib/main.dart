import 'package:flutter/material.dart';

import 'screens/accueil.dart';
import 'screens/mes_devoirs.dart';
import 'screens/calendrier.dart';
import 'screens/rappels.dart';
import 'screens/progression.dart';
import 'screens/devoirs_termines.dart';
import 'services/devoir_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final service = DevoirService();

  // Charger les devoirs sauvegardés
  await service.charger();

  runApp(MonApplication(service: service));
}

class MonApplication extends StatelessWidget {
  final DevoirService service;

  const MonApplication({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calendrier scolaire',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4263EB)),
      ),
      home: NavigationPrincipale(service: service),
    );
  }
}

class NavigationPrincipale extends StatefulWidget {
  final DevoirService service;

  const NavigationPrincipale({super.key, required this.service});

  @override
  State<NavigationPrincipale> createState() => _NavigationPrincipaleState();
}

class _NavigationPrincipaleState extends State<NavigationPrincipale> {
  int pageActuelle = 0;

  // Navigation entre les interfaces
  void changerPage(int index) {
    setState(() {
      pageActuelle = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      Accueil(service: widget.service, onNavigation: changerPage),
      MesDevoirs(service: widget.service),
      Calendrier(service: widget.service),
      Rappels(service: widget.service),
      Progression(service: widget.service),
      DevoirsTermines(service: widget.service),
    ];

    return Scaffold(
      body: IndexedStack(index: pageActuelle, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: pageActuelle,
        onDestinationSelected: changerPage,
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
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month),
            label: 'Calendrier',
          ),
          NavigationDestination(
            icon: Icon(Icons.notifications_outlined),
            selectedIcon: Icon(Icons.notifications),
            label: 'Rappels',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart),
            label: 'Progression',
          ),
          NavigationDestination(
            icon: Icon(Icons.check_circle_outline),
            selectedIcon: Icon(Icons.check_circle),
            label: 'Terminés',
          ),
        ],
      ),
    );
  }
}
