import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:reachmyindia_repo/data/rmi_sqflite_db/database_helper.dart';
import 'package:reachmyindia_repo/data/rmi_sqflite_db/db_helper_constants.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/keys.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/sharedpreference_services.dart';
import 'package:reachmyindia_repo/exceptions/exceptions.dart';
import 'package:reachmyindia_repo/features/dashboard/viewmodel/dashboard_controller.dart';
import 'dart:convert';

import 'package:reachmyindia_repo/features/digital_signature/model/truecopy_dde_signing/truecopy_dde_signing_model.dart';
import 'package:reachmyindia_repo/features/pdf_download/repository/pdf_repo_impl.dart';
import 'package:reachmyindia_repo/features/pdf_download/viewmodel/pdf_download_viewmodel.dart';
import 'package:reachmyindia_repo/main.dart';
import 'package:reachmyindia_repo/network/api_helper.dart';
import 'package:reachmyindia_repo/network/network_api_services.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/utils/api_params.dart';
import 'package:reachmyindia_repo/utils/remote_urls.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class TransactionController extends GetxController {
  var transactionNumber = ''.obs;
  var transactionImage = ''.obs;
  var transactionStatus = ''.obs;
  var isLoading = true.obs;
  var isRetrievingESignLink = false.obs;
  DatabaseHelper db = DatabaseHelper();
  DashboardController dashboardController = Get.put(DashboardController());
  SharedPreferencesService sharedPreferencesService =
      SharedPreferencesService();
  NetworkApiServices networkApiServices = NetworkApiServices();

  clearDB() async {
    await db
        .clearAllDataByTableName(tableName: DbTableName.trueCopyDDESigningTable)
        .then((success) {
      sharedPreferencesService.saveStrValueInSharedPreferences(
          key: SharedPreferenceKeys.trueCopyTranNo, value: '');
      dashboardController.onInit();
      debugPrint(
          '*********** Successfully cleared data in DB *****************');
    });
  }

  Future<void> retrieveESignLink({required String tranNo}) async {
    try {
      isRetrievingESignLink.value = true;
      print(tranNo);
      Map<String, dynamic> responseJson = await networkApiServices
          .postApi(url: ApiUrls.retrieveESignLinkApiUrl, body: {
        ApiBodyKey.tranNo: tranNo,
      });
      if (responseJson[ApiResponseKeys.status] == ApiResponse.successS) {
        ///Api success
        isRetrievingESignLink.value = false;
        if(responseJson["esignLink"].toString().isNotEmpty){
          Get.offAllNamed(PathName.webviewPage,arguments: responseJson);
        }
      } else {
        isRetrievingESignLink.value = false;
        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.statusMessage].toString());
      }
    } on NoInternetException catch (e) {
      isRetrievingESignLink.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on RequestTimeOutException catch (e) {
      isRetrievingESignLink.value = false;
      WidgetUtils.showRequestTimeoutPopUp();
    } on FetchDataException catch (e) {
      isRetrievingESignLink.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isRetrievingESignLink.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }
}
