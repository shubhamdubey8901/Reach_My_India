import 'package:reachmyindia_repo/env/env.dart';

class PayUTestCredentials {
  static var gatewayUrl = AppEnvironment.gatewayUrl ;
  static var statusUrl =  AppEnvironment.statusUrl ;
  static var merchantKey =  AppEnvironment.payuMerchantKey ;
  static var requestSalt =  AppEnvironment.payuRequestSalt ;
  static var responseSalt =  AppEnvironment.payuRequestSalt ;
  static const productInfo =  "RMIMobile" ;

  static const merchantAccessKey = "";//Add Merchant Access Key - Optional
  static const sodexoSourceId = ""; //Add sodexo Source Id - Optional

  static const iosSurl =
      "https://cbjs.payu.in/sdk/success";
  static const iosFurl =
      "https://cbjs.payu.in/sdk/failure";
  static const androidSurl =
      "https://cbjs.payu.in/sdk/success";
  static const androidFurl =
      "https://cbjs.payu.in/sdk/failure";
}