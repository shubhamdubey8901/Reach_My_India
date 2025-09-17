import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/keys.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/sharedpreference_services.dart';
import 'package:reachmyindia_repo/exceptions/exceptions.dart';
import 'package:reachmyindia_repo/features/dashboard/viewmodel/dashboard_controller.dart';
import 'package:reachmyindia_repo/network/api_helper.dart';
import 'package:reachmyindia_repo/network/network_api_services.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/utils/remote_urls.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class DrawerViewModel extends GetxController {
  SharedPreferencesService sharedPreferencesService =
      SharedPreferencesService();
  final DashboardController dashboardController =
      Get.put(DashboardController());
  var imagePath = ''.obs;
  var fetchedUserCode = ''.obs;
  var userDetailsLoading = true.obs;
  var initiateDeletingUser = false.obs;
  NetworkApiServices networkApiServices = NetworkApiServices();

  @override
  void onInit() {
    fetchUserCode();
    super.onInit();
  }

  fetchUserCode() async {
    fetchedUserCode.value =
        await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
                key: SharedPreferenceKeys.userCode) ??
            '';

    if (fetchedUserCode.value.isNotEmpty) {
      print('fetchedUserCode.value : ${fetchedUserCode.value}');
    }
  }

   logout() async {
    await dashboardController.doLogout();
  }

  Future<void> deleteAccount() async {
    try {
      initiateDeletingUser.value = true;
      final response = await networkApiServices.postApi(
        url: ApiUrls.deleteMobileUserAccount,
        body: {
          "UserCode": fetchedUserCode.value,
        },
      );

      if (response[ApiResponseKeys.responseVal] == ApiResponse.success) {
        var responseData = response[ApiResponseKeys.responseData];
        await logout();
        WidgetUtils.showSnackbar(description: responseData);
      } else if (response[ApiResponseKeys.responseVal] == ApiResponse.failure) {
        WidgetUtils.showSnackbar(description: response[ApiResponseKeys.reason]);
        initiateDeletingUser.value = false;
      } else {
        WidgetUtils.showSnackbar(description: response[ApiResponseKeys.reason]);
        initiateDeletingUser.value = false;
      }
    } on NoInternetException catch (e) {
      initiateDeletingUser.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on RequestTimeOutException catch (e) {
      initiateDeletingUser.value = false;
      WidgetUtils.showRequestTimeoutPopUp();
    } on FetchDataException catch (e) {
      initiateDeletingUser.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      initiateDeletingUser.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }
}
