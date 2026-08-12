import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../models/enums.dart';
import '../../../widgets/status_badge.dart';

class StatusToggleSwitch extends StatelessWidget {
  final PropertyStatus current;
  final ValueChanged<PropertyStatus> onChanged;

  const StatusToggleSwitch({
    super.key,
    required this.current,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Availability Status',
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),
                StatusBadge(status: current),
              ],
            ),
            const SizedBox(height: 12),
            SegmentedButton<PropertyStatus>(
              segments: const [
                ButtonSegment(
                  value: PropertyStatus.leased,
                  label: Text('Leased'),
                  icon: Icon(Icons.check_circle_outline, size: 16),
                ),
                ButtonSegment(
                  value: PropertyStatus.available,
                  label: Text('Available'),
                  icon: Icon(Icons.storefront_outlined, size: 16),
                ),
                ButtonSegment(
                  value: PropertyStatus.maintenance,
                  label: Text('Maintenance'),
                  icon: Icon(Icons.build_outlined, size: 16),
                ),
              ],
              selected: {current},
              onSelectionChanged: (selection) => onChanged(selection.first),
              style: SegmentedButton.styleFrom(
                selectedBackgroundColor: AppColors.primary,
                selectedForegroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
