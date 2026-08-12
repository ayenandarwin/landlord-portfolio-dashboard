import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:landlord_portfolio/features/dashboard/widgets/metric_card.dart';

void main() {
  testWidgets('MetricCard renders its label, value, and icon', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: MetricCard(
            label: 'Total Properties',
            value: '8',
            icon: Icons.apartment_outlined,
          ),
        ),
      ),
    );

    expect(find.text('Total Properties'), findsOneWidget);
    expect(find.text('8'), findsOneWidget);
    expect(find.byIcon(Icons.apartment_outlined), findsOneWidget);
  });
}
