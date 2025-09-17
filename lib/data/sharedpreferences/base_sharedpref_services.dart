abstract class SharedPreferencesServices {
  Future<void> saveStrValueInSharedPreferences(
      {required String key, required String value});

  Future<bool?> saveBoolValueInSharedPreferences(
      {required String key, required bool value});

  Future<String?> retrieveStrValueFromSharedPreferences({required String key});

  Future<bool?> retrieveBoolValueFromSharedPreferences({required String key});
}
