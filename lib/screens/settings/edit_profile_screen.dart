import 'package:flutter/material.dart';
import '../../data/dummy_data.dart';
import '../../theme/app_colors.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  String _gender = 'Perempuan';
  final Set<String> _targets = {'Memori', 'Fokus'};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Edit Profil'),
        actions: [
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Profil berhasil disimpan (dummy)')),
              );
              Navigator.pop(context);
            },
            child: const Text('Simpan', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Center(
            child: Stack(
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundColor: AppColors.primary,
                  child: Text('R', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w700)),
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: const BoxDecoration(color: AppColors.cardBg, shape: BoxShape.circle),
                    child: const Icon(Icons.camera_alt_rounded, size: 14, color: AppColors.primary),
                  ),
                ),
              ],
            ),
          ),
          Center(
            child: TextButton(
              onPressed: () {},
              child: const Text('Ganti Foto Profil', style: TextStyle(color: AppColors.primary, fontSize: 12.5)),
            ),
          ),
          const SizedBox(height: 8),
          _label('Nama Lengkap'),
          TextFormField(initialValue: DummyData.userName, decoration: const InputDecoration()),
          const SizedBox(height: 14),
          _label('Username'),
          TextFormField(initialValue: '@rania.p', decoration: const InputDecoration()),
          const SizedBox(height: 14),
          _label('Email'),
          TextFormField(initialValue: 'rania.putri@gmail.com', decoration: const InputDecoration()),
          const SizedBox(height: 14),
          _label('Tanggal Lahir'),
          TextFormField(initialValue: '14 Maret 2000', decoration: const InputDecoration()),
          const SizedBox(height: 14),
          _label('Jenis Kelamin'),
          Row(
            children: [
              _genderChip('Perempuan', Icons.female_rounded),
              const SizedBox(width: 10),
              _genderChip('Laki-laki', Icons.male_rounded),
            ],
          ),
          const SizedBox(height: 14),
          _label('Target Latihan'),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: ['Memori', 'Fokus', 'Logika', 'Kecepatan', 'Bahasa'].map((t) {
              final selected = _targets.contains(t);
              return FilterChip(
                label: Text(t),
                selected: selected,
                onSelected: (_) => setState(() {
                  if (selected) {
                    _targets.remove(t);
                  } else {
                    _targets.add(t);
                  }
                }),
                selectedColor: AppColors.primaryLight,
                checkmarkColor: AppColors.primary,
                labelStyle: TextStyle(
                  color: selected ? AppColors.primary : AppColors.textPrimary,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(color: selected ? AppColors.primary : AppColors.border),
                ),
                backgroundColor: AppColors.cardBg,
              );
            }).toList(),
          ),
          const SizedBox(height: 14),
          _label('Bio Singkat'),
          TextFormField(
            initialValue: 'Suka melatih otak di pagi hari ✨',
            maxLines: 3,
            decoration: const InputDecoration(),
          ),
        ],
      ),
    );
  }

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
      );

  Widget _genderChip(String label, IconData icon) {
    final selected = _gender == label;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _gender = label),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: selected ? AppColors.primaryLight : AppColors.cardBg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: selected ? AppColors.primary : AppColors.border),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: selected ? AppColors.primary : AppColors.textSecondary),
              const SizedBox(width: 6),
              Text(label,
                  style: TextStyle(
                      color: selected ? AppColors.primary : AppColors.textSecondary,
                      fontWeight: FontWeight.w600,
                      fontSize: 13)),
            ],
          ),
        ),
      ),
    );
  }
}
