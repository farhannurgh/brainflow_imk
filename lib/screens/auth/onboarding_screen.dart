import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/app_state.dart';
import '../../theme/app_colors.dart';
import '../main/main_shell.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  static const _goals = [
    (key: 'Memori', subtitle: 'Tingkatkan daya ingat', icon: '🧠'),
    (key: 'Fokus', subtitle: 'Kurangi distraksi', icon: '🎯'),
    (key: 'Logika', subtitle: 'Asah penalaran', icon: '🧩'),
    (key: 'Kecepatan', subtitle: 'Berpikir lebih cepat', icon: '⚡'),
  ];

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const MainShell()),
              (route) => false,
            ),
            child: const Text('Lewati',
                style: TextStyle(color: AppColors.textSecondary)),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: const LinearProgressIndicator(
                value: 0.5,
                minHeight: 6,
                backgroundColor: AppColors.border,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 18),
            const Text('Langkah 1 dari 2',
                style: TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                    fontSize: 12.5)),
            const SizedBox(height: 6),
            const Text('Apa yang ingin\nkamu tingkatkan?',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, height: 1.2)),
            const SizedBox(height: 6),
            const Text('Pilih satu atau lebih tujuan latihanmu',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
            const SizedBox(height: 22),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 1.05,
                children: _goals.map((g) {
                  final selected = state.selectedGoals.contains(g.key);
                  return InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () => state.toggleGoal(g.key),
                    child: Container(
                      decoration: BoxDecoration(
                        color: selected ? AppColors.primaryLight : AppColors.cardBg,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: selected ? AppColors.primary : AppColors.border,
                          width: selected ? 1.6 : 1,
                        ),
                      ),
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(g.icon, style: const TextStyle(fontSize: 26)),
                          const Spacer(),
                          Text(g.key,
                              style: const TextStyle(
                                  fontWeight: FontWeight.w700, fontSize: 15)),
                          const SizedBox(height: 2),
                          Text(g.subtitle,
                              style: const TextStyle(
                                  color: AppColors.textSecondary, fontSize: 11.5)),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const MainShell()),
                (route) => false,
              ),
              child: const Text('Lanjut →'),
            ),
            const SizedBox(height: 8),
            Center(
              child: Text('${state.selectedGoals.length} tujuan dipilih',
                  style: const TextStyle(color: AppColors.textMuted, fontSize: 12)),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
