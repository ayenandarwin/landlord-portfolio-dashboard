import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../models/enums.dart';

class StatusBadge extends StatelessWidget {
  final PropertyStatus status;

  const StatusBadge({super.key, required this.status});

  (Color, Color) get _colors {
    switch (status) {
      case PropertyStatus.leased:
        return (AppColors.leased, AppColors.leasedBg);
      case PropertyStatus.available:
        return (AppColors.available, AppColors.availableBg);
      case PropertyStatus.maintenance:
        return (AppColors.maintenance, AppColors.maintenanceBg);
    }
  }

  @override
  Widget build(BuildContext context) {
    final (fg, bg) = _colors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status.label,
        style: TextStyle(
          color: fg,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
