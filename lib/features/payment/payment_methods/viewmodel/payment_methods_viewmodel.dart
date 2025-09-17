import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/keys.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/sharedpreference_services.dart';
import 'package:reachmyindia_repo/exceptions/exceptions.dart';
import 'package:reachmyindia_repo/features/digital_signature/pg_fee_details/model/payment_methods_response/payment_method_response.dart';
import 'package:reachmyindia_repo/features/digital_signature/pg_fee_details/viewmodel/pg_fee_details_viewmodel.dart';
import 'package:reachmyindia_repo/network/api_helper.dart';
import 'package:reachmyindia_repo/network/network_api_services.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/remote_urls.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class PaymentController extends GetxController {
  var selectedMethodIndex = -1.obs;
  var isTermsAccepted = false.obs;
  var isFetchingAvailablePayModes = true.obs;
  NetworkApiServices networkApiServices = NetworkApiServices();
  SharedPreferencesService sharedPreferencesService =
      SharedPreferencesService();
  var availablePaymentMethods =
      [SubPaymode(SubPaymodeCode: '', SubPaymodeDesc: '')].obs;
  var uniquePaymentId = ''.obs;
  var pgChargesViewModel = Get.put(PaymentGatewayChargesViewModel());
  var selectedPayMode = ''.obs;

  @override
  void onInit() {
    getAvailablePaymentMethodsByPaymentGateway(gatewayPayMode: 'U');
    super.onInit();
  }

  var selectedPaymode = Rxn<SubPaymode>();

  Future<void> saveSelectedPaymentMethod(
      {required String paymentMethod}) async {
    await sharedPreferencesService.saveStrValueInSharedPreferences(
        key: SharedPreferenceKeys.paymentMethod, value: paymentMethod);
    if (kDebugMode) {
      print("saved payment method : $paymentMethod");
    }
  }

  Future<void> selectPaymode({required SubPaymode paymode}) async {
    if (availablePaymentMethods.contains(paymode)) {
      selectedPaymode.value = paymode;
      await saveSelectedPaymentMethod(
          paymentMethod: paymode.SubPaymodeCode.toString());
      if (kDebugMode) {
        print(selectedPaymode.value);
      }
      await pgChargesViewModel.getPaymentGatewayChargesDetails(
          selectedPayMode: 'U',
          selectedSubPaymode: selectedPaymode.value?.SubPaymodeCode ?? '',
          uniquePaymentId: pgChargesViewModel.uniquePaymentId.value);
    } else {
      if (kDebugMode) {
        print("Invalid selection");
      }
    }
  }

  getAvailablePaymentMethodsByPaymentGateway(
      {required String gatewayPayMode}) async {
    try {
      isFetchingAvailablePayModes.value = true;
      Map<String, dynamic> responseJson = await networkApiServices.postApi(
          url: ApiUrls.availablePayModeApi, body: {"Paymode": gatewayPayMode});
      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
        ///Api success
        availablePaymentMethods.value =
            (responseJson[ApiResponseKeys.responseData]['SubPaymodes'] as List)
                .map((item) => SubPaymode.fromJson(item))
                .toList();
        if (kDebugMode) {
          print(availablePaymentMethods.value);
        }
        isFetchingAvailablePayModes.value = false;
      } else if (responseJson[ApiResponseKeys.responseVal] ==
          ApiResponse.failure) {
        isFetchingAvailablePayModes.value = false;
        Get.back();
      } else {
        isFetchingAvailablePayModes.value = false;
        Get.back();
        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.reason].toString());
      }
    } on NoInternetException catch (e) {
      isFetchingAvailablePayModes.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on RequestTimeOutException catch (e) {
      isFetchingAvailablePayModes.value = false;
      WidgetUtils.showRequestTimeoutPopUp();
    } on FetchDataException catch (e) {
      isFetchingAvailablePayModes.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isFetchingAvailablePayModes.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }
}
