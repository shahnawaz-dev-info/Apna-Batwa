import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/localization/app_language.dart';
import 'core/providers/theme_providers.dart';
import 'core/services/notification_service.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/colors.dart';
import 'features/onboarding/presentation/widgets/initial_flow_wrapper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Colors.transparent,
    ),
  );
  await NotificationService.instance.init();
  runApp(
    const ProviderScope(
      child: ApnaBatwaApp(),
    ),
  );
}

class ApnaBatwaApp extends ConsumerWidget {
  const ApnaBatwaApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final bankConfig = ref.watch(activeBankConfigProvider);
    final lang = ref.watch(appLanguageProvider);
    final fontFamily = lang.fontFamily;
    AppColors.setBankConfig(bankConfig);

    return MaterialApp(
      title: 'Apna Batwa',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.buildTheme(Brightness.light, bankConfig, fontFamily),
      darkTheme: AppTheme.buildTheme(Brightness.dark, bankConfig, fontFamily),
      themeMode: themeMode,
      home: const InitialFlowWrapper(),
      builder: (context, child) {
        final wrapped = Directionality(
          textDirection: lang.textDirection,
          child: child ?? const SizedBox.shrink(),
        );
        return LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth > 600) {
              final isDark = Theme.of(context).brightness == Brightness.dark;
              return Container(
                color: isDark ? const Color(0xFF05070B) : const Color(0xFFE7ECF3),
                alignment: Alignment.center,
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 460),
                  decoration: BoxDecoration(
                    border: Border.symmetric(
                      vertical: BorderSide(
                        color: isDark
                            ? Colors.white.withValues(alpha: 0.06)
                            : Colors.black.withValues(alpha: 0.06),
                        width: 1,
                      ),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: isDark ? 0.55 : 0.10),
                        blurRadius: 48,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: ClipRect(
                    child: wrapped,
                  ),
                ),
              );
            }
            return wrapped;
          },
        );
      },
    );
  }
}
