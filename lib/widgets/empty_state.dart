import 'package:flutter/material.dart';

class EmptyState extends StatelessWidget {
  final String message;
  final IconData icon;

  const EmptyState({
    super.key,
    this.message = 'No properties found',
    this.icon = Icons.home_work_outlined,
  });

  @override
  Widget build(BuildContext context) {
    final secondaryColor = Theme.of(context).textTheme.bodySmall?.color;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Column(
        children: [
          Icon(icon, size: 48, color: secondaryColor),
          const SizedBox(height: 12),
          Text(
            message,
            style: TextStyle(color: secondaryColor),
          ),
        ],
      ),
    );
  }
}
