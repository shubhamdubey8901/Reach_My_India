import 'package:reachmyindia_repo/data/sharedpreferences/keys.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'base_sharedpref_services.dart';

class SharedPreferencesService implements SharedPreferencesServices {
  @override
  Future<void> saveStrValueInSharedPreferences(
      {required String key, required String value}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }

  @override
  Future<String?> retrieveStrValueFromSharedPreferences(
      {required String key}) async {
    final prefs = await SharedPreferences.getInstance();
    var value = prefs.getString(key);
    print(value);
    return value;
  }

  @override
  Future<bool?> saveBoolValueInSharedPreferences(
      {required String key, required bool value}) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.setBool(key, value);
  }

  @override
  Future<bool?> retrieveBoolValueFromSharedPreferences(
      {required String key}) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(key);
  }

  Future<void> clearSharedPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    bool success = await prefs.clear();
    if (success) {
      print("SharedPreferences cleared successfully!");
    } else {
      print("Failed to clear SharedPreferences.");
    }
  }

}
