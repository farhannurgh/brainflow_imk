import 'package:flutter/material.dart';
import '../../data/dummy_data.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';

class AchievementScreen extends StatelessWidget {
  const AchievementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final total = DummyData.achievements.length;
    final earned = DummyData.achievements.where((a) => a.earned).length;
    final percent = ((earned / total) * 100).round();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Achievement'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          AppCard(
            child: Row(
              children: [
                _stat('$earned', 'Diraih'),
                _divider(),
                _stat('${total - earned}', 'Tersisa'),
                _divider(),
                _stat('$percent%', 'Progres'),
              ],
            ),
          ),
          const SizedBox(height: 18),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: DummyData.achievements.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.85,
            ),
            itemBuilder: (context, i) {
              final b = DummyData.achievements[i];
              return AppCard(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                    ),
                    builder: (_) => Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 60, height: 60,
                            decoration: BoxDecoration(
                              color: (b.earned ? b.color : AppColors.textMuted).withOpacity(0.12),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(b.icon, color: b.earned ? b.color : AppColors.textMuted, size: 28),
                          ),
                          const SizedBox(height: 14),
                          Text(b.title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                          const SizedBox(height: 6),
                          Text(b.subtitle,
                              textAlign: TextAlign.center,
                              style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                          const SizedBox(height: 4),
                          Text(b.earned ? 'Sudah diraih ✓' : 'Belum diraih',
                              style: TextStyle(
                                  color: b.earned ? AppColors.green : AppColors.textMuted,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12.5)),
                        ],
                      ),
                    ),
                  );
                },
                child: Opacity(
                  opacity: b.earned ? 1 : 0.45,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: b.color.withOpacity(0.12),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(b.icon, color: b.color, size: 22),
                      ),
                      const SizedBox(height: 8),
                      Text(b.title,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _stat(String value, String label) => Expanded(
        child: Column(
          children: [
            Text(value, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 17)),
            const SizedBox(height: 2),
            Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 11.5)),
          ],
        ),
      );

  Widget _divider() => Container(width: 1, height: 30, color: AppColors.border);
}
