import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/theme/app_colors.dart';
import '../../models/enums.dart';
import '../../providers/property_providers.dart';
import 'widgets/available_detail_view.dart';
import 'widgets/occupied_detail_view.dart';
import 'widgets/status_toggle_switch.dart';

class PropertyDetailScreen extends ConsumerWidget {
  final String propertyId;

  const PropertyDetailScreen({super.key, required this.propertyId});

  Future<void> _updateStatus(
    BuildContext context,
    WidgetRef ref,
    PropertyStatus newStatus,
  ) async {
    await ref
        .read(propertyListProvider.notifier)
        .updateStatus(propertyId, newStatus);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Status updated to ${newStatus.label}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listAsync = ref.watch(propertyListProvider);
    final currency = NumberFormat.currency(symbol: '\$', decimalDigits: 0);

    return listAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Scaffold(
        appBar: AppBar(),
        body: Center(child: Text('Failed to load: $e')),
      ),
      data: (properties) {
        final property = properties.where((p) => p.id == propertyId).firstOrNull;
        if (property == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const Center(child: Text('Property not found')),
          );
        }

        return Scaffold(
          appBar: AppBar(title: Text(property.name)),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Hero(
                tag: 'property-image-${property.id}',
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.network(
                    property.imageUrl,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      height: 180,
                      color: AppColors.background,
                      child: const Icon(Icons.home,
                          size: 48, color: AppColors.textSecondary),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(property.name, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 4),
              Text(
                property.address,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 8),
              Text(
                '${currency.format(property.monthlyRent)}/mo',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 20),
              if (property.status == PropertyStatus.leased)
                OccupiedDetailView(property: property)
              else if (property.status == PropertyStatus.available)
                AvailableDetailView(
                  property: property,
                  onMarkAsLeased: () =>
                      _updateStatus(context, ref, PropertyStatus.leased),
                )
              else
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        const Icon(Icons.build_outlined,
                            color: AppColors.maintenance),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Text('This property is currently under maintenance.'),
                        ),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 16),
              StatusToggleSwitch(
                current: property.status,
                onChanged: (status) => _updateStatus(context, ref, status),
              ),
            ],
          ),
        );
      },
    );
  }
}
