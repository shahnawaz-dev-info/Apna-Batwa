import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/database_provider.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/id_generator.dart';
import '../../../../core/widgets/design_system.dart';
import '../../../../data/local/app_database.dart';
import '../providers/student_providers.dart';

class AcademicTasksScreen extends ConsumerStatefulWidget {
  const AcademicTasksScreen({super.key});

  @override
  ConsumerState<AcademicTasksScreen> createState() => _AcademicTasksScreenState();
}

class _AcademicTasksScreenState extends ConsumerState<AcademicTasksScreen> {
  String _filter = 'pending';

  void _showAddTaskModal() {
    final titleCtrl = TextEditingController();
    final courseCtrl = TextEditingController();
    String taskType = 'exam';
    String priority = 'high';
    DateTime dueDate = DateTime.now().add(const Duration(days: 3));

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
                  title: 'Add Exam / Assignment / Quiz',
                  icon: Icons.event_note_rounded,
                  iconColor: AppColors.primary(ctx),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Title',
                    hintText: 'e.g. DSA Mid Exam, OS Assignment 2',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: courseCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Course / Subject (Optional)',
                    hintText: 'e.g. CS-201',
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: taskType,
                        decoration: const InputDecoration(labelText: 'Type'),
                        items: const [
                          DropdownMenuItem(value: 'exam', child: Text('Exam / Mid / Final')),
                          DropdownMenuItem(value: 'assignment', child: Text('Assignment')),
                          DropdownMenuItem(value: 'quiz', child: Text('Quiz')),
                          DropdownMenuItem(value: 'viva', child: Text('Viva / Presentation')),
                          DropdownMenuItem(value: 'project', child: Text('FYP / Project')),
                        ],
                        onChanged: (v) {
                          if (v != null) setModalState(() => taskType = v);
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: priority,
                        decoration: const InputDecoration(labelText: 'Priority'),
                        items: const [
                          DropdownMenuItem(value: 'high', child: Text('High')),
                          DropdownMenuItem(value: 'medium', child: Text('Medium')),
                          DropdownMenuItem(value: 'low', child: Text('Low')),
                        ],
                        onChanged: (v) {
                          if (v != null) setModalState(() => priority = v);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                InkWell(
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: ctx,
                      initialDate: dueDate,
                      firstDate: DateTime(2024),
                      lastDate: DateTime(2030),
                    );
                    if (picked != null) setModalState(() => dueDate = picked);
                  },
                  child: InputDecorator(
                    decoration: const InputDecoration(
                      labelText: 'Exam / Deadline Date',
                      suffixIcon: Icon(Icons.calendar_today_rounded),
                    ),
                    child: Text(DateFormatters.formatDate(dueDate)),
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      final title = titleCtrl.text.trim();
                      if (title.isEmpty) return;

                      await ref.read(databaseProvider).insertAcademicTask(
                            AcademicTasksCompanion.insert(
                              id: IdGenerator.generate(),
                              title: title,
                              courseName: Value(courseCtrl.text.trim().isEmpty
                                  ? null
                                  : courseCtrl.text.trim()),
                              taskType: taskType,
                              dueDate: dueDate,
                              priority: Value(priority),
                              createdAt: DateTime.now(),
                            ),
                          );
                      if (ctx.mounted) Navigator.pop(ctx);
                    },
                    child: const Text('Save Deadline'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tasks = ref.watch(watchAcademicTasksProvider).maybeWhen(
          data: (l) => l,
          orElse: () => <AcademicTaskTableData>[],
        );
    final filtered = tasks.where((t) {
      if (_filter == 'pending') return !t.isCompleted;
      if (_filter == 'done') return t.isCompleted;
      return true;
    }).toList();

    final primary = AppColors.primary(context);
    final positive = AppColors.positive(context);
    final negative = AppColors.negative(context);
    final warning = AppColors.warning(context);
    final now = DateTime.now();

    return Scaffold(
      appBar: AppBar(title: const Text('Exams & Assignments Countdown')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddTaskModal,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Exam / Task'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
            child: SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'pending', label: Text('Upcoming')),
                ButtonSegment(value: 'done', label: Text('Done')),
                ButtonSegment(value: 'all', label: Text('All')),
              ],
              selected: {_filter},
              onSelectionChanged: (s) => setState(() => _filter = s.first),
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      AppSurfaceCard(
                        child: AppEmptyState(
                          icon: Icons.timer_outlined,
                          title: 'No Deadlines Here',
                          subtitle: 'Mids, Finals, Assignments, Quizzes aur Viva dates yahan save karein live countdown ke saath.',
                          actionLabel: 'Add Exam / Task',
                          onAction: _showAddTaskModal,
                        ),
                      ),
                    ],
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
                    itemCount: filtered.length,
                    itemBuilder: (context, idx) {
                      final t = filtered[idx];
                      final daysLeft = t.dueDate
                          .difference(DateTime(now.year, now.month, now.day))
                          .inDays;
                      final badgeColor = t.isCompleted
                          ? positive
                          : (daysLeft <= 1
                              ? negative
                              : (daysLeft <= 4 ? warning : primary));

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: AppSurfaceCard(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          child: Row(
                            children: [
                              Checkbox(
                                value: t.isCompleted,
                                activeColor: positive,
                                onChanged: (val) => ref
                                    .read(databaseProvider)
                                    .updateAcademicTask(
                                      AcademicTasksCompanion(
                                        id: Value(t.id),
                                        title: Value(t.title),
                                        courseName: Value(t.courseName),
                                        taskType: Value(t.taskType),
                                        dueDate: Value(t.dueDate),
                                        priority: Value(t.priority),
                                        isCompleted: Value(val ?? false),
                                        notes: Value(t.notes),
                                        createdAt: Value(t.createdAt),
                                      ),
                                    ),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      t.title,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 15,
                                        decoration: t.isCompleted
                                            ? TextDecoration.lineThrough
                                            : null,
                                      ),
                                    ),
                                    Text(
                                      '${t.taskType.toUpperCase()}${t.courseName != null ? " · ${t.courseName}" : ""} · ${DateFormatters.formatDate(t.dueDate)}',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: AppColors.textSecondary(context),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              AppStatusPill(
                                label: t.isCompleted
                                    ? 'DONE'
                                    : (daysLeft < 0
                                        ? 'OVERDUE'
                                        : (daysLeft == 0 ? 'TODAY!' : '${daysLeft}d left')),
                                color: badgeColor,
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline_rounded, size: 18),
                                visualDensity: VisualDensity.compact,
                                onPressed: () => ref
                                    .read(databaseProvider)
                                    .deleteAcademicTask(t.id),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
