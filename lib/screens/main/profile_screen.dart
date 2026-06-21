import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/app_state.dart';
import '../../data/dummy_data.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';
import '../../widgets/confirm_dialog.dart';
import '../achievement/achievement_screen.dart';
import '../settings/settings_screen.dart';
import '../settings/edit_profile_screen.dart';
import '../auth/welcome_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                icon: const Icon(Icons.settings_outlined),
                onPressed: () => Navigator.push(
                    context, MaterialPageRoute(builder: (_) => const SettingsScreen())),
              ),
            ],
          ),
          Center(
            child: GestureDetector(
              onTap: () => Navigator.push(
                  context, MaterialPageRoute(builder: (_) => const EditProfileScreen())),
              child: Stack(
                children: [
                  const CircleAvatar(
                    radius: 38,
                    backgroundColor: AppColors.primary,
                    child: Text('M', style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w700)),
                  ),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(color: AppColors.cardBg, shape: BoxShape.circle),
                      child: const Icon(Icons.edit, size: 14, color: AppColors.primary),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(DummyData.userName,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          ),
          Center(
            child: Text(DummyData.userEmail,
                style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
          ),
          const SizedBox(height: 8),
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text('Level ${DummyData.userLevel} • ${DummyData.userLevelTitle}',
                  style: const TextStyle(color: AppColors.primary, fontSize: 11.5, fontWeight: FontWeight.w700)),
            ),
          ),
          const SizedBox(height: 20),
          AppCard(
            child: Row(
              children: [
                _stat('${DummyData.sesi}', 'Sesi'),
                _divider(),
                _stat('${DummyData.streak}', 'Streak'),
                _divider(),
                _stat('${DummyData.badge}', 'Badge'),
                _divider(),
                _stat('${(DummyData.xp / 1000).toStringAsFixed(1)}k', 'XP'),
              ],
            ),
          ),
          const SizedBox(height: 14),
          AppCard(
            color: AppColors.primary,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Progres ke Level 9',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13.5)),
                const SizedBox(height: 4),
                Text('${DummyData.xp} / ${DummyData.xpNext} XP terkumpul',
                    style: const TextStyle(color: Colors.white70, fontSize: 11.5)),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: LinearProgressIndicator(
                    value: DummyData.xp / DummyData.xpNext,
                    minHeight: 8,
                    backgroundColor: Colors.white24,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          AppCard(
            padding: EdgeInsets.zero,
            child: ListTile(
              onTap: () => Navigator.push(
                  context, MaterialPageRoute(builder: (_) => const AchievementScreen())),
              leading: const Icon(Icons.emoji_events_rounded, color: AppColors.yellow),
              title: const Text('Achievement', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5)),
              trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
            ),
          ),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.red,
              side: const BorderSide(color: AppColors.red),
              backgroundColor: AppColors.red.withOpacity(0.05),
            ),
            onPressed: () async {
              final confirmed = await showConfirmDialog(
                context: context,
                message: 'Pengingat: Anda akan keluar dari akun ini dan perlu login kembali untuk mengakses fitur aplikasi.',
                confirmLabel: 'Keluar dari Akun',
                confirmIcon: Icons.logout_rounded,
              );
              if (confirmed == true && context.mounted) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const WelcomeScreen()),
                  (route) => false,
                );
              }
            },
            icon: const Icon(Icons.logout_rounded, size: 18),
            label: const Text('Keluar dari Akun'),
          ),
        ],
      ),
    );
  }

  Widget _stat(String value, String label) => Expanded(
        child: Column(
          children: [
            Text(value, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
            const SizedBox(height: 2),
            Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 11)),
          ],
        ),
      );

  Widget _divider() => Container(width: 1, height: 30, color: AppColors.border);
}
