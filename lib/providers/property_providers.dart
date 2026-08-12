import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/repositories/property_repository.dart';
import '../models/enums.dart';
import '../models/property.dart';

final propertyRepositoryProvider = Provider<PropertyRepository>((ref) {
  return PropertyRepository();
});

/// Filter chip options for the portfolio list.
enum PortfolioFilter { all, occupied, available, maintenance }

extension PortfolioFilterX on PortfolioFilter {
  String get label {
    switch (this) {
      case PortfolioFilter.all:
        return 'All';
      case PortfolioFilter.occupied:
        return 'Occupied / Leased';
      case PortfolioFilter.available:
        return 'Available';
      case PortfolioFilter.maintenance:
        return 'Maintenance';
    }
  }
}

class PropertyListNotifier extends AsyncNotifier<List<Property>> {
  @override
  Future<List<Property>> build() {
    return ref.read(propertyRepositoryProvider).fetchProperties();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(propertyRepositoryProvider).fetchProperties(),
    );
  }

  Future<void> resetToDefaults() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(propertyRepositoryProvider).resetToDefaults(),
    );
  }

  Future<void> updateStatus(String id, PropertyStatus newStatus) async {
    final repo = ref.read(propertyRepositoryProvider);
    final updated = await repo.updateStatus(id, newStatus);
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncData([
      for (final p in current)
        if (p.id == id) updated else p,
    ]);
  }
}

final propertyListProvider =
    AsyncNotifierProvider<PropertyListNotifier, List<Property>>(
  PropertyListNotifier.new,
);

final portfolioFilterProvider =
    StateProvider<PortfolioFilter>((ref) => PortfolioFilter.all);

final searchQueryProvider = StateProvider<String>((ref) => '');

final filteredPropertyListProvider = Provider<AsyncValue<List<Property>>>((ref) {
  final listAsync = ref.watch(propertyListProvider);
  final filter = ref.watch(portfolioFilterProvider);
  final query = ref.watch(searchQueryProvider).trim().toLowerCase();

  return listAsync.whenData((properties) {
    return properties.where((p) {
      final matchesFilter = switch (filter) {
        PortfolioFilter.all => true,
        PortfolioFilter.occupied => p.status == PropertyStatus.leased,
        PortfolioFilter.available => p.status == PropertyStatus.available,
        PortfolioFilter.maintenance => p.status == PropertyStatus.maintenance,
      };
      if (!matchesFilter) return false;
      if (query.isEmpty) return true;

      return p.name.toLowerCase().contains(query) ||
          p.address.toLowerCase().contains(query) ||
          (p.tenant?.name.toLowerCase().contains(query) ?? false);
    }).toList();
  });
});

class DashboardMetrics {
  final int totalProperties;
  final double occupancyRate;
  final double monthlyIncomeCollected;
  final int vacantUnits;

  const DashboardMetrics({
    required this.totalProperties,
    required this.occupancyRate,
    required this.monthlyIncomeCollected,
    required this.vacantUnits,
  });
}

final dashboardMetricsProvider = Provider<AsyncValue<DashboardMetrics>>((ref) {
  final listAsync = ref.watch(propertyListProvider);

  return listAsync.whenData((properties) {
    final total = properties.length;
    final leased =
        properties.where((p) => p.status == PropertyStatus.leased).toList();
    final vacant =
        properties.where((p) => p.status == PropertyStatus.available).length;
    final occupancyRate = total == 0 ? 0.0 : (leased.length / total) * 100;
    final income = leased
        .where((p) => p.paymentStatus == PaymentStatus.paid)
        .fold<double>(0, (sum, p) => sum + p.monthlyRent);

    return DashboardMetrics(
      totalProperties: total,
      occupancyRate: occupancyRate,
      monthlyIncomeCollected: income,
      vacantUnits: vacant,
    );
  });
});
