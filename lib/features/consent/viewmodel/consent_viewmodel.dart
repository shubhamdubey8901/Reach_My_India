import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/keys.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/sharedpreference_services.dart';
import 'package:reachmyindia_repo/exceptions/exceptions.dart';
import 'package:reachmyindia_repo/network/api_helper.dart';
import 'package:reachmyindia_repo/network/network_api_services.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/utils/remote_urls.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class ConsentViewModel extends GetxController {
  var isChecked = false.obs;
  var tncLabelText = ''.obs;
  var isFetchingTermsAndConditions = true.obs;

  SharedPreferencesService sharedPreferencesService =
      SharedPreferencesService();
  NetworkApiServices networkApiServices = NetworkApiServices();

  @override
  void onInit() {
    fetchTermsAndConditions(contentType: "TC");
  }

  toggleCheckbox({required bool value}) {
    print(isChecked.value);
    isChecked.value = value;
  }

  void handleCheckboxChange(
      {required bool value, required ConsentViewModel consentViewModel}) {
    if (value != null) {
      consentViewModel.toggleCheckbox(value: value);
    }
  }

  void setTncAsAccepted() {
    sharedPreferencesService.saveBoolValueInSharedPreferences(
        key: SharedPreferenceKeys.isUserAcceptedTnC, value: true);
    // Get.offNamed(PathName.signUp);
    markUserAsOnBoarded();
    Get.offNamed(PathName.mobileAuthenticationView);
  }

  markUserAsOnBoarded() async {
    await sharedPreferencesService.saveBoolValueInSharedPreferences(
        key: SharedPreferenceKeys.isUserOnboarded, value: true);
  }

  Future<void> fetchTermsAndConditions({
    required String contentType,
  }) async {
    try {
      Map<String, dynamic> responseJson =
          await networkApiServices.postApi(url: ApiUrls.getAppContents, body: {
        "ContentType": contentType, //"TC"
      });
      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
        ///Api success
        List data = responseJson[ApiResponseKeys.responseData];
        tncLabelText.value =
            data.map((e) => e['ContentText']?.toString() ?? '').join('\n');
        if (kDebugMode) {
          print(tncLabelText.value);
        }
        isFetchingTermsAndConditions.value = false;
      } else if (responseJson[ApiResponseKeys.responseVal] ==
          ApiResponse.failure) {
        isFetchingTermsAndConditions.value = false;
      } else {
        isFetchingTermsAndConditions.value = false;
        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.reason].toString());
      }
    } on NoInternetException catch (e) {
      isFetchingTermsAndConditions.value = false;
      WidgetUtils.showNoInternetPopUp();
    } on RequestTimeOutException catch (e) {
      isFetchingTermsAndConditions.value = false;
    } on FetchDataException catch (e) {
      isFetchingTermsAndConditions.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isFetchingTermsAndConditions.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }
}
