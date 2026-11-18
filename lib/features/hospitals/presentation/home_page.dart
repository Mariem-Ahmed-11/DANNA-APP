// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/models/hospital.dart';
import '../../../core/network/api_failure.dart';
import '../../../core/providers/core_providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/widgets/app_fields.dart';
import '../../../core/widgets/async_states.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../auth/presentation/auth_controller.dart';
import '../../auth/presentation/locale_controller.dart';
import '../../notifications/presentation/notifications_providers.dart';
import 'hospitals_providers.dart';
import 'widgets/hospital_card.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final auth = ref.watch(authProvider);
    final filters = ref.watch(hospitalFiltersProvider);
    final hospitalsAsync = ref.watch(homeHospitalsProvider);
    final connectivity = ref.watch(isOnlineProvider);

    final rawName = auth.authenticated ? auth.user?.name.trim() ?? '' : '';
    final greetingName = rawName.isEmpty ? l10n.appName : rawName;

    final page = hospitalsAsync.value;
    final hospitalCount = page?.total ?? 0;
    final availableBeds = page?.items.fold<int>(
          0,
          (sum, hospital) => sum + hospital.availableCapacity,
        ) ??
        0;

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () => _refresh(ref),
        child: CustomScrollView(
          slivers: <Widget>[
            SliverAppBar(
              floating: true,
              snap: true,
              title: Text(l10n.appName),
              actions: <Widget>[
                IconActionButton(
                  icon: Icons.language_rounded,
                  tooltip: l10n.language,
                  onPressed: () => ref.read(localeProvider.notifier).toggle(),
                ),
                IconActionButton(
                  icon: Icons.notifications_none_rounded,
                  tooltip: l10n.notificationsTitle,
                  badgeCount: ref.watch(unreadNotificationsProvider),
                  onPressed: () => context.go('/notifications'),
                ),
              ],
            ),
            if (connectivity.value == false)
              SliverToBoxAdapter(
                child: OfflineBanner(message: l10n.offlineMessage),
              ),
            SliverToBoxAdapter(
              child: _HomeHero(
                greeting: l10n.homeGreeting(greetingName),
                subtitle: l10n.homeSubtitle,
                searchLabel: l10n.search,
                searchHint: l10n.homeSearchHint,
                availableLabel: l10n.homeAvailableOnly,
                availableOnly: filters.availableOnly,
                onSearchTap: () => context.go('/search'),
                onAvailableChanged: (value) => ref
                    .read(hospitalFiltersProvider.notifier)
                    .setAvailableOnly(value),
              ),
            ),
            SliverToBoxAdapter(
              child: _StatsRow(
                hospitalsLabel: l10n.homeHospitalsCount(hospitalCount),
                bedsLabel: l10n.homeBedsCount(availableBeds),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(
                  AppSpacing.lg,
                  AppSpacing.xl,
                  AppSpacing.lg,
                  AppSpacing.sm,
                ),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        l10n.homeFeatured,
                        style: theme.textTheme.titleLarge,
                      ),
                    ),
                    TextButton(
                      onPressed: () => context.go('/search'),
                      style: TextButton.styleFrom(
                        minimumSize: const Size(0, 48),
                      ),
                      child: Text(l10n.homeViewAll),
                    ),
                  ],
                ),
              ),
            ),
            hospitalsAsync.when(
              loading: () => SliverLoadingView(message: l10n.loading),
              error: (error, stack) => SliverErrorView(
                message: _localizedError(error, l10n),
                onRetry: () => _refresh(ref),
                retryLabel: l10n.retry,
              ),
              data: (page) {
                if (page.items.isEmpty) {
                  return SliverEmptyView(
                    icon: Icons.local_hospital_outlined,
                    title: l10n.homeNoHospitals,
                    message: l10n.homeAvailabilityDisclaimer,
                    action: SecondaryButton(
                      label: l10n.retry,
                      icon: Icons.refresh,
                      onPressed: () => _refresh(ref),
                    ),
                  );
                }
                return SliverToBoxAdapter(
                  child: _FeaturedList(hospitals: page.items),
                );
              },
            ),
            SliverToBoxAdapter(child: _AvailabilityNote(l10n.homeAvailabilityDisclaimer)),
          ],
        ),
      ),
    );
  }

  Future<void> _refresh(WidgetRef ref) async {
    ref.invalidate(homeHospitalsProvider);
    try {
      await ref.read(homeHospitalsProvider.future);
    } on Object {
      // The provider's error builder renders the localized failure state.
      return;
    }
  }
}

class _HomeHero extends StatelessWidget {
  const _HomeHero({
    required this.greeting,
    required this.subtitle,
    required this.searchLabel,
    required this.searchHint,
    required this.availableLabel,
    required this.availableOnly,
    required this.onSearchTap,
    required this.onAvailableChanged,
  });

  final String greeting;
  final String subtitle;
  final String searchLabel;
  final String searchHint;
  final String availableLabel;
  final bool availableOnly;
  final VoidCallback onSearchTap;
  final ValueChanged<bool> onAvailableChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: <Color>[
            AppColors.primaryDeep,
            AppColors.primary,
            AppColors.navyLight,
          ],
        ),
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(AppSpacing.radiusLg),
        ),
      ),
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.lg,
        AppSpacing.xl,
        AppSpacing.lg,
        AppSpacing.xl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(
            greeting,
            style: theme.textTheme.displaySmall?.copyWith(
              color: Colors.white,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            subtitle,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.9),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            clipBehavior: Clip.antiAlias,
            child: AppTextField(
              label: searchLabel,
              hint: searchHint,
              prefixIcon: Icons.search_rounded,
              readOnly: true,
              onTap: onSearchTap,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: FilterChip(
              avatar: Icon(
                Icons.bed_outlined,
                size: 18,
                color: availableOnly ? AppColors.primaryDeep : null,
              ),
              label: Text(availableLabel),
              selected: availableOnly,
              showCheckmark: false,
              onSelected: onAvailableChanged,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.lg,
              ),
              selectedColor: AppColors.primarySoft,
              side: BorderSide(
                color: availableOnly
                    ? AppColors.primary
                    : Colors.white.withValues(alpha: 0.6),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow({required this.hospitalsLabel, required this.bedsLabel});

  final String hospitalsLabel;
  final String bedsLabel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        0,
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: _StatCard(
              icon: Icons.local_hospital_outlined,
              label: hospitalsLabel,
              tint: AppColors.primary,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: _StatCard(
              icon: Icons.bed_outlined,
              label: bedsLabel,
              tint: AppColors.accent,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.label,
    required this.tint,
  });

  final IconData icon;
  final String label;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: <Widget>[
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: tint.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
              ),
              child: Icon(icon, size: 22, color: tint),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                label,
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeaturedList extends StatelessWidget {
  const _FeaturedList({required this.hospitals});

  final List<HospitalSummary> hospitals;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 272,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.lg,
          0,
          AppSpacing.lg,
          AppSpacing.sm,
        ),
        itemCount: hospitals.length,
        separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.md),
        itemBuilder: (context, index) {
          final hospital = hospitals[index];
          return SizedBox(
            width: 292,
            child: HospitalCard(
              hospital: hospital,
              compact: true,
              onTap: () => context.go('/hospital/${hospital.id}'),
            ),
          );
        },
      ),
    );
  }
}

class _AvailabilityNote extends StatelessWidget {
  const _AvailabilityNote(this.message);

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.lg,
        AppSpacing.xl,
        AppSpacing.lg,
        AppSpacing.xxl,
      ),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceMuted,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: <Widget>[
          const Icon(
            Icons.info_outline_rounded,
            size: 20,
            color: AppColors.onSurfaceMuted,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              message,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}

String _localizedError(Object? error, AppLocalizations l10n) {
  if (error is! ApiFailure) return l10n.errorGeneric;
  if (error.fieldErrors.isNotEmpty) return l10n.errorValidation;

  return switch (error.kind) {
    FailureKind.network => l10n.offlineMessage,
    FailureKind.timeout => l10n.errorTimeout,
    FailureKind.unauthorized => l10n.errorUnauthorized,
    FailureKind.forbidden => l10n.errorForbidden,
    FailureKind.notFound => l10n.errorNotFound,
    FailureKind.conflict => l10n.errorConflict,
    FailureKind.validation => l10n.errorValidation,
    FailureKind.rateLimited => l10n.errorTooManyRequests,
    FailureKind.server => l10n.errorServer,
    FailureKind.cancelled => l10n.errorGeneric,
    FailureKind.unknown => l10n.errorGeneric,
  };
}
