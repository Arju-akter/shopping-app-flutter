import 'package:shared_preferences/shared_preferences.dart';
import 'package:ecomapp/core/shared_preference_keys.dart';

class TokenDatasource {
  late SharedPreferences _preferences;
  TokenDatasource(this._preferences);

  Future<bool> save(String token) async {
    bool istokensaved =
        await _preferences.setString(SharedPreferenceKeys.TOKEN, token);
    if (istokensaved) {
      return true;
    }
    return false;
  }

  String? get() {
    return _preferences.getString(SharedPreferenceKeys.TOKEN);
  }

  Future<bool> delete() async {
    return await _preferences.remove(SharedPreferenceKeys.TOKEN);
  }
}
