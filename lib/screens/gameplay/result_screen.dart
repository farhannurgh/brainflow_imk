import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/app_state.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';
import '../main/main_shell.dart';
import 'gameplay_screen.dart';

class ResultScreen extends StatelessWidget {
  final int score;
  final int accuracy;
  final int round;
  final int maxRound;
  final double reactionTime;

  const ResultScreen({
    super.key,
    required this.score,
    required this.accuracy,
    required this.round,
    required this.maxRound,
    required this.reactionTime,
  });

  @override
  Widget build(BuildContext context) {
    final levelDone = round >= maxRound;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('🎉', style: TextStyle(fontSize: 46)),
              const SizedBox(height: 10),
              const Text('Kerja Bagus!',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              Text(
                levelDone ? 'Permainan Memori - Level $round Selesai' : 'Babak $round dari $maxRound selesai',
                style: const TextStyle(color: AppColors.textSecondary, fontSize: 13.5),
              ),
              const SizedBox(height: 24),
              AppCard(
                child: Column(
                  children: [
                    const Text('Total Skor', style: TextStyle(color: AppColors.textSecondary, fontSize: 12.5)),
                    const SizedBox(height: 6),
                    Text('${300 + score}',
                        style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w800, color: AppColors.primary)),
                    const Text('poin', style: TextStyle(color: AppColors.textMuted, fontSize: 11.5)),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: AppCard(
                      child: Column(
                        children: [
                          Text('$accuracy%',
                              style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800)),
                          const SizedBox(height: 2),
                          const Text('Akurasi', style: TextStyle(color: AppColors.textSecondary, fontSize: 11.5)),
                          const SizedBox(height: 4),
                          Text(
                            accuracy >= 75 ? 'Sangat Baik' : (accuracy >= 50 ? 'Cukup Baik' : 'Perlu Latihan'),
                            style: TextStyle(
                                color: accuracy >= 75 ? AppColors.green : AppColors.orange,
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: AppCard(
                      child: Column(
                        children: [
                          Text('${reactionTime.toStringAsFixed(1)}s',
                              style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800)),
                          const SizedBox(height: 2),
                          const Text('Waktu Reaksi', style: TextStyle(color: AppColors.textSecondary, fontSize: 11.5)),
                          const SizedBox(height: 4),
                          Text(
                            reactionTime < 1.5 ? 'Sangat Cepat' : 'Cepat',
                            style: const TextStyle(color: AppColors.blue, fontSize: 10.5, fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              AppCard(
                color: AppColors.primaryLight,
                child: Row(
                  children: [
                    const Icon(Icons.lightbulb_rounded, color: AppColors.primary, size: 18),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        levelDone
                            ? 'Selamat! Kamu siap untuk tantangan berikutnya. Klik untuk membuka daftar latihan.'
                            : 'Coba Babak ${round + 1} untuk meningkatkan skor totalmu.',
                        style: const TextStyle(color: AppColors.primary, fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pushReplacement(
                          context, MaterialPageRoute(builder: (_) => const GameplayScreen())),
                      child: const Text('Ulangi'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        context.read<AppState>().setTab(1);
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (_) => const MainShell()),
                          (route) => false,
                        );
                      },
                      child: const Text('Latihan'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (levelDone) {
                      context.read<AppState>().setTab(0);
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (_) => const MainShell()),
                        (route) => false,
                      );
                    } else {
                      Navigator.pushReplacement(
                          context, MaterialPageRoute(builder: (_) => const GameplayScreen()));
                    }
                  },
                  child: Text(levelDone ? 'Selesai →' : 'Level Berikutnya →'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
