import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:landlord_portfolio/providers/auth_providers.dart';

void main() {
  group('AuthController', () {
    late ProviderContainer container;

    setUp(() {
      container = ProviderContainer();
      addTearDown(container.dispose);
    });

    test('starts logged out', () {
      expect(container.read(authControllerProvider), isNull);
    });

    test('login succeeds with a valid email and a 4+ character password',
        () async {
      final error = await container
          .read(authControllerProvider.notifier)
          .login('landlord@example.com', 'pass1234');

      expect(error, isNull);
      expect(container.read(authControllerProvider)?.email,
          'landlord@example.com');
    });

    test('login trims whitespace from the email', () async {
      await container
          .read(authControllerProvider.notifier)
          .login('  landlord@example.com  ', 'pass1234');

      expect(container.read(authControllerProvider)?.email,
          'landlord@example.com');
    });

    test('login rejects a malformed email', () async {
      final error = await container
          .read(authControllerProvider.notifier)
          .login('not-an-email', 'pass1234');

      expect(error, isNotNull);
      expect(container.read(authControllerProvider), isNull);
    });

    test('login rejects a password shorter than 4 characters', () async {
      final error = await container
          .read(authControllerProvider.notifier)
          .login('landlord@example.com', 'abc');

      expect(error, isNotNull);
      expect(container.read(authControllerProvider), isNull);
    });

    test('logout clears the current user', () async {
      final notifier = container.read(authControllerProvider.notifier);
      await notifier.login('landlord@example.com', 'pass1234');
      expect(container.read(authControllerProvider), isNotNull);

      notifier.logout();

      expect(container.read(authControllerProvider), isNull);
    });
  });
}
