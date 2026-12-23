import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/student_settings_provider.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/design_system.dart';
import '../../../../core/widgets/fintech_bouncing_widget.dart';

class StudyTimerScreen extends ConsumerStatefulWidget {
  const StudyTimerScreen({super.key});

  @override
  ConsumerState<StudyTimerScreen> createState() => _StudyTimerScreenState();
}

class _StudyTimerScreenState extends ConsumerState<StudyTimerScreen> {
  static const Map<String, int> _presets = {
    'Pomodoro (25m)': 25,
    'Deep Study (50m)': 50,
    'Quick Sprint (15m)': 15,
    'Short Break (5m)': 5,
  };

  String _selectedPreset = 'Pomodoro (25m)';
  int _totalSeconds = 25 * 60;
  int _remainingSeconds = 25 * 60;
  bool _isRunning = false;
  Timer? _timer;
  final TextEditingController _subjectCtrl = TextEditingController(text: 'Exam Prep');

  @override
  void dispose() {
    _timer?.cancel();
    _subjectCtrl.dispose();
    super.dispose();
  }

  void _selectPreset(String preset) {
    _timer?.cancel();
    final mins = _presets[preset] ?? 25;
    setState(() {
      _selectedPreset = preset;
      _totalSeconds = mins * 60;
      _remainingSeconds = mins * 60;
      _isRunning = false;
    });
  }

  void _toggleTimer() {
    if (_isRunning) {
      _timer?.cancel();
      setState(() => _isRunning = false);
      return;
    }

    setState(() => _isRunning = true);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) async {
      if (_remainingSeconds <= 1) {
        timer.cancel();
        final completedMins = _totalSeconds ~/ 60;
        if (_selectedPreset != 'Short Break (5m)') {
          await ref
              .read(studentSettingsProvider.notifier)
              .recordPomodoroSession(completedMins);
        }
        if (mounted) {
          setState(() {
            _isRunning = false;
            _remainingSeconds = 0;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Session complete! +$completedMins focus mins logged for ${_subjectCtrl.text.trim().isEmpty ? "Study" : _subjectCtrl.text.trim()}.',
              ),
              backgroundColor: AppColors.positive(context),
            ),
          );
        }
      } else {
        setState(() => _remainingSeconds--);
      }
    });
  }

  void _resetTimer() {
    _timer?.cancel();
    setState(() {
      _isRunning = false;
      _remainingSeconds = _totalSeconds;
    });
  }

  Future<void> _logManualQuickSession() async {
    final mins = _totalSeconds ~/ 60;
    await ref.read(studentSettingsProvider.notifier).recordPomodoroSession(mins);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('+$mins mins study session added to focus streak!'),
          backgroundColor: AppColors.positive(context),
        ),
      );
    }
  }

  String _formatTimer(int seconds) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final stats = ref.watch(studentSettingsProvider);
    final primary = AppColors.primary(context);
    final solidPrimary = AppColors.solidPrimary(context);
    final positive = AppColors.positive(context);
    final progress = _totalSeconds > 0
        ? 1.0 - (_remainingSeconds / _totalSeconds)
        : 0.0;

    return Scaffold(
      appBar: AppBar(title: const Text('Focus & Study Timer')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
        children: [
          // Stats Header
          Row(
            children: [
              Expanded(
                child: AppSurfaceCard(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'SESSIONS COMPLETED',
                        style: AppTypography.microLabel(
                          AppColors.textSecondary(context),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${stats.pomodoroSessions}',
                        style: AppTypography.cardValue(primary, size: 22),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: AppSurfaceCard(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'TOTAL FOCUS TIME',
                        style: AppTypography.microLabel(
                          AppColors.textSecondary(context),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${(stats.pomodoroTotalMinutes / 60).toStringAsFixed(1)} hrs',
                        style: AppTypography.cardValue(positive, size: 22),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Presets
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _presets.keys.map((preset) {
                final selected = preset == _selectedPreset;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FintechBounce(
                    onTap: () => _selectPreset(preset),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        color: selected
                            ? solidPrimary
                            : AppColors.card(context),
                        borderRadius: BorderRadius.circular(AppRadii.pill),
                        border: Border.all(
                          color: selected
                              ? solidPrimary
                              : AppColors.border(context),
                        ),
                      ),
                      child: Text(
                        preset,
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: selected
                              ? Colors.white
                              : AppColors.textPrimary(context),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 24),

          // Timer Ring Card
          AppSurfaceCard(
            padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
            child: Column(
              children: [
                TextField(
                  controller: _subjectCtrl,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary(context),
                  ),
                  decoration: InputDecoration(
                    hintText: 'What are you studying?',
                    prefixIcon: const Icon(Icons.menu_book_rounded, size: 18),
                    filled: true,
                    fillColor: AppColors.elevated(context),
                  ),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: 210,
                  height: 210,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 210,
                        height: 210,
                        child: CircularProgressIndicator(
                          value: progress,
                          strokeWidth: 10,
                          backgroundColor: AppColors.elevated(context),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            _selectedPreset == 'Short Break (5m)'
                                ? positive
                                : solidPrimary,
                          ),
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _formatTimer(_remainingSeconds),
                            style: AppTypography.heroBalance(
                              AppColors.textPrimary(context),
                            ).copyWith(fontSize: 44),
                          ),
                          const SizedBox(height: 4),
                          AppStatusPill(
                            label: _isRunning ? 'Focusing...' : _selectedPreset,
                            color: _isRunning ? positive : primary,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    OutlinedButton.icon(
                      onPressed: _resetTimer,
                      icon: const Icon(Icons.refresh_rounded, size: 18),
                      label: const Text('Reset'),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(110, 48),
                      ),
                    ),
                    const SizedBox(width: 14),
                    ElevatedButton.icon(
                      onPressed: _toggleTimer,
                      icon: Icon(
                        _isRunning ? Icons.pause_rounded : Icons.play_arrow_rounded,
                        size: 22,
                      ),
                      label: Text(_isRunning ? 'Pause' : 'Start Focus'),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(150, 48),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextButton.icon(
                  onPressed: _logManualQuickSession,
                  icon: const Icon(Icons.add_task_rounded, size: 16),
                  label: const Text('Log Completed Session Now'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
