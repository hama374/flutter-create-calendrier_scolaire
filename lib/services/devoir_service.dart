import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/devoir.dart';

class DevoirService extends ChangeNotifier {
  final List<Devoir> devoirs = [];

  static const String cle = 'liste_devoirs';

  // Charger les devoirs enregistrés
  Future<void> charger() async {
    final prefs = await SharedPreferences.getInstance();

    final donnees = prefs.getString(cle);

    if (donnees != null) {
      final List liste = jsonDecode(donnees);

      devoirs.clear();

      devoirs.addAll(
        liste.map(
          (element) => Devoir.fromJson(element),
        ),
      );
    }

    notifyListeners();
  }

  // Sauvegarder les devoirs
  Future<void> sauvegarder() async {
    final prefs = await SharedPreferences.getInstance();

    final donnees = jsonEncode(
      devoirs.map((devoir) => devoir.toJson()).toList(),
    );

    await prefs.setString(cle, donnees);
  }

  // Ajouter un devoir
  void ajouterDevoir(Devoir devoir) {
    devoirs.add(devoir);
    sauvegarder();
    notifyListeners();
  }

  // Modifier un devoir
  void modifierDevoir(int index, Devoir devoir) {
    devoirs[index] = devoir;
    sauvegarder();
    notifyListeners();
  }

  // Supprimer un devoir
  void supprimerDevoir(int index) {
    devoirs.removeAt(index);
    sauvegarder();
    notifyListeners();
  }

  // Modifier l'état d'un devoir
  void changerEtat(int index, bool termine) {
    devoirs[index].termine = termine;
    sauvegarder();
    notifyListeners();
  }

  // Calculer la progression
  double calculerProgression() {
    if (devoirs.isEmpty) return 0;

    final termines = devoirs.where((d) => d.termine).length;

    return (termines / devoirs.length) * 100;
  }
}