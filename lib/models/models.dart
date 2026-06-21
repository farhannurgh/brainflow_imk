import 'package:flutter/material.dart';

class LatihanItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final String difficulty; // Mudah, Sedang, Sulit
  final String duration;

  const LatihanItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.difficulty,
    required this.duration,
  });
}

class SkillProgress {
  final String name;
  final int percent;
  final Color color;
  final String status;

  const SkillProgress({
    required this.name,
    required this.percent,
    required this.color,
    required this.status,
  });
}

class NotificationItem {
  final String title;
  final String subtitle;
  final String time;
  final IconData icon;
  final Color color;
  final String? tag;
  final String category; // Latihan, Sosial
  bool isRead;

  NotificationItem({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.icon,
    required this.color,
    required this.category,
    this.tag,
    this.isRead = false,
  });
}

class AchievementBadge {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool earned;
  final Color color;

  const AchievementBadge({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    this.earned = true,
  });
}
