import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:landlord_portfolio/features/settings/settings_screen.dart';
import 'package:landlord_portfolio/providers/auth_providers.dart';
import 'package:landlord_portfolio/providers/settings_providers.dart';

import '../helpers/logged_in_auth_controller.dart';

void main() {
  group('SettingsScreen', () {
    testWidgets('selecting Dark updates themeModeProvider', (tester) async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const MaterialApp(home: SettingsScreen()),
        ),
      );

      await tester.tap(find.text('Dark'));
      await tester.pump();

      expect(container.read(themeModeProvider), ThemeMode.dark);
    });

    testWidgets('toggling Push Notifications updates the provider',
        (tester) async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const MaterialApp(home: SettingsScreen()),
        ),
      );

      expect(container.read(pushNotificationsProvider), isTrue);

      await tester.tap(find.text('Push Notifications'));
      await tester.pump();

      expect(container.read(pushNotificationsProvider), isFalse);
    });

    testWidgets('confirming the Logout dialog clears the authenticated user',
        (tester) async {
      final container = ProviderContainer(
        overrides: [
          authControllerProvider.overrideWith(LoggedInAuthController.new),
        ],
      );
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const MaterialApp(home: SettingsScreen()),
        ),
      );

      final logoutTile = find.widgetWithText(ListTile, 'Logout');
      await tester.scrollUntilVisible(logoutTile, 300);
      await tester.tap(logoutTile);
      await tester.pumpAndSettle();

      expect(find.text('Are you sure you want to logout?'), findsOneWidget);

      await tester.tap(find.widgetWithText(FilledButton, 'Logout'));
      await tester.pumpAndSettle();

      expect(container.read(authControllerProvider), isNull);
    });

    testWidgets('cancelling the Logout dialog keeps the user logged in',
        (tester) async {
      final container = ProviderContainer(
        overrides: [
          authControllerProvider.overrideWith(LoggedInAuthController.new),
        ],
      );
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const MaterialApp(home: SettingsScreen()),
        ),
      );

      final logoutTile = find.widgetWithText(ListTile, 'Logout');
      await tester.scrollUntilVisible(logoutTile, 300);
      await tester.tap(logoutTile);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      expect(container.read(authControllerProvider), isNotNull);
    });
  });
}
