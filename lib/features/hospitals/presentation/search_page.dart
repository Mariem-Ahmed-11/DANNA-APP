import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/models/hospital.dart';
import '../../../core/network/api_error_text.dart';
import '../../../core/models/paginated.dart';
import '../../../core/providers/core_providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/geo.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/widgets/app_fields.dart';
import '../../../core/widgets/app_sheet.dart';
import '../../../core/widgets/async_states.dart';
import '../../../core/widgets/hospital_search_bar.dart';
import '../../../core/widgets/loading_widget.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../nearby/data/location_service.dart';
import '../../nearby/presentation/location_providers.dart';
import 'hospitals_providers.dart';
import 'widgets/hospital_card.dart';

class SearchPage extends ConsumerStatefulWidget {
  const SearchPage({super.key});

  @override
  ConsumerState<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends ConsumerState<SearchPage> {
  static const String _sortName = 'name';
  static const String _sortAvailability = 'availability';
  static const String _sortDistance = 'distance';
  static const Duration _debounceDuration = Duration(milliseconds: 300);

  late final TextEditingController _searchController;
  final ScrollController _scrollController = ScrollController();
  Timer? _debounce;
  bool _loadingMore = false;
  bool _openedFromQuery = false;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: ref.read(hospitalFiltersProvider).search,
    );
    _searchController.addListener(_onTextChanged);
    _scrollController.addListener(_onScroll);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_openedFromQuery) return;
    final filtersQuery = GoRouterState.of(context)
        .uri
        .queryParameters['filters'];
    if (filtersQuery == '1') {
      _openedFromQuery = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          unawaited(_showFilterSheet(AppLocalizations.of(context)));
        }
      });
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.removeListener(_onTextChanged);
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    if (mounted) setState(() {});
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(_debounceDuration, () {
      ref.read(hospitalFiltersProvider.notifier).setSearch(value);
    });
  }

  void _clearSearch() {
    _debounce?.cancel();
    _searchController.clear();
    ref.read(hospitalFiltersProvider.notifier).setSearch('');
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    if (_scrollController.position.extentAfter > 240) return;
    final page = ref.read(hospitalSearchProvider).value;
    final filters = ref.read(hospitalFiltersProvider);
    if (filters.sort == _sortDistance) return;
    if (page != null && page.hasMore) unawaited(_loadMore());
  }

  Future<void> _loadMore() async {
    if (!mounted || _loadingMore) return;
    setState(() => _loadingMore = true);
    try {
      await ref.read(hospitalSearchProvider.notifier).loadMore();
    } on Object {
      return;
    } finally {
      if (mounted) setState(() => _loadingMore = false);
    }
  }

  Future<void> _refresh() =>
      ref.read(hospitalSearchProvider.notifier).refresh();

  Future<void> _selectNearest() async {
    final location = ref.read(currentLocationProvider);
    if (!location.hasLocation) {
      final ok = await ref.read(currentLocationProvider.notifier).locate();
      if (!mounted) return;
      if (!ok) {
        _showLocationError(ref.read(currentLocationProvider).failure);
        return;
      }
    }
    ref.read(hospitalFiltersProvider.notifier).setSort(_sortDistance);
  }

  void _showLocationError(LocationFailureKind? kind) {
    final l10n = AppLocalizations.of(context);
    final message = switch (kind) {
      LocationFailureKind.servicesDisabled => l10n.locationServicesDisabled,
      LocationFailureKind.permissionDenied => l10n.locationPermissionDenied,
      LocationFailureKind.permissionPermanentlyDenied =>
        l10n.locationPermissionPermanentlyDenied,
      LocationFailureKind.timeout => l10n.locationTimeout,
      _ => l10n.locationUnavailable,
    };
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _showFilterSheet(AppLocalizations l10n) async {
    final current = ref.read(hospitalFiltersProvider);
    final notifier = ref.read(hospitalFiltersProvider.notifier);
    final cityController = TextEditingController(text: current.city);
    final governorateController = TextEditingController(
      text: current.governorate,
    );
    var availableOnly = current.availableOnly;
    var sort = current.sort;

    try {
      await showAppBottomSheet<void>(
        context,
        title: l10n.searchFilters,
        child: StatefulBuilder(
          builder: (sheetContext, setSheetState) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                AppTextField(
                  label: l10n.searchCity,
                  hint: l10n.searchSelectCity,
                  controller: cityController,
                  prefixIcon: Icons.location_city_outlined,
                ),
                const SizedBox(height: AppSpacing.md),
                AppTextField(
                  label: l10n.searchGovernorate,
                  hint: l10n.searchSelectGovernorate,
                  controller: governorateController,
                  prefixIcon: Icons.map_outlined,
                ),
                const SizedBox(height: AppSpacing.sm),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: availableOnly,
                  onChanged: (value) =>
                      setSheetState(() => availableOnly = value),
                  title: Text(l10n.searchAvailableOnly),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  l10n.searchSort,
                  style: Theme.of(sheetContext).textTheme.titleSmall,
                ),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: <Widget>[
                    ChoiceChip(
                      label: Text(l10n.searchSortName),
                      selected: sort == _sortName,
                      onSelected: (_) => setSheetState(() => sort = _sortName),
                    ),
                    ChoiceChip(
                      label: Text(l10n.searchSortAvailability),
                      selected: sort == _sortAvailability,
                      onSelected: (_) =>
                          setSheetState(() => sort = _sortAvailability),
                    ),
                    ChoiceChip(
                      label: Text(l10n.exploreNearest),
                      selected: sort == _sortDistance,
                      onSelected: (_) =>
                          setSheetState(() => sort = _sortDistance),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: SecondaryButton(
                        label: l10n.searchClearFilters,
                        onPressed: () {
                          _debounce?.cancel();
                          _searchController.clear();
                          notifier.reset();
                          Navigator.of(sheetContext).pop();
                        },
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: PrimaryButton(
                        label: l10n.filter,
                        onPressed: () {
                          notifier.setCity(cityController.text);
                          notifier.setGovernorate(governorateController.text);
                          notifier.setAvailableOnly(availableOnly);
                          notifier.setSort(sort);
                          Navigator.of(sheetContext).pop();
                          if (sort == _sortDistance) {
                            unawaited(_selectNearest());
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      );
    } finally {
      cityController.dispose();
      governorateController.dispose();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final filters = ref.watch(hospitalFiltersProvider);
    final resultsAsync = ref.watch(hospitalSearchProvider);
    final connectivity = ref.watch(isOnlineProvider);
    final location = ref.watch(currentLocationProvider);
    final page = resultsAsync.value;

    final items = page == null
        ? const <HospitalSummary>[]
        : _sorted(page, filters);
    final distances = _distances(items);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.lg,
                AppSpacing.md,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          l10n.exploreTitle,
                          style: theme.textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.exploreSubtitle,
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.nearbyTitle,
                    onPressed: () => context.push('/nearby'),
                    style: IconButton.styleFrom(
                      fixedSize: const Size(44, 44),
                      backgroundColor: AppColors.primarySoft,
                      foregroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusMd,
                        ),
                      ),
                    ),
                    icon: const Icon(Icons.travel_explore_rounded),
                  ),
                ],
              ),
            ),
            if (connectivity.value == false)
              OfflineBanner(message: l10n.offlineMessage),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: HospitalSearchBar(
                controller: _searchController,
                hint: l10n.homeSearchHint,
                onChanged: _onSearchChanged,
                onClear: _clearSearch,
                onFilterTap: () => unawaited(_showFilterSheet(l10n)),
                filterTooltip: l10n.searchFilters,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                children: <Widget>[
                  _FilterChip(
                    label: l10n.homeAvailableOnly,
                    icon: Icons.bed_outlined,
                    selected: filters.availableOnly,
                    onTap: () => ref
                        .read(hospitalFiltersProvider.notifier)
                        .setAvailableOnly(!filters.availableOnly),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  _FilterChip(
                    label: l10n.exploreNearest,
                    icon: Icons.near_me_outlined,
                    selected: filters.sort == _sortDistance,
                    loading: location.isLoading,
                    onTap: filters.sort == _sortDistance
                        ? () => ref
                              .read(hospitalFiltersProvider.notifier)
                              .setSort(_sortName)
                        : () => unawaited(_selectNearest()),
                  ),
                  if (filters.city.isNotEmpty) ...<Widget>[
                    const SizedBox(width: AppSpacing.sm),
                    _FilterChip(
                      label: filters.city,
                      icon: Icons.location_city_outlined,
                      selected: true,
                      onTap: () => ref
                          .read(hospitalFiltersProvider.notifier)
                          .setCity(''),
                    ),
                  ],
                  if (filters.governorate.isNotEmpty) ...<Widget>[
                    const SizedBox(width: AppSpacing.sm),
                    _FilterChip(
                      label: filters.governorate,
                      icon: Icons.map_outlined,
                      selected: true,
                      onTap: () => ref
                          .read(hospitalFiltersProvider.notifier)
                          .setGovernorate(''),
                    ),
                  ],
                ],
              ),
            ),
            if (filters.sort == _sortDistance && !location.hasLocation)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.md,
                  AppSpacing.lg,
                  0,
                ),
                child: Container(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  decoration: BoxDecoration(
                    color: AppColors.goldSoft,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  ),
                  child: Row(
                    children: <Widget>[
                      const Icon(
                        Icons.info_outline_rounded,
                        size: 17,
                        color: AppColors.warning,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          l10n.exploreDistanceNeedsLocation,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppColors.warning,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            if (page != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.md,
                  AppSpacing.lg,
                  AppSpacing.xs,
                ),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        l10n.searchResultCount(page.total),
                        style: theme.textTheme.titleSmall,
                      ),
                    ),
                    if (resultsAsync.isLoading)
                      const SizedBox(
                        width: 15,
                        height: 15,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                  ],
                ),
              ),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final viewportHeight = constraints.maxHeight;
                  return RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: _refresh,
                    child: resultsAsync.when(
                      loading: () => page == null
                          ? _loadingResults()
                          : _dataResults(l10n, items, distances),
                      error: (error, _) =>
                          _errorResults(l10n, error, viewportHeight),
                      data: (data) {
                        if (data.items.isEmpty) {
                          return _emptyResults(l10n, viewportHeight);
                        }
                        return _dataResults(l10n, items, distances);
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<HospitalSummary> _sorted(
    Paginated<HospitalSummary> page,
    HospitalFilters filters,
  ) {
    final items = <HospitalSummary>[...page.items];
    if (filters.sort == _sortDistance) {
      final location = ref.read(currentLocationProvider).location;
      if (location != null) {
        items.sort((a, b) {
          if (!a.hasCoordinates && !b.hasCoordinates) return 0;
          if (!a.hasCoordinates) return 1;
          if (!b.hasCoordinates) return -1;
          final da = Geo.distanceKm(
            location.latitude,
            location.longitude,
            a.latitude!,
            a.longitude!,
          );
          final db = Geo.distanceKm(
            location.latitude,
            location.longitude,
            b.latitude!,
            b.longitude!,
          );
          return da.compareTo(db);
        });
      }
    }
    return items;
  }

  Map<int, double> _distances(List<HospitalSummary> items) {
    final location = ref.read(currentLocationProvider).location;
    if (location == null) return const <int, double>{};
    final result = <int, double>{};
    for (final hospital in items) {
      if (!hospital.hasCoordinates) continue;
      result[hospital.id] = Geo.distanceKm(
        location.latitude,
        location.longitude,
        hospital.latitude!,
        hospital.longitude!,
      );
    }
    return result;
  }

  Widget _loadingResults() {
    return ListView(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.sm,
        AppSpacing.lg,
        AppSpacing.floatingNavSpace(context),
      ),
      children: const <Widget>[HospitalListSkeleton(itemCount: 4)],
    );
  }

  Widget _errorResults(
    AppLocalizations l10n,
    Object error,
    double viewportHeight,
  ) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      children: <Widget>[
        SizedBox(
          height: viewportHeight * 0.8,
          child: ErrorView(
            message: localizedApiError(error, l10n),
            onRetry: () => unawaited(_refresh()),
            retryLabel: l10n.retry,
          ),
        ),
      ],
    );
  }

  Widget _emptyResults(AppLocalizations l10n, double viewportHeight) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      children: <Widget>[
        SizedBox(
          height: viewportHeight * 0.8,
          child: EmptyView(
            icon: Icons.search_off_rounded,
            title: l10n.searchNoResults,
            message: l10n.searchNoResultsBody,
            action: SecondaryButton(
              label: l10n.searchClearFilters,
              icon: Icons.filter_alt_off_outlined,
              onPressed: () {
                _debounce?.cancel();
                _searchController.clear();
                ref.read(hospitalFiltersProvider.notifier).reset();
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _dataResults(
    AppLocalizations l10n,
    List<HospitalSummary> items,
    Map<int, double> distances,
  ) {
    final filters = ref.read(hospitalFiltersProvider);
    return ListView.separated(
      controller: _scrollController,
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      physics: const AlwaysScrollableScrollPhysics(
        parent: BouncingScrollPhysics(),
      ),
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg,
        0,
        AppSpacing.lg,
        AppSpacing.floatingNavSpace(context),
      ),
      itemCount: items.length + 1,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
      itemBuilder: (context, index) {
        if (index == items.length) {
          if (filters.sort == _sortDistance) {
            return const SizedBox(height: AppSpacing.sm);
          }
          return _ResultFooter(
            l10n: l10n,
            hasMore: ref.read(hospitalSearchProvider).value?.hasMore ?? false,
            loadingMore: _loadingMore,
            onLoadMore: () => unawaited(_loadMore()),
          );
        }
        final hospital = items[index];
        return HospitalCard(
          hospital: hospital,
          distanceKm: distances[hospital.id],
          onTap: () => context.push('/hospital/${hospital.id}'),
        );
      },
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
    this.loading = false,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: loading ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: selected ? AppColors.primarySoft : Colors.white,
          borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
          border: Border.all(
            color: selected
                ? AppColors.primary.withValues(alpha: 0.4)
                : AppColors.border,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            if (loading)
              const SizedBox(
                width: 14,
                height: 14,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            else
              Icon(
                icon,
                size: 16,
                color: selected ? AppColors.primary : AppColors.onSurfaceMuted,
              ),
            const SizedBox(width: 6),
            Text(
              label,
              style: theme.textTheme.labelMedium?.copyWith(
                color: selected
                    ? AppColors.primaryDeep
                    : AppColors.onSurfaceMuted,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ResultFooter extends StatelessWidget {
  const _ResultFooter({
    required this.l10n,
    required this.hasMore,
    required this.loadingMore,
    required this.onLoadMore,
  });

  final AppLocalizations l10n;
  final bool hasMore;
  final bool loadingMore;
  final VoidCallback onLoadMore;

  @override
  Widget build(BuildContext context) {
    if (loadingMore) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            const SizedBox(width: AppSpacing.sm),
            Text(l10n.searchLoadingMore),
          ],
        ),
      );
    }

    if (hasMore) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
        child: Center(
          child: SecondaryButton(
            label: l10n.searchLoadMore,
            onPressed: onLoadMore,
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
      child: Text(
        l10n.searchAllLoaded,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodySmall,
      ),
    );
  }
}
