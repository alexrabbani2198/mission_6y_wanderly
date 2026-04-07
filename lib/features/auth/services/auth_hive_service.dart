import 'package:hive/hive.dart';
import 'package:wanderly/features/auth/model/auth_model.dart';

class AuthHiveService {
  static const String _boxName = 'authBox';
  static const String _usersKey = 'users';
  static const String _currentUserKey = 'current_user';

  Box get _box => Hive.box(_boxName);

  List<AppUser> getUsers() {
    final rawUsers = _box.get(_usersKey, defaultValue: <dynamic>[]);

    if (rawUsers is! List) return [];

    return rawUsers
        .map((item) => AppUser.fromMap(Map<String, dynamic>.from(item as Map)))
        .toList();
  }

  Future<void> saveUsers(List<AppUser> users) async {
    final mappedUsers = users.map((user) => user.toMap()).toList();
    await _box.put(_usersKey, mappedUsers);
  }

  Future<bool> register(AppUser user) async {
    final users = getUsers();

    final emailExists = users.any(
      (item) => item.email.toLowerCase() == user.email.toLowerCase(),
    );

    if (emailExists) {
      return false;
    }

    final updatedUsers = [...users, user];
    await saveUsers(updatedUsers);
    return true;
  }

  Future<AppUser?> login({
    required String email,
    required String password,
  }) async {
    final users = getUsers();

    try {
      final user = users.firstWhere(
        (item) =>
            item.email.toLowerCase() == email.toLowerCase() &&
            item.password == password,
      );

      await saveCurrentUser(user);
      return user;
    } catch (_) {
      return null;
    }
  }

  Future<void> saveCurrentUser(AppUser user) async {
    await _box.put(_currentUserKey, user.toMap());
  }

  AppUser? getCurrentUser() {
    final rawUser = _box.get(_currentUserKey);

    if (rawUser == null) return null;

    return AppUser.fromMap(Map<String, dynamic>.from(rawUser as Map));
  }

  Future<void> logout() async {
    await _box.delete(_currentUserKey);
  }

  Future<void> clearAll() async {
    await _box.clear();
  }
}
