import 'package:flutter/material.dart';
import '../models/models.dart';
import '../theme/app_colors.dart';

class DummyData {
  DummyData._();

  static const userName = 'Mahesa';
  static const userEmail = 'mahesa@email.com';
  static const userLevel = 8;
  static const userLevelTitle = 'Advanced Trainer';
  static const totalSkor = 1240;
  static const akurasi = 82;
  static const streak = 5;
  static const sesi = 247;
  static const badge = 12;
  static const xp = 4200;
  static const xpNext = 6000;

  static const latihan = <LatihanItem>[
    LatihanItem(
      title: 'Permainan Memori',
      subtitle: 'Hafal pola visual, pengulangan pola',
      icon: Icons.psychology_alt_rounded,
      color: AppColors.primary,
      difficulty: 'Sedang',
      duration: '8 menit',
    ),
    LatihanItem(
      title: 'Teka-teki Logika',
      subtitle: 'Selesaikan teka-teki penalaran',
      icon: Icons.extension_rounded,
      color: AppColors.green,
      difficulty: 'Sedang',
      duration: '10 menit',
    ),
    LatihanItem(
      title: 'Tantangan Reaksi',
      subtitle: 'Uji kecepatan berpikir & respon',
      icon: Icons.bolt_rounded,
      color: AppColors.orange,
      difficulty: 'Sulit',
      duration: '5 menit',
    ),
    LatihanItem(
      title: 'Latihan Fokus',
      subtitle: 'Latih konsentrasi & perhatian',
      icon: Icons.center_focus_strong_rounded,
      color: AppColors.blue,
      difficulty: 'Mudah',
      duration: '5 menit',
    ),
  ];

  static const skills = <SkillProgress>[
    SkillProgress(name: 'Memori', percent: 82, color: AppColors.primary, status: 'Latih sekarang'),
    SkillProgress(name: 'Fokus', percent: 68, color: AppColors.blue, status: 'Latih sekarang'),
    SkillProgress(name: 'Logika', percent: 74, color: AppColors.green, status: 'Latih sekarang'),
    SkillProgress(name: 'Kecepatan', percent: 55, color: AppColors.orange, status: 'Latih sekarang'),
  ];

  static List<AchievementBadge> achievements = [
    const AchievementBadge(title: 'First Win', subtitle: 'Menangkan latihan pertamamu', icon: Icons.emoji_events_rounded, color: AppColors.yellow),
    const AchievementBadge(title: 'Streak 7', subtitle: '7 hari latihan berturut-turut', icon: Icons.local_fire_department_rounded, color: AppColors.orange),
    const AchievementBadge(title: 'Memory Pro', subtitle: 'Skor sempurna di Permainan Memori', icon: Icons.psychology_alt_rounded, color: AppColors.primary),
    const AchievementBadge(title: 'Top Score', subtitle: 'Masuk 10 besar mingguan', icon: Icons.bar_chart_rounded, color: AppColors.blue),
    const AchievementBadge(title: 'Speed Demon', subtitle: 'Selesaikan latihan reaksi <10 detik', icon: Icons.bolt_rounded, color: AppColors.red),
    const AchievementBadge(title: 'Focus King', subtitle: '20 sesi latihan fokus', icon: Icons.center_focus_strong_rounded, color: AppColors.green),
    const AchievementBadge(title: 'Champion', subtitle: 'Menang lomba mingguan', icon: Icons.military_tech_rounded, color: AppColors.yellow, earned: false),
    const AchievementBadge(title: 'Legendary', subtitle: 'Capai level 50', icon: Icons.workspace_premium_rounded, color: AppColors.primary, earned: false),
    const AchievementBadge(title: 'Logic Master', subtitle: 'Selesaikan semua teka-teki sulit', icon: Icons.extension_rounded, color: AppColors.green, earned: false),
    const AchievementBadge(title: 'Night Owl', subtitle: 'Latihan tengah malam', icon: Icons.nightlight_round, color: AppColors.blue, earned: false),
    const AchievementBadge(title: 'Social Star', subtitle: 'Undang 5 teman', icon: Icons.diversity_3_rounded, color: AppColors.orange, earned: false),
    const AchievementBadge(title: 'Perfect Week', subtitle: 'Latihan 7 hari penuh', icon: Icons.star_rounded, color: AppColors.yellow, earned: false),
  ];

  static List<NotificationItem> buildNotifications() => [
        NotificationItem(
          title: 'Streak 7 hari tercapai!',
          subtitle: 'Kamu meraih badge "Memory Pro". Lanjutkan!',
          time: 'Hari ini',
          icon: Icons.local_fire_department_rounded,
          color: AppColors.orange,
          tag: 'Latihan',
          category: 'Latihan',
        ),
        NotificationItem(
          title: 'Kamu meraih badge "Memory Pro"!',
          subtitle: 'Skor sempurna di latihan memori berturut-turut.',
          time: 'Hari ini',
          icon: Icons.emoji_events_rounded,
          color: AppColors.yellow,
          category: 'Latihan',
        ),
        NotificationItem(
          title: 'Andi Pratama menantangmu',
          subtitle: 'Klik untuk melihat tantangan dan membalasnya.',
          time: 'Kemarin',
          icon: Icons.diversity_3_rounded,
          color: AppColors.blue,
          tag: 'Sosial',
          category: 'Sosial',
        ),
        NotificationItem(
          title: 'Tips hari ini: Teknik Chunking',
          subtitle: 'Pelajari cara mengelompokkan informasi lebih efektif.',
          time: '2 hari lalu',
          icon: Icons.lightbulb_rounded,
          color: AppColors.green,
          category: 'Latihan',
        ),
        NotificationItem(
          title: 'Ringkasan progres mingguan kamu sudah siap',
          subtitle: 'Lihat statistik progresmu minggu ini.',
          time: '3 hari lalu',
          icon: Icons.bar_chart_rounded,
          color: AppColors.primary,
          category: 'Latihan',
        ),
        NotificationItem(
          title: 'Level memori kamu naik ke Level 9',
          subtitle: 'Tingkat kesulitan baru sudah terbuka.',
          time: '4 hari lalu',
          icon: Icons.trending_up_rounded,
          color: AppColors.green,
          category: 'Latihan',
        ),
        NotificationItem(
          title: 'Pengingat: Sesi latihan harian belum dilakukan',
          subtitle: 'Jangan putuskan streak kamu sekarang!',
          time: 'Kemarin 21:00',
          icon: Icons.notifications_active_rounded,
          color: AppColors.red,
          category: 'Latihan',
        ),
      ];

  static const weeklySessions = <int>[4, 2, 6, 3, 5, 1, 2]; // Sen..Min
  static const weekdayLabels = ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'];
}
