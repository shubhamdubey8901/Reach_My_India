import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:payu_checkoutpro_flutter/PayUConstantKeys.dart';
import 'package:payu_checkoutpro_flutter/payu_checkoutpro_flutter.dart';
import 'package:reachmyindia_repo/data/rmi_sqflite_db/database_helper.dart';
import 'package:reachmyindia_repo/data/rmi_sqflite_db/db_helper_constants.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/keys.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/sharedpreference_services.dart';
import 'package:reachmyindia_repo/exceptions/exceptions.dart';
import 'package:reachmyindia_repo/features/digital_signature/dde_charges/hash_service/hash_service.dart';
import 'package:reachmyindia_repo/features/digital_signature/dde_charges/model/dde_charges_response/dde_charges_response.dart';
import 'package:reachmyindia_repo/network/api_helper.dart';
import 'package:reachmyindia_repo/network/network_api_services.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/utils/remote_urls.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class DDESignViewModel extends GetxController {
  NetworkApiServices networkApiServices = NetworkApiServices();
  SharedPreferencesService sharedPreferencesService =
      SharedPreferencesService();

  HashService hashService = HashService();
  var isSubmittingDDESignDoc = false.obs;
  var isUpdatingPaymentResponse = false.obs;

  var isFetchingDDESignAmountDetails = false.obs;

  // var sha512Hash = ''.obs;
  var userCode = ''.obs;
  var amount = ''.obs;
  var uniquePaymentRequestId = ''.obs;
  var userFirstName = ''.obs;
  var userEmail = ''.obs;
  var userMobileNo = ''.obs;
  var paymentStatus = ''.obs;

  @override
  void onInit() {
    fetchUserCode();
    super.onInit();
  }

  fetchUserCode() async {
    userCode.value =
        await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
                key: SharedPreferenceKeys.userCode) ??
            '';
  }

  clearDB() async {
    DatabaseHelper db = DatabaseHelper();
    await db
        .clearAllDataByTableName(tableName: DbTableName.trueCopyDDESigningTable)
        .then((success) {
      sharedPreferencesService.saveStrValueInSharedPreferences(
          key: SharedPreferenceKeys.trueCopyTranNo, value: '');
      debugPrint(
          '*********** Successfully cleared data in DB *****************');
    });
  }

  Future<void> handleTrueCopyDDESignSubmit(
      {required Map<String, dynamic> body}) async {
    try {
      isSubmittingDDESignDoc.value = true;
      Map<String, dynamic> responseJson = await networkApiServices.postApi(
          url: ApiUrls.ddeESignSubmit, body: body);
      if (responseJson[ApiResponseKeys.status] == ApiResponse.successS) {
        ///Api success
        var jsonMap = responseJson[ApiResponseKeys.paymentModel];
        final DdeChargesModel ddeChargesModel =
            DdeChargesModel.fromJson(jsonMap);
        print(jsonMap);
        await clearDB();

        ///Todo: Changed UniquePaymentRequestId to ApplicationNumber
        uniquePaymentRequestId.value =
            ddeChargesModel.UniquePaymentRequestId.toString();
        userEmail.value = ddeChargesModel.UserEmail.toString();
        userFirstName.value = ddeChargesModel.UserFirstName.toString();
        isSubmittingDDESignDoc.value = false;


        debugPrint('-------Arguments passed-------');
        debugPrint('${{
          'uniquePaymentRequestId': uniquePaymentRequestId.value,
          'applicationNumber': ddeChargesModel.ApplicationNumber,
          'username': userFirstName.value,
          'userEmail': userEmail.value,
          'userMobileNo': ddeChargesModel.UserMobileNo,
        }}');
        Get.toNamed(RouteName.paymentGatewayChargesView, arguments: {
          'uniquePaymentRequestId': uniquePaymentRequestId.value,
          'applicationNumber': ddeChargesModel.ApplicationNumber,
          'username': userFirstName.value,
          'userEmail': userEmail.value,
          'userMobileNo': ddeChargesModel.UserMobileNo,
        });
      } else {
        isSubmittingDDESignDoc.value = false;
        await sharedPreferencesService.saveStrValueInSharedPreferences(key: SharedPreferenceKeys.trueCopyTranNo, value: '');
        WidgetUtils.showSnackbar(
            description:
            responseJson[ApiResponseKeys.statusMessage].toString());
        await clearDB();
        Get.offAllNamed(RouteName.rmiBottomNavigationBar);
      }
    } on NoInternetException catch (e) {
      isSubmittingDDESignDoc.value = false;
      WidgetUtils.showNoInternetPopUp();
    } on RequestTimeOutException catch (e) {
      isSubmittingDDESignDoc.value = false;
      WidgetUtils.showRequestTimeoutPopUp();
    } on FetchDataException catch (e) {
      isSubmittingDDESignDoc.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isSubmittingDDESignDoc.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }
}
