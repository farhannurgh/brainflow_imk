import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/app_state.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';
import '../../widgets/confirm_dialog.dart';
import '../auth/welcome_screen.dart';
import '../auth/splash_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Pengaturan'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          _sectionLabel('Notifikasi'),
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _switchRow(Icons.notifications_active_outlined, 'Notifikasi Aplikasi',
                    state.notifAplikasi, () => state.toggleSetting('notifAplikasi')),
                const Divider(height: 1, indent: 56),
                _switchRow(Icons.access_time_rounded, 'Pengingat Harian',
                    state.pengingatHarian, () => state.toggleSetting('pengingatHarian'),
                    trailingText: '07:00'),
                const Divider(height: 1, indent: 56),
                _switchRow(Icons.local_fire_department_outlined, 'Peringatan Streak',
                    state.peringatanStreak, () => state.toggleSetting('peringatanStreak')),
                const Divider(height: 1, indent: 56),
                _switchRow(Icons.diversity_3_outlined, 'Notif Sosial',
                    state.notifSosial, () => state.toggleSetting('notifSosial')),
              ],
            ),
          ),
          const SizedBox(height: 18),
          _sectionLabel('Tampilan'),
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _navRow(Icons.palette_outlined, 'Tema', value: 'Terang'),
                const Divider(height: 1, indent: 56),
                _navRow(Icons.language_outlined, 'Bahasa', value: 'Indonesia'),
                const Divider(height: 1, indent: 56),
                _switchRow(Icons.auto_awesome_outlined, 'Efek Animasi',
                    state.efekAnimasi, () => state.toggleSetting('efekAnimasi')),
              ],
            ),
          ),
          const SizedBox(height: 18),
          _sectionLabel('Privasi & Keamanan'),
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _navRow(Icons.lock_outline_rounded, 'Ganti Password'),
                const Divider(height: 1, indent: 56),
                _switchRow(Icons.public_rounded, 'Profil Publik',
                    state.profilPublik, () => state.toggleSetting('profilPublik')),
                const Divider(height: 1, indent: 56),
                _navRow(Icons.account_circle_outlined, 'Akun Terhubung', value: 'Google'),
              ],
            ),
          ),
          const SizedBox(height: 18),
          _sectionLabel('Data & Penyimpanan'),
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _navRow(Icons.download_outlined, 'Ekspor Data Progres'),
                const Divider(height: 1, indent: 56),
                _navRow(Icons.delete_sweep_outlined, 'Hapus Cache', value: '12 MB'),
              ],
            ),
          ),
          const SizedBox(height: 18),
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.delete_forever_rounded, color: AppColors.red),
                  title: const Text('Hapus Akun',
                      style: TextStyle(color: AppColors.red, fontWeight: FontWeight.w600, fontSize: 13.5)),
                  onTap: () async {
                    final confirmed = await showConfirmDialog(
                      context: context,
                      message: 'Pengingat: Anda akan menghapus akun ini dan perlu buat akun kembali untuk mengakses fitur aplikasi.',
                      confirmLabel: 'Hapus Akun',
                      confirmIcon: Icons.delete_forever_rounded,
                    );
                    if (confirmed == true && context.mounted) {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (_) => const SplashScreen()),
                        (route) => false,
                      );
                    }
                  },
                ),
                const Divider(height: 1, indent: 56),
                ListTile(
                  leading: const Icon(Icons.logout_rounded, color: AppColors.red),
                  title: const Text('Keluar dari Akun',
                      style: TextStyle(color: AppColors.red, fontWeight: FontWeight.w600, fontSize: 13.5)),
                  onTap: () async {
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
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 8, left: 4),
        child: Text(text,
            style: const TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.w700, fontSize: 12.5)),
      );

  Widget _switchRow(IconData icon, String label, bool value, VoidCallback onTap, {String? trailingText}) {
    return ListTile(
      leading: Icon(icon, color: AppColors.textPrimary, size: 21),
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailingText != null)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Text(trailingText, style: const TextStyle(color: AppColors.textMuted, fontSize: 12.5)),
            ),
          Switch(value: value, activeColor: AppColors.primary, onChanged: (_) => onTap()),
        ],
      ),
    );
  }

  Widget _navRow(IconData icon, String label, {String? value}) {
    return ListTile(
      leading: Icon(icon, color: AppColors.textPrimary, size: 21),
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (value != null)
            Padding(
              padding: const EdgeInsets.only(right: 4),
              child: Text(value, style: const TextStyle(color: AppColors.textMuted, fontSize: 12.5)),
            ),
          const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted, size: 20),
        ],
      ),
    );
  }
}
