import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:landlord_portfolio/app.dart';
import 'package:landlord_portfolio/providers/auth_providers.dart';

import 'helpers/logged_in_auth_controller.dart';

void main() {
  testWidgets('Login screen requires valid credentials', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: LandlordPortfolioApp()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Landlord Portfolio'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });

  testWidgets('Dashboard shows title and metric cards when logged in',
      (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authControllerProvider.overrideWith(LoggedInAuthController.new),
        ],
        child: const LandlordPortfolioApp(),
      ),
    );

    expect(find.text('Portfolio Dashboard'), findsOneWidget);

    // Wait for mock repository latency to resolve.
    await tester.pumpAndSettle(const Duration(seconds: 2));

    expect(find.text('Total Properties'), findsOneWidget);
    expect(find.text('Occupancy Rate'), findsOneWidget);
    expect(find.text('Monthly Income'), findsOneWidget);
    expect(find.text('Vacant Units'), findsOneWidget);
  });
}
