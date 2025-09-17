// import 'package:get/get.dart';
// import 'package:payu_checkoutpro_flutter/PayUConstantKeys.dart';
// import 'package:payu_checkoutpro_flutter/payu_checkoutpro_flutter.dart';
// import 'package:reachmyindia_repo/features/payment/payu/credentials/credentials.dart';
// import 'package:reachmyindia_repo/utils/app_colors.dart';
//
// class PayUViewModel extends GetxController implements PayUCheckoutProProtocol {
//   late PayUCheckoutProFlutter _payUCheckoutPro;
//
//   PayUViewModel() {
//     _payUCheckoutPro = PayUCheckoutProFlutter(this); // Initialize here
//   }
//
//   PayUCheckoutProFlutter get payUCheckoutPro {
//     _payUCheckoutPro = _payUCheckoutPro ?? PayUCheckoutProFlutter(this);
//     return _payUCheckoutPro;
//   }
//
//
//   Future<void> initiatePayment({required double amount,
//     required String transactionId ,
//     required String hashKey ,
//   }) async {
//     try {
//       _payUCheckoutPro.openCheckoutScreen(
//         payUPaymentParams: PayUParams.createPayUPaymentParams(transactionId: transactionId,amount: amount.toString(),hashKey: hashKey),
//         payUCheckoutProConfig: PayUParams.createPayUConfigParams(),
//       );
//     } catch (e) {
//       print(e);
//       Get.snackbar('Error', 'Payment initiation failed: $e');
//     }
//   }
//
//   // Implementing PayUCheckoutProProtocol methods:
//   @override
//   void onPaymentSuccess(dynamic response) {
//     print('Payment Success: $response');
//     Get.snackbar('Success', 'Payment was successful!');
//   }
//
//   @override
//   void onPaymentFailure(dynamic response) {
//     print('Payment Failure: $response');
//     Get.snackbar('Error', 'Payment failed!');
//   }
//
//   @override
//   void onPaymentCancel(dynamic response) {
//     print('Payment Cancelled: $response');
//     Get.snackbar('Cancelled', 'Payment was cancelled.');
//   }
//
//   @override
//   void onError(dynamic response) {
//     print('Error: $response');
//     Get.snackbar('Error', 'An error occurred during payment.');
//   }
//
//   @override
//   void onClose() {
//     super.onClose();
//   }
//
//   @override
//   generateHash(Map response) {
//     // Pass response param to your backend server
//     // Backend will generate the hash which you need to pass to SDK
//     // hashResponse: is the response which you get from your server
//     Map hashResponse = {
//     PayUHashConstantsKeys.hashName : PayUTestCredentials.merchantKey,
//     PayUHashConstantsKeys.postSalt : PayUTestCredentials.requestSalt,
//     }
//     ;
//     _payUCheckoutPro.hashGenerated(hash: hashResponse,);
//   }
// }
