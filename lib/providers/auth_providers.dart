import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/app_user.dart';

/// Mock, local-only auth. No backend — any well-formed email with a
/// password of 4+ characters "logs in".
class AuthController extends Notifier<AppUser?> {
  @override
  AppUser? build() => null;

  Future<String?> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 700));

    final trimmedEmail = email.trim();
    final emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!emailPattern.hasMatch(trimmedEmail)) {
      return 'Enter a valid email address';
    }
    if (password.length < 4) {
      return 'Password must be at least 4 characters';
    }

    state = AppUser(email: trimmedEmail);
    return null;
  }

  void logout() => state = null;
}

final authControllerProvider =
    NotifierProvider<AuthController, AppUser?>(AuthController.new);
