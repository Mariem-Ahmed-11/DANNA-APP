import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/models/hospital.dart';
import '../../../core/network/api_error_text.dart';
import '../../../core/providers/core_providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_decorations.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/geo.dart';
import '../../../core/widgets/async_states.dart';
import '../../../core/widgets/danna_logo.dart';
import '../../../core/widgets/hospital_search_bar.dart';
import '../../../core/widgets/loading_widget.dart';
import '../../../core/widgets/location_button.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../nearby/presentation/location_providers.dart';
import '../../nearby/data/location_service.dart';
import '../../notifications/presentation/notifications_providers.dart';
import 'hospitals_providers.dart';
import 'widgets/hospital_card.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  bool _locating = false;

  Future<void> _refresh() async {
    await ref.read(homeHospitalsProvider.notifier).refresh();
  }

  Future<void> _findNearby() async {
    if (_locating) return;
    setState(() => _locating = true);
    final located = await ref.read(currentLocationProvider.notifier).locate();
    if (!mounted) return;
    setState(() => _locating = false);
    if (!located) {
      final failure = ref.read(currentLocationProvider).failure;
      final l10n = AppLocalizations.of(context);
      final message = switch (failure) {
        LocationFailureKind.servicesDisabled => l10n.locationServicesDisabled,
        LocationFailureKind.permissionDenied => l10n.locationPermissionDenied,
        LocationFailureKind.permissionPermanentlyDenied =>
          l10n.locationPermissionPermanentlyDenied,
        LocationFailureKind.timeout => l10n.locationTimeout,
        _ => l10n.locationUnavailable,
      };
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(message),
            action: SnackBarAction(
              label: l10n.openSettings,
              onPressed: () =>
                  ref.read(currentLocationProvider.notifier).openSettings(),
            ),
          ),
        );
    }
    context.go('/nearby');
  }

  double? _distanceFor(HospitalSummary hospital) {
    final location = ref.watch(currentLocationProvider).location;
    if (location == null || !hospital.hasCoordinates) return null;
    return Geo.distanceKm(
      location.latitude,
      location.longitude,
      hospital.latitude!,
      hospital.longitude!,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final hospitalsAsync = ref.watch(homeHospitalsProvider);
    final connectivity = ref.watch(isOnlineProvider);
    final unread = ref.watch(unreadNotificationsProvider);
    final reduceMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;

    return Scaffold(
      body: RefreshIndicator(
        color: AppColors.primary,
        onRefresh: _refresh,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          slivers: <Widget>[
            SliverToBoxAdapter(
              child: _HomeHeader(
                unread: unread,
                onNotifications: () => context.push('/notifications'),
              ),
            ),
            if (connectivity.value == false)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.lg,
                    AppSpacing.sm,
                    AppSpacing.lg,
                    0,
                  ),
                  child: OfflineBanner(message: l10n.offlineMessage),
                ),
              ),
            SliverToBoxAdapter(
              child: _Entrance(
                enabled: !reduceMotion,
                child: const _WelcomeHero(),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.lg,
                  AppSpacing.lg,
                  AppSpacing.sm,
                ),
                child: Column(
                  children: <Widget>[
                    HospitalSearchBar(
                      hint: l10n.homeSearchHint,
                      onTap: () => context.go('/search'),
                      onFilterTap: () => context.go('/search?filters=1'),
                      filterTooltip: l10n.searchFilters,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    LocationButton(
                      label: l10n.homeFindNearMe,
                      loading: _locating,
                      onPressed: _findNearby,
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.md,
                  AppSpacing.lg,
                  AppSpacing.md,
                ),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        l10n.homeAllHospitals,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    TextButton(
                      onPressed: () => context.go('/search'),
                      style: TextButton.styleFrom(
                        minimumSize: const Size(0, 44),
                        foregroundColor: AppColors.primary,
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Text(l10n.homeSeeAll),
                          const SizedBox(width: 2),
                          Icon(
                            Directionality.of(context) == TextDirection.rtl
                                ? Icons.arrow_back_rounded
                                : Icons.arrow_forward_rounded,
                            size: 16,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            hospitalsAsync.when(
              loading: () => const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                  child: HospitalListSkeleton(itemCount: 3),
                ),
              ),
              error: (error, _) => SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                  ),
                  child: _HomeError(
                    message: localizedApiError(error, l10n),
                    retryLabel: l10n.retry,
                    onRetry: () =>
                        ref.read(homeHospitalsProvider.notifier).refresh(),
                  ),
                ),
              ),
              data: (page) {
                if (page.items.isEmpty) {
                  return SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(AppSpacing.xl),
                        decoration: AppDecorations.card(),
                        child: Column(
                          children: <Widget>[
                            const Icon(
                              Icons.local_hospital_outlined,
                              size: 42,
                              color: AppColors.primary,
                            ),
                            const SizedBox(height: AppSpacing.md),
                            Text(
                              l10n.homeNoHospitals,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              l10n.homeNoHospitalsBody,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            TextButton.icon(
                              onPressed: () => ref
                                  .read(homeHospitalsProvider.notifier)
                                  .refresh(),
                              icon: const Icon(Icons.refresh_rounded, size: 18),
                              label: Text(l10n.retry),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }
                return SliverPadding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                  ),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final hospital = page.items[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.md),
                        child: HospitalCard(
                          hospital: hospital,
                          distanceKm: _distanceFor(hospital),
                          onTap: () => context.push('/hospital/${hospital.id}'),
                        ),
                      );
                    }, childCount: page.items.length),
                  ),
                );
              },
            ),
            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.floatingNavSpace),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader({required this.unread, required this.onNotifications});

  final int unread;
  final VoidCallback onNotifications;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg,
        MediaQuery.paddingOf(context).top + AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.md,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(AppSpacing.radiusXl),
        ),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Color(0x0A102F50),
            blurRadius: 20,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: <Widget>[
          const Expanded(child: DannaLogo(markSize: 44)),
          const SizedBox(width: AppSpacing.sm),
          Semantics(
            label: AppLocalizations.of(context).notificationsTitle,
            button: true,
            child: GestureDetector(
              onTap: onNotifications,
              child: Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.border),
                  boxShadow: AppDecorations.softShadow,
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: <Widget>[
                    const Icon(
                      Icons.notifications_none_rounded,
                      color: AppColors.navy,
                      size: 23,
                    ),
                    if (unread > 0)
                      Positioned(
                        top: 10,
                        right: 11,
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: AppColors.danger,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _WelcomeHero extends StatefulWidget {
  const _WelcomeHero();

  @override
  State<_WelcomeHero> createState() => _WelcomeHeroState();
}

class _WelcomeHeroState extends State<_WelcomeHero> {
  static const List<_HomeHeroPhoto> _photos = <_HomeHeroPhoto>[
    _HomeHeroPhoto(
      path: 'assets/images/mother_baby_hero.jpg',
      photographer: 'Hollie Santos',
    ),
    _HomeHeroPhoto(
      path: 'assets/images/baby_checkup.jpg',
      photographer: 'Christian Bowen',
    ),
    _HomeHeroPhoto(
      path: 'assets/images/newborn_incubator.jpg',
      photographer: 'Alexander Grey',
    ),
  ];

  late final PageController _photoController;
  Timer? _rotationTimer;
  int _currentPhoto = 0;

  @override
  void initState() {
    super.initState();
    _photoController = PageController();
    _rotationTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!mounted ||
          (MediaQuery.maybeOf(context)?.disableAnimations ?? false) ||
          !TickerMode.valuesOf(context).enabled) {
        return;
      }
      final nextPhoto = (_currentPhoto + 1) % _photos.length;
      _photoController.animateToPage(
        nextPhoto,
        duration: const Duration(milliseconds: 550),
        curve: Curves.easeInOutCubic,
      );
    });
  }

  @override
  void dispose() {
    _rotationTimer?.cancel();
    _photoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = width < 370 ? 250.0 : 278.0;

        return Container(
          height: height,
          margin: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.md,
            AppSpacing.lg,
            0,
          ),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            border: Border.all(color: AppColors.border),
            boxShadow: AppDecorations.softShadow,
          ),
          clipBehavior: Clip.antiAlias,
          child: Row(
            children: <Widget>[
              Expanded(
                flex: 5,
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(
                    AppSpacing.lg,
                    AppSpacing.lg,
                    AppSpacing.sm,
                    AppSpacing.lg,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Text(
                        l10n.homeWelcomeTo,
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: AppColors.onSurfaceMuted,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xxs),
                      Text(
                        l10n.appName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: AppColors.navy,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        l10n.homeHeroSubtitle,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppColors.onSurfaceMuted,
                          fontWeight: FontWeight.w500,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 5,
                child: Stack(
                  fit: StackFit.expand,
                  children: <Widget>[
                    PageView.builder(
                      controller: _photoController,
                      itemCount: _photos.length,
                      onPageChanged: (index) {
                        if (_currentPhoto != index) {
                          setState(() => _currentPhoto = index);
                        }
                      },
                      itemBuilder: (context, index) {
                        final photo = _photos[index];
                        return Semantics(
                          label: l10n.homePhotoAlt,
                          child: Image.asset(
                            photo.path,
                            fit: BoxFit.cover,
                            alignment: Alignment.center,
                            excludeFromSemantics: true,
                          ),
                        );
                      },
                    ),
                    PositionedDirectional(
                      top: AppSpacing.sm,
                      start: AppSpacing.sm,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.88),
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusPill,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.sm,
                            vertical: AppSpacing.xs,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: List<Widget>.generate(_photos.length, (
                              index,
                            ) {
                              final active = index == _currentPhoto;
                              return AnimatedContainer(
                                duration: const Duration(milliseconds: 220),
                                width: active ? 16 : 6,
                                height: 6,
                                margin: const EdgeInsetsDirectional.only(
                                  end: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: active
                                      ? AppColors.primary
                                      : AppColors.gray300,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              );
                            }),
                          ),
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.xs),
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.88),
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusPill,
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.sm,
                              vertical: AppSpacing.xxs,
                            ),
                            child: Text(
                              l10n.homePhotoCredit(
                                _photos[_currentPhoto].photographer,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: AppColors.navy,
                                fontSize: 8,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _HomeHeroPhoto {
  const _HomeHeroPhoto({required this.path, required this.photographer});

  final String path;
  final String photographer;
}

class _HomeError extends StatelessWidget {
  const _HomeError({
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  final String message;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: AppDecorations.card(),
      child: Column(
        children: <Widget>[
          const Icon(
            Icons.cloud_off_rounded,
            size: 36,
            color: AppColors.warning,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            message,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.md),
          TextButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh_rounded, size: 18),
            label: Text(retryLabel),
          ),
        ],
      ),
    );
  }
}

class _Entrance extends StatelessWidget {
  const _Entrance({required this.child, required this.enabled});

  final Widget child;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    if (!enabled) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: const Duration(milliseconds: 620),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) => Opacity(
        opacity: value.clamp(0, 1),
        child: Transform.translate(
          offset: Offset(0, 14 * (1 - value)),
          child: child,
        ),
      ),
      child: child,
    );
  }
}
