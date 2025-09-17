enum Environment { stg, prod }

abstract class AppEnvironment {
  static late String baseUrl;
  static late String baseUrl1;
  static late String ddeBaseUrl;
  static late String uatImageUrl;
  static late String payuMerchantKey;
  static late String gatewayUrl;
  static late String payuRequestSalt;
  static late String serviceCode;
  static late String statusUrl;
  static late Environment _environment;

  static const prodBaseUrl = 'https://reachmyindia.com/';
  static const stgBaseUrl = 'https://rmi.cmsuat.co.in:2443/';

  static Environment get environment => _environment;

  static setupEnv(Environment env) {
    _environment = env;
    switch (env) {
      case Environment.stg:
        baseUrl = '${stgBaseUrl}api/Public/';
        baseUrl1 = '${stgBaseUrl}api/';
        ddeBaseUrl = '${stgBaseUrl}api/DDEApi/';
        uatImageUrl = '${stgBaseUrl}RMIFiles';
        payuMerchantKey = "sPRPI1";
        gatewayUrl = "https://test.payu.in/_payment";
        statusUrl = "https://test.payu.in/merchant/postservice.php?form=2";
        payuRequestSalt = "hYLodkW614qZ0lBnpwWuL20pi76W73KT";
        serviceCode = "YXJPMmdXLzc1TXRjMHJMOE1BNFJCZz09";
        break;
      case Environment.prod:
        baseUrl = '${prodBaseUrl}api/Public/';
        baseUrl1 = '${prodBaseUrl}api/';
        ddeBaseUrl = '${prodBaseUrl}api/DDEApi/';
        uatImageUrl = '${prodBaseUrl}RMIFiles';
        payuMerchantKey = "cWyBui" ;
        gatewayUrl = "https://secure.payu.in/_payment";
        statusUrl = "https://info.payu.in/merchant/postservice.php?form=2";
        payuRequestSalt = "Kr7Jb885ja4ofZF026CfJyZQYYfuzVqB" ;
        serviceCode = "OFN6cWoybmxvbllZNkxOa09rRHRndz09";
        break;
    }
  }
}
