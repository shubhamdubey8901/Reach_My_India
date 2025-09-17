import 'package:get/get.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/keys.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/sharedpreference_services.dart';

class GCHelperViewModel extends GetxController {
  SharedPreferencesService sharedPreferencesService =
      SharedPreferencesService();

  setAppOpenedForFirstTimeAsFalse() async {
    await sharedPreferencesService.saveBoolValueInSharedPreferences(
        key: SharedPreferenceKeys.appOpenedForFirstTime, value: false);
  }
}
