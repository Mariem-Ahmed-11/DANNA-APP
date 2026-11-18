// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/models/hospital.dart';
import '../../../core/models/paginated.dart';
import '../../../core/network/api_failure.dart';
import '../../../core/providers/core_providers.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/widgets/app_fields.dart';
import '../../../core/widgets/app_sheet.dart';
import '../../../core/widgets/async_states.dart';
import '../../../l10n/generated/app_localizations.dart';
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
  static const Duration _debounceDuration = Duration(milliseconds: 300);

  late final TextEditingController _searchController;
  final ScrollController _scrollController = ScrollController();
  Timer? _debounce;
  bool _loadingMore = false;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: ref.read(hospitalFiltersProvider).search,
    );
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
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
    if (_scrollController.position.extentAfter > 200) return;

    final page = ref.read(hospitalSearchProvider).value;
    if (page != null && page.hasMore) unawaited(_loadMore());
  }

  Future<void> _loadMore() async {
    if (!mounted || _loadingMore) return;
    setState(() => _loadingMore = true);
    try {
      await ref.read(hospitalSearchProvider.notifier).loadMore();
    } on Object {
      // The list keeps the already loaded items when a page request fails.
      return;
    } finally {
      if (mounted) setState(() => _loadingMore = false);
    }
  }

  Future<void> _refresh() {
    return ref.read(hospitalSearchProvider.notifier).refresh();
  }

  Future<void> _showFilterSheet(AppLocalizations l10n) async {
    final current = ref.read(hospitalFiltersProvider);
    final notifier = ref.read(hospitalFiltersProvider.notifier);
    final cityController = TextEditingController(text: current.city);
    final governorateController =
        TextEditingController(text: current.governorate);
    var availableOnly = current.availableOnly;
    var sort = current.sort == _sortAvailability ? _sortAvailability : _sortName;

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
                  children: <Widget>[
                    ChoiceChip(
                      label: Text(l10n.searchSortName),
                      selected: sort == _sortName,
                      onSelected: (_) => setSheetState(() => sort = _sortName),
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.lg,
                      ),
                    ),
                    ChoiceChip(
                      label: Text(l10n.searchSortAvailability),
                      selected: sort == _sortAvailability,
                      onSelected: (_) =>
                          setSheetState(() => sort = _sortAvailability),
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.lg,
                      ),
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
    final page = resultsAsync.value;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.searchTitle),
        actions: <Widget>[
          IconActionButton(
            icon: Icons.tune_rounded,
            tooltip: l10n.searchFilters,
            onPressed: () => unawaited(_showFilterSheet(l10n)),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            if (connectivity.value == false)
              OfflineBanner(message: l10n.offlineMessage),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.lg,
                AppSpacing.sm,
              ),
              child: AppTextField(
                label: l10n.search,
                hint: l10n.searchHint,
                controller: _searchController,
                prefixIcon: Icons.search_rounded,
                onChanged: _onSearchChanged,
                suffixIcon: IconButton(
                  tooltip: l10n.close,
                  icon: const Icon(Icons.close_rounded),
                  onPressed: _clearSearch,
                ),
              ),
            ),
            if (filters.isFiltered)
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(
                  AppSpacing.lg,
                  0,
                  AppSpacing.lg,
                  AppSpacing.sm,
                ),
                child: Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.xs,
                  children: _activeFilterChips(filters, l10n),
                ),
              ),
            if (page != null)
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(
                  AppSpacing.lg,
                  AppSpacing.xs,
                  AppSpacing.lg,
                  AppSpacing.sm,
                ),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        l10n.searchResultCount(page.total),
                        style: theme.textTheme.titleSmall,
                      ),
                    ),
                    if (resultsAsync.isLoading) ...<Widget>[
                      const SizedBox(width: AppSpacing.sm),
                      const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ],
                  ],
                ),
              ),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final viewportHeight = constraints.maxHeight;
                  return RefreshIndicator(
                    onRefresh: _refresh,
                    child: resultsAsync.when(
                      loading: () => page == null
                          ? _loadingResults()
                          : _dataResults(l10n, page),
                      error: (error, stack) =>
                          _errorResults(l10n, error, viewportHeight),
                      data: (data) {
                        if (data.items.isEmpty) {
                          return _emptyResults(l10n, viewportHeight);
                        }
                        return _dataResults(l10n, data);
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

  List<Widget> _activeFilterChips(HospitalFilters filters, AppLocalizations l10n) {
    final notifier = ref.read(hospitalFiltersProvider.notifier);
    final chips = <Widget>[];

    if (filters.search.isNotEmpty) {
      chips.add(
        Chip(
          label: Text('${l10n.search}: ${filters.search}'),
          onDeleted: _clearSearch,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.lg,
          ),
        ),
      );
    }
    if (filters.city.isNotEmpty) {
      chips.add(
        Chip(
          label: Text('${l10n.searchCity}: ${filters.city}'),
          onDeleted: () => notifier.setCity(''),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.lg,
          ),
        ),
      );
    }
    if (filters.governorate.isNotEmpty) {
      chips.add(
        Chip(
          label: Text('${l10n.searchGovernorate}: ${filters.governorate}'),
          onDeleted: () => notifier.setGovernorate(''),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.lg,
          ),
        ),
      );
    }
    if (filters.availableOnly) {
      chips.add(
        Chip(
          label: Text(l10n.homeAvailableOnly),
          onDeleted: () => notifier.setAvailableOnly(false),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.lg,
          ),
        ),
      );
    }
    if (filters.sort != _sortName) {
      chips.add(
        Chip(
          label: Text(
            '${l10n.searchSort}: ${l10n.searchSortAvailability}',
          ),
          onDeleted: () => notifier.setSort(_sortName),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.lg,
          ),
        ),
      );
    }
    return chips;
  }

  Widget _loadingResults() {
    return ListView(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.lg,
        AppSpacing.sm,
        AppSpacing.lg,
        AppSpacing.xl,
      ),
      children: const <Widget>[LoadingList(itemCount: 4)],
    );
  }

  Widget _errorResults(
    AppLocalizations l10n,
    Object error,
    double viewportHeight,
  ) {
    return SingleChildScrollView(
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: viewportHeight),
        child: ErrorView(
          message: _localizedError(error, l10n),
          onRetry: () => unawaited(_refresh()),
          retryLabel: l10n.retry,
        ),
      ),
    );
  }

  Widget _emptyResults(AppLocalizations l10n, double viewportHeight) {
    return SingleChildScrollView(
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: viewportHeight),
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
    );
  }

  Widget _dataResults(
    AppLocalizations l10n,
    Paginated<HospitalSummary> page,
  ) {
    return ListView.separated(
      controller: _scrollController,
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.lg,
        0,
        AppSpacing.lg,
        AppSpacing.xl,
      ),
      itemCount: page.items.length + 1,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
      itemBuilder: (context, index) {
        if (index == page.items.length) {
          return _ResultFooter(
            l10n: l10n,
            hasMore: page.hasMore,
            loadingMore: _loadingMore,
            onLoadMore: () => unawaited(_loadMore()),
          );
        }
        final hospital = page.items[index];
        return HospitalCard(
          hospital: hospital,
          onTap: () => context.go('/hospital/${hospital.id}'),
        );
      },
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
          child: PrimaryButton(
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
