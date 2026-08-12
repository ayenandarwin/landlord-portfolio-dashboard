import 'package:landlord_portfolio/models/app_user.dart';
import 'package:landlord_portfolio/providers/auth_providers.dart';

/// Test double that starts already authenticated, so screens gated behind
/// the router's auth redirect can be pumped directly in widget tests.
class LoggedInAuthController extends AuthController {
  @override
  AppUser? build() => const AppUser(email: 'test@example.com');
}
