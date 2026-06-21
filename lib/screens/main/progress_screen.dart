import 'package:flutter/material.dart';
import '../../data/dummy_data.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';
import '../achievement/achievement_screen.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final maxSession = DummyData.weeklySessions.reduce((a, b) => a > b ? a : b);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        children: [
          const Text('Progres & Analitik',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          const Text('Pantau perkembangan kognitifmu',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.orangeDark, AppColors.orange],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${DummyData.streak} Hari',
                          style: const TextStyle(
                              color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 4),
                      const Text('Streak Berturut-turut berhenti',
                          style: TextStyle(color: Colors.white70, fontSize: 12)),
                    ],
                  ),
                ),
                const Icon(Icons.local_fire_department_rounded, color: Colors.white, size: 38),
              ],
            ),
          ),
          const SizedBox(height: 20),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Sesi Latihan',
                        style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5)),
                    const Text('Minggu Ini',
                        style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 110,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: List.generate(DummyData.weeklySessions.length, (i) {
                      final value = DummyData.weeklySessions[i];
                      final isMax = value == maxSession;
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text('$value',
                                  style: TextStyle(
                                      fontSize: 10.5,
                                      color: isMax ? AppColors.primary : AppColors.textMuted,
                                      fontWeight: FontWeight.w700)),
                              const SizedBox(height: 4),
                              Container(
                                height: 16 + (value / maxSession) * 60,
                                decoration: BoxDecoration(
                                  color: isMax ? AppColors.primary : AppColors.primaryLight,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(DummyData.weekdayLabels[i],
                                  style: const TextStyle(fontSize: 10.5, color: AppColors.textMuted)),
                            ],
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text('Performa per Skill',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15.5)),
          const SizedBox(height: 10),
          AppCard(
            child: Column(
              children: DummyData.skills.map((s) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(children: [
                            Container(
                              width: 8, height: 8,
                              decoration: BoxDecoration(color: s.color, shape: BoxShape.circle),
                            ),
                            const SizedBox(width: 8),
                            Text(s.name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                            const SizedBox(width: 6),
                            Text('${s.percent}%', style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                          ]),
                          Text(s.status,
                              style: const TextStyle(color: AppColors.primary, fontSize: 11.5, fontWeight: FontWeight.w600)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: LinearProgressIndicator(
                          value: s.percent / 100,
                          minHeight: 7,
                          backgroundColor: AppColors.border,
                          color: s.color,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Achievement Badge',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15.5)),
              Text('4 / 12 Diraih',
                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 10),
          AppCard(
            onTap: () => Navigator.push(
                context, MaterialPageRoute(builder: (_) => const AchievementScreen())),
            child: Row(
              children: DummyData.achievements.where((a) => a.earned).take(3).map((b) {
                return Expanded(
                  child: Column(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: b.color.withOpacity(0.12),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(b.icon, color: b.color, size: 22),
                      ),
                      const SizedBox(height: 6),
                      Text(b.title,
                          style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600),
                          textAlign: TextAlign.center),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
