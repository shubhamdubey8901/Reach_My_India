import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/keys.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/sharedpreference_services.dart';
import 'package:reachmyindia_repo/exceptions/exceptions.dart';
import 'package:reachmyindia_repo/features/auth/model/mobileauthModel/mobileAuthModel.dart';
import 'package:reachmyindia_repo/network/api_helper.dart';
import 'package:reachmyindia_repo/network/network_api_services.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/utils/api_params.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/remote_urls.dart';
import 'package:reachmyindia_repo/utils/validator.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class VerifyMobileOtpViewModel extends GetxController {
  SharedPreferencesService sharedPreferencesService;
  final NetworkApiServices networkApiServices;

  VerifyMobileOtpViewModel(
      {required this.networkApiServices,
      required this.sharedPreferencesService});

  var mobileNumber = ''.obs;
  Timer? _timer;
  var secondsRemaining = 30.obs;
  var mobileOtpError = ''.obs;
  var isValidMobileOtp = false.obs;
  var isResendOtpLoading = false.obs;
  var isVerifyingMobileOtpLoading = false.obs;
  var mobileAuthModel = const MobileAuthModel(mobileNumber: '', otp: '').obs;
  var uniqueId = ''.obs;
  var otp = ''.obs;
  TextEditingController mobileOtpController = TextEditingController();
  TextEditingController mobileNumberController = TextEditingController();
  var isValidMobile = false.obs;
  var isMobileOTPSent = false.obs;
  var hideVerifyMobileSection = false.obs;
  var isSendOtpToMobLoading = false.obs;
  var isMobileVerified = false.obs;
  var mobileNumberError = ''.obs;
  var mobileFocusNode = FocusNode();

  var activeStep = 1.obs;
  var progress = 0.3.obs ;

  var smsMessage = 'No message received yet.'.obs;

  Future<void> setMobileNumber({required String mobileNumber}) async {
    await sharedPreferencesService.saveStrValueInSharedPreferences(
        key: SharedPreferenceKeys.mobileNo,value: mobileNumber);
  }

  void checkMobileVerified() async {
    isMobileVerified.value =
        (await sharedPreferencesService.retrieveBoolValueFromSharedPreferences(
            key: SharedPreferenceKeys.isMobileVerified)) ??
            false;
    if (kDebugMode) {
      print('mob verified : $isMobileVerified.value ');
    }
  }

  void removeMobileFocus() async {
    mobileFocusNode.unfocus();
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    checkMobileVerified();
    retrieveMobileNumber();
    retrieveUniqueID();
  }

  Future<void> saveUniqueID({required String uniqueId}) async {
    await sharedPreferencesService.saveStrValueInSharedPreferences(
        key: SharedPreferenceKeys.uniqueId, value: uniqueId);
    print("saved unique id");
  }

  void onMobileNumberChanged(String mobileNumber) {
    mobileAuthModel.value =
        mobileAuthModel.value.copyWith(mobileNumber: mobileNumber);
    mobileNumberError.value =
        Validator.validateMobileNumber(mobileNumber) ?? '';
    if (mobileNumberError.value.isEmpty) {
      isValidMobile.value = true;
    } else {
      isValidMobile.value = false;
    }
  }

  Future<void> initiateSendOTPToMob() async {
    if (isValidMobile.value) {
      isSendOtpToMobLoading.value = true;
      removeMobileFocus();
      otp.value = '';
      try {
        Map<String, dynamic> responseJson = await networkApiServices
            .postApi(url: ApiUrls.generateOTPUrl, body: {
          ApiBodyKey.type: StaticKeys.sms,
          ApiBodyKey.sendTo: mobileAuthModel.value.mobileNumber
        });

        if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
          await setMobileNumber(mobileNumber: mobileAuthModel.value.mobileNumber );
          await retrieveMobileNumber();
          _requestSmsPermission();
          startTimer();
          progress.value = 0.65 ;
          await saveUniqueID(uniqueId: responseJson[ApiResponseKeys.responseData]);
          print("Otp generation API success");
          isMobileOTPSent.value = true ;
          isSendOtpToMobLoading.value = false;
        } else {
          isSendOtpToMobLoading.value = false;
          isMobileOTPSent.value = false;
          WidgetUtils.showSnackbar(
              description: responseJson[ApiResponseKeys.reason].toString());
        }
      } on NoInternetException catch (e) {
        isSendOtpToMobLoading.value = false;
        WidgetUtils.showSnackbar(description: e.toString());
      } on RequestTimeOutException catch (e) {
        isSendOtpToMobLoading.value = false;
        WidgetUtils.showSnackbar(description: e.toString());
      } on FetchDataException catch (e) {
        isSendOtpToMobLoading.value = false;
        WidgetUtils.showSnackbar(description: e.toString());
      } on UnAuthorisedException catch (e) {
        isSendOtpToMobLoading.value = false;
        WidgetUtils.showSnackbar(description: e.toString());
      }
    }
  }

  void startTimer() {
    if (_timer != null) {
      _timer!.cancel();
    }
    secondsRemaining.value = 30;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining.value > 0) {
        secondsRemaining.value--;
      } else {
        timer.cancel();
      }
    });
  }

  void resendOtpToMob() async {
    await initiateSendOTPToMob();
    onOtpChanged(otp: '', authType: Labels.mobile);
    secondsRemaining.value = 30;
    startTimer();
    if (kDebugMode) {
      print("Executed restart timer");
    }
  }

  Future<void> retrieveMobileNumber() async {
    mobileNumber.value =
        (await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
            key: SharedPreferenceKeys.mobileNo))?? '';
    if (kDebugMode) {
      print('mob ${mobileNumber.value}');
    }
  }

  Future<void> retrieveUniqueID() async {
    uniqueId.value =
        (await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
                key: SharedPreferenceKeys.uniqueId))  ?? '';
  }

  markMobileAsVerified() async {

  }

  void onOtpChanged({required String otp, required String? authType}) {
    mobileOtpError.value = Validator.validateOtp(otp) ?? '';
    if (mobileOtpError.value.isEmpty) {
      isValidMobileOtp.value = true;
      print('isValidMobileOtp : ${isValidMobileOtp.value}');
      mobileAuthModel.value = mobileAuthModel.value.copyWith(otp: otp);

    } else {
      isValidMobileOtp.value = false;
      print('isValidMobileOtp : ${isValidMobileOtp.value}');
    }
  }

  Future<void> initiateVerifyMobileOTP() async {
    isVerifyingMobileOtpLoading.value = true;
    uniqueId.value =
        (await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
            key: SharedPreferenceKeys.uniqueId))  ?? '';
    if (kDebugMode) {
      print("uniqueId.value : ${uniqueId.value}");
    }
    try {
      Map<String, dynamic> responseJson =
          await networkApiServices.postApi(
              url: ApiUrls.verifyOTPUrl, body: {
        ApiBodyKey.type: StaticKeys.sms,
        ApiBodyKey.sendTo: mobileNumber.value,
        ApiBodyKey.otp: mobileAuthModel.value.otp,
        ApiBodyKey.uniqueID: uniqueId.value,
      });
      isResendOtpLoading.value = false;
      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
        isVerifyingMobileOtpLoading.value = false;
        isValidMobileOtp.value = false;
        await sharedPreferencesService.saveStrValueInSharedPreferences(
            key: SharedPreferenceKeys.mobileOtp,
            value: mobileAuthModel.value.otp.toString());
        print('isValidMobileOtp.value ${isValidMobileOtp.value}');
        await sharedPreferencesService.saveBoolValueInSharedPreferences(
            key: SharedPreferenceKeys.isMobileVerified, value: true);
        print('Mobile verified');
        activeStep += 1 ;
        print(" mob activeStep: $activeStep");
        WidgetUtils.showToast(message: 'Email and Mobile verified successfully');
        //Get.offNamed(PathName.addProfile);
        if (kDebugMode) {
          print("Mobile verified successfully.");
        }
      } else {
        isVerifyingMobileOtpLoading.value = false;
        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.reason].toString());
      }
    } on NoInternetException catch (e) {
      isVerifyingMobileOtpLoading.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on RequestTimeOutException catch (e) {
      isVerifyingMobileOtpLoading.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on FetchDataException catch (e) {
      isVerifyingMobileOtpLoading.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isVerifyingMobileOtpLoading.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  Future<void> initSmsListener() async {
    const platform = MethodChannel('otp');
    platform.setMethodCallHandler(_handleMethodCall);
    print('platform code working');
  }

  Future<void> _requestSmsPermission() async {
    var status = await Permission.sms.status;
    if (!status.isGranted) {
      status = await Permission.sms.request();
    }
    if (status.isGranted) {
      initSmsListener();
    } else {
      // Handle the case when permission is not granted
      WidgetUtils.showSnackbar(
          description: 'Permission Denied: '
              'SMS permission is required to auto-read OTP.');
    }
  }

  Future<void> _handleMethodCall(MethodCall call) async {
    if (call.method == 'otp') {
      if (kDebugMode) {
        print("Fetched otp: ${call.arguments}");
      }
      otp.value = call.arguments;
      mobileOtpController.text = otp.value;
    }
  }

  @override
  void onClose() {
    super.onClose();
    mobileFocusNode.dispose();
    _timer?.cancel();
  }
}
