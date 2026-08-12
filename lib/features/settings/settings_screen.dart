import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_colors.dart';
import '../../providers/auth_providers.dart';
import '../../providers/property_providers.dart';
import '../../providers/settings_providers.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  Future<void> _confirmLogout(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Logout')),
        ],
      ),
    );

    if (confirmed == true) {
      ref.read(authControllerProvider.notifier).logout();
    }
  }

  Future<void> _confirmReset(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset Portfolio Data'),
        content: const Text(
          'This restores all properties, statuses, and tenant info back to the original demo dataset. Any changes you made will be lost.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Reset')),
        ],
      ),
    );

    if (confirmed != true) return;
    await ref.read(propertyListProvider.notifier).resetToDefaults();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Portfolio data has been reset')));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final pushEnabled = ref.watch(pushNotificationsProvider);
    final reminderEnabled = ref.watch(paymentReminderProvider);
    final currentUser = ref.watch(authControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        key: const Key('settingsListView'),
        padding: const EdgeInsets.all(16),
        children: [
          _ProfileCard(email: currentUser?.email ?? 'landlord@example.com'),
          const SizedBox(height: 24),
          const _SectionHeader('Appearance'),
          Card(
            child: RadioGroup<ThemeMode>(
              groupValue: themeMode,
              onChanged: (mode) => ref.read(themeModeProvider.notifier).state = mode!,
              child: const Column(
                children: [
                  RadioListTile<ThemeMode>(title: Text('System Default'), secondary: Icon(Icons.brightness_auto_outlined), value: ThemeMode.system),
                  Divider(height: 1),
                  RadioListTile<ThemeMode>(title: Text('Light'), secondary: Icon(Icons.light_mode_outlined), value: ThemeMode.light),
                  Divider(height: 1),
                  RadioListTile<ThemeMode>(title: Text('Dark'), secondary: Icon(Icons.dark_mode_outlined), value: ThemeMode.dark),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          const _SectionHeader('Notifications'),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Push Notifications'),
                  subtitle: const Text('New applicants, status changes'),
                  secondary: const Icon(Icons.notifications_outlined),
                  value: pushEnabled,
                  onChanged: (value) => ref.read(pushNotificationsProvider.notifier).state = value,
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Payment Reminders'),
                  subtitle: const Text('Alerts for overdue rent'),
                  secondary: const Icon(Icons.payments_outlined),
                  value: reminderEnabled,
                  onChanged: (value) => ref.read(paymentReminderProvider.notifier).state = value,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const _SectionHeader('Data'),
          Card(
            child: ListTile(
              leading: const Icon(Icons.restart_alt, color: AppColors.overdue),
              title: const Text('Reset Portfolio Data'),
              subtitle: const Text('Restore all properties to demo defaults'),
              onTap: () => _confirmReset(context, ref),
            ),
          ),
          const SizedBox(height: 24),
          const _SectionHeader('About'),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.info_outline),
                  title: const Text('App Version'),
                  trailing: Text('1.0.0', style: Theme.of(context).textTheme.bodySmall),
                ),
                const Divider(height: 1),
                const ListTile(
                  leading: Icon(Icons.apartment_outlined),
                  title: Text('Landlord Portfolio Dashboard'),
                  subtitle: Text('Demo build with mock data'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Card(
            child: ListTile(
              leading: const Icon(Icons.logout, color: AppColors.overdue),
              title: const Text('Logout', style: TextStyle(color: AppColors.overdue)),
              onTap: () => _confirmLogout(context, ref),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  final String email;

  const _ProfileCard({required this.email});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 28,
              backgroundColor: AppColors.primary,
              child: Icon(Icons.person, color: Colors.white, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Property Manager', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 2),
                  Text(email, style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 13)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 4),
      child: Text(title, style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 13, fontWeight: FontWeight.w600)),
    );
  }
}
