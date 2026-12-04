// ignore_for_file: deprecated_member_use
import 'package:danna_app/core/theme/app_theme.dart';
import 'package:danna_app/features/community/data/demo_community.dart';
import 'package:danna_app/features/community/presentation/community_composer_page.dart';
import 'package:danna_app/features/community/presentation/community_page.dart';
import 'package:danna_app/features/community/presentation/community_post_page.dart';
import 'package:danna_app/features/community/presentation/community_providers.dart';
import 'package:danna_app/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

class _EmptyCommunityNotifier extends CommunityNotifier {
  @override
  List<CommunityPost> build() => <CommunityPost>[];
}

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
        GoRoute(path: '/community', builder: (_, _) => const CommunityPage()),
        GoRoute(
          path: '/community/new',
          builder: (_, state) => CommunityComposerPage(
            initialTopic: CommunityTopic.values
                .asNameMap()[state.uri.queryParameters['topic']],
          ),
        ),
        GoRoute(
          path: '/community/post/:id',
          builder: (_, state) => CommunityPostPage(
            postId: int.tryParse(state.pathParameters['id'] ?? '') ?? 0,
          ),
        ),
      ],
    );
  }

  Future<GoRouter> pumpApp(
    WidgetTester tester, {
    required Locale locale,
    required String initialLocation,
    required Size size,
    List<Override> overrides = const <Override>[],
  }) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    final router = buildRouter(initialLocation);
    await tester.pumpWidget(
      ProviderScope(
        overrides: overrides,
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
    testWidgets('Community lays out on phones and tablets '
        '(${locale.languageCode})', (tester) async {
      final l10n = await AppLocalizations.delegate.load(locale);
      final isArabic = locale.languageCode == 'ar';
      for (final width in widths) {
        final size = Size(width, 3000);
        await pumpApp(
          tester,
          locale: locale,
          initialLocation: '/community',
          size: size,
        );
        expect(
          tester.takeException(),
          isNull,
          reason:
              'Community feed overflowed at ${width}px '
              '(${locale.languageCode})',
        );
        expect(find.text(l10n.communityTitle), findsOneWidget);
        expect(
          find.text(demoCommunityPosts.first.body.resolve(isArabic)),
          findsOneWidget,
        );
        expect(find.text(l10n.communitySampleLabel), findsWidgets);

        await pumpApp(
          tester,
          locale: locale,
          initialLocation: '/community/new?topic=sleep',
          size: size,
        );
        expect(
          tester.takeException(),
          isNull,
          reason:
              'Community composer overflowed at ${width}px '
              '(${locale.languageCode})',
        );
        expect(find.text(l10n.communityComposerTitle), findsOneWidget);

        await pumpApp(
          tester,
          locale: locale,
          initialLocation: '/community/post/1',
          size: size,
        );
        expect(
          tester.takeException(),
          isNull,
          reason:
              'Community post overflowed at ${width}px '
              '(${locale.languageCode})',
        );
        expect(find.text(l10n.communityPostTitle), findsOneWidget);
        expect(find.text(l10n.communityCommentsTitle), findsOneWidget);
      }
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
  }

  testWidgets('Community topic filters narrow the feed', (tester) async {
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));
    final router = await pumpApp(
      tester,
      locale: const Locale('en'),
      initialLocation: '/community',
      size: const Size(390, 3000),
    );

    final sleepChip = find.widgetWithText(ChoiceChip, l10n.communityTopicSleep);
    await tester.ensureVisible(sleepChip);
    await tester.pump();
    await tester.tap(sleepChip);
    await tester.pump();

    expect(find.text(demoCommunityPosts.first.body.en), findsOneWidget);
    expect(find.text(demoCommunityPosts[1].body.en), findsNothing);

    final allChip = find.widgetWithText(ChoiceChip, l10n.communityAllTopics);
    await tester.ensureVisible(allChip);
    await tester.pump();
    await tester.tap(allChip);
    await tester.pump();
    expect(find.text(demoCommunityPosts[1].body.en), findsOneWidget);

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
    router.dispose();
  });

  testWidgets('Community shows an empty state with no posts', (tester) async {
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));
    final router = await pumpApp(
      tester,
      locale: const Locale('en'),
      initialLocation: '/community',
      size: const Size(390, 3000),
      overrides: <Override>[
        communityProvider.overrideWith(_EmptyCommunityNotifier.new),
      ],
    );

    expect(find.text(l10n.communityNoPosts), findsOneWidget);
    expect(find.text(l10n.communityStartPost), findsOneWidget);

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
    router.dispose();
  });

  testWidgets('Composer validates, publishes and opens the new post', (
    tester,
  ) async {
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));
    final router = await pumpApp(
      tester,
      locale: const Locale('en'),
      initialLocation: '/community',
      size: const Size(390, 3000),
    );

    await tester.tap(find.text(l10n.communityWritePost));
    await tester.pumpAndSettle();
    expect(find.text(l10n.communityComposerTitle), findsOneWidget);

    await tester.tap(find.text(l10n.communityPublish));
    await tester.pump();
    expect(find.text(l10n.communityComposerEmptyError), findsOneWidget);

    final sleepChip = find.widgetWithText(ChoiceChip, l10n.communityTopicSleep);
    await tester.ensureVisible(sleepChip);
    await tester.pump();
    await tester.tap(sleepChip);
    await tester.pump();

    await tester.enterText(find.byType(TextField), 'My new demo post');
    await tester.tap(find.text(l10n.communityPublish));
    await tester.pumpAndSettle();

    expect(find.text(l10n.communityTitle), findsOneWidget);
    expect(find.text(l10n.communityPostPublished), findsOneWidget);
    expect(find.text('My new demo post'), findsOneWidget);
    expect(find.text(l10n.communityYou), findsWidgets);

    await tester.tap(find.text('My new demo post'));
    await tester.pumpAndSettle();
    expect(find.text(l10n.communityPostTitle), findsOneWidget);
    expect(find.text(l10n.communityNoComments), findsOneWidget);

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
    router.dispose();
  });

  testWidgets('Post detail supports like, comment and share', (tester) async {
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));
    final router = await pumpApp(
      tester,
      locale: const Locale('en'),
      initialLocation: '/community',
      size: const Size(390, 3000),
    );

    await tester.tap(find.text(demoCommunityPosts.first.body.en));
    await tester.pumpAndSettle();
    expect(find.text(l10n.communityPostTitle), findsOneWidget);
    expect(find.text(l10n.communityCommentsCount(2)), findsOneWidget);

    await tester.tap(find.byTooltip(l10n.communityLike));
    await tester.pump();
    expect(find.text('13'), findsOneWidget);
    expect(find.byTooltip(l10n.communityUnlike), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'A helpful comment');
    await tester.tap(find.byTooltip(l10n.communitySend));
    await tester.pump();
    expect(find.text('A helpful comment'), findsOneWidget);
    expect(find.text(l10n.communityCommentsCount(3)), findsOneWidget);

    await tester.tap(find.byTooltip(l10n.communityShare));
    await tester.pump();
    expect(find.text(l10n.communityShareDemo), findsOneWidget);

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
    router.dispose();
  });

  testWidgets('Missing community post shows a friendly empty state', (
    tester,
  ) async {
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));
    final router = await pumpApp(
      tester,
      locale: const Locale('en'),
      initialLocation: '/community/post/999',
      size: const Size(390, 3000),
    );

    expect(find.text(l10n.communityPostNotFound), findsOneWidget);
    expect(find.text(l10n.communityBackToFeed), findsOneWidget);

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
    router.dispose();
  });
}
