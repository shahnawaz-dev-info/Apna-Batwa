import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../core/localization/app_language.dart';
import '../../../../core/localization/app_translations.dart';
import '../../../../core/providers/student_settings_provider.dart';
import '../../../../core/providers/theme_providers.dart';
import '../../../../core/services/pdf_export_service.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/design_system.dart';
import '../../../../core/widgets/fintech_bouncing_widget.dart';
import '../../../campus/presentation/providers/student_providers.dart';
import '../../../expenses/presentation/providers/expense_providers.dart';
import '../../../income/presentation/providers/income_providers.dart';
import '../../../khata/presentation/providers/khata_providers.dart';
import '../providers/analytics_providers.dart';
import '../providers/reports_providers.dart' hide DateTimeRange;

class ReportsScreen extends ConsumerWidget {
  const ReportsScreen({super.key});

  static List<Color> get _chartColors => [
    AppColors.primaryDark,
    AppColors.successGreen,
    AppColors.expenseRed,
    AppColors.warningAmber,
    const Color(0xFFA855F7),
    const Color(0xFFEC4899),
    const Color(0xFF06B6D4),
    const Color(0xFFF97316),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = AppColors.isDark(context);
    final primary = AppColors.primary(context);
    final positive = AppColors.positive(context);
    final negative = AppColors.negative(context);
    final warning = AppColors.warning(context);
    final tr = ref.watch(translationsProvider);
    final activeDateRange = ref.watch(analyticsDateRangeProvider);
    final lang = ref.watch(appLanguageProvider);

    final spendingTrends = ref.watch(spendingTrendsProvider);
    final categoryInsight = ref.watch(categoryInsightsProvider);
    final dayOfWeekPattern = ref.watch(dayOfWeekPatternProvider);
    final khataAnalytics = ref.watch(khataAnalyticsProvider);
    final savingsRate = ref.watch(savingsRateAnalyticsProvider);
    final predictiveInsight = ref.watch(predictiveInsightProvider);

    final selectedRange = ref.watch(reportTimeRangeProvider);
    final categoryReport = ref.watch(categoryExpenseReportProvider);
    final trendPoints = ref.watch(incomeExpenseTrendProvider);
    final khataSummary = ref.watch(khataSummaryProvider);
    final totalIncomeCents = ref.watch(totalIncomeCentsProvider);
    final totalExpenseCents = ref.watch(totalExpensesCentsProvider);
    final messSummary = ref.watch(currentMonthMessSummaryProvider);
    final unpaidFeesCents = ref.watch(totalUnpaidFeesCentsProvider);
    final studentSettings = ref.watch(studentSettingsProvider);
    final studentName = ref.watch(cardholderNameProvider);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Clean Header
              Row(
                children: [
                  Expanded(
                    child: Text(
                      tr('reports_title'),
                      style: AppTypography.screenTitle(AppColors.textPrimary(context)),
                    ),
                  ),
                  AppHeaderIconButton(
                    icon: Icons.family_restroom_rounded,
                    tooltip: 'Parent Monthly Hisaab PDF',
                    onTap: () async {
                      final monthLabel = DateFormat('MMMM yyyy').format(DateTime.now());
                      await PdfExportService.instance.exportParentMonthlySummaryPdf(
                        studentName: studentName,
                        monthLabel: monthLabel,
                        totalReceivedCents: totalIncomeCents,
                        totalSpentCents: totalExpenseCents,
                        categoryReport: categoryReport,
                        unpaidFeesCents: unpaidFeesCents,
                        messBillCents: messSummary.estimatedBillCents,
                      );
                    },
                  ),
                  const SizedBox(width: 8),
                  AppHeaderIconButton(
                    icon: Icons.picture_as_pdf_outlined,
                    tooltip: tr('reports_export_tooltip'),
                    onTap: () async {
                      final summaryData = khataSummary.maybeWhen(
                        data: (d) => d,
                        orElse: () => KhataSummaryData(
                          totalBorrowedCents: 0,
                          totalLentCents: 0,
                        ),
                      );
                      await PdfExportService.instance.exportReportsPdf(
                        range: selectedRange,
                        categoryReport: categoryReport,
                        trendPoints: trendPoints,
                        khataSummary: summaryData,
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // Pill Date Range Selector
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: AnalyticsTimeRangeType.values.map((type) {
                    final isSelected = activeDateRange.type == type;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FintechBounce(
                        scaleFactor: 0.95,
                        onTap: () async {
                          final now = DateTime.now();
                          if (type == AnalyticsTimeRangeType.custom) {
                            final picked = await showDateRangePicker(
                              context: context,
                              firstDate: DateTime(2020),
                              lastDate: DateTime(2030),
                              initialDateRange: DateTimeRange(
                                start: activeDateRange.start,
                                end: activeDateRange.end,
                              ),
                            );
                            if (picked != null) {
                              ref.read(analyticsDateRangeProvider.notifier).state =
                                  AnalyticsDateRange(
                                type: AnalyticsTimeRangeType.custom,
                                start: picked.start,
                                end: DateTime(
                                  picked.end.year,
                                  picked.end.month,
                                  picked.end.day,
                                  23,
                                  59,
                                  59,
                                ),
                              );
                            }
                          } else {
                            DateTime start;
                            DateTime end;
                            switch (type) {
                              case AnalyticsTimeRangeType.thisMonth:
                                start = DateTime(now.year, now.month, 1);
                                end = DateTime(now.year, now.month + 1, 0, 23, 59, 59);
                                break;
                              case AnalyticsTimeRangeType.last3Months:
                                start = DateTime(now.year, now.month - 2, 1);
                                end = DateTime(now.year, now.month + 1, 0, 23, 59, 59);
                                break;
                              case AnalyticsTimeRangeType.last6Months:
                                start = DateTime(now.year, now.month - 5, 1);
                                end = DateTime(now.year, now.month + 1, 0, 23, 59, 59);
                                break;
                              case AnalyticsTimeRangeType.thisYear:
                                start = DateTime(now.year, 1, 1);
                                end = DateTime(now.year, 12, 31, 23, 59, 59);
                                break;
                              case AnalyticsTimeRangeType.allTime:
                                start = DateTime(2000, 1, 1);
                                end = DateTime(2099, 12, 31);
                                break;
                              default:
                                start = DateTime(now.year, now.month, 1);
                                end = DateTime(now.year, now.month + 1, 0, 23, 59, 59);
                            }
                            ref.read(analyticsDateRangeProvider.notifier).state =
                                AnalyticsDateRange(
                              type: type,
                              start: start,
                              end: end,
                            );
                          }
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: isSelected ? primary : AppColors.card(context),
                            borderRadius: BorderRadius.circular(AppRadii.pill),
                            border: Border.all(
                              color: isSelected
                                  ? primary
                                  : (isDark
                                      ? Colors.white.withValues(alpha: 0.07)
                                      : AppColors.borderLight),
                            ),
                          ),
                          child: Text(
                            tr(type.getTranslationKey()),
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                              color: isSelected ? Colors.white : AppColors.textSecondary(context),
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              if (activeDateRange.type == AnalyticsTimeRangeType.custom) ...[
                const SizedBox(height: 8),
                Text(
                  '${DateFormatters.formatShortDate(activeDateRange.start)} – ${DateFormatters.formatShortDate(activeDateRange.end)}',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary(context),
                  ),
                ),
              ],
              const SizedBox(height: 18),

              // Predictive Insight Card
              AppSurfaceCard(
                padding: const EdgeInsets.all(16),
                color: primary.withValues(alpha: isDark ? 0.12 : 0.07),
                borderColor: primary.withValues(alpha: isDark ? 0.25 : 0.18),
                child: Row(
                  children: [
                    AppIconBadge(
                      icon: Icons.auto_awesome_rounded,
                      color: primary,
                      size: 42,
                      iconSize: 20,
                      circle: true,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            tr('reports_predictive_title').toUpperCase(),
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: primary,
                              letterSpacing: 0.7,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            predictiveInsight.insightSentence,
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                              height: 1.35,
                              color: AppColors.textPrimary(context),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Savings Rate Card
              _buildSectionCard(
                context,
                isDark: isDark,
                title: tr('reports_savings_rate_title'),
                subtitle:
                    '${tr("reports_savings_rate_sub")} ${tr(activeDateRange.type.getTranslationKey())}',
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            savingsRate.savingsRatePercentage != null
                                ? '${savingsRate.savingsRatePercentage!.toStringAsFixed(1)}%'
                                : 'N/A',
                            style: AppTypography.heroBalance(
                              savingsRate.savingsRatePercentage == null
                                  ? AppColors.textSecondary(context)
                                  : (savingsRate.savingsRatePercentage! >= 0
                                      ? positive
                                      : negative),
                            ).copyWith(fontSize: 34),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            savingsRate.labelSentence,
                            style: TextStyle(
                              fontSize: 13,
                              color: AppColors.textSecondary(context),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    AppIconBadge(
                      icon: savingsRate.savingsRatePercentage != null &&
                              savingsRate.savingsRatePercentage! >= 0
                          ? Icons.savings_outlined
                          : Icons.warning_amber_rounded,
                      color: savingsRate.savingsRatePercentage != null &&
                              savingsRate.savingsRatePercentage! >= 0
                          ? positive
                          : negative,
                      size: 50,
                      iconSize: 24,
                      circle: true,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Spending Trends Bar Chart
              _buildSectionCard(
                context,
                isDark: isDark,
                title: tr('reports_spending_trends_title'),
                subtitle: tr('reports_spending_trends_sub'),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppStatusPill(
                      label: spendingTrends.changeCallout,
                      color: spendingTrends.isExpenseIncreased ? negative : positive,
                      icon: spendingTrends.isExpenseIncreased
                          ? Icons.trending_up_rounded
                          : Icons.trending_down_rounded,
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      height: 190,
                      child: BarChart(
                        BarChartData(
                          alignment: BarChartAlignment.spaceAround,
                          barTouchData: BarTouchData(enabled: true),
                          gridData: FlGridData(
                            show: true,
                            drawVerticalLine: false,
                            getDrawingHorizontalLine: (_) => FlLine(
                              color: AppColors.border(context).withValues(alpha: 0.5),
                              strokeWidth: 1,
                              dashArray: [4, 4],
                            ),
                          ),
                          titlesData: FlTitlesData(
                            show: true,
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                reservedSize: 30,
                                interval: 1,
                                getTitlesWidget: (val, meta) {
                                  final index = val.toInt();
                                  if (val != index.toDouble()) return const SizedBox.shrink();
                                  if (index >= 0 && index < spendingTrends.monthlyPoints.length) {
                                    return SideTitleWidget(
                                      axisSide: meta.axisSide,
                                      space: 6,
                                      child: Text(
                                        spendingTrends.monthlyPoints[index].label,
                                        style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.textMuted(context),
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    );
                                  }
                                  return const SizedBox.shrink();
                                },
                              ),
                            ),
                            leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          ),
                          borderData: FlBorderData(show: false),
                          barGroups: List.generate(spendingTrends.monthlyPoints.length, (index) {
                            final pt = spendingTrends.monthlyPoints[index];
                            return BarChartGroupData(
                              x: index,
                              barRods: [
                                BarChartRodData(
                                  toY: pt.expenseCents.toDouble() / 100.0,
                                  color: negative,
                                  width: 18,
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(6),
                                  ),
                                ),
                              ],
                            );
                          }),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Category Breakdown Donut Chart
              _buildSectionCard(
                context,
                isDark: isDark,
                title: tr('reports_category_breakdown_title'),
                subtitle: tr(activeDateRange.type.getTranslationKey()),
                child: categoryInsight.items.isEmpty
                    ? Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        child: Center(
                          child: Text(
                            tr('reports_no_expense_data'),
                            style: TextStyle(color: AppColors.textSecondary(context)),
                          ),
                        ),
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.elevated(context),
                              borderRadius: BorderRadius.circular(AppRadii.md),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.lightbulb_outline_rounded, color: primary, size: 18),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    categoryInsight.insightSentence,
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.textPrimary(context),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            height: 180,
                            child: PieChart(
                              PieChartData(
                                sectionsSpace: 3,
                                centerSpaceRadius: 52,
                                sections: List.generate(categoryInsight.items.length, (index) {
                                  final item = categoryInsight.items[index];
                                  final color = _chartColors[index % _chartColors.length];
                                  return PieChartSectionData(
                                    color: color,
                                    value: item.totalCents.toDouble(),
                                    title: item.percentage >= 8
                                        ? '${item.percentage.toStringAsFixed(0)}%'
                                        : '',
                                    radius: 26,
                                    titleStyle: const TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                    ),
                                  );
                                }),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: categoryInsight.items.length,
                            separatorBuilder: (_, __) => const Divider(height: 16),
                            itemBuilder: (context, index) {
                              final item = categoryInsight.items[index];
                              final color = _chartColors[index % _chartColors.length];
                              return Row(
                                children: [
                                  Container(
                                    width: 10,
                                    height: 10,
                                    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      AppTranslations.translateCategory(item.categoryName, lang),
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 13.5,
                                        color: AppColors.textPrimary(context),
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  Text(
                                    CurrencyFormatter.formatCents(item.totalCents),
                                    style: AppTypography.money(
                                      AppColors.textPrimary(context),
                                      size: 13.5,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  SizedBox(
                                    width: 44,
                                    child: Text(
                                      '${item.percentage.toStringAsFixed(0)}%',
                                      textAlign: TextAlign.end,
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.textMuted(context),
                                        fontFeatures: AppTypography.tabular,
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ],
                      ),
              ),
              const SizedBox(height: 16),

              // Weekday Spending Pattern
              _buildSectionCard(
                context,
                isDark: isDark,
                title: tr('reports_weekday_pattern_title'),
                subtitle: tr('reports_weekday_pattern_sub'),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppStatusPill(
                      label: dayOfWeekPattern.calloutSentence,
                      color: warning,
                      icon: Icons.calendar_today_outlined,
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      height: 175,
                      child: BarChart(
                        BarChartData(
                          alignment: BarChartAlignment.spaceAround,
                          barTouchData: BarTouchData(enabled: true),
                          gridData: FlGridData(
                            show: true,
                            drawVerticalLine: false,
                            getDrawingHorizontalLine: (_) => FlLine(
                              color: AppColors.border(context).withValues(alpha: 0.5),
                              strokeWidth: 1,
                              dashArray: [4, 4],
                            ),
                          ),
                          titlesData: FlTitlesData(
                            show: true,
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                reservedSize: 30,
                                interval: 1,
                                getTitlesWidget: (val, meta) {
                                  final index = val.toInt();
                                  if (val != index.toDouble()) return const SizedBox.shrink();
                                  if (index >= 0 && index < 7) {
                                    return SideTitleWidget(
                                      axisSide: meta.axisSide,
                                      space: 6,
                                      child: Text(
                                        AppTranslations.translateWeekdayShort(index, lang),
                                        style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.textMuted(context),
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    );
                                  }
                                  return const SizedBox.shrink();
                                },
                              ),
                            ),
                            leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          ),
                          borderData: FlBorderData(show: false),
                          barGroups: List.generate(7, (index) {
                            return BarChartGroupData(
                              x: index,
                              barRods: [
                                BarChartRodData(
                                  toY: dayOfWeekPattern.totalCentsPerDay[index].toDouble() / 100.0,
                                  color: primary,
                                  width: 16,
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(6),
                                  ),
                                ),
                              ],
                            );
                          }),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Khata Analytics Summary
              _buildSectionCard(
                context,
                isDark: isDark,
                title: tr('reports_khata_analytics_title'),
                subtitle: tr('reports_khata_analytics_sub'),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: negative.withValues(alpha: isDark ? 0.12 : 0.08),
                              borderRadius: BorderRadius.circular(AppRadii.lg),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  tr('khata_total_you_owe'),
                                  style: TextStyle(fontSize: 11.5, color: negative, fontWeight: FontWeight.w600),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  CurrencyFormatter.formatCents(khataAnalytics.totalBorrowedCents),
                                  style: AppTypography.cardValue(negative, size: 16),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '${tr("khata_paid")}: ${CurrencyFormatter.formatCents(khataAnalytics.totalRepaidCents)}',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: AppColors.textSecondary(context),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: positive.withValues(alpha: isDark ? 0.12 : 0.08),
                              borderRadius: BorderRadius.circular(AppRadii.lg),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  tr('khata_total_others_owe'),
                                  style: TextStyle(fontSize: 11.5, color: positive, fontWeight: FontWeight.w600),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  CurrencyFormatter.formatCents(khataAnalytics.totalLentCents),
                                  style: AppTypography.cardValue(positive, size: 16),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Received: ${CurrencyFormatter.formatCents(khataAnalytics.totalReceivedCents)}',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: AppColors.textSecondary(context),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      decoration: BoxDecoration(
                        color: (khataAnalytics.netPositionCents >= 0 ? positive : negative)
                            .withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(AppRadii.md),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            tr('reports_net_khata_pos'),
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 13.5,
                              color: AppColors.textPrimary(context),
                            ),
                          ),
                          Text(
                            '${khataAnalytics.netPositionCents >= 0 ? "+" : ""}${CurrencyFormatter.formatCents(khataAnalytics.netPositionCents)}',
                            style: AppTypography.money(
                              khataAnalytics.netPositionCents >= 0 ? positive : negative,
                              size: 14.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (khataAnalytics.topActiveContacts.isNotEmpty) ...[
                      const SizedBox(height: 18),
                      const AppGroupLabel('Most Active Khata Contacts'),
                      ...khataAnalytics.topActiveContacts.asMap().entries.map((entry) {
                        final index = entry.key;
                        final c = entry.value;
                        return Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          decoration: BoxDecoration(
                            color: AppColors.elevated(context),
                            borderRadius: BorderRadius.circular(AppRadii.md),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 28,
                                height: 28,
                                decoration: BoxDecoration(
                                  color: primary.withValues(alpha: 0.15),
                                  shape: BoxShape.circle,
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  '${index + 1}',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: primary,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  c.personName,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                    color: AppColors.textPrimary(context),
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Text(
                                CurrencyFormatter.formatCents(c.totalVolumeCents),
                                style: AppTypography.money(
                                  AppColors.textSecondary(context),
                                  size: 13,
                                  weight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // 7. Smart Student Financial Coach & Zero-Spend Challenge
              _buildSectionCard(
                context,
                isDark: isDark,
                title: 'Student Coach & Zero-Spend Challenge',
                subtitle: 'Smart spending analysis & daily bachat streak',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: primary.withValues(alpha: isDark ? 0.14 : 0.08),
                        borderRadius: BorderRadius.circular(AppRadii.md),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            categoryReport.isNotEmpty
                                ? 'Top Drain: ${categoryReport.first.categoryName} (${categoryReport.first.percentage.toStringAsFixed(1)}% of expenses)'
                                : 'Track expenses for personalized AI-free coaching insights.',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 13.5,
                              color: AppColors.textPrimary(context),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Tip: Agar rozana sirf Rs. 100 Chai/Snacks se bachayein to 3 mahine mein Rs. 9,000 aur 1 saal mein Rs. 36,500 save honge.',
                            style: TextStyle(
                              fontSize: 12,
                              height: 1.4,
                              color: AppColors.textSecondary(context),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Zero-Spend Challenge Streak',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13.5,
                                  color: AppColors.textPrimary(context),
                                ),
                              ),
                              Text(
                                '${studentSettings.zeroSpendStreakDays} / ${studentSettings.zeroSpendTargetDays} days completed',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: positive,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(0, 40),
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                          ),
                          onPressed: () async {
                            await ref
                                .read(studentSettingsProvider.notifier)
                                .checkInZeroSpendToday();
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: const Text('Zero-Spend Day checked in! Keep going!'),
                                  backgroundColor: positive,
                                ),
                              );
                            }
                          },
                          icon: const Icon(Icons.local_fire_department_rounded, size: 17),
                          label: const Text('Check-in Today'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    AppProgressBar(
                      progress: studentSettings.zeroSpendTargetDays > 0
                          ? studentSettings.zeroSpendStreakDays /
                              studentSettings.zeroSpendTargetDays
                          : 0,
                      color: positive,
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () async {
                          final monthLabel = DateFormat('MMMM yyyy').format(DateTime.now());
                          await PdfExportService.instance.exportParentMonthlySummaryPdf(
                            studentName: studentName,
                            monthLabel: monthLabel,
                            totalReceivedCents: totalIncomeCents,
                            totalSpentCents: totalExpenseCents,
                            categoryReport: categoryReport,
                            unpaidFeesCents: unpaidFeesCents,
                            messBillCents: messSummary.estimatedBillCents,
                          );
                        },
                        icon: const Icon(Icons.picture_as_pdf_rounded, size: 18),
                        label: const Text('Download Parent Monthly Hisaab PDF'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionCard(
    BuildContext context, {
    required bool isDark,
    required String title,
    required String subtitle,
    required Widget child,
  }) {
    return AppSurfaceCard(
      padding: const EdgeInsets.all(18),
      showShadow: !isDark,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.3,
              color: AppColors.textPrimary(context),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary(context),
            ),
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}
