import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wanderly/features/auth/model/auth_model.dart';
import 'package:wanderly/features/auth/services/auth_hive_service.dart';

final authProvider = StateNotifierProvider<AuthNotifier, AsyncValue<AppUser?>>(
  (ref) => AuthNotifier(),
);

class AuthNotifier extends StateNotifier<AsyncValue<AppUser?>> {
  AuthNotifier() : super(const AsyncLoading()) {
    loadCurrentUser();
  }

  final AuthHiveService _authHiveService = AuthHiveService();

  Future<void> loadCurrentUser() async {
    try {
      final user = _authHiveService.getCurrentUser();
      state = AsyncData(user);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<bool> register(AppUser user) async {
    try {
      state = const AsyncLoading();

      final success = await _authHiveService.register(user);

      state = const AsyncData(null);
      return success;
    } catch (e, st) {
      state = AsyncError(e, st);
      return false;
    }
  }

  Future<bool> login({required String email, required String password}) async {
    try {
      state = const AsyncLoading();

      final user = await _authHiveService.login(
        email: email,
        password: password,
      );

      if (user == null) {
        state = const AsyncData(null);
        return false;
      }

      state = AsyncData(user);
      return true;
    } catch (e, st) {
      state = AsyncError(e, st);
      return false;
    }
  }

  Future<void> logout() async {
    try {
      state = const AsyncLoading();

      await _authHiveService.logout();

      state = const AsyncData(null);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }
}
