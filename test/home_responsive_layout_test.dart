// ignore_for_file: deprecated_member_use
import 'package:danna_app/core/models/hospital.dart';
import 'package:danna_app/core/models/paginated.dart';
import 'package:danna_app/core/providers/core_providers.dart';
import 'package:danna_app/features/hospitals/presentation/home_page.dart';
import 'package:danna_app/features/hospitals/presentation/hospitals_providers.dart';
import 'package:danna_app/features/notifications/presentation/notifications_providers.dart';
import 'package:danna_app/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Arabic Home layout renders on phone and tablet sizes', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    for (final size in <Size>[const Size(390, 844), const Size(1280, 800)]) {
      tester.view.physicalSize = size;
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            homeHospitalsProvider.overrideWith(_EmptyHomeHospitalsNotifier.new),
            isOnlineProvider.overrideWith((ref) => const Stream<bool>.empty()),
            unreadNotificationsProvider.overrideWith((ref) => 0),
          ],
          child: MaterialApp(
            locale: const Locale('ar'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: HomePage(key: ValueKey<Size>(size)),
          ),
        ),
      );
      await tester.pump();

      expect(find.byType(HomePage), findsOneWidget);
      expect(find.byType(PageView), findsOneWidget);
      expect(tester.getSize(find.byType(PageView)).height, 250);
      expect(find.text('أهلاً دانة'), findsOneWidget);
      expect(find.text('حدّدي موقعك'), findsOneWidget);
      expect(find.text('مستشفيات قريبة'), findsOneWidget);
      expect(find.text('المجتمع'), findsWidgets);
      expect(find.text('المكتبة'), findsOneWidget);
      final homeScrollable = find.byWidgetPredicate(
        (widget) =>
            widget is Scrollable && widget.axisDirection == AxisDirection.down,
      );
      await tester.scrollUntilVisible(
        find.text('أطباء مميزون'),
        350,
        scrollable: homeScrollable,
      );
      expect(find.text('أطباء مميزون'), findsOneWidget);
      expect(find.text('د. سارة'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('نصيحة اليوم'),
        350,
        scrollable: homeScrollable,
      );
      expect(find.text('نصيحة اليوم'), findsOneWidget);
      expect(tester.takeException(), isNull);
    }

    await tester.pumpWidget(const SizedBox.shrink());
  });
}

class _EmptyHomeHospitalsNotifier extends HomeHospitalsNotifier {
  @override
  AsyncValue<Paginated<HospitalSummary>> build() =>
      const AsyncValue.data(Paginated<HospitalSummary>());
}
