// ignore_for_file: deprecated_member_use
import 'package:danna_app/core/theme/app_theme.dart';
import 'package:danna_app/core/widgets/app_buttons.dart';
import 'package:danna_app/features/doctors/data/demo_doctors.dart';
import 'package:danna_app/features/doctors/presentation/doctor_detail_page.dart';
import 'package:danna_app/features/doctors/presentation/doctors_page.dart';
import 'package:danna_app/features/store/data/demo_store.dart';
import 'package:danna_app/features/store/presentation/cart_page.dart';
import 'package:danna_app/features/store/presentation/checkout_page.dart';
import 'package:danna_app/features/store/presentation/orders_page.dart';
import 'package:danna_app/features/store/presentation/product_detail_page.dart';
import 'package:danna_app/features/store/presentation/store_page.dart';
import 'package:danna_app/features/store/presentation/store_widgets.dart';
import 'package:danna_app/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final loader = FontLoader('Cairo')
      ..addFont(rootBundle.load('assets/fonts/Cairo-Regular.ttf'))
      ..addFont(rootBundle.load('assets/fonts/Cairo-SemiBold.ttf'))
      ..addFont(rootBundle.load('assets/fonts/Cairo-Bold.ttf'))
      ..addFont(rootBundle.load('assets/fonts/Cairo-ExtraBold.ttf'));
    await loader.load();
  });

  const widths = <double>[320, 390, 430, 800];

  GoRouter buildRouter(String initialLocation) {
    return GoRouter(
      initialLocation: initialLocation,
      routes: <RouteBase>[
        GoRoute(
          path: '/',
          builder: (_, _) => const Scaffold(body: Text('home')),
        ),
        GoRoute(
          path: '/explore',
          builder: (_, _) => const Scaffold(body: Text('explore')),
        ),
        GoRoute(path: '/doctors', builder: (_, _) => const DoctorsPage()),
        GoRoute(
          path: '/doctors/:id',
          builder: (_, state) => DoctorDetailPage(
            doctorId: int.tryParse(state.pathParameters['id'] ?? '') ?? 0,
          ),
        ),
        GoRoute(path: '/store', builder: (_, _) => const StorePage()),
        GoRoute(
          path: '/store/product/:id',
          builder: (_, state) => ProductDetailPage(
            productId: int.tryParse(state.pathParameters['id'] ?? '') ?? 0,
          ),
        ),
        GoRoute(path: '/store/cart', builder: (_, _) => const CartPage()),
        GoRoute(
          path: '/store/checkout',
          builder: (_, _) => const CheckoutPage(),
        ),
        GoRoute(path: '/store/orders', builder: (_, _) => const OrdersPage()),
      ],
    );
  }

  Future<GoRouter> pumpApp(
    WidgetTester tester, {
    required Locale locale,
    required String initialLocation,
    required Size size,
  }) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    final router = buildRouter(initialLocation);
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp.router(
          locale: locale,
          theme: AppTheme.light(locale),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
        ),
      ),
    );
    await tester.pump();
    return router;
  }

  for (final locale in const <Locale>[Locale('en'), Locale('ar')]) {
    testWidgets('Doctors and Store lay out on phones and tablets '
        '(${locale.languageCode})', (tester) async {
      final l10n = await AppLocalizations.delegate.load(locale);
      for (final width in widths) {
        final size = Size(width, 3000);
        await pumpApp(
          tester,
          locale: locale,
          initialLocation: '/doctors',
          size: size,
        );
        expect(
          tester.takeException(),
          isNull,
          reason:
              'Doctors overflowed at ${width}px '
              '(${locale.languageCode})',
        );
        expect(find.text(l10n.doctorsTitle), findsOneWidget);
        expect(
          find.text(
            demoDoctors.first.name.resolve(locale.languageCode == 'ar'),
          ),
          findsOneWidget,
        );

        await pumpApp(
          tester,
          locale: locale,
          initialLocation: '/doctors/1',
          size: size,
        );
        expect(
          tester.takeException(),
          isNull,
          reason:
              'Doctor detail overflowed at ${width}px '
              '(${locale.languageCode})',
        );
        expect(find.text(l10n.doctorDetails), findsOneWidget);

        await pumpApp(
          tester,
          locale: locale,
          initialLocation: '/store',
          size: size,
        );
        expect(
          tester.takeException(),
          isNull,
          reason:
              'Store overflowed at ${width}px '
              '(${locale.languageCode})',
        );
        expect(find.text(l10n.storeTitle), findsOneWidget);
        expect(
          find.text(
            demoProducts.first.name.resolve(locale.languageCode == 'ar'),
          ),
          findsOneWidget,
        );

        await pumpApp(
          tester,
          locale: locale,
          initialLocation: '/store/product/1',
          size: size,
        );
        expect(
          tester.takeException(),
          isNull,
          reason:
              'Product detail overflowed at ${width}px '
              '(${locale.languageCode})',
        );
        expect(find.text(l10n.storeProductDetails), findsOneWidget);
      }
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
  }

  testWidgets('Doctors search, filter and detail flow works', (tester) async {
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));
    final router = await pumpApp(
      tester,
      locale: const Locale('en'),
      initialLocation: '/doctors',
      size: const Size(390, 3000),
    );

    expect(find.text(demoDoctors.first.name.en), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Karim');
    await tester.pump();
    expect(find.text(demoDoctors[1].name.en), findsOneWidget);
    expect(find.text(demoDoctors.first.name.en), findsNothing);

    await tester.enterText(find.byType(TextField), '');
    await tester.pump();
    final pretermChip = find.widgetWithText(
      ChoiceChip,
      l10n.doctorSpecialtyPreterm,
    );
    await tester.ensureVisible(pretermChip);
    await tester.pump();
    await tester.tap(pretermChip);
    await tester.pump();
    expect(find.text(demoDoctors[2].name.en), findsOneWidget);
    expect(find.text(demoDoctors[1].name.en), findsNothing);

    await tester.tap(find.text(demoDoctors[2].name.en));
    await tester.pumpAndSettle();
    expect(find.text(l10n.doctorDetails), findsOneWidget);
    expect(find.text(l10n.doctorBookingNote), findsOneWidget);

    await tester.tap(find.text(l10n.doctorFindHospital));
    await tester.pumpAndSettle();
    expect(find.text('explore'), findsOneWidget);

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
    router.dispose();
  });

  testWidgets('Store search, product, cart, checkout and orders flow works', (
    tester,
  ) async {
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));
    final router = await pumpApp(
      tester,
      locale: const Locale('en'),
      initialLocation: '/store',
      size: const Size(390, 3000),
    );

    await tester.ensureVisible(find.text(l10n.storeViewOrders));
    await tester.tap(find.text(l10n.storeViewOrders));
    await tester.pumpAndSettle();
    expect(find.text(l10n.storeOrdersEmpty), findsOneWidget);
    router.pop();
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'wipes');
    await tester.pump();
    expect(find.text('Baby wipes'), findsOneWidget);
    expect(find.text('Feeding bottle'), findsNothing);

    await tester.enterText(find.byType(TextField), '');
    await tester.pump();
    final toysChip = find.widgetWithText(ChoiceChip, l10n.storeCategoryToys);
    await tester.ensureVisible(toysChip);
    await tester.pump();
    await tester.tap(toysChip);
    await tester.pump();
    expect(find.text(l10n.storeSearchNoResults), findsOneWidget);
    await tester.tap(find.text(l10n.storeClearFilters));
    await tester.pump();
    expect(find.text('Feeding bottle'), findsOneWidget);

    await tester.tap(find.text('Feeding bottle'));
    await tester.pumpAndSettle();
    expect(find.text(l10n.storeProductDetails), findsOneWidget);
    expect(
      find.widgetWithText(PrimaryButton, l10n.storeAddToCart),
      findsOneWidget,
    );

    await tester.tap(find.text(l10n.storeAddToCart));
    await tester.pump();
    router.pop();
    await tester.pumpAndSettle();
    // Let the "added to cart" snackbar clear so it cannot cover the bottom
    // action bars used later in this flow.
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.shopping_bag_outlined));
    await tester.pumpAndSettle();
    expect(find.text(l10n.storeCart), findsOneWidget);
    expect(find.text('Feeding bottle'), findsOneWidget);

    await tester.tap(find.byTooltip(l10n.storeIncreaseQuantity));
    await tester.pump();
    expect(find.text(l10n.storeItemsCount(2)), findsOneWidget);
    expect(find.text(storePriceLabel(l10n, 300)), findsWidgets);

    await tester.tap(find.text(l10n.storeCheckout));
    await tester.pumpAndSettle();
    expect(find.text(l10n.storeCheckoutTitle), findsOneWidget);

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Mona');
    await tester.enterText(fields.at(1), '01000000000');
    await tester.enterText(fields.at(2), 'Cairo');
    await tester.pump();

    await tester.tap(find.text(l10n.storePlaceOrder));
    await tester.pumpAndSettle();
    expect(find.text(l10n.storeOrderPlaced), findsOneWidget);
    expect(find.text(l10n.storeOrderReference('DN-1001')), findsOneWidget);

    await tester.tap(find.text(l10n.storeViewOrders));
    await tester.pumpAndSettle();
    expect(find.text(l10n.storeOrdersTitle), findsOneWidget);
    expect(find.text(l10n.storeOrderStatusDemo), findsOneWidget);
    expect(find.text(l10n.storeItemsCount(2)), findsOneWidget);

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
    router.dispose();
  });

  testWidgets('Missing doctor and product show friendly empty states', (
    tester,
  ) async {
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));

    var router = await pumpApp(
      tester,
      locale: const Locale('en'),
      initialLocation: '/doctors/99',
      size: const Size(390, 3000),
    );
    expect(find.text(l10n.doctorNotFound), findsOneWidget);
    router.dispose();

    router = await pumpApp(
      tester,
      locale: const Locale('en'),
      initialLocation: '/store/product/99',
      size: const Size(390, 3000),
    );
    expect(find.text(l10n.storeProductNotFound), findsOneWidget);

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
    router.dispose();
  });
}
