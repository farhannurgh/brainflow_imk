import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import 'result_screen.dart';

class GameplayScreen extends StatefulWidget {
  const GameplayScreen({super.key});

  @override
  State<GameplayScreen> createState() => _GameplayScreenState();
}

enum _GamePhase { showing, guessing }

class _GameplayScreenState extends State<GameplayScreen> {
  static const int _gridCount = 16; // 4 x 4
  static const int _patternSize = 5;
  static const int _showSeconds = 3;
  static const int _totalSeconds = 25;

  late List<int> _pattern;
  final Set<int> _selected = {};
  _GamePhase _phase = _GamePhase.showing;
  int _secondsLeft = _showSeconds;
  Timer? _timer;
  int _round = 3; // sesuai mockup: 3/5 progress
  static const int _maxRound = 5;

  @override
  void initState() {
    super.initState();
    _startRound();
  }

  void _startRound() {
    final rand = Random();
    final all = List.generate(_gridCount, (i) => i)..shuffle(rand);
    _pattern = all.take(_patternSize).toList();
    _selected.clear();
    _phase = _GamePhase.showing;
    _secondsLeft = _showSeconds;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      setState(() {
        _secondsLeft--;
        if (_secondsLeft <= 0) {
          if (_phase == _GamePhase.showing) {
            _phase = _GamePhase.guessing;
            _secondsLeft = _totalSeconds;
          } else {
            t.cancel();
            _submit();
          }
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _toggleCell(int i) {
    if (_phase != _GamePhase.guessing) return;
    setState(() {
      if (_selected.contains(i)) {
        _selected.remove(i);
      } else {
        _selected.add(i);
      }
    });
  }

  void _submit() {
    _timer?.cancel();
    final correct = _selected.where((i) => _pattern.contains(i)).length;
    final wrong = _selected.where((i) => !_pattern.contains(i)).length;
    final score = (correct * 30 - wrong * 10).clamp(0, 999);
    final accuracy = _selected.isEmpty ? 0 : ((correct / _patternSize) * 100).round();

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => ResultScreen(
          score: score,
          accuracy: accuracy,
          round: _round,
          maxRound: _maxRound,
          reactionTime: (1.0 + Random().nextDouble() * 1.0),
        ),
      ),
    );
  }

  String _fmt(int s) {
    final m = (s ~/ 60).toString().padLeft(2, '0');
    final sec = (s % 60).toString().padLeft(2, '0');
    return '$m:$sec';
  }

  @override
  Widget build(BuildContext context) {
    final isShowing = _phase == _GamePhase.showing;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: _round / _maxRound,
                        minHeight: 6,
                        backgroundColor: AppColors.border,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text('Level 2',
                        style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700, fontSize: 12)),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _infoCard(Icons.timer_outlined,
                        _fmt(_secondsLeft), isShowing ? 'Bersiap' : 'Sisa Waktu'),
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: _infoCard(Icons.star_rounded, '${_selected.length * 30}', 'Skor')),
                  const SizedBox(width: 10),
                  Expanded(child: _infoCard(Icons.flag_rounded, '$_round/$_maxRound', 'Progres')),
                ],
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Text(isShowing ? '🧠' : '👆', style: const TextStyle(fontSize: 16)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        isShowing
                            ? 'Ingat pola yang menyala, lalu pilih ulang polanya!'
                            : 'Sekarang pilih ulang kotak yang menyala tadi!',
                        style: const TextStyle(fontSize: 12.5, color: AppColors.primary, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Expanded(
                child: GridView.builder(
                  itemCount: _gridCount,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                  ),
                  itemBuilder: (context, i) {
                    final isPattern = _pattern.contains(i);
                    final isSelected = _selected.contains(i);
                    Color color;
                    if (isShowing) {
                      color = isPattern ? AppColors.primary : AppColors.cardBg;
                    } else {
                      color = isSelected ? AppColors.primary : AppColors.cardBg;
                    }
                    return GestureDetector(
                      onTap: () => _toggleCell(i),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: color == AppColors.cardBg ? AppColors.border : Colors.transparent,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  const _LegendDot(color: AppColors.cardBg, label: 'Pola ditampilkan', bordered: true),
                  const SizedBox(width: 14),
                  const _LegendDot(color: AppColors.primary, label: 'Pilihanmu'),
                  const SizedBox(width: 14),
                  const _LegendDot(color: AppColors.green, label: 'Benar'),
                ],
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isShowing ? null : _submit,
                  child: Text(isShowing ? 'Hafalkan pola...' : 'Kirim Jawaban →'),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Tombol pause dipindahkan ke bagian atas agar dekat dengan timer.',
                style: const TextStyle(color: AppColors.textMuted, fontSize: 10.5),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoCard(IconData icon, String value, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 3)),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, size: 16, color: AppColors.primary),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
          Text(label, style: const TextStyle(fontSize: 10, color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;
  final bool bordered;
  const _LegendDot({required this.color, required this.label, this.bordered = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
            border: bordered ? Border.all(color: AppColors.border) : null,
          ),
        ),
        const SizedBox(width: 5),
        Text(label, style: const TextStyle(fontSize: 10.5, color: AppColors.textSecondary)),
      ],
    );
  }
}
