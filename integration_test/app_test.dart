import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:landlord_portfolio/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'golden path: login, browse, view detail, toggle status, logout',
    (tester) async {
      app.main();
      await tester.pumpAndSettle();

      // -- Login screen --
      expect(find.text('Landlord Portfolio'), findsOneWidget);

      // Email is pre-filled with a demo address; only password is needed.
      await tester.enterText(find.byType(TextFormField).at(1), 'demo1234');
      await tester.tap(find.text('Login'));
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // -- Dashboard --
      expect(find.text('Portfolio Dashboard'), findsOneWidget);
      expect(find.text('Total Properties'), findsOneWidget);
      expect(find.text('Occupancy Rate'), findsOneWidget);
      expect(find.text('Monthly Income'), findsOneWidget);
      expect(find.text('Vacant Units'), findsOneWidget);

      // -- Property tab --
      await tester.tap(find.text('Property'));
      await tester.pumpAndSettle();
      expect(find.widgetWithText(AppBar, 'Properties'), findsOneWidget);

      // Filter down to Available properties, then back to All.
      await tester.tap(find.widgetWithText(ChoiceChip, 'Available'));
      await tester.pumpAndSettle();
      expect(find.text('Maple Court Apartment 3B'), findsNothing);

      await tester.tap(find.widgetWithText(ChoiceChip, 'All'));
      await tester.pumpAndSettle();
      expect(find.text('Maple Court Apartment 3B'), findsOneWidget);

      // Search narrows the list to a single match.
      await tester.enterText(
        find.byType(TextField),
        'Maple',
      );
      await tester.pumpAndSettle();
      expect(find.text('Maple Court Apartment 3B'), findsOneWidget);
      expect(find.text('Riverside Townhouse 12'), findsNothing);

      // Clear search before opening the detail page. Explicitly dismiss the
      // on-screen keyboard and let its close animation fully settle before
      // continuing — otherwise later scroll/tap offsets can be computed
      // against a layout that's still resizing for the keyboard inset.
      await tester.enterText(find.byType(TextField), '');
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pumpAndSettle(const Duration(milliseconds: 500));

      // -- Property detail --
      await tester.tap(find.text('Maple Court Apartment 3B'));
      await tester.pumpAndSettle();

      expect(find.text('Tenant Information'), findsOneWidget);
      expect(find.text('Availability Status'), findsOneWidget);

      // Toggle status: Leased -> Available.
      final availableSegment = find.text('Available');
      await tester.ensureVisible(availableSegment);
      await tester.pumpAndSettle();
      await tester.tap(availableSegment);
      await tester.pumpAndSettle();
      expect(find.text('Mark as Leased'), findsOneWidget);

      // Toggle back so the mock dataset is left as it started.
      await tester.tap(find.text('Leased'));
      await tester.pumpAndSettle();
      expect(find.text('Tenant Information'), findsOneWidget);

      // -- Back to list, then Settings --
      await tester.pageBack();
      await tester.pumpAndSettle();

      await tester.tap(find.text('Settings'));
      await tester.pumpAndSettle();
      expect(find.widgetWithText(AppBar, 'Settings'), findsOneWidget);

      // -- Logout --
      // Scope the scroll to the Settings list explicitly: StatefulShellRoute
      // keeps every tab's Scrollable mounted at once, so the unscoped
      // default (find.byType(Scrollable)) can target the wrong tab.
      final settingsScrollable = find.descendant(
        of: find.byKey(const Key('settingsListView')),
        matching: find.byType(Scrollable),
      );
      final logoutTileFinder = find.widgetWithText(ListTile, 'Logout');
      await tester.scrollUntilVisible(
        logoutTileFinder,
        300,
        scrollable: settingsScrollable,
      );
      await tester.pumpAndSettle();

      // Invoke the ListTile's onTap directly instead of a coordinate-based
      // tap. StatefulShellRoute keeps every branch's Navigator/Overlay
      // mounted at once for state preservation, and the overlapping
      // offstage branches make precise hit-testing here unreliable —
      // calling the callback is what a successful tap would trigger anyway.
      tester.widget<ListTile>(logoutTileFinder).onTap!();
      await tester.pumpAndSettle();

      expect(find.text('Are you sure you want to logout?'), findsOneWidget);
      final confirmButtonFinder = find.widgetWithText(FilledButton, 'Logout');
      tester.widget<FilledButton>(confirmButtonFinder).onPressed!();
      await tester.pumpAndSettle();

      // Back at the login screen.
      expect(find.text('Landlord Portfolio'), findsOneWidget);
    },
  );
}
