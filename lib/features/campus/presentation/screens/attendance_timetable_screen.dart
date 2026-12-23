import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/database_provider.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/id_generator.dart';
import '../../../../core/widgets/design_system.dart';
import '../../../../core/widgets/fintech_bouncing_widget.dart';
import '../../../../data/local/app_database.dart';
import '../../domain/student_math.dart';
import '../providers/student_providers.dart';

class AttendanceTimetableScreen extends ConsumerStatefulWidget {
  final int initialTab;
  const AttendanceTimetableScreen({super.key, this.initialTab = 0});

  @override
  ConsumerState<AttendanceTimetableScreen> createState() =>
      _AttendanceTimetableScreenState();
}

class _AttendanceTimetableScreenState
    extends ConsumerState<AttendanceTimetableScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;
  String _selectedDay = 'Mon';
  static const List<String> _days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(
      length: 2,
      vsync: this,
      initialIndex: widget.initialTab.clamp(0, 1),
    );
    final weekday = DateTime.now().weekday; // 1 = Mon .. 7 = Sun
    if (weekday >= 1 && weekday <= 6) {
      _selectedDay = _days[weekday - 1];
    }
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  void _showAddCourseModal() {
    final codeCtrl = TextEditingController();
    final nameCtrl = TextEditingController();
    final roomCtrl = TextEditingController();
    final timeCtrl = TextEditingController(text: '09:00 AM');
    final creditsCtrl = TextEditingController(text: '3');
    final targetCtrl = TextEditingController(text: '75');
    final selectedDays = <String>{_selectedDay};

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
                  title: 'Add University Subject',
                  subtitle: '75% Attendance Guard + Timetable + CGPA sync',
                  icon: Icons.class_outlined,
                  iconColor: AppColors.primary(ctx),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    SizedBox(
                      width: 110,
                      child: TextField(
                        controller: codeCtrl,
                        textCapitalization: TextCapitalization.characters,
                        decoration: const InputDecoration(
                          labelText: 'Code',
                          hintText: 'CS-201',
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: nameCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Subject Name',
                          hintText: 'Data Structures',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: roomCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Room / Lab',
                          hintText: 'Room 304',
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: timeCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Lecture Time',
                          hintText: '09:00 AM',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: creditsCtrl,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: const InputDecoration(labelText: 'Credit Hours'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: targetCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Min Attendance %'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                const Text(
                  'Class Days',
                  style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  children: _days.map((d) {
                    final active = selectedDays.contains(d);
                    return FilterChip(
                      label: Text(d),
                      selected: active,
                      onSelected: (v) {
                        setModalState(() {
                          if (v) {
                            selectedDays.add(d);
                          } else {
                            selectedDays.remove(d);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      final name = nameCtrl.text.trim();
                      final code = codeCtrl.text.trim().isEmpty
                          ? 'SUBJ'
                          : codeCtrl.text.trim();
                      if (name.isEmpty) return;

                      await ref.read(databaseProvider).insertStudentCourse(
                            StudentCoursesCompanion.insert(
                              id: IdGenerator.generate(),
                              code: code,
                              name: name,
                              room: Value(roomCtrl.text.trim().isEmpty
                                  ? null
                                  : roomCtrl.text.trim()),
                              creditHours: Value(
                                  double.tryParse(creditsCtrl.text.trim()) ?? 3.0),
                              targetAttendancePct: Value(
                                  double.tryParse(targetCtrl.text.trim()) ?? 75.0),
                              scheduleDays: Value(selectedDays.join(',')),
                              scheduleTime: Value(timeCtrl.text.trim()),
                              createdAt: DateTime.now(),
                            ),
                          );
                      if (ctx.mounted) Navigator.pop(ctx);
                    },
                    child: const Text('Add Subject'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _markAttendance(StudentCourseTableData c, bool present) async {
    await ref.read(databaseProvider).updateStudentCourse(
          StudentCoursesCompanion(
            id: Value(c.id),
            code: Value(c.code),
            name: Value(c.name),
            instructor: Value(c.instructor),
            room: Value(c.room),
            creditHours: Value(c.creditHours),
            targetAttendancePct: Value(c.targetAttendancePct),
            attendedClasses: Value(c.attendedClasses + (present ? 1 : 0)),
            totalClasses: Value(c.totalClasses + 1),
            gradePoints: Value(c.gradePoints),
            semester: Value(c.semester),
            scheduleDays: Value(c.scheduleDays),
            scheduleTime: Value(c.scheduleTime),
            createdAt: Value(c.createdAt),
          ),
        );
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

    return Scaffold(
      appBar: AppBar(
        title: const Text('Attendance & Timetable'),
        bottom: TabBar(
          controller: _tabCtrl,
          indicatorColor: primary,
          labelColor: primary,
          tabs: const [
            Tab(text: '75% Attendance Guard'),
            Tab(text: 'Weekly Timetable'),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddCourseModal,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Subject'),
      ),
      body: TabBarView(
        controller: _tabCtrl,
        children: [
          // Tab 1: Attendance Guard
          ListView(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 100),
            children: [
              if (courses.isEmpty)
                AppSurfaceCard(
                  child: AppEmptyState(
                    icon: Icons.fact_check_outlined,
                    title: 'No Subjects Added Yet',
                    subtitle: 'Apne semester ke subjects add karein — 1 click mein Present/Absent mark karein aur pata chalega kitni chuttiyan safe hain.',
                    actionLabel: 'Add First Subject',
                    onAction: _showAddCourseModal,
                  ),
                )
              else
                ...courses.map((c) {
                  final status = StudentMath.calculateAttendanceStatus(
                    attendedClasses: c.attendedClasses,
                    totalClasses: c.totalClasses,
                    targetPct: c.targetAttendancePct,
                  );
                  final statusColor = status.isSafe ? positive : negative;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: AppSurfaceCard(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              AppStatusPill(label: c.code, color: primary),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  c.name,
                                  style: const TextStyle(
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline_rounded, size: 18),
                                visualDensity: VisualDensity.compact,
                                onPressed: () => ref
                                    .read(databaseProvider)
                                    .deleteStudentCourse(c.id),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${c.attendedClasses} / ${c.totalClasses} classes (${status.currentPercentage.toStringAsFixed(1)}%)',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: statusColor,
                                ),
                              ),
                              AppStatusPill(
                                label: c.totalClasses == 0
                                    ? 'Target ${c.targetAttendancePct.toInt()}%'
                                    : (status.isSafe
                                        ? 'Safe · Can miss ${status.classesCanSkip}'
                                        : 'Attend next ${status.classesNeededToRecover}!'),
                                color: c.totalClasses == 0
                                    ? warning
                                    : statusColor,
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          AppProgressBar(
                            progress: c.totalClasses == 0
                                ? 1.0
                                : (status.currentPercentage / 100.0),
                            color: statusColor,
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: () => _markAttendance(c, true),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: positive,
                                    minimumSize: const Size(0, 40),
                                  ),
                                  icon: const Icon(Icons.check_rounded, size: 18),
                                  label: const Text('Present'),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: () => _markAttendance(c, false),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: negative,
                                    side: BorderSide(color: negative),
                                    minimumSize: const Size(0, 40),
                                  ),
                                  icon: const Icon(Icons.close_rounded, size: 18),
                                  label: const Text('Absent'),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                }),
            ],
          ),

          // Tab 2: Weekly Timetable
          Column(
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
                child: Row(
                  children: _days.map((day) {
                    final selected = day == _selectedDay;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FintechBounce(
                        onTap: () => setState(() => _selectedDay = day),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 9,
                          ),
                          decoration: BoxDecoration(
                            color: selected
                                ? AppColors.solidPrimary(context)
                                : AppColors.card(context),
                            borderRadius: BorderRadius.circular(AppRadii.pill),
                            border: Border.all(
                              color: selected
                                  ? AppColors.solidPrimary(context)
                                  : AppColors.border(context),
                            ),
                          ),
                          child: Text(
                            day,
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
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
              Expanded(
                child: Builder(
                  builder: (context) {
                    final dayClasses = courses
                        .where((c) => c.scheduleDays
                            .split(',')
                            .map((d) => d.trim())
                            .contains(_selectedDay))
                        .toList()
                      ..sort((a, b) => a.scheduleTime.compareTo(b.scheduleTime));

                    if (dayClasses.isEmpty) {
                      return ListView(
                        padding: const EdgeInsets.all(20),
                        children: [
                          AppSurfaceCard(
                            child: AppEmptyState(
                              icon: Icons.event_available_rounded,
                              title: 'No Lectures on $_selectedDay',
                              subtitle: 'Add a subject and select $_selectedDay to build your class timetable.',
                              actionLabel: 'Add Class',
                              onAction: _showAddCourseModal,
                            ),
                          ),
                        ],
                      );
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
                      itemCount: dayClasses.length,
                      itemBuilder: (context, idx) {
                        final cls = dayClasses[idx];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: AppSurfaceCard(
                            padding: const EdgeInsets.all(15),
                            child: Row(
                              children: [
                                AppIconBadge(
                                  icon: Icons.schedule_rounded,
                                  color: primary,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${cls.code} · ${cls.name}',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 15,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        '${cls.scheduleTime.isNotEmpty ? cls.scheduleTime : "TBA"} · ${cls.room ?? "Room TBA"}',
                                        style: TextStyle(
                                          fontSize: 12.5,
                                          color: AppColors.textSecondary(context),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                AppStatusPill(
                                  label: '${cls.creditHours.toStringAsFixed(0)} CH',
                                  color: positive,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
