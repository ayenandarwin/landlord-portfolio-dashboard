import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:landlord_portfolio/features/portfolio_list/widgets/property_card.dart';
import 'package:landlord_portfolio/models/enums.dart';
import 'package:landlord_portfolio/models/property.dart';
import 'package:landlord_portfolio/models/tenant.dart';

void main() {
  final leasedProperty = Property(
    id: 'p1',
    name: 'Test Apartment',
    address: '1 Test Street',
    imageUrl: 'https://example.com/photo.png',
    status: PropertyStatus.leased,
    monthlyRent: 900,
    tenant: const Tenant(
      name: 'Jane Doe',
      phone: '+1 555 0100',
      email: 'jane@example.com',
    ),
    leaseEndDate: DateTime(2026, 1, 1),
    paymentStatus: PaymentStatus.paid,
  );

  testWidgets('shows name, address, rent, tenant, and status badge',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PropertyCard(property: leasedProperty, onTap: () {}),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('Test Apartment'), findsOneWidget);
    expect(find.text('1 Test Street'), findsOneWidget);
    expect(find.textContaining('900'), findsOneWidget);
    expect(find.text('Jane Doe'), findsOneWidget);
    expect(find.text('Leased'), findsOneWidget);
  });

  testWidgets('invokes onTap when tapped', (tester) async {
    var tapped = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PropertyCard(
            property: leasedProperty,
            onTap: () => tapped = true,
          ),
        ),
      ),
    );
    await tester.pump();

    await tester.tap(find.byType(PropertyCard));

    expect(tapped, isTrue);
  });
}
