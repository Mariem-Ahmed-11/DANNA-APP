import 'package:danna_app/core/models/hospital.dart';
import 'package:danna_app/core/models/paginated.dart';
import 'package:danna_app/core/providers/core_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/hospitals_repository.dart';

final hospitalsRepositoryProvider = Provider<HospitalsRepository>(
  (ref) => HospitalsRepository(ref.watch(apiClientProvider)),
);

class HospitalFilters {
  const HospitalFilters({
    this.search = '',
    this.city = '',
    this.governorate = '',
    this.availableOnly = false,
    this.sort = 'name',
  });

  final String search;
  final String city;
  final String governorate;
  final bool availableOnly;
  final String sort;

  bool get isFiltered =>
      search.isNotEmpty ||
      city.isNotEmpty ||
      governorate.isNotEmpty ||
      availableOnly ||
      sort != 'name';

  HospitalFilters copyWith({
    String? search,
    String? city,
    String? governorate,
    bool? availableOnly,
    String? sort,
  }) {
    return HospitalFilters(
      search: search ?? this.search,
      city: city ?? this.city,
      governorate: governorate ?? this.governorate,
      availableOnly: availableOnly ?? this.availableOnly,
      sort: sort ?? this.sort,
    );
  }
}

final hospitalFiltersProvider =
    NotifierProvider<HospitalFiltersNotifier, HospitalFilters>(
  HospitalFiltersNotifier.new,
);

class HospitalFiltersNotifier extends Notifier<HospitalFilters> {
  @override
  HospitalFilters build() => const HospitalFilters();

  void setSearch(String value) => state = state.copyWith(search: value.trim());
  void setCity(String value) => state = state.copyWith(city: value.trim());
  void setGovernorate(String value) =>
      state = state.copyWith(governorate: value.trim());
  void setAvailableOnly(bool value) =>
      state = state.copyWith(availableOnly: value);
  void setSort(String value) => state = state.copyWith(sort: value);
  void reset() => state = const HospitalFilters();
}

final hospitalSearchProvider =
    AsyncNotifierProvider<HospitalSearchNotifier, Paginated<HospitalSummary>>(
  HospitalSearchNotifier.new,
);

class HospitalSearchNotifier
    extends AsyncNotifier<Paginated<HospitalSummary>> {
  @override
  Future<Paginated<HospitalSummary>> build() {
    final filters = ref.watch(hospitalFiltersProvider);
    return _fetch(filters, 1);
  }

  Future<Paginated<HospitalSummary>> _fetch(HospitalFilters filters, int page) {
    return ref.read(hospitalsRepositoryProvider).search(
          search: filters.search,
          city: filters.city,
          governorate: filters.governorate,
          availableOnly: filters.availableOnly,
          sort: filters.sort,
          page: page,
        );
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => _fetch(ref.read(hospitalFiltersProvider), 1),
    );
  }

  Future<void> loadMore() async {
    final current = state.value;
    if (current == null || !current.hasMore || current.items.isEmpty) return;

    final nextPage = current.currentPage + 1;
    final result = await _fetch(ref.read(hospitalFiltersProvider), nextPage);
    final updated = state.value;
    // Ignore stale responses after the filters changed while loading.
    if (updated == null || updated.currentPage != current.currentPage) return;

    state = AsyncValue.data(
      Paginated<HospitalSummary>(
        items: [...updated.items, ...result.items],
        currentPage: result.currentPage,
        perPage: result.perPage,
        total: result.total,
        lastPage: result.lastPage,
      ),
    );
  }
}

/// A stable, small "available now" selection for the home screen.
final homeHospitalsProvider =
    FutureProvider<Paginated<HospitalSummary>>((ref) async {
  final result = await ref.read(hospitalsRepositoryProvider).search(
        availableOnly: true,
        page: 1,
        perPage: 6,
      );
  final sorted = [...result.items]
    ..sort((a, b) => b.availableCapacity.compareTo(a.availableCapacity));
  return Paginated<HospitalSummary>(
    items: sorted,
    currentPage: result.currentPage,
    perPage: result.perPage,
    total: result.total,
    lastPage: result.lastPage,
  );
});

final hospitalDetailProvider =
    FutureProvider.family<HospitalSummary, int>((ref, id) {
  return ref.read(hospitalsRepositoryProvider).detail(id);
});
