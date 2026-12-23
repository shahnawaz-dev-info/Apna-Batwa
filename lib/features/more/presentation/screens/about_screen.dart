import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../../../../core/localization/app_translations.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/design_system.dart';

class AboutScreen extends ConsumerStatefulWidget {
  const AboutScreen({super.key});

  @override
  ConsumerState<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends ConsumerState<AboutScreen> {
  String _version = '1.2.0';

  @override
  void initState() {
    super.initState();
    _loadPackageInfo();
  }

  Future<void> _loadPackageInfo() async {
    try {
      final info = await PackageInfo.fromPlatform();
      if (mounted && info.version.trim().isNotEmpty) {
        setState(() => _version = info.version.trim());
      }
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final tr = ref.watch(translationsProvider);
    final isDark = AppColors.isDark(context);
    final primary = AppColors.primary(context);
    final positive = AppColors.positive(context);

    return Scaffold(
      appBar: AppBar(title: Text(tr('about_title'))),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(26),
                  border: Border.all(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.1)
                        : AppColors.borderLight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: primary.withValues(alpha: 0.2),
                      blurRadius: 28,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(25),
                  child: Image.asset('assets/icon/app_icon.png', fit: BoxFit.cover),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Apna Batwa',
                style: AppTypography.screenTitle(AppColors.textPrimary(context))
                    .copyWith(fontSize: 28),
              ),
              const SizedBox(height: 10),
              AppStatusPill(
                label: '${tr('about_version')} $_version',
                color: primary,
              ),
              const SizedBox(height: 10),
              Text(
                tr('about_developer'),
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary(context),
                ),
              ),
              const SizedBox(height: 28),
              AppSurfaceCard(
                padding: const EdgeInsets.all(20),
                showShadow: !isDark,
                child: Column(
                  children: [
                    Text(
                      tr('about_desc_p1'),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14.5,
                        height: 1.55,
                        color: AppColors.textPrimary(context),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 14),
                      child: Divider(height: 1),
                    ),
                    Text(
                      tr('about_desc_p2'),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.5,
                        color: AppColors.textSecondary(context),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              AppStatusPill(
                label: tr('about_privacy_tagline'),
                color: positive,
                icon: Icons.lock_outline_rounded,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
