import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../providers/property_providers.dart';
import '../../widgets/empty_state.dart';
import '../dashboard/widgets/filter_chips_row.dart';
import 'widgets/portfolio_search_bar.dart';
import 'widgets/property_card.dart';

class PortfolioListScreen extends ConsumerWidget {
  const PortfolioListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filteredAsync = ref.watch(filteredPropertyListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Properties')),
      body: RefreshIndicator(
        onRefresh: () => ref.read(propertyListProvider.notifier).refresh(),
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              sliver: SliverToBoxAdapter(child: const PortfolioSearchBar()),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              sliver: SliverToBoxAdapter(child: const FilterChipsRow()),
            ),
            filteredAsync.when(
              data: (properties) {
                if (properties.isEmpty) {
                  return const SliverToBoxAdapter(child: EmptyState());
                }
                return SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                  sliver: SliverList.separated(
                    itemCount: properties.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final property = properties[index];
                      return PropertyCard(
                        property: property,
                        onTap: () => context.push('/property/${property.id}'),
                      );
                    },
                  ),
                );
              },
              loading: () => const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 48),
                  child: Center(child: CircularProgressIndicator()),
                ),
              ),
              error: (e, _) => SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 48),
                  child: Center(child: Text('Failed to load properties: $e')),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
