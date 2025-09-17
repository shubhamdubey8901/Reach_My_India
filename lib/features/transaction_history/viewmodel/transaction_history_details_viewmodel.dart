import 'package:get/get.dart';
import 'package:reachmyindia_repo/exceptions/exceptions.dart';
import 'package:reachmyindia_repo/helper/string_helper.dart';
import 'package:reachmyindia_repo/network/api_helper.dart';
import 'package:reachmyindia_repo/network/network_api_services.dart';
import 'package:reachmyindia_repo/utils/remote_urls.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class TransactionHistoryDetailsViewmodel extends GetxController {
  final RxString searchQuery = ''.obs;
  final RxString fetchedUserCode = ''.obs;
  var isFetchingAllTransactions = true.obs;

  final RxBool isFetchingDetails = true.obs;
  final RxBool sharePressed = false.obs;
  NetworkApiServices networkApiServices = NetworkApiServices();

  var totalAmount = ''.obs;
  var consumerEmail = ''.obs;
  var consumerMobile = ''.obs;
  var consumerName = ''.obs;
  var serviceName = ''.obs;
  var departmentName = ''.obs;
  var totalFacilitationCharge = ''.obs;
  var totalConvinienceFee = ''.obs;
  var paymentStatusMessage = ''.obs;
  var gatewayBankName = ''.obs;
  var paymentDate = ''.obs;
  var totalAmountPaid = ''.obs;
  var applicationNo = ''.obs;
  var paymentId = ''.obs;
  var paymentActivity = ''.obs;
  var gatewayStatus = ''.obs;
  var gatewayRespCode = ''.obs;
  var gatewayRespMsg = ''.obs;
  var gatewayAmount = ''.obs;
  var paidAmount = ''.obs;
  var gatewayName = ''.obs;
  var gatewayPaymentMode = ''.obs;
  var gatewayTransactionNo = ''.obs;
  var gatewayBankTxnId = ''.obs;
  var gatewayBankTxnDate = ''.obs;
  var receiptPath = ''.obs;
  var receiptPdfUrl = ''.obs;
  var status = ''.obs;

  @override
  void onInit() {
    super.onInit();
    final tranNo = Get.arguments['tranId'];
    final argStatus = Get.arguments['status'];
    print('tranNo $tranNo');
    print('argStatus $argStatus');
    if ((tranNo != null && tranNo.toString().isNotEmpty) &&
        (argStatus != null && argStatus.toString().isNotEmpty)) {
      fetchTransactionDetails(tranNo: tranNo,argStatus: argStatus);
    }
  }

  Future<void> fetchTransactionDetails({required String tranNo, required String argStatus}) async {
    try {
      final response = await networkApiServices.postApi(
        url: ApiUrls.mobileUserTransDetails,
        body: {
          "TranNo": tranNo,
          "TranStatus": argStatus.toUpperCase()
        },
      );

      if (response[ApiResponseKeys.responseVal] == ApiResponse.success) {
        var responseData = response[ApiResponseKeys.responseData];
        status.value = responseData[ApiResponseKeys.paymentStatusMessage]
            .toString()
            .toLowerCase();
        print(' status.value : ${status.value}');
        totalAmount.value = responseData[ApiResponseKeys.totalTranAmount]
                .toString()
                .isNotEmpty
            ? StringHelper.formatToTwoDecimals(
                value: double.parse(
                    responseData[ApiResponseKeys.totalTranAmount].toString()))
            : '';
        consumerName.value = responseData[ApiResponseKeys.consumerName] ?? '';
        consumerEmail.value = responseData[ApiResponseKeys.consumerEmail] ?? '';
        consumerMobile.value =
            responseData[ApiResponseKeys.consumerMobile] ?? '';
        departmentName.value =
            responseData[ApiResponseKeys.departmentName] ?? '';
        totalFacilitationCharge.value =
            responseData[ApiResponseKeys.totalFacilitationCharge]
                    .toString()
                    .isNotEmpty
                ? StringHelper.formatToTwoDecimals(
                    value: double.parse(
                        responseData[ApiResponseKeys.totalFacilitationCharge]
                            .toString()))
                : '';
        totalConvinienceFee.value =
            responseData[ApiResponseKeys.totalConvinienceFee]
                    .toString()
                    .isNotEmpty
                ? StringHelper.formatToTwoDecimals(
                    value: double.parse(
                        responseData[ApiResponseKeys.totalConvinienceFee]
                            .toString()))
                : '';
        paymentStatusMessage.value =
            responseData[ApiResponseKeys.paymentStatusMessage] ?? '';
        serviceName.value = responseData[ApiResponseKeys.serviceName] ?? '';
        gatewayBankName.value =
            responseData[ApiResponseKeys.gatewayBankName] ?? '';
        totalAmountPaid.value =
            responseData[ApiResponseKeys.totalAmountPaid].toString() ?? '';
        applicationNo.value = responseData[ApiResponseKeys.applicationNo] ?? '';
        paymentId.value = responseData[ApiResponseKeys.paymentId] ?? '';
        paymentActivity.value =
            responseData[ApiResponseKeys.paymentActivity] ?? '';
        gatewayStatus.value = responseData[ApiResponseKeys.gatewayStatus] ?? '';
        gatewayRespCode.value =
            responseData[ApiResponseKeys.gatewayRespCode] ?? '';
        gatewayRespMsg.value =
            responseData[ApiResponseKeys.gatewayRespMsg] ?? '';
        gatewayAmount.value =
            responseData[ApiResponseKeys.gatewayAmount].toString().isNotEmpty
                ? StringHelper.formatToTwoDecimals(
                    value: double.parse(
                        responseData[ApiResponseKeys.gatewayAmount].toString()))
                : '';
        paidAmount.value =
            responseData[ApiResponseKeys.paidAmount].toString().isNotEmpty
                ? StringHelper.formatToTwoDecimals(
                    value: double.parse(
                        responseData[ApiResponseKeys.paidAmount].toString()))
                : '';
        gatewayPaymentMode.value =
            responseData[ApiResponseKeys.gatewayPaymentMode] ?? '';
        gatewayTransactionNo.value =
            responseData[ApiResponseKeys.gatewayTransactionNo] ?? '';
        gatewayBankTxnId.value =
            responseData[ApiResponseKeys.gatewayBankTxnId] ?? '';
        gatewayBankTxnDate.value =
            responseData[ApiResponseKeys.gatewayBankTxnDate] ?? '';
        receiptPath.value = responseData[ApiResponseKeys.receiptPath] ?? '';
        receiptPdfUrl.value = ApiUrls.uatImageUrl +
            StringHelper.replaceDoubleSlash(receiptPath.value);

        paymentDate.value =
            responseData[ApiResponseKeys.paymentDate].toString();
        print(receiptPath.value);
        print(paymentDate.value);
        isFetchingDetails.value = false;
      } else if (response[ApiResponseKeys.responseVal] == ApiResponse.failure) {
        isFetchingDetails.value = false;
      } else {
        WidgetUtils.showSnackbar(description: response[ApiResponseKeys.reason]);
        isFetchingDetails.value = false;
      }
    } on NoInternetException catch (e) {
      isFetchingDetails.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on RequestTimeOutException catch (e) {
      isFetchingDetails.value = false;
      WidgetUtils.showRequestTimeoutPopUp();
    } on FetchDataException catch (e) {
      isFetchingDetails.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isFetchingDetails.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }
}
