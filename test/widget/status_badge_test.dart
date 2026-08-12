import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:landlord_portfolio/models/enums.dart';
import 'package:landlord_portfolio/widgets/status_badge.dart';

void main() {
  group('StatusBadge', () {
    for (final status in PropertyStatus.values) {
      testWidgets('renders the "${status.label}" label for $status',
          (tester) async {
        await tester.pumpWidget(
          MaterialApp(home: Scaffold(body: StatusBadge(status: status))),
        );

        expect(find.text(status.label), findsOneWidget);
      });
    }
  });
}
