import 'package:flutter/material.dart';
import '../models/models.dart';
import '../data/dummy_data.dart';

class AppState extends ChangeNotifier {
  // Bottom nav index pada MainShell
  int currentTabIndex = 0;
  void setTab(int i) {
    currentTabIndex = i;
    notifyListeners();
  }

  // Onboarding goal selection
  final Set<String> selectedGoals = {'Memori'};
  void toggleGoal(String goal) {
    if (selectedGoals.contains(goal)) {
      selectedGoals.remove(goal);
    } else {
      selectedGoals.add(goal);
    }
    notifyListeners();
  }

  // Notifications list (mutable supaya bisa didemokan kosong/terisi)
  List<NotificationItem> notifications = DummyData.buildNotifications();
  void clearNotifications() {
    notifications = [];
    notifyListeners();
  }

  void resetNotifications() {
    notifications = DummyData.buildNotifications();
    notifyListeners();
  }

  void markAllRead() {
    for (final n in notifications) {
      n.isRead = true;
    }
    notifyListeners();
  }

  // Settings toggles
  bool notifAplikasi = true;
  bool pengingatHarian = true;
  bool peringatanStreak = true;
  bool notifSosial = false;
  bool profilPublik = true;
  bool efekAnimasi = true;

  void toggleSetting(String key) {
    switch (key) {
      case 'notifAplikasi':
        notifAplikasi = !notifAplikasi;
        break;
      case 'pengingatHarian':
        pengingatHarian = !pengingatHarian;
        break;
      case 'peringatanStreak':
        peringatanStreak = !peringatanStreak;
        break;
      case 'notifSosial':
        notifSosial = !notifSosial;
        break;
      case 'profilPublik':
        profilPublik = !profilPublik;
        break;
      case 'efekAnimasi':
        efekAnimasi = !efekAnimasi;
        break;
    }
    notifyListeners();
  }
}
