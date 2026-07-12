import 'package:shared_preferences/shared_preferences.dart';

abstract class PrefsStorage {
  Future<void> saveUserSession(int userId, String role);
  int? getUserId();
  String? getUserRole();
  Future<void> clearUserSession();
}

class PrefsStorageImpl implements PrefsStorage {
  final SharedPreferences _prefs;

  PrefsStorageImpl(this._prefs);

  static const _userIdKey = 'user_id';
  static const _userRoleKey = 'user_role';

  @override
  Future<void> saveUserSession(int userId, String role) async {
    await _prefs.setInt(_userIdKey, userId);
    await _prefs.setString(_userRoleKey, role);
  }

  @override
  int? getUserId() => _prefs.getInt(_userIdKey);

  @override
  String? getUserRole() => _prefs.getString(_userRoleKey);

  @override
  Future<void> clearUserSession() async {
    await _prefs.remove(_userIdKey);
    await _prefs.remove(_userRoleKey);
  }
}
