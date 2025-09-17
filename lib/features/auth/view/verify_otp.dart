import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/sharedpreference_services.dart';
import 'package:reachmyindia_repo/features/auth/viewmodel/verify_mobile_viewmodel.dart';
import 'package:reachmyindia_repo/network/network_api_services.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';
import 'package:pinput/pinput.dart';

class VerifyOtpScreen extends StatelessWidget {
  VerifyOtpScreen({super.key});

  final verifyOtpViewModel = Get.put(VerifyMobileOtpViewModel(
      networkApiServices: NetworkApiServices(),
      sharedPreferencesService: SharedPreferencesService()));

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: Theme.of(context)
          .textTheme
          .headlineMedium!
          .copyWith(color: RmiColors.whiteColor, fontSize: 19),
      decoration: BoxDecoration(
        color: RmiColors.primaryColor.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
      ),
    );
    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: BoxDecoration(
        color: RmiColors.primaryColor,
        border: Border.all(color: RmiColors.primaryColor),
        borderRadius: BorderRadius.circular(8),
      ),
    );
    final submittedPinTheme = defaultPinTheme.copyWith(
        decoration: BoxDecoration(
      color: RmiColors.primaryColor,
      borderRadius: BorderRadius.circular(8),
    ));
    return WidgetUtils.rmiScaffold(
        bgColor: RmiColors.whiteColor,
        appbar: WidgetUtils.rmiAppbarWithLogo(enableBackButton: false),
        body: Obx(() => Column(
              children: [
                ///IMAGE ANIMATION CONTAINER
                WidgetUtils.orangeHeaderContainer(
                  context: context,
                  child: Center(
                    child: Lottie.asset(Animations.verifyOtpAnimation),
                  ),
                ),
                Expanded(
                  child: WidgetUtils.rmiAuthUIBody(
                      mainAxisAlignment: MainAxisAlignment.start,
                      context: context,
                      widgetLists: [
                        ///OTP SECTION
                        WidgetUtils.verticalSpacing(10),
                        Center(
                          child: WidgetUtils.text(
                              title: Labels.Verification,
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .headlineMedium
                                  ?.copyWith(
                                  color: RmiColors.primaryColor)),
                        ),
                        WidgetUtils.verticalSpacing(10),
                        WidgetUtils.text(
                            title: Labels.enterOtpSentToMobileNumber,
                            textStyle: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(color: RmiColors.greyColor,fontSize: RmiFontSize.fontSizeM)),
                        WidgetUtils.verticalSpacing(10),
                        WidgetUtils.text(
                            title:
                            '+91-${verifyOtpViewModel.mobileNumber.value}',
                            textStyle: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(color: RmiColors.primaryColor,fontSize:RmiFontSize.fontSizeL)),
                        WidgetUtils.verticalSpacing(10),
                        Pinput(
                            controller:
                            verifyOtpViewModel.mobileOtpController,
                            enabled: !verifyOtpViewModel.isVerifyingMobileOtpLoading.value,
                            length: 6,
                            showCursor: true,
                            defaultPinTheme: defaultPinTheme,
                            focusedPinTheme: focusedPinTheme,
                            submittedPinTheme: submittedPinTheme,
                            onChanged: (otp) {
                              verifyOtpViewModel.onOtpChanged(
                                  otp: otp, authType: Labels.mobile);
                            }),
                        WidgetUtils.verticalSpacing(15),
                        if (!verifyOtpViewModel.isValidMobileOtp.value)
                          Padding(
                            padding: const EdgeInsets.only(
                                bottom: 8.0, left: 5.0),
                            child: WidgetUtils.text(
                              title:
                              verifyOtpViewModel.mobileOtpError.value,
                            ),
                          ),
                        ///RESEND OTP
                        if(!verifyOtpViewModel.isVerifyingMobileOtpLoading.value)
                          WidgetUtils.rmiRow(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                WidgetUtils.text(
                                  title:
                                  'Send code again 00:${verifyOtpViewModel.secondsRemaining.value > 9 ? verifyOtpViewModel.secondsRemaining.value : '0${verifyOtpViewModel.secondsRemaining.value}'} seconds',
                                  textStyle: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                      fontSize: 12,
                                      color: (verifyOtpViewModel
                                          .secondsRemaining
                                          .value !=
                                          0)
                                          ? RmiColors.blackColor
                                          : RmiColors.whiteColor),
                                ),
                                const Spacer(),
                                ///Resend OTP button
                                WidgetUtils.appButton(
                                    isLoading: verifyOtpViewModel.isResendOtpLoading.value,
                                    width: Dimensions.screenWidth(context) *
                                        0.23,
                                    onPressed: () {
                                      if (verifyOtpViewModel
                                          .secondsRemaining.value ==
                                          0) {
                                        verifyOtpViewModel.resendOtpToMob();
                                        verifyOtpViewModel
                                            .mobileOtpController
                                            .clear();
                                      } else {}
                                    },
                                    context: context,
                                    disabled: verifyOtpViewModel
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
                            enabled: verifyOtpViewModel.isValidMobileOtp.value,
                            onPressed: (){
                              if(verifyOtpViewModel.isValidMobileOtp.value){
                                verifyOtpViewModel
                                    .initiateVerifyMobileOTP();
                              }
                            },
                            width: Dimensions.screenWidth(context),
                            buttonLabel: Labels.verifyOtp,
                            isLoading:
                            verifyOtpViewModel.isVerifyingMobileOtpLoading.value,
                            context: context),
                        WidgetUtils.verticalSpacing(
                            Dimensions.keyBoardHeight(context)),
                        WidgetUtils.verticalSpacing(
                            Dimensions.keyBoardHeight(context)),
                      ]),
                ),
              ],
            )));
  }
}
