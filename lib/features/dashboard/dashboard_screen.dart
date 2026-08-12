import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/theme/app_colors.dart';
import '../../providers/property_providers.dart';
import 'widgets/metric_card.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final metricsAsync = ref.watch(dashboardMetricsProvider);
    final currency = NumberFormat.currency(symbol: '\$', decimalDigits: 0);

    final width = MediaQuery.sizeOf(context).width;
    final gridColumns = width >= 600 ? 4 : 2;

    return Scaffold(
      appBar: AppBar(title: const Text('Portfolio Dashboard')),
      body: RefreshIndicator(
        onRefresh: () => ref.read(propertyListProvider.notifier).refresh(),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            metricsAsync.when(
              data: (metrics) => GridView.count(
                crossAxisCount: gridColumns,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 1.3,
                children: [
                  MetricCard(
                    label: 'Total Properties',
                    value: '${metrics.totalProperties}',
                    icon: Icons.apartment_outlined,
                  ),
                  MetricCard(
                    label: 'Occupancy Rate',
                    value: '${metrics.occupancyRate.toStringAsFixed(0)}%',
                    icon: Icons.pie_chart_outline,
                    iconColor: AppColors.leased,
                  ),
                  MetricCard(
                    label: 'Monthly Income',
                    value: currency.format(metrics.monthlyIncomeCollected),
                    icon: Icons.attach_money,
                    iconColor: AppColors.available,
                  ),
                  MetricCard(
                    label: 'Vacant Units',
                    value: '${metrics.vacantUnits}',
                    icon: Icons.key_outlined,
                    iconColor: AppColors.maintenance,
                  ),
                ],
              ),
              loading: () => const SizedBox(
                height: 240,
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (e, _) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 48),
                child: Center(child: Text('Failed to load metrics: $e')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
