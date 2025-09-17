import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/data/rmi_sqflite_db/database_helper.dart';
import 'package:reachmyindia_repo/data/rmi_sqflite_db/db_helper_constants.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/keys.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/sharedpreference_services.dart';
import 'package:reachmyindia_repo/data/static_data.dart';
import 'package:reachmyindia_repo/exceptions/exceptions.dart';
import 'package:reachmyindia_repo/features/digital_signature/ddeESign/viewmodel/dde_signing_view_model.dart';
import 'package:reachmyindia_repo/features/digital_signature/model/truecopy_dde_signing/truecopy_dde_signing_model.dart';
import 'package:reachmyindia_repo/helper/rmi_credentials.dart';
import 'package:reachmyindia_repo/helper/string_helper.dart';
import 'package:reachmyindia_repo/network/api_helper.dart';
import 'package:reachmyindia_repo/network/network_api_services.dart';
import 'package:reachmyindia_repo/utils/api_params.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/remote_urls.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class DDEPaymentDetailsPageController extends GetxController {
  var feeDetails = <String, dynamic>{}.obs;
  var totalAmount = 0.0.obs;
  var fetchedTpCode = ''.obs;
  var fetchedState = ''.obs;
  var showWaitingWarning = false.obs;
  var isFetchingDDESignAmountDetails = true.obs;
  var isFetchingAvailablePayModes = true.obs;
  var isTncAccepted = false.obs;
  NetworkApiServices networkApiServices = NetworkApiServices();
  SharedPreferencesService sharedPreferencesService =
      SharedPreferencesService();
  final DatabaseHelper _dbHelper = DatabaseHelper();

  var ddeSignViewModel = Get.put(DDESignViewModel());

  @override
  void onInit() {
    super.onInit();
    fetchPaymentDetailsFromDB();
    fetchTPCode();
  }

  toggleCheckbox(BuildContext context) {
    isTncAccepted.value = !isTncAccepted.value;
    if (isTncAccepted.value) {
      WidgetUtils.showPopUp(title: Labels.paymentTnC, context: context);
    }
    if (kDebugMode) {
      print(isTncAccepted.value);
    }
  }

  fetchTPCode() async {
    fetchedTpCode.value =
        await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
                key: SharedPreferenceKeys.tpCode) ??
            '';
  }

  fetchPaymentDetailsFromDB() async {
    TrueCopyDDESigningModel existingLtsRecords =
        await _dbHelper.queryAllDataFromTrueCopyDDESigning();
    if (existingLtsRecords.trueCopyTranNo.isNotEmpty &&
        existingLtsRecords.EStampFlag.isNotEmpty &&
        existingLtsRecords.State.isNotEmpty) {
      fetchedState.value = existingLtsRecords.State.toString();
      await getAllAmountDetails(
          ddeUniqueId: existingLtsRecords.trueCopyTranNo,
          eStampSignMode: existingLtsRecords.EStampFlag,
          stampDutyAmount: existingLtsRecords.StampDutyAmount,
          stateCode: existingLtsRecords.State.toString());
    }
  }

  Future<void> getAllAmountDetails({
    required String stateCode,
    required String eStampSignMode,
    required var stampDutyAmount,
    required String ddeUniqueId,
  }) async {
    try {
      isFetchingDDESignAmountDetails.value = true;
      Map<String, dynamic> responseJson = await networkApiServices.postApi(
          url: ApiUrls.calculateDdeChargesApiUrl,
          body: stampDutyAmount.toString().isEmpty
              ? {
                  ApiBodyKey.stateCode: stateCode,
                  ApiBodyKey.eStampESignMode: eStampSignMode,
                  ApiBodyKey.ddeUniqueId: ddeUniqueId,
                }
              : {
                  ApiBodyKey.stateCode: stateCode,
                  ApiBodyKey.eStampESignMode: eStampSignMode,
                  ApiBodyKey.stampDutyAmount: stampDutyAmount,
                  ApiBodyKey.ddeUniqueId: ddeUniqueId,
                });
      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
        ///Api success
        isFetchingDDESignAmountDetails.value = false;
        Map<String, dynamic> fetchedData1 =
            responseJson[ApiResponseKeys.responseData];
        Map<String, dynamic> fetchedData = {};
        if (fetchedData1['ESTampCertificateCharge'] == 0.00) {
          fetchedData = {
            "Stamp Duty Amount (Rs)": fetchedData1['StampDutyAmount'],
            "ESign Charge Inc. GST (Rs)": fetchedData1['TotalSignatoryCharge'] +
                fetchedData1['SignatoryChargeGST'],
            "Department Charge (Rs)":
                (fetchedData1['DeptCharge'] + fetchedData1['DeptChargeGST']),
            "Service Charge (Rs)": fetchedData1['CMSCharge'],
            if(fetchedState.value == 'RJ') "CESS Charge (Rs)": fetchedData1['CESSCharge']
          };
        } else {
          fetchedData = {
            "Stamp Duty Amount (Rs)": fetchedData1['StampDutyAmount'],
            "ESign Charge Inc. GST (Rs)": fetchedData1['TotalSignatoryCharge'] +
                fetchedData1['SignatoryChargeGST'],
            "Estamp Processing Fee (Rs)":
                fetchedData1['ESTampCertificateCharge'],
            "Department Charge (Rs)":
                (fetchedData1['DeptCharge'] + fetchedData1['DeptChargeGST']),
            "Service Charge (Rs)": fetchedData1['CMSCharge'],
            if(fetchedState.value == 'RJ') "CESS Charge (Rs)": fetchedData1['CESSCharge']
          };
        }
        feeDetails.value = fetchedData;
        totalAmount.value = fetchedData1['TotalAmount'];
        if (kDebugMode) {
          print('totalAmount.value : ${totalAmount.value}');
          print(fetchedData);
        }
      } else {
        isFetchingDDESignAmountDetails.value = false;
        Get.back();
        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.reason].toString());
      }
    } on NoInternetException catch (e) {
      isFetchingDDESignAmountDetails.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on RequestTimeOutException catch (e) {
      isFetchingDDESignAmountDetails.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on FetchDataException catch (e) {
      isFetchingDDESignAmountDetails.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isFetchingDDESignAmountDetails.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  handlePayment() async {
    final data = await _dbHelper.queryAllDataFromTrueCopyDDESigning();
    print(data.ConsiderationPrice);
    var body = data.EStampFlag != "N"
        ? {
            "UserCode": fetchedTpCode.value,
            "TPUser": fetchedTpCode.value,
            "ESignFlag": data.ESignFlag,
            "FirstPartyPincode": data.FirstPartyPincode,
            "State": data.State,
            "IndividualOrCommercial": data.IndividualOrCommercial,
            "EStampFlag": data.EStampFlag,
            "SPOfficiallyValidDocumentType": data.SPOfficiallyValidDocumentType,
            "SecondPartyPincode": data.SecondPartyPincode,
            "SPOfficiallyValidDocumentIDValue":
                data.SPOfficiallyValidDocumentIDValue,
            "SecondPartyName": data.SecondPartyName,
            "Amount": StringHelper.formatToTwoDecimals(
                value: double.parse(totalAmount.value.toString())),
            "ArticleCode": data.ArticleCode,
            "CommunicationAddress": data.CommunicationAddress,
            "CommunicationAddressPinCode": data.CommunicationAddressPinCode,
            "ConsiderationPrice":
                (data.State == "MP" || data.State == "MH" || data.State == "WB")
                    ? StringHelper.formatDouble(
                        double.parse(data.ConsiderationPrice))
                    : StringHelper.doubleToInt(
                        double.parse(data.ConsiderationPrice)),
            "DateOfIncorporation": data.DateOfIncorporation,
            "DDESupportingDocuments": '',
            "DescriptionOfDocument": data.DescriptionOfDocument,
            "EntityContactNo": data.EntityContactNo,
            "EntityEmailId": data.EntityEmailId,
            "EntityLegalConstitution": data.EntityLegalConstitution,
            "EntityName": data.EntityName,
            "EntityPANNumber": data.EntityPANNumber,
            "FirstPartyName": data.FirstPartyName,
            "FPOfficiallyValidDocumentIDValue":
                data.FPOfficiallyValidDocumentIDValue,
            "FPOfficiallyValidDocumentType": data.FPOfficiallyValidDocumentType,
            "PurposeOfAffidavit":
                data.PurposeOfAffidavit != StaticData.purposeOfAffidavitLists[0]
                    ? data.PurposeOfAffidavit
                    : '',
            "RegisteredOfficeAddress": data.RegisteredOfficeAddress,
            "RegisteredOfficeAddressPinCode":
                data.RegisteredOfficeAddressPinCode,
            "ServiceCode": RmiCredentials.serviceCode,
            "StampDutyAmount": double.parse(data.StampDutyAmount),
            "StampDutyAmount": data.StampDutyAmount,
            "StampDutyPaidBy": data.StampDutyPaidBy,
            "trueCopyTranNo": data.trueCopyTranNo,
            'chkTerms': true
          }
        : {
            "UserCode": fetchedTpCode.value,
            "TPUser": fetchedTpCode.value,
            "ESignFlag": data.ESignFlag,
            "State": data.State,
            "IndividualOrCommercial": data.IndividualOrCommercial,
            "EStampFlag": data.EStampFlag,
            "Amount": StringHelper.formatToTwoDecimals(
                value: double.parse(totalAmount.value.toString())),
            "CommunicationAddress": data.CommunicationAddress,
            "CommunicationAddressPinCode": data.CommunicationAddressPinCode,
            "DateOfIncorporation": data.DateOfIncorporation,
            "EntityContactNo": data.EntityContactNo,
            "EntityEmailId": data.EntityEmailId,
            "EntityLegalConstitution": data.EntityLegalConstitution,
            "EntityName": data.EntityName,
            "EntityPANNumber": data.EntityPANNumber,
            "PurposeOfAffidavit":
                data.PurposeOfAffidavit != StaticData.purposeOfAffidavitLists[0]
                    ? data.PurposeOfAffidavit
                    : '',
            "RegisteredOfficeAddress": data.RegisteredOfficeAddress,
            "RegisteredOfficeAddressPinCode":
                data.RegisteredOfficeAddressPinCode,
            "ServiceCode": RmiCredentials.serviceCode,
            "trueCopyTranNo": data.trueCopyTranNo,
            'chkTerms': true
          };
    print('******************************');
    print(body);
    await ddeSignViewModel.handleTrueCopyDDESignSubmit(body: body);
  }

  clearDB() async {
    await _dbHelper
        .clearAllDataByTableName(tableName: DbTableName.trueCopyDDESigningTable)
        .then((success) {
      sharedPreferencesService.saveStrValueInSharedPreferences(
          key: SharedPreferenceKeys.trueCopyTranNo, value: '');
      debugPrint(
          '*********** Successfully cleared data in DB *****************');
    });
  }
}
