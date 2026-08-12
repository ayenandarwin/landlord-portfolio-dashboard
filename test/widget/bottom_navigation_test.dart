import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:landlord_portfolio/app.dart';
import 'package:landlord_portfolio/providers/auth_providers.dart';

import '../helpers/logged_in_auth_controller.dart';

void main() {
  testWidgets(
      'bottom navigation switches between Dashboard, Property, and Settings',
      (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authControllerProvider.overrideWith(LoggedInAuthController.new),
        ],
        child: const LandlordPortfolioApp(),
      ),
    );
    await tester.pumpAndSettle(const Duration(seconds: 2));

    expect(find.text('Portfolio Dashboard'), findsOneWidget);

    await tester.tap(find.text('Property'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(AppBar, 'Properties'), findsOneWidget);

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(AppBar, 'Settings'), findsOneWidget);

    await tester.tap(find.text('Dashboard'));
    await tester.pumpAndSettle();
    expect(find.text('Portfolio Dashboard'), findsOneWidget);
  });
}
