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
import '../../../core/widgets/hospital_search_bar.dart';
import '../../../core/widgets/loading_widget.dart';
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
    final location = ref.watch(currentLocationProvider);
    final reduceMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;

    return Scaffold(
      body: SafeArea(
        top: false,
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppSpacing.contentMaxWidth,
            ),
            child: RefreshIndicator(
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
                      name: l10n.homeGreeting('دانة'),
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
                      child: _WelcomeHero(
                        hint: l10n.homeSearchHint,
                        reportedData: l10n.homeReportedData,
                        onExplore: () => context.go('/explore'),
                        onFilter: () => context.go('/search?filters=1'),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.lg,
                        AppSpacing.md,
                        AppSpacing.lg,
                        0,
                      ),
                      child: _HomeLocationCard(
                        location: location,
                        loading: _locating,
                        onLocate: _findNearby,
                        onMap: () => context.go('/nearby'),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.lg,
                        AppSpacing.sm,
                        AppSpacing.lg,
                        AppSpacing.md,
                      ),
                      child: _QuickAccessGrid(
                        onHospitals: () => context.go('/explore'),
                        onDoctors: () => context.push('/doctors'),
                        onStore: () => context.go('/store'),
                        onLibrary: () => context.push('/health-library'),
                        onCommunity: () => context.go('/community'),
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
                      child: _HomeSectionHeading(
                        title: l10n.homeAllHospitals,
                        trailing: TextButton.icon(
                          onPressed: () => context.go('/search'),
                          style: TextButton.styleFrom(
                            minimumSize: const Size(0, 44),
                            foregroundColor: AppColors.primary,
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.sm,
                            ),
                          ),
                          icon: Icon(
                            Directionality.of(context) == TextDirection.rtl
                                ? Icons.arrow_back_rounded
                                : Icons.arrow_forward_rounded,
                            size: 16,
                          ),
                          label: Text(l10n.homeSeeAll),
                        ),
                      ),
                    ),
                  ),
                  hospitalsAsync.when(
                    loading: () => const SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSpacing.lg,
                        ),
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
                          onRetry: () => ref
                              .read(homeHospitalsProvider.notifier)
                              .refresh(),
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
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium,
                                  ),
                                  const SizedBox(height: AppSpacing.xs),
                                  Text(
                                    l10n.homeNoHospitalsBody,
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall,
                                  ),
                                  const SizedBox(height: AppSpacing.lg),
                                  TextButton.icon(
                                    onPressed: () => ref
                                        .read(homeHospitalsProvider.notifier)
                                        .refresh(),
                                    icon: const Icon(
                                      Icons.refresh_rounded,
                                      size: 18,
                                    ),
                                    label: Text(l10n.retry),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }
                      final viewportWidth = MediaQuery.sizeOf(context).width;
                      final contentWidth =
                          viewportWidth > AppSpacing.contentMaxWidth
                          ? AppSpacing.contentMaxWidth
                          : viewportWidth;
                      final useGrid = contentWidth >= 860;
                      if (useGrid) {
                        return SliverPadding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.lg,
                          ),
                          sliver: SliverGrid(
                            gridDelegate:
                                const SliverGridDelegateWithMaxCrossAxisExtent(
                                  maxCrossAxisExtent: 560,
                                  mainAxisExtent: 208,
                                  crossAxisSpacing: AppSpacing.md,
                                  mainAxisSpacing: AppSpacing.md,
                                ),
                            delegate: SliverChildBuilderDelegate((
                              context,
                              index,
                            ) {
                              final hospital = page.items[index];
                              return HospitalCard(
                                hospital: hospital,
                                distanceKm: _distanceFor(hospital),
                                onTap: () =>
                                    context.push('/hospital/${hospital.id}'),
                              );
                            }, childCount: page.items.length),
                          ),
                        );
                      }
                      return SliverPadding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.lg,
                        ),
                        sliver: SliverList(
                          delegate: SliverChildBuilderDelegate((
                            context,
                            index,
                          ) {
                            final hospital = page.items[index];
                            return Padding(
                              padding: const EdgeInsets.only(
                                bottom: AppSpacing.md,
                              ),
                              child: HospitalCard(
                                hospital: hospital,
                                distanceKm: _distanceFor(hospital),
                                compact: true,
                                onTap: () =>
                                    context.push('/hospital/${hospital.id}'),
                              ),
                            );
                          }, childCount: page.items.length),
                        ),
                      );
                    },
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.lg,
                        AppSpacing.lg,
                        AppSpacing.lg,
                        AppSpacing.sm,
                      ),
                      child: _HomeSectionHeading(
                        title: l10n.homeFeaturedDoctors,
                        trailing: TextButton(
                          onPressed: () => context.push('/doctors'),
                          child: Text(l10n.homeSeeAll),
                        ),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: _FeaturedDoctors(
                      onTap: () => context.push('/doctors'),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.lg,
                        AppSpacing.lg,
                        AppSpacing.lg,
                        0,
                      ),
                      child: _DailyTipCard(
                        title: l10n.homeDailyTip,
                        body: l10n.homeDailyTipBody,
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.lg,
                        AppSpacing.md,
                        AppSpacing.lg,
                        0,
                      ),
                      child: Text(
                        l10n.homePhotoDisclaimer,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall
                            ?.copyWith(color: AppColors.gray400, fontSize: 10),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: SizedBox(
                      height: AppSpacing.floatingNavSpace(context),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HomeLocationCard extends StatelessWidget {
  const _HomeLocationCard({
    required this.location,
    required this.loading,
    required this.onLocate,
    required this.onMap,
  });

  final LocationState location;
  final bool loading;
  final VoidCallback onLocate;
  final VoidCallback onMap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final hasLocation = location.hasLocation;
    final label = location.location?.label.trim() ?? '';

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border.withValues(alpha: 0.8)),
        boxShadow: AppDecorations.softShadow,
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.primarySoft,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.location_on_outlined,
              color: AppColors.primary,
              size: 22,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  hasLocation
                      ? l10n.homeLocationSelected
                      : l10n.homeLocationPrompt,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: AppColors.navy,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  hasLocation
                      ? (label.isEmpty ? l10n.homeLocationSelectedBody : label)
                      : l10n.homeLocationHelp,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.onSurfaceMuted,
                    fontSize: 11.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: loading ? null : (hasLocation ? onMap : onLocate),
              borderRadius: BorderRadius.circular(14),
              child: Ink(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.md,
                ),
                decoration: BoxDecoration(
                  gradient: hasLocation ? null : AppColors.tealGradient,
                  color: hasLocation ? AppColors.primarySoft : null,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: hasLocation ? null : AppDecorations.softShadow,
                ),
                child: loading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          if (hasLocation) ...<Widget>[
                            const Icon(
                              Icons.map_outlined,
                              size: 16,
                              color: AppColors.primary,
                            ),
                            const SizedBox(width: AppSpacing.xs),
                          ],
                          Text(
                            hasLocation
                                ? l10n.homeLocationMap
                                : l10n.homeFindNearMe,
                            style: Theme.of(context).textTheme.labelSmall
                                ?.copyWith(
                                  color: hasLocation
                                      ? AppColors.primary
                                      : Colors.white,
                                  fontWeight: FontWeight.w700,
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

class _FeaturedDoctors extends StatelessWidget {
  const _FeaturedDoctors({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ar = Localizations.localeOf(context).languageCode == 'ar';
    final doctors = ar
        ? const <(String, String)>[
            ('د. سارة', 'حديثي الولادة'),
            ('د. كريم', 'أطفال'),
            ('د. هشام', 'رعاية مبتسرين'),
          ]
        : const <(String, String)>[
            ('Dr. Sara', 'Neonatology'),
            ('Dr. Karim', 'Pediatrics'),
            ('Dr. Hesham', 'Preterm care'),
          ];

    return SizedBox(
      height: 188,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        scrollDirection: Axis.horizontal,
        reverse: ar,
        itemCount: doctors.length,
        separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.md),
        itemBuilder: (context, index) {
          final doctor = doctors[index];
          return SizedBox(
            width: 136,
            child: Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              child: InkWell(
                onTap: onTap,
                borderRadius: BorderRadius.circular(24),
                child: Container(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: AppColors.border),
                    boxShadow: AppDecorations.softShadow,
                  ),
                  child: Column(
                    children: <Widget>[
                      Stack(
                        children: <Widget>[
                          CircleAvatar(
                            radius: 31,
                            backgroundColor: AppColors.primarySoft,
                            foregroundColor: AppColors.primary,
                            child: Text(
                              doctor.$1.characters.last,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                          ),
                          const PositionedDirectional(
                            top: 0,
                            end: 0,
                            child: Icon(
                              Icons.verified_rounded,
                              size: 17,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        doctor.$1,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleSmall
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      Text(
                        doctor.$2,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall
                            ?.copyWith(fontSize: 10.5),
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: onTap,
                        style: TextButton.styleFrom(
                          minimumSize: const Size.fromHeight(30),
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          backgroundColor: AppColors.primarySoft,
                          foregroundColor: AppColors.primary,
                        ),
                        child: Text(
                          ar ? 'عرض التفاصيل' : 'View details',
                          maxLines: 1,
                          style: const TextStyle(fontSize: 10.5),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _DailyTipCard extends StatelessWidget {
  const _DailyTipCard({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      _HomeSectionHeading(title: title),
      const SizedBox(height: AppSpacing.md),
      Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: AlignmentDirectional.topStart,
            end: AlignmentDirectional.bottomEnd,
            colors: <Color>[Color(0xFFFFF8E6), Colors.white],
          ),
          border: Border.all(color: const Color(0xFFF6E3B2)),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: <Widget>[
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: AppColors.goldSoft,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.lightbulb_outline_rounded,
                color: AppColors.warning,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                body,
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(fontSize: 13.5, height: 1.7),
              ),
            ),
          ],
        ),
      ),
    ],
  );
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader({
    required this.unread,
    required this.name,
    required this.onNotifications,
  });

  final int unread;
  final String name;
  final VoidCallback onNotifications;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg,
        MediaQuery.paddingOf(context).top + AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.sm,
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  l10n.homeGoodMorning,
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: AppColors.onSurfaceMuted, fontSize: 13),
                ),
                Text(
                  name,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppColors.navy,
                    fontSize: 25,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          Semantics(
            label: AppLocalizations.of(context).notificationsTitle,
            button: true,
            child: GestureDetector(
              onTap: onNotifications,
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.72),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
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
                      PositionedDirectional(
                        top: 9,
                        end: 9,
                        child: Container(
                          width: 7,
                          height: 7,
                          decoration: const BoxDecoration(
                            color: AppColors.gold,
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

class _QuickAccessGrid extends StatelessWidget {
  const _QuickAccessGrid({
    required this.onHospitals,
    required this.onDoctors,
    required this.onStore,
    required this.onLibrary,
    required this.onCommunity,
  });

  final VoidCallback onHospitals;
  final VoidCallback onDoctors;
  final VoidCallback onStore;
  final VoidCallback onLibrary;
  final VoidCallback onCommunity;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final reduceMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final items = <_QuickAccessItem>[
      _QuickAccessItem(
        label: l10n.homeHospitalsNurseries,
        icon: Icons.local_hospital_rounded,
        color: AppColors.primary,
        softColor: AppColors.primarySoft,
        onTap: onHospitals,
      ),
      _QuickAccessItem(
        label: l10n.homeDoctors,
        icon: Icons.medical_services_rounded,
        color: AppColors.navy,
        softColor: AppColors.navySoft,
        onTap: onDoctors,
      ),
      _QuickAccessItem(
        label: l10n.homeStore,
        icon: Icons.shopping_bag_rounded,
        color: AppColors.aqua,
        softColor: AppColors.accentSoft,
        onTap: onStore,
      ),
      _QuickAccessItem(
        label: l10n.homeCommunity,
        icon: Icons.groups_rounded,
        color: AppColors.primary,
        softColor: AppColors.primarySoft,
        onTap: onCommunity,
      ),
      _QuickAccessItem(
        label: l10n.homeHealthLibrary,
        icon: Icons.menu_book_rounded,
        color: AppColors.primary,
        softColor: AppColors.primarySoft,
        onTap: onLibrary,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final itemWidth = (constraints.maxWidth - AppSpacing.xs * 4) / 5;
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          reverse: Directionality.of(context) == TextDirection.rtl,
          child: Row(
            children: <Widget>[
              for (var index = 0; index < items.length; index++) ...<Widget>[
                SizedBox(
                  width: itemWidth.clamp(60.0, 82.0),
                  height: 92,
                  child: _QuickAccessTile(
                    item: items[index],
                    reduceMotion: reduceMotion,
                  ),
                ),
                if (index != items.length - 1)
                  const SizedBox(width: AppSpacing.xs),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _QuickAccessItem {
  const _QuickAccessItem({
    required this.label,
    required this.icon,
    required this.color,
    required this.softColor,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final Color color;
  final Color softColor;
  final VoidCallback onTap;
}

class _QuickAccessTile extends StatefulWidget {
  const _QuickAccessTile({required this.item, required this.reduceMotion});

  final _QuickAccessItem item;
  final bool reduceMotion;

  @override
  State<_QuickAccessTile> createState() => _QuickAccessTileState();
}

class _QuickAccessTileState extends State<_QuickAccessTile> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: widget.item.label,
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapCancel: () => setState(() => _pressed = false),
        onTapUp: (_) => setState(() => _pressed = false),
        onTap: widget.item.onTap,
        child: AnimatedScale(
          scale: _pressed && !widget.reduceMotion ? 0.975 : 1,
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  color: widget.item.softColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: widget.item.color.withValues(alpha: 0.12),
                  ),
                  boxShadow: AppDecorations.softShadow,
                ),
                child: Icon(
                  widget.item.icon,
                  color: widget.item.color,
                  size: 24,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                widget.item.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: AppColors.navy,
                  fontSize: 11.5,
                  height: 1.3,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WelcomeHero extends StatefulWidget {
  const _WelcomeHero({
    required this.hint,
    required this.reportedData,
    required this.onExplore,
    required this.onFilter,
  });

  final String hint;
  final String reportedData;
  final VoidCallback onExplore;
  final VoidCallback onFilter;

  @override
  State<_WelcomeHero> createState() => _WelcomeHeroState();
}

class _WelcomeHeroState extends State<_WelcomeHero> {
  static const List<_HomeHeroPhoto> _photos = <_HomeHeroPhoto>[
    _HomeHeroPhoto(
      path: 'assets/images/reference_home_hero.jpg',
      photographer: '',
    ),
  ];

  late final PageController _photoController;
  int _currentPhoto = 0;

  @override
  void initState() {
    super.initState();
    _photoController = PageController();
  }

  @override
  void dispose() {
    _photoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    const radius = 30.0;
    return Container(
      margin: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        0,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: Colors.white.withValues(alpha: 0.88)),
        boxShadow: AppDecorations.floatingShadow,
      ),
      child: _photoPanel(l10n, theme, height: 250),
    );
  }

  Widget _heroCopy(
    BuildContext context,
    AppLocalizations l10n,
    ThemeData theme,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.xs,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
              border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                const Icon(
                  Icons.verified_user_outlined,
                  size: 15,
                  color: Colors.white,
                ),
                const SizedBox(width: AppSpacing.xs),
                Flexible(
                  child: Text(
                    widget.reportedData,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const Spacer(),
        Text(
          l10n.homeHeroTitle,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.headlineSmall?.copyWith(
            color: Colors.white,
            fontSize: 27,
            height: 1.35,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        HospitalSearchBar(
          hint: widget.hint,
          onTap: widget.onExplore,
          onFilterTap: widget.onFilter,
          filterTooltip: l10n.searchFilters,
          prominentFilter: true,
        ),
      ],
    );
  }

  Widget _photoPanel(
    AppLocalizations l10n,
    ThemeData theme, {
    required double height,
  }) {
    return SizedBox(
      height: height,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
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
                  image: true,
                  child: Image.asset(
                    photo.path,
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                    excludeFromSemantics: true,
                  ),
                );
              },
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: AlignmentDirectional.topStart,
                  end: AlignmentDirectional.bottomEnd,
                  colors: <Color>[Color(0x99102F50), Color(0xE6102F50)],
                ),
              ),
            ),
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: _heroCopy(context, l10n, theme),
              ),
            ),
            if (_photos.length > 1)
              PositionedDirectional(
                top: AppSpacing.md,
                end: AppSpacing.md,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.86),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.xs,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: List<Widget>.generate(_photos.length, (index) {
                        final active = index == _currentPhoto;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          width: active ? 18 : 6,
                          height: 6,
                          margin: const EdgeInsetsDirectional.only(end: 4),
                          decoration: BoxDecoration(
                            color: active
                                ? AppColors.primary
                                : AppColors.gray400,
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusPill,
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ),
              ),
            if (_photos[_currentPhoto].photographer.isNotEmpty)
              PositionedDirectional(
                bottom: AppSpacing.md,
                start: AppSpacing.md,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.3),
                    ),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.xs,
                    ),
                    child: Text(
                      l10n.homePhotoCredit(_photos[_currentPhoto].photographer),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: Colors.white,
                        fontSize: 9,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _HomeHeroPhoto {
  const _HomeHeroPhoto({required this.path, required this.photographer});

  final String path;
  final String photographer;
}

class _HomeSectionHeading extends StatelessWidget {
  const _HomeSectionHeading({required this.title, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: <Widget>[
      Expanded(
        child: Row(
          children: <Widget>[
            Container(
              width: 4,
              height: 22,
              decoration: BoxDecoration(
                gradient: AppColors.tealGradient,
                borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.navy,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
      ),
      ?trailing,
    ],
  );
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
