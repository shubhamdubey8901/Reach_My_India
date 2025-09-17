import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/sharedpreference_services.dart';
import 'package:reachmyindia_repo/features/auth_mobile/viewmodel/mobile_auth_viewmodel.dart';
import 'package:reachmyindia_repo/features/dashboard/view/dashboard_view.dart';
import 'package:reachmyindia_repo/network/network_api_services.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/validator.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class MobileAuthenticationView extends StatelessWidget {
  MobileAuthenticationView({super.key});

  TextEditingController mobileNoController = TextEditingController();

  final verifyMobViewModel = Get.put(MobileAuthViewModel());

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => WidgetUtils
          .rmiAuthScaffold(context: context, title: 'Login', widgetLists: [
        Expanded(
          child: WidgetUtils.rmiAuthUIBody(
              context: context,
              widgetLists: !verifyMobViewModel.isMobileOTPSent.value
                  ? [
                      WidgetUtils.fourRichTexts(
                          text1: 'We will send you an ',
                          text2: 'One time password ',
                          text3: 'on this',
                          text4: ' Mobile Number',
                          context: context),
                      WidgetUtils.verticalSpacing(20),
                      WidgetUtils.horizontalDivider(),
                      WidgetUtils.verticalSpacing(10),
                      WidgetUtils.rmiRow(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            WidgetUtils.assetImage(
                              imagePath: WebpImagePath.indiaFlag,
                              height: 25,
                              width: 25,
                            ),
                            WidgetUtils.horizontalSpacing(5),
                            WidgetUtils.verticalDivider(context),
                            WidgetUtils.horizontalSpacing(5),
                            WidgetUtils.text(
                                title: 'India',
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                        color: RmiColors.primaryColor,
                                        fontSize: RmiFontSize.fontSizeL)),
                          ]),
                      WidgetUtils.verticalSpacing(10),
                      WidgetUtils.horizontalDivider(),
                      WidgetUtils.verticalSpacing(10),
                      WidgetUtils.appTextField(
                        focusNode: verifyMobViewModel.mobileFocusNode,
                        hintText: Labels.enterYourMobileNumber,
                        enabled: true,
                        labelStyle: Theme.of(context)
                            .textTheme
                            .bodyLarge
                            ?.copyWith(
                                color: RmiColors.primaryColor,
                                fontWeight: FontWeight.w700,
                                fontSize: RmiFontSize.fontSizeL),
                        context: context,
                        keyboardType: TextInputType.phone,
                        controller: verifyMobViewModel.mobileNumberController,
                        onChanged: (String mobileNo) =>
                            verifyMobViewModel.onMobileNumberChanged(mobileNo),
                        onSubmitted: (String value) {
                          verifyMobViewModel.removeMobileFocus();
                        },
                        prefixText: '+91   ',
                        inputFormatter:
                            RmiTextInputFormatter.mobileNumberInputFormatter(),
                        errorMessage: verifyMobViewModel.isValidMobile.value
                            ? null
                            : verifyMobViewModel.mobileNumberError.value,
                      ),
                      WidgetUtils.verticalSpacing(10),
                      const Spacer(),
                      WidgetUtils.gradientAppButton(
                          enabled: verifyMobViewModel.isValidMobile.value,
                          onPressed: () {
                            if (verifyMobViewModel.isValidMobile.value) {
                              verifyMobViewModel.initiateSendOTPToMob();
                            }
                          },
                          width: Dimensions.screenWidth(context),
                          buttonLabel: Labels.sendOtp,
                          isLoading:
                              verifyMobViewModel.isSendOtpToMobLoading.value,
                          context: context),
                      WidgetUtils.verticalSpacing(10),
                      WidgetUtils.rmiCMSLogoWithText(context: context)
                      // WidgetUtils.verticalSpacing(
                      //     Dimensions.keyBoardHeight(context)),
                    ]
                  : [
                      ///OTP SECTION
                      WidgetUtils.text(
                          title: Labels.Verification,
                          textStyle:
                              Theme.of(context).textTheme.titleSmall?.copyWith(
                                    color: RmiColors.primaryColor,
                                    fontSize: 24,
                                  )),
                      WidgetUtils.verticalSpacing(10),
                      WidgetUtils.rmiColumn(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          WidgetUtils.text(
                              title: Labels.enterOtpSentToMobileNumber,
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(fontSize: RmiFontSize.fontSizeS)),
                          WidgetUtils.text(
                              title:
                                  '+91 - ${verifyMobViewModel.mobileNumber.value}',
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                      color: RmiColors.primaryColor,
                                      fontSize: RmiFontSize.fontSizeL)),
                        ],
                      ),
                      WidgetUtils.verticalSpacing(10),
                      InkWell(
                        onTap: () {
                          if (verifyMobViewModel.isCheckingUser.value ||
                              verifyMobViewModel
                                  .isVerifyingMobileOtpLoading.value ||
                              verifyMobViewModel.isResendOtpLoading.value) {
                          } else {
                            verifyMobViewModel.isMobileOTPSent.value = false;
                          }
                        },
                        child: Align(
                            alignment: Alignment.topRight,
                            child: WidgetUtils.text(
                                title: 'Change Mobile?',
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(
                                        decoration: TextDecoration.underline,
                                        color: RmiColors.primaryColor))),
                      ),
                      WidgetUtils.verticalSpacing(10),
                      WidgetUtils.otpTextField(
                          context: context,
                          otpController: verifyMobViewModel.mobileOtpController,
                          enabled: !verifyMobViewModel
                              .isVerifyingMobileOtpLoading.value,
                          onChanged: (otp) {
                            verifyMobViewModel.onOtpChanged(
                                otp: otp, authType: Labels.mobile);
                          }),
                      WidgetUtils.verticalSpacing(15),
                      if (!verifyMobViewModel.isValidMobileOtp.value)
                        Padding(
                          padding:
                              const EdgeInsets.only(bottom: 8.0, left: 5.0),
                          child: WidgetUtils.text(
                            title: verifyMobViewModel.mobileOtpError.value,
                            textStyle: Theme.of(context).textTheme.titleSmall,
                          ),
                        ),

                      ///RESEND OTP
                      if (!verifyMobViewModel.isVerifyingMobileOtpLoading.value)
                        WidgetUtils.rmiRow(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              WidgetUtils.text(
                                title:
                                    'Send code again 00:${verifyMobViewModel.secondsRemaining.value > 9 ? verifyMobViewModel.secondsRemaining.value : '0${verifyMobViewModel.secondsRemaining.value}'} seconds',
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                        fontSize: 12,
                                        color: (verifyMobViewModel
                                                    .secondsRemaining.value !=
                                                0)
                                            ? RmiColors.blackColor
                                            : RmiColors.whiteColor),
                              ),
                              const Spacer(),

                              ///Resend OTP button
                              WidgetUtils.appButton(
                                  isLoading: verifyMobViewModel
                                      .isResendOtpLoading.value,
                                  width: Dimensions.screenWidth(context) * 0.23,
                                  onPressed: () {
                                    if (verifyMobViewModel
                                            .secondsRemaining.value ==
                                        0) {
                                      verifyMobViewModel.resendOtpToMob();
                                      verifyMobViewModel.mobileOtpController
                                          .clear();
                                    } else {}
                                  },
                                  context: context,
                                  disabled: verifyMobViewModel
                                          .secondsRemaining.value !=
                                      0,
                                  buttonLabel: Labels.resendOtp,
                                  color: RmiColors.primaryColor,
                                  buttonLabelStyle: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                          fontSize: 12,
                                          color: RmiColors.whiteColor))
                            ]),
                      WidgetUtils.verticalSpacing(10),
                      const Spacer(),
                      WidgetUtils.gradientAppButton(
                        enabled: verifyMobViewModel.isValidMobile.value &&
                            verifyMobViewModel
                                    .mobileOtpController.text.length ==
                                6,
                        onPressed: () {
                          if (verifyMobViewModel.isValidMobile.value) {
                            verifyMobViewModel.initiateVerifyMobileOTP();
                          }

                          /// Todo : Bypassing OTP Navigating directly due to OTP service is not working
                          // Get.to(() => DashboardView());
                        },
                        width: Dimensions.screenWidth(context),
                        buttonLabel: Labels.verifyOtp,
                        isLoading: verifyMobViewModel.isCheckingUser.value ||
                            verifyMobViewModel
                                .isVerifyingMobileOtpLoading.value,
                        context: context,
                      ),
                      WidgetUtils.verticalSpacing(10),
                      WidgetUtils.rmiCMSLogoWithText(context: context),
                      WidgetUtils.verticalSpacing(
                          Dimensions.keyBoardHeight(context)),
                    ]),
        ),
      ]),
    );
  }
}
