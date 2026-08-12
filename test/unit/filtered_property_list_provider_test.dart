import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:landlord_portfolio/providers/property_providers.dart';

void main() {
  group('filteredPropertyListProvider', () {
    late ProviderContainer container;

    setUp(() {
      container = ProviderContainer();
      addTearDown(container.dispose);
    });

    test('returns the full dataset when filter is All and search is empty',
        () async {
      await container.read(propertyListProvider.future);

      final result = container.read(filteredPropertyListProvider).value!;
      expect(result.length, 8);
    });

    test('filters by Occupied / Leased', () async {
      await container.read(propertyListProvider.future);
      container.read(portfolioFilterProvider.notifier).state =
          PortfolioFilter.occupied;

      final result = container.read(filteredPropertyListProvider).value!;
      expect(result.length, 3);
      expect(result.every((p) => p.tenant != null), isTrue);
    });

    test('filters by Available', () async {
      await container.read(propertyListProvider.future);
      container.read(portfolioFilterProvider.notifier).state =
          PortfolioFilter.available;

      final result = container.read(filteredPropertyListProvider).value!;
      expect(result.length, 3);
    });

    test('filters by Maintenance', () async {
      await container.read(propertyListProvider.future);
      container.read(portfolioFilterProvider.notifier).state =
          PortfolioFilter.maintenance;

      final result = container.read(filteredPropertyListProvider).value!;
      expect(result.length, 2);
    });

    test('search matches property name case-insensitively', () async {
      await container.read(propertyListProvider.future);
      container.read(searchQueryProvider.notifier).state = 'maple';

      final result = container.read(filteredPropertyListProvider).value!;
      expect(result.length, 1);
      expect(result.single.id, 'p1');
    });

    test('search matches tenant name', () async {
      await container.read(propertyListProvider.future);
      container.read(searchQueryProvider.notifier).state = 'Su Su Hlaing';

      final result = container.read(filteredPropertyListProvider).value!;
      expect(result.length, 1);
      expect(result.single.id, 'p2');
    });

    test('search matches address', () async {
      await container.read(propertyListProvider.future);
      container.read(searchQueryProvider.notifier).state = 'Mandalay';

      final result = container.read(filteredPropertyListProvider).value!;
      expect(result.length, 2);
    });

    test('filter and search combine (AND, not OR)', () async {
      await container.read(propertyListProvider.future);
      container.read(portfolioFilterProvider.notifier).state =
          PortfolioFilter.available;
      container.read(searchQueryProvider.notifier).state = 'Mandalay';

      final result = container.read(filteredPropertyListProvider).value!;
      expect(result, isEmpty);
    });

    test('search with no matches returns an empty list', () async {
      await container.read(propertyListProvider.future);
      container.read(searchQueryProvider.notifier).state = 'nonexistent-xyz';

      final result = container.read(filteredPropertyListProvider).value!;
      expect(result, isEmpty);
    });
  });
}
