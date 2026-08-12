import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_colors.dart';
import '../../../models/enums.dart';
import '../../../models/property.dart';

class OccupiedDetailView extends StatelessWidget {
  final Property property;

  const OccupiedDetailView({super.key, required this.property});

  @override
  Widget build(BuildContext context) {
    final tenant = property.tenant;
    final dateFormat = DateFormat('dd MMM yyyy');
    final isOverdue = property.paymentStatus == PaymentStatus.overdue;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Tenant Information',
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            if (tenant != null) ...[
              _InfoRow(icon: Icons.person_outline, label: tenant.name),
              const SizedBox(height: 8),
              _InfoRow(icon: Icons.phone_outlined, label: tenant.phone),
              const SizedBox(height: 8),
              _InfoRow(icon: Icons.email_outlined, label: tenant.email),
            ],
            const Divider(height: 28),
            _InfoRow(
              icon: Icons.event_outlined,
              label: 'Lease ends ${property.leaseEndDate != null ? dateFormat.format(property.leaseEndDate!) : '-'}',
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.payments_outlined,
                    size: 18,
                    color: Theme.of(context).textTheme.bodySmall?.color),
                const SizedBox(width: 8),
                Text('Payment Status',
                    style: Theme.of(context).textTheme.bodySmall),
                const Spacer(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: isOverdue ? AppColors.overdueBg : AppColors.leasedBg,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    property.paymentStatus?.label ?? '-',
                    style: TextStyle(
                      color: isOverdue ? AppColors.overdue : AppColors.leased,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoRow({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Theme.of(context).textTheme.bodySmall?.color),
        const SizedBox(width: 8),
        Expanded(
          child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
        ),
      ],
    );
  }
}
