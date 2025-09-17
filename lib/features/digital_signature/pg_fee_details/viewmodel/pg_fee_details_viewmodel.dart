import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:payu_checkoutpro_flutter/PayUConstantKeys.dart';
import 'package:payu_checkoutpro_flutter/payu_checkoutpro_flutter.dart';
import 'package:reachmyindia_repo/data/rmi_sqflite_db/database_helper.dart';
import 'package:reachmyindia_repo/data/rmi_sqflite_db/db_helper_constants.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/keys.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/sharedpreference_services.dart';
import 'package:reachmyindia_repo/exceptions/exceptions.dart';
import 'package:reachmyindia_repo/features/digital_signature/dde_charges/hash_service/hash_service.dart';
import 'package:reachmyindia_repo/features/digital_signature/pg_fee_details/model/pg_charges_response_model/pg_charges_response_model.dart';
import 'package:reachmyindia_repo/features/payment/payu/credentials/credentials.dart';
import 'package:reachmyindia_repo/features/payment/payu/model/payu_failure_response_model/payu_failure_response_model.dart';
import 'package:reachmyindia_repo/features/payment/payu/model/payu_success_response_model/payu_success_response_model.dart';
import 'package:reachmyindia_repo/helper/global/gc_viewmodel.dart';
import 'package:reachmyindia_repo/helper/string_helper.dart';
import 'package:reachmyindia_repo/network/api_helper.dart';
import 'package:reachmyindia_repo/network/network_api_services.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/utils/dateformatter.dart';
import 'package:reachmyindia_repo/utils/remote_urls.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class PaymentGatewayChargesViewModel extends GetxController
    implements PayUCheckoutProProtocol {
  var isFetchingPaymentGatewayCharges = true.obs;
  var isPaymentLoading = false.obs;
  var isUpdatingPayModeCharges = false.obs;
  var isInitiatingPayment = false.obs;
  var isUpdatingPaymentResponse = false.obs;
  var feeDetails = <String, dynamic>{}.obs;
  var uniquePaymentId = ''.obs;
  var applicationNumber = ''.obs;
  var userCode = ''.obs;
  var username = ''.obs;
  var userEmail = ''.obs;
  var selectedPayMode = ''.obs;
  var userMobileNo = ''.obs;
  var amountToBePaid = ''.obs;
  var transactionAmount = ''.obs;
  var facilitationCharge = ''.obs;
  var totalAmountForPayment = '0.0'.obs;
  var pgCharge = ''.obs;
  var paymentStatus = ''.obs;
  var fetchedSelectedPayMode = ''.obs;
  var pgChargeInclusiveExclusive = ''.obs;
  var args = Get.arguments;

  NetworkApiServices networkApiServices = NetworkApiServices();
  GCHelperViewModel gcHelperViewModel = GCHelperViewModel();
  SharedPreferencesService sharedPreferencesService =
      SharedPreferencesService();

  late PayUCheckoutProFlutter _payUCheckoutPro;

  fetchSelectedPaymentMethod() async {
    fetchedSelectedPayMode.value =
        await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
            key: SharedPreferenceKeys.paymentMethod) ??
            '';
  }

  @override
  void onInit() {
    // TODO: implement onInit
    fetchUserCode();
    _payUCheckoutPro = PayUCheckoutProFlutter(this);
    if (args != null && args['uniquePaymentRequestId'] != null) {
      uniquePaymentId.value = args['uniquePaymentRequestId'] ?? '';
      applicationNumber.value = args['applicationNumber'];
      username.value = args['username'];
      userMobileNo.value = args['userMobileNo'];
      userEmail.value = args['userEmail'];
      userEmail.value = args['userEmail'];
    }
    super.onInit();
  }

  Future<void> getPaymentGatewayChargesDetails({
    required String selectedPayMode,
    required String selectedSubPaymode,
    required String uniquePaymentId,
  }) async {
    try {
      isFetchingPaymentGatewayCharges.value = true;
      Map<String, dynamic> responseJson = await networkApiServices
          .postApi(url: ApiUrls.getPaymentGatewayChargesApi, body: {
        "SelectedPaymode": selectedPayMode,
        "SelectedSubPaymode": selectedSubPaymode,
        "SelectedAction": "SUBMIT",
        "UniquePaymentId": uniquePaymentId
      });
      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
        ///Api success
        Map<String, dynamic> responseData =
            responseJson[ApiResponseKeys.responseData];
        if (responseData != null) {
          PgResponseModel response = PgResponseModel.fromJson(responseJson);
          pgChargeInclusiveExclusive.value =
              response.ResponseData.PayamentCharges.PGChargeInclusiveExclusive;
          amountToBePaid.value = response.ResponseData.UniPaymentApplications[0]
              .PaymentSettingsModelRequest.AmountToBePaid
              .toString();
          transactionAmount.value = StringHelper.formatToTwoDecimals(value: double.parse(response
              .ResponseData
              .UniPaymentApplications[0]
              .PaymentSettingsModelRequest
              .TransactionAmount
              .toString()));
          facilitationCharge.value = response
              .ResponseData
              .UniPaymentApplications[0]
              .PaymentSettingsModelRequest
              .FacilitationCharge
              .toString();
          pgCharge.value = response.ResponseData.UniPaymentApplications[0]
              .PaymentSettingsModelRequest.PGCharge
              .toString();
          if (pgChargeInclusiveExclusive.value == "E") {
            totalAmountForPayment.value =
                StringHelper.formatToTwoDecimals(value: (double.parse(amountToBePaid.value) + double.parse(pgCharge.value)));
          } else {
            totalAmountForPayment.value = StringHelper.formatToTwoDecimals(value: double.parse(amountToBePaid.value));
          }
          feeDetails.value = {
            'Total Fee Amount (₹)': StringHelper.formatToTwoDecimals(value:double.parse(transactionAmount.value)),
            'Convenience Charges (₹)': StringHelper.formatToTwoDecimals(value:double.parse(pgCharge.value)),
            'Facilitation Charges (₹)': StringHelper.formatToTwoDecimals(value:double.parse(facilitationCharge.value)),
          };
          debugPrint(
              'pgChargeInclusiveExclusive : ${pgChargeInclusiveExclusive.value}');
        }
        isFetchingPaymentGatewayCharges.value = false;
      } else {
        isFetchingPaymentGatewayCharges.value = false;
        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.reason].toString());
      }
    } on NoInternetException catch (e) {
      isFetchingPaymentGatewayCharges.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on RequestTimeOutException catch (e) {
      isFetchingPaymentGatewayCharges.value = false;
      WidgetUtils.showRequestTimeoutPopUp();
    } on FetchDataException catch (e) {
      isFetchingPaymentGatewayCharges.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isFetchingPaymentGatewayCharges.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  Future<void> updatePayModeChargesDetails({
    required String selectedPayMode,
    required String selectedSubPaymode,
    required String uniquePaymentId,
  }) async {
    try {
      isUpdatingPayModeCharges.value = true;
      Map<String, dynamic> responseJson = await networkApiServices
          .postApi(url: ApiUrls.updatePayModeChargesApi, body: {
        "SelectedPaymode": selectedPayMode,
        "SelectedSubPaymode": selectedSubPaymode,
        "SelectedAction": "SUBMIT",
        "UniquePaymentId": uniquePaymentId
      });
      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
        ///Api success
     if(responseJson[ApiResponseKeys.responseData] == "Payment Gateway Charges Updated Successfully."){
       await handlePayButtonPress();
     }
     isUpdatingPayModeCharges.value = false;
      } else {
        isUpdatingPayModeCharges.value = false;
        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.reason].toString());
      }
    } on NoInternetException catch (e) {
      isUpdatingPayModeCharges.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on RequestTimeOutException catch (e) {
      isUpdatingPayModeCharges.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on FetchDataException catch (e) {
      isUpdatingPayModeCharges.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isUpdatingPayModeCharges.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  Future<void> handlePayButtonPress() async {
    try {
      isPaymentLoading.value = true;
      await fetchSelectedPaymentMethod();
      //Todo:Commenting payment as we are moving it to pg charges screen
      await initiatePayment(
          // amount: double.parse(ddeChargesModel.Amount.toStringAsFixed(2)),
          // amount: double.parse('${totalAmountForPayment.value}0'),
          // amount: double.parse(double.parse(totalAmountForPayment.value).toStringAsFixed(2)),
          amount: double.parse("${totalAmountForPayment.value}0"),
          transactionId: applicationNumber.value,
          userId: userCode.value,
          email: userEmail.value.toString(),
          firstName: username.value,
          mobile: userMobileNo.value.toString(),
          paymentMethod: fetchedSelectedPayMode.value ==
                  "UCC"
              ? "CC"
              :  fetchedSelectedPayMode.value == "UDC"
                  ? "DC"
                  : fetchedSelectedPayMode.value ==
                          "UNB"
                      ? "NB"
                      : fetchedSelectedPayMode.value ==
                              "UUPI"
                          ? "UPI"
                          : ""
          );
      await gcHelperViewModel.setAppOpenedForFirstTimeAsFalse();

      // amount.value = ddeChargesModel.Amount.toStringAsFixed(2);
      debugPrint('****************amount.value**********************');
      // debugPrint('amount.value : ${ddeChargesModel.Amount}0');
    } on NoInternetException catch (e) {
      isInitiatingPayment.value = false;
      WidgetUtils.showNoInternetPopUp();
    } on RequestTimeOutException catch (e) {
      isInitiatingPayment.value = false;
      WidgetUtils.showRequestTimeoutPopUp();
    } on FetchDataException catch (e) {
      isInitiatingPayment.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isInitiatingPayment.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  @override
  void generateHash(Map response) {
    /// It's not required as we generating hash from back end
    try {
      print(response);
      Map hashResponse = HashService.generateHash(response);
      _payUCheckoutPro.hashGenerated(hash: hashResponse);

      print('Hash successfully passed to SDK: $hashResponse');
    } catch (e) {
      print('Error generating hash: $e');
    }
  }

  @override
  void onPaymentSuccess(dynamic response) {
    print("Payment Successful: $response");
    gcHelperViewModel.setAppOpenedForFirstTimeAsFalse();
    isPaymentLoading.value = false;
    handlePaymentSuccess(response);
  }

  @override
  void onPaymentFailure(dynamic response) {
    print("Payment Failed: $response");
    gcHelperViewModel.setAppOpenedForFirstTimeAsFalse();
    isPaymentLoading.value = false;
    handlePaymentFailure(response);
  }

  @override
  void onPaymentCancel(Map? response) {
    isPaymentLoading.value = false;
    print("Payment Cancelled: $response");
  }

  @override
  void onError(Map? response) {
    isPaymentLoading.value = false;
    print("Error Occurred: $response");
  }

  handlePaymentSuccess(dynamic response) async {
    var decodedJson = json.decode(response['payuResponse']);
    if (decodedJson['hash'] != null &&
        decodedJson['hash'].toString().isNotEmpty) {
      paymentStatus.value = decodedJson["status"];
      String reversedHashToVerify =
          '${PayUTestCredentials.requestSalt}|${paymentStatus.value}|||||||||||${userEmail.value}|${username.value}|${PayUTestCredentials.productInfo}|${totalAmountForPayment.value}|${applicationNumber.value}|${PayUTestCredentials.merchantKey}';
      // '${PayUTestCredentials.requestSalt}|${paymentStatus.value}|||||||||||${username.value}|${PayUTestCredentials.productInfo}|${totalAmountForPayment.value}|${applicationNumber.value}|${PayUTestCredentials.merchantKey}';
      debugPrint('reversedHashToVerify : $reversedHashToVerify');
      bool validHash = await HashService.verifyPayUResponseHash(
          decodedJson['hash'], reversedHashToVerify);
      debugPrint("validHash: $validHash");
      if (validHash) {
        await updatePaymentResponseToServer(body: decodedJson);
      }
      gcHelperViewModel.setAppOpenedForFirstTimeAsFalse();
    }
  }

  Future<void> updatePaymentResponseToServer(
      {required Map<String, dynamic> body}) async {
    try {
      isUpdatingPaymentResponse.value = true;
      debugPrint('$body');
      Map<String, dynamic> responseJson = await networkApiServices.postApi(
          url: ApiUrls.updatePaymentResponseApiUrl, body: body,);

      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
        ///Api success
        debugPrint('Success');
        debugPrint('${responseJson['ResponseData']}');
        Map<String, dynamic> jsonData =
            responseJson[ApiResponseKeys.responseData];
        if (jsonData[ApiResponseKeys.paymentStatus] == 'failure') {
          PayuFailureResponseModel payuFailureResponseModel =
              PayuFailureResponseModel.fromJson(jsonData);
          debugPrint('payuFailureResponseModel');
          debugPrint('$payuFailureResponseModel');
          gcHelperViewModel.setAppOpenedForFirstTimeAsFalse();
        } else if (jsonData[ApiResponseKeys.paymentStatus] == 'Success') {
          PayuSuccessResponseModel payuSuccessResponseModel =
              PayuSuccessResponseModel.fromJson(jsonData);
          debugPrint('payuSuccessResponse');
          debugPrint('$payuSuccessResponseModel');
          gcHelperViewModel.setAppOpenedForFirstTimeAsFalse();
        }
        await clearDB();
        Get.offAllNamed(RouteName.transactionStatusView, arguments: jsonData);
        isUpdatingPaymentResponse.value = false;
      } else {
        isUpdatingPaymentResponse.value = false;
        WidgetUtils.showServerErrorPopUp(
            errorMessage: responseJson[ApiResponseKeys.reason] ,
            onPressed: () async {
          await clearDB();
          Get.offAllNamed(RouteName.rmiBottomNavigationBar);
        });
      }
    } on NoInternetException catch (e) {
      isUpdatingPaymentResponse.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on RequestTimeOutException catch (e) {
      isUpdatingPaymentResponse.value = false;
      WidgetUtils.showServerErrorPopUp(onPressed: () async {
        await clearDB();
        Get.offAllNamed(RouteName.rmiBottomNavigationBar);
      });
    } on FetchDataException catch (e) {
      isUpdatingPaymentResponse.value = false;
      WidgetUtils.showServerErrorPopUp(onPressed: () async {
        await clearDB();
        Get.offAllNamed(RouteName.rmiBottomNavigationBar);
      });
    } on UnAuthorisedException catch (e) {
      isUpdatingPaymentResponse.value = false;
      WidgetUtils.showServerErrorPopUp(onPressed: () async {
        await clearDB();
        Get.offAllNamed(RouteName.rmiBottomNavigationBar);
      });
    }
  }

  fetchUserCode() async {
    userCode.value =
        await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
                key: SharedPreferenceKeys.userCode) ??
            '';
  }

  Future<void> initiatePayment({
    required double amount,
    required String transactionId,
    //required String hashKey,
    required String userId,
    required String email,
    required String mobile,
    required String firstName,
    required String paymentMethod,
  }) async {
    try {
      _payUCheckoutPro.openCheckoutScreen(
        payUPaymentParams: PayUParams.createPayUPaymentParams(
          transactionId: transactionId,
          amount: '${amount}0',
          // hashKey: hashKey,
          userId: userId,
          userEmail: email,
          userFirstName: firstName,
          userPhone: mobile,
        ),
        payUCheckoutProConfig:
            PayUParams.createPayUConfigParams(paymentMode: paymentMethod),
      );
      // await clearDB();
    } catch (e) {
      print(e);
      Get.snackbar('Error', 'Payment initiation failed: $e');
    }
  }

  handlePaymentFailure(dynamic response) async {
    var decodedJson = json.decode(response['payuResponse']);
    if (decodedJson['hash'] != null &&
        decodedJson['hash'].toString().isNotEmpty) {
      paymentStatus.value = decodedJson["status"];
      String reversedHashToVerify =
          '${PayUTestCredentials.requestSalt}|${paymentStatus.value}|||||||||||${userEmail.value}|${username.value}|${PayUTestCredentials.productInfo}|${totalAmountForPayment.value}|${applicationNumber.value}|${PayUTestCredentials.merchantKey}';
      //'${PayUTestCredentials.requestSalt}|${paymentStatus.value}|||||||||||${username.value}|${PayUTestCredentials.productInfo}|${totalAmountForPayment.value}|${applicationNumber.value}|${PayUTestCredentials.merchantKey}';
      debugPrint('reversedHashToVerify : $reversedHashToVerify');
      bool validHash = await HashService.verifyPayUResponseHash(
          decodedJson['hash'], reversedHashToVerify);
      debugPrint("validHash: $validHash");
      if (validHash) {
        await updatePaymentResponseToServer(body: decodedJson);
      }
    }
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
}

class PayUParams {
  static Map createPayUPaymentParams({
    required String transactionId,
    required String amount,
    //required String hashKey,
    required String userId,
    required String userPhone,
    required String userEmail,
    required String userFirstName,
  }) {
    String userCredential = "${PayUTestCredentials.merchantKey}:$userId";

    var siParams = {
      PayUSIParamsKeys.isFreeTrial: true,
      PayUSIParamsKeys.billingAmount: amount,
      //Required
      PayUSIParamsKeys.billingInterval: 1,
      //Required
      PayUSIParamsKeys.paymentStartDate:
          DateTimeFormatter.formattedDateForApi(formatTime: DateTime.now()),
      //Required
      PayUSIParamsKeys.paymentEndDate: DateTimeFormatter.formattedDateForApi(
          formatTime: DateTime.now().add(const Duration(minutes: 20))),
      //Required
      PayUSIParamsKeys.billingCycle: //Required
          'daily',
      //Can be any of 'daily','weekly','yearly','adhoc','once','monthly'
      PayUSIParamsKeys.remarks: 'Test SI transaction',
      PayUSIParamsKeys.billingCurrency: 'INR',
      PayUSIParamsKeys.billingLimit: 'ON',
      //ON, BEFORE, AFTER
      PayUSIParamsKeys.billingRule: 'MAX',
      //MAX, EXACT
    };

    var additionalParam = {
      PayUAdditionalParamKeys.udf1: "",
      PayUAdditionalParamKeys.udf2: "",
      PayUAdditionalParamKeys.udf3: "",
      PayUAdditionalParamKeys.udf4: "",
      PayUAdditionalParamKeys.udf5: "",
      // PayUAdditionalParamKeys.merchantAccessKey:
      //     PayUTestCredentials.merchantAccessKey,
      //PayUAdditionalParamKeys.sourceId:PayUTestCredentials.sodexoSourceId,
    };

    var spitPaymentDetails = {
      "type": "absolute",
      "splitInfo": {
        PayUTestCredentials.merchantKey: {
          "aggregatorSubTxnId": transactionId,
          //unique for each transaction
          "aggregatorSubAmt": 118, //amount
        }
      }
    };

    var payUPaymentParams = {
      PayUPaymentParamKey.key: PayUTestCredentials.merchantKey,
      PayUPaymentParamKey.amount: amount.toString(),
      //amount,
      PayUPaymentParamKey.productInfo: PayUTestCredentials.productInfo,
      PayUPaymentParamKey.email: userEmail,
      PayUPaymentParamKey.firstName: userFirstName,
      //PayUPaymentParamKey.payUSIParams: siParams,
      PayUPaymentParamKey.phone: userPhone,
      PayUPaymentParamKey.ios_surl: PayUTestCredentials.iosSurl,
      PayUPaymentParamKey.ios_furl: PayUTestCredentials.iosFurl,
      PayUPaymentParamKey.android_surl: PayUTestCredentials.iosSurl,
      PayUPaymentParamKey.android_furl: PayUTestCredentials.iosFurl,
      PayUPaymentParamKey.environment: "1",
      //Staging
      PayUPaymentParamKey.userCredential: userCredential,
      //Pass user credential to fetch saved cards => A:B - Optional
      PayUPaymentParamKey.transactionId: transactionId.isNotEmpty
          ? transactionId
          : DateTime.now().millisecondsSinceEpoch,
      //PayUPaymentParamKey.additionalParam: additionalParam,
      PayUPaymentParamKey.enableNativeOTP: true,
      //PayUPaymentParamKey.splitPaymentDetails: json.encode(spitPaymentDetails),
      //PayUPaymentParamKey.userToken: "",
      // 'hash': hashKey
      //HashService.getSHA512Hash('''${PayUTestCredentials.merchantKey}|$transactionId|$amount|RMIMobile|$userFirstName|$userEmail||||||||||${PayUTestCredentials.requestSalt}''')
      //"4kqGGU|FG04112511071272615239|118|RMIMobile|||||||||||||1cin3RfU"
    };
    print(HashService.getSHA512Hash(
        '''${PayUTestCredentials.merchantKey}|$transactionId|$amount|RMIMobile|$userFirstName|$userEmail||||||||||${PayUTestCredentials.requestSalt}'''));

    ///Generating hash from mob end
/*
    var hashResponse = HashService.generateHash({
      PayUHashConstantsKeys.hashName: "payment_hash",
      PayUHashConstantsKeys.hashString:
      "${payUPaymentParams[PayUPaymentParamKey.key]}|${payUPaymentParams[PayUPaymentParamKey.transactionId]}|${payUPaymentParams[PayUPaymentParamKey.amount]}|${payUPaymentParams[PayUPaymentParamKey.productInfo]}|${payUPaymentParams[PayUPaymentParamKey.firstName]}|${payUPaymentParams[PayUPaymentParamKey.email]}|||||||||${PayUTestCredentials.requestSalt}",
    });

    payUPaymentParams['hash'] = hashResponse["payment_hash"];
*/

//    print(payUPaymentParams);
    print(payUPaymentParams);
    return payUPaymentParams;
  }

  static Map createPayUConfigParams({required String paymentMode}) {
    var paymentModesOrder = [
      //Wallets are not implemented
      //if (paymentMode == "WALLET") {"Wallets": "PHONEPE"},
      if (paymentMode == "UPI") {"UPI": ""},
      if (paymentMode == "NB") {"NetBanking": ""},
      if (paymentMode == "DC") {"DebitCard": ""},
      if (paymentMode == "CC") {"CreditCard": ""},
    ];

    var cartDetails = [
      {"GST": "5%"},
      {"Delivery Date": "25 Dec"},
      {"Status": "In Progress"}
    ];

    var enforcePaymentList = (paymentMode == "DC")
        ? [
            {"payment_type": "CARD", 'card_type': "DC"}
          ]
        : (paymentMode == "CC")
            ? [
                {"payment_type": "CARD", 'card_type': "CC"}
              ]
            : (paymentMode == "UPI")
                ? [
                    {"payment_type": "UPI"}
                  ]
                : (paymentMode == "NB")
                    ? [
                        {"payment_type": "NB"}
                      ]
                    : [];

    var customNotes = [
      {
        "custom_note": "Its Common custom note for testing purpose",
        "custom_note_category": [
          PayUPaymentTypeKeys.emi,
          PayUPaymentTypeKeys.card
        ]
      },
      {
        "custom_note": "Payment options custom note",
        "custom_note_category": null
      }
    ];

    var payUCheckoutProConfig = {
      PayUCheckoutProConfigKeys.primaryColor: '#033923',
      PayUCheckoutProConfigKeys.secondaryColor: "#FFFFFF",
      PayUCheckoutProConfigKeys.merchantName: "ReachMyIndia",
      PayUCheckoutProConfigKeys.merchantLogo: "logo",
      PayUCheckoutProConfigKeys.showExitConfirmationOnCheckoutScreen: true,
      PayUCheckoutProConfigKeys.showExitConfirmationOnPaymentScreen: true,
      // PayUCheckoutProConfigKeys.cartDetails: cartDetails,
      //PayUCheckoutProConfigKeys.paymentModesOrder: paymentModesOrder,
      //PayUCheckoutProConfigKeys.customNotes: customNotes,
      PayUCheckoutProConfigKeys.merchantResponseTimeout: 30000,
      //PayUCheckoutProConfigKeys.autoSelectOtp: true,
      PayUCheckoutProConfigKeys.enforcePaymentList: enforcePaymentList,
      PayUCheckoutProConfigKeys.waitingTime: 30000,
      PayUCheckoutProConfigKeys.autoApprove: true,
      //PayUCheckoutProConfigKeys.merchantSMSPermission: true,
      PayUCheckoutProConfigKeys.showCbToolbar: true,
    };
    print('******************************');
    print(enforcePaymentList);
    return payUCheckoutProConfig;
  }
}
