import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:landlord_portfolio/features/auth/login_screen.dart';
import 'package:landlord_portfolio/providers/auth_providers.dart';

void main() {
  group('LoginScreen', () {
    testWidgets('shows validation errors for empty fields', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(child: MaterialApp(home: LoginScreen())),
      );

      // Clear the pre-filled demo email.
      await tester.enterText(find.byType(TextFormField).at(0), '');
      await tester.tap(find.text('Login'));
      await tester.pump();

      expect(find.text('Email is required'), findsOneWidget);
      expect(find.text('Password is required'), findsOneWidget);
    });

    testWidgets('rejects a malformed email', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(child: MaterialApp(home: LoginScreen())),
      );

      await tester.enterText(find.byType(TextFormField).at(0), 'not-an-email');
      await tester.enterText(find.byType(TextFormField).at(1), 'pass1234');
      await tester.tap(find.text('Login'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 700));

      expect(find.text('Enter a valid email address'), findsOneWidget);
    });

    testWidgets('rejects a password shorter than 4 characters', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(child: MaterialApp(home: LoginScreen())),
      );

      await tester.enterText(find.byType(TextFormField).at(1), 'abc');
      await tester.tap(find.text('Login'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 700));

      expect(find.text('Password must be at least 4 characters'), findsOneWidget);
    });

    testWidgets('valid credentials authenticate through authControllerProvider',
        (tester) async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const MaterialApp(home: LoginScreen()),
        ),
      );

      await tester.enterText(find.byType(TextFormField).at(1), 'pass1234');
      await tester.tap(find.text('Login'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 700));

      expect(
        container.read(authControllerProvider)?.email,
        'landlord@example.com',
      );
    });
  });
}
