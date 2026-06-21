import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import 'onboarding_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Row(
              children: const [
                Text('Buat Akun Baru ',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                Text('✨', style: TextStyle(fontSize: 20)),
              ],
            ),
            const SizedBox(height: 6),
            const Text(
              'Daftar agar progres latihanmu tersimpan',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
            ),
            const SizedBox(height: 28),
            const Text('Nama', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
            const SizedBox(height: 8),
            const TextField(
              decoration: InputDecoration(hintText: 'Masukkan nama kamu'),
            ),
            const SizedBox(height: 18),
            const Text('Email', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
            const SizedBox(height: 8),
            const TextField(
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(hintText: 'Masukkan email aktif'),
            ),
            const SizedBox(height: 18),
            const Text('Password', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
            const SizedBox(height: 8),
            TextField(
              obscureText: _obscure,
              decoration: InputDecoration(
                hintText: 'Buat kata sandi',
                suffixIcon: IconButton(
                  icon: Icon(_obscure
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                      size: 20, color: AppColors.textMuted),
                  onPressed: () => setState(() => _obscure = !_obscure),
                ),
              ),
            ),
            const SizedBox(height: 28),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const OnboardingScreen()),
              ),
              child: const Text('Daftar & Lanjut →'),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
