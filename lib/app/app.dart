import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/theme/app_theme.dart';
import '../features/auth/presentation/auth_controller.dart';
import '../features/auth/presentation/locale_controller.dart';
import '../features/hospitals/presentation/hospitals_providers.dart';
import '../l10n/generated/app_localizations.dart';
import 'router.dart';

class DannaApp extends ConsumerStatefulWidget {
  const DannaApp({super.key});

  @override
  ConsumerState<DannaApp> createState() => _DannaAppState();
}

class _DannaAppState extends ConsumerState<DannaApp> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(localeProvider.notifier).initialize();
      ref.read(onboardingCompleteProvider.notifier).initialize();
      ref.read(authProvider.notifier).initialize();

      // Warm the public hospital cache while onboarding/auth resolves. The
      // calls are background-only and never block the first frame.
      unawaited(ref.read(homeHospitalsProvider.notifier).refresh());
      unawaited(ref.read(hospitalSearchProvider.notifier).refresh());
    });
  }

  @override
  Widget build(BuildContext context) {
    final locale = ref.watch(localeProvider);
    final initializing = ref.watch(authProvider).initializing;
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Danna',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(locale),
      darkTheme: AppTheme.dark(locale),
      themeMode: ThemeMode.light,
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
      builder: (context, child) {
        return MediaQuery.withClampedTextScaling(
          minScaleFactor: 0.85,
          maxScaleFactor: 1.5,
          child: Directionality(
            textDirection: locale.languageCode == 'ar'
                ? TextDirection.rtl
                : TextDirection.ltr,
            child: initializing
                ? const ColoredBox(
                    color: Color(0xFF0B2545),
                    child: Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    ),
                  )
                : child ?? const SizedBox.shrink(),
          ),
        );
      },
      showPerformanceOverlay: false,
      checkerboardRasterCacheImages: false,
    );
  }
}
