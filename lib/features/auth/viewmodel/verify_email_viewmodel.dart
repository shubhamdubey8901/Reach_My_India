import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/keys.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/sharedpreference_services.dart';
import 'package:reachmyindia_repo/exceptions/exceptions.dart';
import 'package:reachmyindia_repo/features/auth/model/emailauthmodel/emailauthmodel.dart';
import 'package:reachmyindia_repo/features/auth/model/mobileauthModel/mobileAuthModel.dart';
import 'package:reachmyindia_repo/network/api_helper.dart';
import 'package:reachmyindia_repo/network/network_api_services.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/utils/api_params.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/remote_urls.dart';
import 'package:reachmyindia_repo/utils/validator.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class VerifyEmailOtpViewModel extends GetxController {
  SharedPreferencesService sharedPreferencesService;
  final NetworkApiServices networkApiServices;

  VerifyEmailOtpViewModel(
      {required this.networkApiServices,
      required this.sharedPreferencesService});

  var email = ''.obs;
  Timer? _timer;
  var secondsRemaining = 30.obs;
  var emailOtpError = ''.obs;
  var isValidEmailOtp = false.obs;
  var isEmailVerified = false.obs;
  var isResendEmailOtpLoading = false.obs;
  var isVerifyingEmailOtpLoading = false.obs;
  var emailAuthModel = const EmailAuthModel(email: '', otp: '').obs;
  var mobileAuthModel = const MobileAuthModel(mobileNumber: '', otp: '').obs;
  var isEmailOTPSent = false.obs;
  var showEmailOtpSection = false.obs;
  var showVerifyEmailSection = false.obs;
  var isSendOtpToEmailLoading = false.obs;
  var isValidEmail = false.obs;
  var emailOtp = ''.obs;
  var emailError = ''.obs;
  var emailFocusNode = FocusNode();
  var uniqueId = ''.obs;
  var activeStep = 0.obs;
  TextEditingController emailController = TextEditingController();
  TextEditingController emailOtpController = TextEditingController();


  @override
  void onInit() {
    super.onInit();
    retrieveEmailVerified();
    retrieveEmail();
    retrieveUniqueID();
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

  void resendOtpToEmail() async {
    await initiateSendOTPToEmail();
    onOtpChanged(otp: '', authType: Labels.email);
    secondsRemaining.value = 30;
    startTimer();
    if (kDebugMode) {
      print("Executed restart timer");
    }
  }

  Future<void> retrieveEmail() async {
    email.value =
        (await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
                key: SharedPreferenceKeys.email)) ??
            '';
    if (kDebugMode) {
      print('retrieved Email ${email.value}');
    }
  }

  Future<void> retrieveEmailVerified() async {
    isEmailVerified.value =
        (await sharedPreferencesService.retrieveBoolValueFromSharedPreferences(
                key: SharedPreferenceKeys.isEmailVerified)) ??
            false;
    if (isEmailVerified.value) {
      activeStep += 1;
      print('activeStep $activeStep');
    }
    if (kDebugMode) {
      print('retrieved isEmailVerified ${isEmailVerified.value}');
    }
  }

  Future<void> retrieveUniqueID() async {
    uniqueId.value =
        (await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
                key: SharedPreferenceKeys.uniqueId)) ??
            '';
  }

  markMobileAsVerified() async {}

  void onOtpChanged({required String otp, required String? authType}) {
    emailOtpError.value = Validator.validateOtp(otp) ?? '';
    if (emailOtpError.value.isEmpty) {
      isValidEmailOtp.value = true;
      print('isValidMobileOtp : ${isValidEmailOtp.value}');
      emailAuthModel.value = emailAuthModel.value.copyWith(otp: otp);
    } else {
      isValidEmailOtp.value = false;
      print('isValidMobileOtp : ${isValidEmailOtp.value}');
    }
  }

  void removeEmailFocus() async {
    emailFocusNode.unfocus();
  }


  @override
  void onClose() {
     emailFocusNode.dispose();
     _timer?.cancel();
    super.onClose();
  }

  Future<void> initiateVerifyEmailOTP() async {
    isVerifyingEmailOtpLoading.value = true;
    removeEmailFocus();
    uniqueId.value =
        (await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
                key: SharedPreferenceKeys.uniqueId)) ??
            '';
    if (kDebugMode) {
      print("uniqueId.value : ${uniqueId.value}");
    }
    try {
      Map<String, dynamic> responseJson =
          await networkApiServices.postApi(url: ApiUrls.verifyOTPUrl, body: {
        ApiBodyKey.type: StaticKeys.email,
        ApiBodyKey.sendTo: email.value,
        ApiBodyKey.otp: emailAuthModel.value.otp,
        ApiBodyKey.uniqueID: uniqueId.value,
      });
      isResendEmailOtpLoading.value = false;
      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {

        await sharedPreferencesService.saveStrValueInSharedPreferences(
            key: SharedPreferenceKeys.emailOtp,
            value: emailAuthModel.value.otp.toString());
        print('isValidEmailOtp.value ${isValidEmailOtp.value}');
        await sharedPreferencesService.saveBoolValueInSharedPreferences(
            key: SharedPreferenceKeys.isEmailVerified, value: true);
        activeStep.value += 1;

        print('activeStep increased $activeStep');
        isVerifyingEmailOtpLoading.value = false;
        isValidEmailOtp.value = false;
        isEmailOTPSent.value = false ;
        WidgetUtils.showToast(
            message:
            'Email verified successfully.');
        print('Email verified');
        ///TODO: Navigate after successfully registration
        //Get.offNamed(PathName.addProfile);
        if (kDebugMode) {
          print("Email verified successfully.");
        }
      } else {
        isVerifyingEmailOtpLoading.value = false;
        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.reason].toString());
      }
    } on NoInternetException catch (e) {
      isVerifyingEmailOtpLoading.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on RequestTimeOutException catch (e) {
      isVerifyingEmailOtpLoading.value = false;
      WidgetUtils.showRequestTimeoutPopUp();
    } on FetchDataException catch (e) {
      isVerifyingEmailOtpLoading.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isVerifyingEmailOtpLoading.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  Future<void> setEmail({required String email}) async {
    await sharedPreferencesService.saveStrValueInSharedPreferences(
        key: SharedPreferenceKeys.email,value: email);
    if (kDebugMode) {
      print('Saved email : $email ');
    }
  }

  Future<void> initiateSendOTPToEmail() async {
    if (isValidEmail.value) {
      isSendOtpToEmailLoading.value = true;
      removeEmailFocus();
      emailOtp.value = '';
      await setEmail(email: emailAuthModel.value.email);
      try {
        Map<String, dynamic> responseJson = await networkApiServices
            .postApi(url: ApiUrls.generateOTPUrl, body: {
          ApiBodyKey.type: StaticKeys.email,
          ApiBodyKey.sendTo: emailAuthModel.value.email
        });

        if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
          saveUniqueID(uniqueId: responseJson[ApiResponseKeys.responseData]);
          print("Otp sent to Email - API success");
          isSendOtpToEmailLoading.value = false;
          isEmailOTPSent.value = true;
          startTimer();
        } else {
          isSendOtpToEmailLoading.value = false;
          WidgetUtils.showSnackbar(
              description: responseJson[ApiResponseKeys.reason].toString());
        }
      } on NoInternetException catch (e) {
        isSendOtpToEmailLoading.value = false;
        WidgetUtils.showSnackbar(description: e.toString());
      } on RequestTimeOutException catch (e) {
        isSendOtpToEmailLoading.value = false;
        WidgetUtils.showRequestTimeoutPopUp();
      } on FetchDataException catch (e) {
        isSendOtpToEmailLoading.value = false;
        WidgetUtils.showSnackbar(description: e.toString());
      } on UnAuthorisedException catch (e) {
        isSendOtpToEmailLoading.value = false;
        WidgetUtils.showSnackbar(description: e.toString());
      }
    }
  }

  void saveUniqueID({required String uniqueId}) async {
    await sharedPreferencesService.saveStrValueInSharedPreferences(
        key: SharedPreferenceKeys.uniqueId, value: uniqueId);
    if (kDebugMode) {
      print("saved unique id");
    }
  }

  void onEmailChanged(String email) {
    emailAuthModel.value =
        emailAuthModel.value.copyWith(email: email);
    emailError.value =
        Validator.validateEmail(email) ?? '';
    if (emailError.value.isEmpty) {
      isValidEmail.value = true;
    } else {
      isValidEmail.value = false;
    }
  }

}
