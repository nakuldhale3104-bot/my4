import 'package:shared_preferences/shared_preferences.dart';

class LocalStore {
  const LocalStore(this._prefs);

  final SharedPreferences _prefs;

  Future<void> saveString(String key, String value) async {
    await _prefs.setString(key, value);
  }

  String? getString(String key) {
    return _prefs.getString(key);
  }
}
