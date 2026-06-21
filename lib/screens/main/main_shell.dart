import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/app_state.dart';
import '../../widgets/app_bottom_nav.dart';
import 'dashboard_screen.dart';
import 'latihan_screen.dart';
import 'progress_screen.dart';
import 'notifikasi_screen.dart';
import 'profile_screen.dart';

class MainShell extends StatelessWidget {
  const MainShell({super.key});

  @override
  Widget build(BuildContext context) {
    final index = context.watch<AppState>().currentTabIndex;
    return Scaffold(
      body: IndexedStack(
        index: index,
        children: const [
          DashboardScreen(),
          LatihanScreen(),
          ProgressScreen(),
          NotifikasiScreen(),
          ProfileScreen(),
        ],
      ),
      bottomNavigationBar: const AppBottomNav(),
    );
  }
}
