import 'package:flutter/material.dart';

import 'screens/accueil.dart';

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
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4263EB)),
        useMaterial3: true,
      ),
      home: const Accueil(),
    );
  }
}
