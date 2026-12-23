import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/database_provider.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/design_system.dart';
import '../../../../data/local/app_database.dart';
import '../../domain/student_math.dart';
import '../providers/student_providers.dart';

class CgpaCalculatorScreen extends ConsumerStatefulWidget {
  const CgpaCalculatorScreen({super.key});

  @override
  ConsumerState<CgpaCalculatorScreen> createState() => _CgpaCalculatorScreenState();
}

class _CgpaCalculatorScreenState extends ConsumerState<CgpaCalculatorScreen> {
  final TextEditingController _prevCgpaCtrl = TextEditingController(text: '3.20');
  final TextEditingController _prevCreditsCtrl = TextEditingController(text: '45');
  final TextEditingController _nextCreditsCtrl = TextEditingController(text: '16');
  final TextEditingController _targetCgpaCtrl = TextEditingController(text: '3.40');

  @override
  void dispose() {
    _prevCgpaCtrl.dispose();
    _prevCreditsCtrl.dispose();
    _nextCreditsCtrl.dispose();
    _targetCgpaCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final courses = ref.watch(watchStudentCoursesProvider).maybeWhen(
          data: (l) => l,
          orElse: () => <StudentCourseTableData>[],
        );
    final primary = AppColors.primary(context);
    final positive = AppColors.positive(context);
    final negative = AppColors.negative(context);
    final warning = AppColors.warning(context);

    final gradedInputs = courses
        .where((c) => c.gradePoints != null)
        .map((c) => GpaCourseInput(
              creditHours: c.creditHours,
              gradePoints: c.gradePoints!,
            ))
        .toList();
    final sgpa = StudentMath.calculateSgpa(gradedInputs);

    final prevCgpa = double.tryParse(_prevCgpaCtrl.text.trim()) ?? 0.0;
    final prevCredits = double.tryParse(_prevCreditsCtrl.text.trim()) ?? 0.0;
    final nextCredits = double.tryParse(_nextCreditsCtrl.text.trim()) ?? 0.0;
    final targetCgpa = double.tryParse(_targetCgpaCtrl.text.trim()) ?? 0.0;
    final requiredSgpa = StudentMath.calculateRequiredSgpa(
      currentCgpa: prevCgpa,
      completedCredits: prevCredits,
      nextSemesterCredits: nextCredits,
      targetCgpa: targetCgpa,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('CGPA & Grade Simulator')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
        children: [
          AppSurfaceCard(
            padding: const EdgeInsets.all(20),
            color: primary.withValues(alpha: AppColors.isDark(context) ? 0.14 : 0.08),
            borderColor: primary.withValues(alpha: 0.25),
            child: Row(
              children: [
                AppIconBadge(
                  icon: Icons.school_rounded,
                  color: primary,
                  size: 48,
                  iconSize: 24,
                  circle: true,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('CURRENT SEMESTER SGPA', style: AppTypography.microLabel(primary)),
                      const SizedBox(height: 4),
                      Text(
                        sgpa.toStringAsFixed(2),
                        style: AppTypography.heroBalance(
                          AppColors.textPrimary(context),
                        ).copyWith(fontSize: 32),
                      ),
                    ],
                  ),
                ),
                Text(
                  '${gradedInputs.length}/${courses.length}\nGraded',
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary(context),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          const AppGroupLabel('Assign Expected Grades to Your Subjects'),
          if (courses.isEmpty)
            const AppSurfaceCard(
              child: AppEmptyState(
                icon: Icons.book_outlined,
                title: 'No Subjects in List',
                subtitle: 'Attendance & Timetable screen par apne semester ke subjects add karein, phir yahan unke grades simulate karein.',
              ),
            )
          else
            ...courses.map((c) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: AppSurfaceCard(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${c.code} · ${c.name}',
                              style: const TextStyle(fontWeight: FontWeight.w700),
                            ),
                            Text(
                              '${c.creditHours.toStringAsFixed(1)} Credit Hours',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.textSecondary(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                      DropdownButton<double?>(
                        value: StudentMath.hecGradeScale.values.contains(c.gradePoints)
                            ? c.gradePoints
                            : null,
                        hint: const Text('Grade'),
                        underline: const SizedBox.shrink(),
                        items: [
                          const DropdownMenuItem<double?>(
                            value: null,
                            child: Text('None'),
                          ),
                          ...StudentMath.hecGradeScale.entries.map(
                            (e) => DropdownMenuItem<double?>(
                              value: e.value,
                              child: Text('${e.key} (${e.value.toStringAsFixed(2)})'),
                            ),
                          ),
                        ],
                        onChanged: (gp) {
                          ref.read(databaseProvider).updateStudentCourse(
                                StudentCoursesCompanion(
                                  id: Value(c.id),
                                  code: Value(c.code),
                                  name: Value(c.name),
                                  instructor: Value(c.instructor),
                                  room: Value(c.room),
                                  creditHours: Value(c.creditHours),
                                  targetAttendancePct: Value(c.targetAttendancePct),
                                  attendedClasses: Value(c.attendedClasses),
                                  totalClasses: Value(c.totalClasses),
                                  gradePoints: Value(gp),
                                  semester: Value(c.semester),
                                  scheduleDays: Value(c.scheduleDays),
                                  scheduleTime: Value(c.scheduleTime),
                                  createdAt: Value(c.createdAt),
                                ),
                              );
                        },
                      ),
                    ],
                  ),
                ),
              );
            }),

          const SizedBox(height: 22),
          const AppGroupLabel('Target CGPA Simulator'),
          AppSurfaceCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _prevCgpaCtrl,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: const InputDecoration(labelText: 'Previous CGPA'),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _prevCreditsCtrl,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: const InputDecoration(labelText: 'Completed Credits'),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _nextCreditsCtrl,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: const InputDecoration(labelText: 'Next Sem Credits'),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _targetCgpaCtrl,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: const InputDecoration(labelText: 'Goal CGPA'),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.elevated(context),
                    borderRadius: BorderRadius.circular(AppRadii.md),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Expanded(
                        child: Text(
                          'Required Next Semester SGPA:',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                      AppStatusPill(
                        label: requiredSgpa > 4.0
                            ? '${requiredSgpa.toStringAsFixed(2)} (Above 4.0)'
                            : (requiredSgpa < 0
                                ? 'Already Reached!'
                                : requiredSgpa.toStringAsFixed(2)),
                        color: requiredSgpa > 4.0
                            ? negative
                            : (requiredSgpa >= 3.5 ? warning : positive),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
