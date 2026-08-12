import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:landlord_portfolio/models/enums.dart';
import 'package:landlord_portfolio/providers/property_providers.dart';

void main() {
  group('dashboardMetricsProvider', () {
    late ProviderContainer container;

    setUp(() {
      container = ProviderContainer();
      addTearDown(container.dispose);
    });

    test('calculates totals, occupancy rate, income, and vacancy from the mock dataset',
        () async {
      // Force the underlying AsyncNotifier to resolve.
      await container.read(propertyListProvider.future);

      final metrics = container.read(dashboardMetricsProvider).value;

      expect(metrics, isNotNull);
      expect(metrics!.totalProperties, 8);
      // 3 leased out of 8 => 37.5%
      expect(metrics.occupancyRate, closeTo(37.5, 0.001));
      // Only paid leased properties count toward collected income: 850 + 1500
      expect(metrics.monthlyIncomeCollected, 2350);
      // 3 properties are available (vacant)
      expect(metrics.vacantUnits, 3);
    });

    test('metrics stay in sync after a status update', () async {
      await container.read(propertyListProvider.future);

      await container
          .read(propertyListProvider.notifier)
          .updateStatus('p3', PropertyStatus.leased);

      final metrics = container.read(dashboardMetricsProvider).value!;
      expect(metrics.vacantUnits, 2);
    });
  });
}
