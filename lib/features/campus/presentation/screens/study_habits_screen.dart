import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/database_provider.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/id_generator.dart';
import '../../../../core/widgets/design_system.dart';
import '../../../../data/local/app_database.dart';
import '../providers/student_providers.dart';

class StudyHabitsScreen extends ConsumerWidget {
  const StudyHabitsScreen({super.key});

  String _todayKey() {
    final now = DateTime.now();
    return '${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  String _yesterdayKey() {
    final y = DateTime.now().subtract(const Duration(days: 1));
    return '${y.year.toString().padLeft(4, '0')}-${y.month.toString().padLeft(2, '0')}-${y.day.toString().padLeft(2, '0')}';
  }

  void _showAddHabitModal(BuildContext context, WidgetRef ref) {
    final titleCtrl = TextEditingController();
    String category = 'study';
    const presets = [
      ('5x Daily Namaz', 'prayer'),
      ('1 Hour Coding / Revision', 'study'),
      ('2 Liters Water Intake', 'health'),
      ('No Canteen Junk Today', 'health'),
      ('Learn New English/Skill 20m', 'skill'),
    ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) => Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            4,
            20,
            MediaQuery.of(ctx).viewInsets.bottom + 24,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppModalHeader(
                  title: 'Add Daily Habit / Routine',
                  icon: Icons.self_improvement_rounded,
                  iconColor: AppColors.primary(ctx),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: presets
                      .map((p) => ActionChip(
                            label: Text(p.$1, style: const TextStyle(fontSize: 12)),
                            onPressed: () {
                              titleCtrl.text = p.$1;
                              setModalState(() => category = p.$2);
                            },
                          ))
                      .toList(),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(labelText: 'Habit Title'),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: category,
                  decoration: const InputDecoration(labelText: 'Category'),
                  items: const [
                    DropdownMenuItem(value: 'study', child: Text('Study / Academics')),
                    DropdownMenuItem(value: 'prayer', child: Text('Namaz / Spiritual')),
                    DropdownMenuItem(value: 'health', child: Text('Health / Fitness')),
                    DropdownMenuItem(value: 'skill', child: Text('Skill Building')),
                  ],
                  onChanged: (v) {
                    if (v != null) setModalState(() => category = v);
                  },
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      final title = titleCtrl.text.trim();
                      if (title.isEmpty) return;

                      await ref.read(databaseProvider).insertStudyHabit(
                            StudyHabitsCompanion.insert(
                              id: IdGenerator.generate(),
                              title: title,
                              category: category,
                              createdAt: DateTime.now(),
                            ),
                          );
                      if (ctx.mounted) Navigator.pop(ctx);
                    },
                    child: const Text('Save Habit'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _seedRoutinePack(BuildContext context, WidgetRef ref) async {
    final db = ref.read(databaseProvider);
    final now = DateTime.now();
    const starter = [
      ('5x Namaz Check-in', 'prayer'),
      ('1 hr Daily Revision / Coding', 'study'),
      ('2L Water & Walk', 'health'),
    ];
    for (final s in starter) {
      await db.insertStudyHabit(
        StudyHabitsCompanion.insert(
          id: IdGenerator.generate(),
          title: s.$1,
          category: s.$2,
          createdAt: now,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habits = ref.watch(watchStudyHabitsProvider).maybeWhen(
          data: (l) => l,
          orElse: () => <StudyHabitTableData>[],
        );
    final today = _todayKey();
    final yesterday = _yesterdayKey();
    final primary = AppColors.primary(context);
    final positive = AppColors.positive(context);

    final completedToday =
        habits.where((h) => h.lastCompletedDate == today).length;

    return Scaffold(
      appBar: AppBar(title: const Text('Habits & Daily Routine')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddHabitModal(context, ref),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Habit'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
        children: [
          AppSurfaceCard(
            padding: const EdgeInsets.all(18),
            color: positive.withValues(alpha: AppColors.isDark(context) ? 0.14 : 0.08),
            borderColor: positive.withValues(alpha: 0.25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("TODAY'S HABIT PROGRESS", style: AppTypography.microLabel(positive)),
                const SizedBox(height: 4),
                Text(
                  '$completedToday / ${habits.length} Completed Today',
                  style: AppTypography.cardValue(AppColors.textPrimary(context), size: 22),
                ),
                const SizedBox(height: 10),
                AppProgressBar(
                  progress: habits.isEmpty ? 0 : completedToday / habits.length,
                  color: positive,
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          if (habits.isEmpty)
            AppSurfaceCard(
              child: Column(
                children: [
                  AppEmptyState(
                    icon: Icons.bolt_rounded,
                    title: 'Build Daily Student Streaks',
                    subtitle: 'Namaz, daily coding, revision ya gym routines yahan check-in karein.',
                    actionLabel: 'Load Starter Student Routine',
                    onAction: () => _seedRoutinePack(context, ref),
                  ),
                ],
              ),
            )
          else
            ...habits.map((h) {
              final doneToday = h.lastCompletedDate == today;
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: AppSurfaceCard(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  child: Row(
                    children: [
                      Checkbox(
                        value: doneToday,
                        activeColor: positive,
                        onChanged: (val) async {
                          final checking = val ?? false;
                          if (checking && !doneToday) {
                            final newStreak = h.lastCompletedDate == yesterday
                                ? h.streak + 1
                                : 1;
                            await ref.read(databaseProvider).updateStudyHabit(
                                  StudyHabitsCompanion(
                                    id: Value(h.id),
                                    title: Value(h.title),
                                    category: Value(h.category),
                                    streak: Value(newStreak),
                                    lastCompletedDate: Value(today),
                                    totalCompletions: Value(h.totalCompletions + 1),
                                    createdAt: Value(h.createdAt),
                                  ),
                                );
                          } else if (!checking && doneToday) {
                            await ref.read(databaseProvider).updateStudyHabit(
                                  StudyHabitsCompanion(
                                    id: Value(h.id),
                                    title: Value(h.title),
                                    category: Value(h.category),
                                    streak: Value((h.streak - 1).clamp(0, 9999)),
                                    lastCompletedDate: const Value(null),
                                    totalCompletions:
                                        Value((h.totalCompletions - 1).clamp(0, 99999)),
                                    createdAt: Value(h.createdAt),
                                  ),
                                );
                          }
                        },
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              h.title,
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 15,
                                decoration:
                                    doneToday ? TextDecoration.lineThrough : null,
                              ),
                            ),
                            Text(
                              '${h.category.toUpperCase()} · ${h.totalCompletions} total check-ins',
                              style: TextStyle(
                                fontSize: 11.5,
                                color: AppColors.textSecondary(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                      AppStatusPill(
                        label: '${h.streak}d streak',
                        color: doneToday ? positive : primary,
                        icon: Icons.local_fire_department_rounded,
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline_rounded, size: 18),
                        visualDensity: VisualDensity.compact,
                        onPressed: () =>
                            ref.read(databaseProvider).deleteStudyHabit(h.id),
                      ),
                    ],
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }
}
