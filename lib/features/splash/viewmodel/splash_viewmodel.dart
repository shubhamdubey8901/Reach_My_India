import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/keys.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/sharedpreference_services.dart';
import 'package:reachmyindia_repo/features/deep_linking/viewmodel/deeplink_controller.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';

class SplashController extends GetxController {
  SharedPreferencesService sharedPreferencesService;

  SplashController({SharedPreferencesService? service})
      : sharedPreferencesService = service ?? SharedPreferencesService();

  DeeplinkController deeplinkController = Get.put(DeeplinkController());
  final isUserOnBoarded = false.obs;
  final isMobileVerified = false.obs;
  final isProfileUpdated = false.obs;
  final isUserAcceptedTnC = false.obs;
  final isNavigatedFromDeepLink = false.obs;
  final mobile = ''.obs;
  final email = ''.obs;
  final isEmailVerified = false.obs;
  final uniqueID = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _initSplash();
    setAppOpenedForFirstTime();
 }

  void _initSplash() {
    Timer(const Duration(seconds: 3), () {
      if (kIsWeb) {
        navigateToWebScreens();
      } else {
        navigateToScreens();
      }
    });
  }

  setAppOpenedForFirstTime() async{
    await sharedPreferencesService.saveBoolValueInSharedPreferences(
        key: SharedPreferenceKeys.appOpenedForFirstTime,value: true);
  }

  Future<void> navigateToScreens() async {
    isUserOnBoarded.value =
        await sharedPreferencesService.retrieveBoolValueFromSharedPreferences(
            key: SharedPreferenceKeys.isUserOnboarded) ??
            false;

    isNavigatedFromDeepLink.value =
        await sharedPreferencesService.retrieveBoolValueFromSharedPreferences(
            key: SharedPreferenceKeys.isFromDeeplink) ??
            false;

    isUserAcceptedTnC.value =
        await sharedPreferencesService.retrieveBoolValueFromSharedPreferences(
            key: SharedPreferenceKeys.isUserAcceptedTnC) ??
            false;

    mobile.value =
        await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
            key: SharedPreferenceKeys.mobileNo) ??
            '';

    email.value =
        await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
            key: SharedPreferenceKeys.email) ??
            '';

    isEmailVerified.value =
        await sharedPreferencesService.retrieveBoolValueFromSharedPreferences(
            key: SharedPreferenceKeys.isEmailVerified) ??
            false;

    uniqueID.value =
        await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
            key: SharedPreferenceKeys.uniqueId) ??
            '';

    isMobileVerified.value =
        await sharedPreferencesService.retrieveBoolValueFromSharedPreferences(
            key: SharedPreferenceKeys.isMobileVerified) ??
            false;

    isProfileUpdated.value =
        await sharedPreferencesService.retrieveBoolValueFromSharedPreferences(
            key: SharedPreferenceKeys.isProfileUpdated) ??
            false;

/*    if(
    isNavigatedFromDeepLink.value){
      deeplinkController.initUniLinks();
    }
    else */
      if (isProfileUpdated.value) {
      // Get.offNamed(PathName.dashboard);
      Get.offNamed(PathName.rmiBottomNavigationBar);
      //Get.offNamed(PathName.webviewPage,arguments :{"esignLink": 'https://www.gmail.com/'});
    } else if (isUserOnBoarded.value) {
      if (isUserAcceptedTnC.value) {
        if (mobile.isNotEmpty && isMobileVerified.value) {
          if (isProfileUpdated.value) {
            Get.offNamed(PathName.rmiBottomNavigationBar);
          } else {
            //Commenting for now
            // Get.offNamed(PathName.addProfile);
             Get.offNamed(PathName.mobileAuthenticationView);
          }
        } else {
          Get.offNamed(PathName.mobileAuthenticationView);
        }
      } else {
        Get.offNamed(PathName.tnc);
      }
    } else {
      // Get.offNamed(PathName.onBoarding);
      // By passing navigation as discussed to hide onboarding screens
      Get.offNamed(PathName.tnc);
    }
  }

  void navigateToWebScreens() {
    Get.offNamed(PathName.onBoarding);
  }
}
