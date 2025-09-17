import 'dart:io';
import 'dart:math';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/data/rmi_sqflite_db/database_helper.dart';
import 'package:reachmyindia_repo/data/rmi_sqflite_db/db_helper_constants.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/keys.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/sharedpreference_services.dart';
import 'package:reachmyindia_repo/exceptions/exceptions.dart';
import 'package:reachmyindia_repo/features/digital_signature/model/truecopy_dde_signing/truecopy_dde_signing_model.dart';
import 'package:reachmyindia_repo/features/digital_signature/party_details/viewmodel/party_details_controller.dart';
import 'package:reachmyindia_repo/features/digital_signature/stamppaper_details/viewmodel/stamp_paper_viewmodel.dart';
import 'package:reachmyindia_repo/features/digital_signature/transaction_details/view/transaction_details_view.dart';
import 'package:reachmyindia_repo/network/api_helper.dart';
import 'package:reachmyindia_repo/network/network_api_services.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/utils/api_params.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/remote_urls.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class DashboardController extends GetxController {
  var isExpanded = false.obs;
  SharedPreferencesService sharedPreferencesService =
      SharedPreferencesService();
  NetworkApiServices networkApiServices = NetworkApiServices();
  final RxString userName = ''.obs;
  var fetchedTrueCopyTransNo = ''.obs;
  var isGeneratingDDEUniqueId = false.obs;
  var id = ''.obs;
  var userCode = ''.obs;
  var tpCode = ''.obs;
  var fetchedUserCode = ''.obs;
  DatabaseHelper db = DatabaseHelper();

  var isFetchingAllTransactions = true.obs;
  var detailsList = {}.obs;
  var statusList = {}.obs;
  var allTransactions = [].obs;
  var partyDetailsController = Get.put(PartyDetailsController());
  var stampPaperDetails = Get.put(StampPaperDetailsViewModel());
  var lastPendingTransaction = {}.obs;

  var appOpenedForFirstTime = false.obs;

  @override
  void onInit() {
    super.onInit();
    retrieveAppOpenedForFirstTime();
    retrieveUserName();
    retrieveTrueCopyTransNo();
    fetchUserCode();
  }

  void toggleExpansion() {
    isExpanded.value = !isExpanded.value;
  }

  Future<void> retrieveUserName() async {
    userName.value =
        (await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
                key: SharedPreferenceKeys.fullName)) ??
            '';
    if (kDebugMode) {
      print('userName ${userName.value}');
    }
  }

  Future<void> retrieveAppOpenedForFirstTime() async {
    appOpenedForFirstTime.value =
        (await sharedPreferencesService.retrieveBoolValueFromSharedPreferences(
                key: SharedPreferenceKeys.appOpenedForFirstTime)) ??
            false;
    if (kDebugMode) {
      print('appOpenedForFirstTime ${appOpenedForFirstTime.value}');
    }
  }

  Future<void> retrieveTrueCopyTransNo() async {
    var trueCopyTransNo =
        (await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
                key: SharedPreferenceKeys.trueCopyTranNo)) ??
            '';
    print('Fetched trueCopyTransNo from preferences : $trueCopyTransNo');
    fetchedTrueCopyTransNo.value = trueCopyTransNo;
    // if (fetchedTrueCopyTransNo.value.isEmpty) {
    //   await generateUserCode();
    // }
  }

  doLogout() async {
    await clearDB();
    await sharedPreferencesService.saveStrValueInSharedPreferences(
        key: SharedPreferenceKeys.trueCopyTranNo, value: '');
    await sharedPreferencesService.saveStrValueInSharedPreferences(
        key: SharedPreferenceKeys.tpCode, value: '');
    await sharedPreferencesService.saveBoolValueInSharedPreferences(
        key: SharedPreferenceKeys.isMobileVerified, value: false);
    await sharedPreferencesService.saveBoolValueInSharedPreferences(
        key: SharedPreferenceKeys.isProfileUpdated, value: false);
    await sharedPreferencesService.clearSharedPreferences();
    Get.offAllNamed(PathName.tnc);
  }

  clearDB() async {
    await db
        .clearAllDataByTableName(tableName: DbTableName.trueCopyDDESigningTable)
        .then((success) {
      sharedPreferencesService.saveStrValueInSharedPreferences(
          key: SharedPreferenceKeys.trueCopyTranNo, value: '');
      partyDetailsController.resetFirstPartyFields();
      partyDetailsController.secondPartyResetFields();
      // stampPaperDetails.resetAlFields();
    });
  }

  ///generating device unique id
/*  generateUserCode() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      id.value = androidInfo.id;
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      id.value = iosInfo.identifierForVendor.toString();
    }
    if (id != null) {
      String unique6DigitId = _generate6DigitId(id.value);
      userCode.value = 'INMOB$unique6DigitId';
      tpCode.value = 'INMOB$unique6DigitId';
      await generateDDEUniqueId(userCode: userCode.value);
    }
  }*/

  String _generate6DigitId(String id) {
    final random = Random(id.hashCode);
    return List.generate(6, (_) => random.nextInt(10)).join();
  }


  fetchUserCode() async {
    isFetchingAllTransactions.value = true;
    fetchedUserCode.value =
        await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
                key: SharedPreferenceKeys.userCode) ??
            '';

    if (fetchedUserCode.value.isNotEmpty) {
      print('fetchedUserCode.value : ${fetchedUserCode.value}');
      await fetchPendingTransactions(
          userCode: fetchedUserCode.value,
          ESignStatus: HelperKeys.pendingEsign);
    }
  }

  setAppOpenedForFirstTimeAsFalse() async{
    await sharedPreferencesService.saveBoolValueInSharedPreferences(
        key: SharedPreferenceKeys.appOpenedForFirstTime,value: false);
  }

  Future<void> fetchPendingTransactions({
    required String userCode,
    required String ESignStatus,
  }) async {
    try {
      Map<String, dynamic> responseJson = await networkApiServices.postApi(
          url: ApiUrls.getDDETransESignStatusApi,
          body: {
            "Usercode": fetchedUserCode.value,
            "ESignStatus": ESignStatus
          });
      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
        ///Api success
        List data = responseJson[ApiResponseKeys.responseData];
        if (data.isNotEmpty) {
          allTransactions.value = data;
          lastPendingTransaction.value = allTransactions.value.first;
          print("lastPendingTransaction.value");
          print(lastPendingTransaction.value);
          if (appOpenedForFirstTime.value &&
              (lastPendingTransaction.value['TranNo'].toString() != null
                  ? lastPendingTransaction.value['TranNo'].toString().isNotEmpty
                  : false)) {
            WidgetUtils.showDDEPendingPopup(
              onCloseButtonPress: () async {
                await setAppOpenedForFirstTimeAsFalse();
                Get.back();
              },
              onButtonPress: (){
                Get.back();
                final transactionId = lastPendingTransaction.value['TranNo'].toString();
                final status = lastPendingTransaction.value['TranStatus'];
                Get.to(() => TransactionDetailsView(),
                    arguments: {'tranId': transactionId, 'status': status});
              },
                tranNo: lastPendingTransaction.value['TranNo'].toString(),
                serviceName:
                    lastPendingTransaction.value['DeptName'].toString(),
                tranDate:
                    lastPendingTransaction.value['TranDate'].toString(),
              State:
                    lastPendingTransaction.value['State'].toString(),
              EsignStatus: lastPendingTransaction.value['EsignStatus'].toString(),
              eStampOrEsign: lastPendingTransaction.value['EstampOrEsign'].toString(),
              TotalAmount: lastPendingTransaction.value['TotalAmount'].toString(),

            );
          }
        } else {
          allTransactions.value = data;
          // Get.toNamed(PathName.documentDetails);
        }
        isFetchingAllTransactions.value = false;
      }
      else if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.failure) {
        ///No data
        allTransactions.value = [];
        isFetchingAllTransactions.value = false;
      }
      else {
        isFetchingAllTransactions.value = false;
        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.reason].toString());
      }
    } on NoInternetException catch (e) {
      isFetchingAllTransactions.value = false;
      WidgetUtils.showNoInternetPopUp();
    } on RequestTimeOutException catch (e) {
      isFetchingAllTransactions.value = false;
    } on FetchDataException catch (e) {
      isFetchingAllTransactions.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isFetchingAllTransactions.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  void comingSoon() {}
}
