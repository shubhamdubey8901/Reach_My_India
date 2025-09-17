import 'package:app_links/app_links.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/keys.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/sharedpreference_services.dart';
import 'package:reachmyindia_repo/features/digital_signature/transaction_details/view/transaction_details_view.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';
import 'dart:async';

class DeeplinkController extends GetxController {
  late StreamSubscription _sub;
  final AppLinks _appLinks = AppLinks();
  var isMobileVerified = false.obs;

  SharedPreferencesService sharedPreferencesService =
      SharedPreferencesService();

  @override
  void onInit() {
    checkIsMobileVerified();
    super.onInit();
    initAppLinks();
  }

  checkIsMobileVerified() async {
    isMobileVerified.value =
        await sharedPreferencesService.retrieveBoolValueFromSharedPreferences(
                key: SharedPreferenceKeys.isMobileVerified) ??
            false;
  }

  markIsFromDeepLink() async {
    await sharedPreferencesService.saveBoolValueInSharedPreferences(
        key: SharedPreferenceKeys.isFromDeeplink, value: true);
  }

  void initAppLinks() {
    // Initial link when app is opened by deep link
    _appLinks.getInitialLink().then((Uri? uri) async {
      if (uri != null) {
        _handleUri(uri);
      }
    });

    // Listen for subsequent links
    _sub = _appLinks.uriLinkStream.listen((Uri? uri) async {
      if (uri != null) {
        _handleUri(uri);
      } else {
        // No deep link → navigate to home
        if (isMobileVerified.value) {
          Get.offAllNamed(RouteName.rmiBottomNavigationBar);
        } else {
          Get.offAllNamed(RouteName.rmiBottomNavigationBar);
        }
      }
    }, onError: (err) {
      print('Error parsing link: $err');
    });
  }

  void _handleUri(Uri uri) async {
    if (kDebugMode) {
      print(uri.toString());
    }

    if (uri.pathSegments.length == 2 &&
        uri.pathSegments.first == 'transactions') {
      final transactionId = uri.pathSegments[1];
      if (kDebugMode) {
        print(transactionId);
      }
      print("splashController.isMobileVerified.value");
      print(isMobileVerified.value);

      if (isMobileVerified.value) {
        Get.to(() => TransactionDetailsView(),
            arguments: {'tranId': transactionId, 'status': "P"});
        await markIsFromDeepLink();
      } else {
        WidgetUtils.showUnAuthorisedPopUp();
      }
    }
  }

/*  void initUniLinks() {
    _sub = linkStream.listen((String? link) async {
      if (kDebugMode) {
        print(link);
      }
      if (link != null) {
        final uri = Uri.parse(link);
        if (uri.pathSegments.length == 2 &&
            uri.pathSegments.first == 'transactions') {
          final transactionId = uri.pathSegments[1];
          if (kDebugMode) {
            print(transactionId);
          }
          print("splashController.isMobileVerified.value");
          print(isMobileVerified.value);
          if (isMobileVerified.value) {
            Get.to(() => TransactionDetailsView(),
                arguments: {'tranId': transactionId, 'status': "P"});
            await markIsFromDeepLink();
          } else {
            WidgetUtils.showUnAuthorisedPopUp();
          }
        }
      }
      else{
        if (isMobileVerified.value) {
         Get.offAllNamed(RouteName.rmiBottomNavigationBar);
        } else {
          Get.offAllNamed(RouteName.rmiBottomNavigationBar);
        }
      }
    }, onError: (err) {
      print('Error parsing link: $err');
    });
  }*/

  @override
  void onClose() {
    _sub.cancel();
    super.onClose();
  }
}
