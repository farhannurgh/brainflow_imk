import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/app_state.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';
import '../../widgets/common.dart';

class NotifikasiScreen extends StatefulWidget {
  const NotifikasiScreen({super.key});

  @override
  State<NotifikasiScreen> createState() => _NotifikasiScreenState();
}

class _NotifikasiScreenState extends State<NotifikasiScreen> {
  String _tab = 'Semua';

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final all = state.notifications;
    final list = _tab == 'Semua'
        ? all
        : all.where((n) => n.category == _tab).toList();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Notifikasi',
                    style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800)),
                TextButton(
                  onPressed: all.isEmpty
                      ? () => state.resetNotifications()
                      : () => state.clearNotifications(),
                  child: Text(
                    all.isEmpty ? 'Muat Ulang' : 'Tandai Semua',
                    style: const TextStyle(color: AppColors.primary, fontSize: 12.5, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: ['Semua', 'Latihan', 'Sosial'].map((t) {
                final selected = t == _tab;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(t),
                    selected: selected,
                    onSelected: (_) => setState(() => _tab = t),
                    selectedColor: AppColors.primary,
                    backgroundColor: AppColors.cardBg,
                    labelStyle: TextStyle(
                      color: selected ? Colors.white : AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                      fontSize: 12.5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(color: selected ? AppColors.primary : AppColors.border),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: list.isEmpty
                  ? _EmptyState(onReset: () => state.resetNotifications())
                  : ListView.separated(
                      itemCount: list.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      padding: const EdgeInsets.only(bottom: 20),
                      itemBuilder: (context, i) {
                        final n = list[i];
                        return AppCard(
                          onTap: () => setState(() => n.isRead = true),
                          color: n.isRead ? AppColors.cardBg : AppColors.primaryLight.withOpacity(0.5),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: n.color.withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(n.icon, color: n.color, size: 20),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(n.title,
                                        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5)),
                                    const SizedBox(height: 3),
                                    Text(n.subtitle,
                                        style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        if (n.tag != null) ...[
                                          TagChip(label: n.tag!, color: n.color),
                                          const SizedBox(width: 8),
                                        ],
                                        Text(n.time,
                                            style: const TextStyle(color: AppColors.textMuted, fontSize: 11)),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final VoidCallback onReset;
  const _EmptyState({required this.onReset});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.notifications_rounded, color: AppColors.primary, size: 36),
          ),
          const SizedBox(height: 20),
          const Text('Semua Sudah Terbaca!',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
          const SizedBox(height: 8),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 30),
            child: Text(
              'Tidak ada notifikasi baru saat ini.\nKami akan memberitahu kamu ketika ada update penting.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary, fontSize: 12.5, height: 1.5),
            ),
          ),
          const SizedBox(height: 18),
          ElevatedButton(
            onPressed: onReset,
            style: ElevatedButton.styleFrom(minimumSize: const Size(180, 44)),
            child: const Text('Lihat Semua Notif'),
          ),
        ],
      ),
    );
  }
}
