import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/sharedpreference_services.dart';
import 'package:reachmyindia_repo/features/auth/viewmodel/verify_email_viewmodel.dart';
import 'package:reachmyindia_repo/features/profile/edit_profile/view/email_successfully_changed_view.dart';
import 'package:reachmyindia_repo/network/network_api_services.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class ChangeEmailView extends StatelessWidget {
  ChangeEmailView({super.key});

  final verifyEmailViewModel = Get.put(VerifyEmailOtpViewModel(
      networkApiServices: NetworkApiServices(),
      sharedPreferencesService: SharedPreferencesService()));

  @override
  Widget build(BuildContext context) {
    return Obx(() => WidgetUtils.rmiScaffold(
          appbar: WidgetUtils.rmiPreferredSizeWidget(context: context,
              automaticallyImplyLeading: true,
              backgroundColor: RmiColors.whiteColor,
              height: Dimensions.height(context, 0.15),
              title: 'Change Email\nAddress',
              actions: []),
          body: Padding(
            padding: const EdgeInsets.all(24.0),
            child: WidgetUtils.rmiColumn(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignMent: MainAxisAlignment.spaceBetween,
              children: !verifyEmailViewModel.isEmailOTPSent.value
                  ? [
                      WidgetUtils.fourRichTexts(
                          text1: 'We will send you an ',
                          text2: 'One time password ',
                          text3: 'on this',
                          text4: ' email address',
                          context: context),
                      WidgetUtils.verticalSpacing(20),
                      WidgetUtils.appTextField(
                          textCapitalization: TextCapitalization.none,
                          focusNode: verifyEmailViewModel.emailFocusNode,
                          keyboardType: TextInputType.emailAddress,
                          labelText: 'Email',
                          labelStyle: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(
                                  color: RmiColors.blackColor, fontSize: 14),
                          hintText: 'Enter your email',
                          controller: verifyEmailViewModel.emailController,
                          errorMessage: verifyEmailViewModel.emailError.value,
                          context: context,
                          onChanged: (String email) =>
                              verifyEmailViewModel.onEmailChanged(email),
                          onSubmitted: (String value) {
                            verifyEmailViewModel.removeEmailFocus();
                          }),
                      WidgetUtils.verticalSpacing(15),
                      const Spacer(),
                      WidgetUtils.gradientAppButton(
                          enabled: verifyEmailViewModel.isValidEmail.value,
                          onPressed: () async {
                            if (verifyEmailViewModel.isValidEmail.value) {
                              await verifyEmailViewModel
                                  .initiateSendOTPToEmail();
                              await verifyEmailViewModel.retrieveEmail();
                            }
                          },
                          width: Dimensions.screenWidth(context),
                          buttonLabel: Labels.sendOtp,
                          isLoading: verifyEmailViewModel
                              .isSendOtpToEmailLoading.value,
                          context: context),
                    ]
                  : [
                      ///OTP SECTION
                      WidgetUtils.text(
                          title: Labels.Verification,
                          textStyle: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(color: RmiColors.primaryColor)),
                      WidgetUtils.verticalSpacing(10),
                      WidgetUtils.text(
                          title: Labels.enterOtpSentToEmail,
                          textStyle: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(fontSize: RmiFontSize.fontSizeS)),
                      WidgetUtils.text(
                          title: ' ${verifyEmailViewModel.email.value}',
                          textStyle: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(
                                  color: RmiColors.primaryColor,
                                  fontSize: RmiFontSize.fontSizeMM)),
                      WidgetUtils.verticalSpacing(10),
                      InkWell(
                        onTap: () {
                          verifyEmailViewModel.isEmailOTPSent.value = false;
                        },
                        child: Align(
                            alignment: Alignment.topRight,
                            child: WidgetUtils.text(
                                title: 'Change Email ?',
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
                          otpController:
                              verifyEmailViewModel.emailOtpController,
                          enabled: !verifyEmailViewModel
                              .isVerifyingEmailOtpLoading.value,
                          onChanged: (otp) {
                            verifyEmailViewModel.onOtpChanged(
                                otp: otp, authType: Labels.email);
                          }),
                      WidgetUtils.verticalSpacing(15),
                      if (!verifyEmailViewModel.isValidEmailOtp.value)
                        Padding(
                          padding:
                              const EdgeInsets.only(bottom: 8.0, left: 5.0),
                          child: WidgetUtils.text(
                            title: verifyEmailViewModel.emailOtpError.value,
                            textStyle: Theme.of(context).textTheme.titleSmall,
                          ),
                        ),

                      ///RESEND OTP
                      if (!verifyEmailViewModel
                          .isVerifyingEmailOtpLoading.value)
                        WidgetUtils.rmiRow(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              WidgetUtils.text(
                                title:
                                    'Send code again 00:${verifyEmailViewModel.secondsRemaining.value > 9 ? verifyEmailViewModel.secondsRemaining.value : '0${verifyEmailViewModel.secondsRemaining.value}'} seconds',
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                        fontSize: 12,
                                        color: (verifyEmailViewModel
                                                    .secondsRemaining.value !=
                                                0)
                                            ? RmiColors.blackColor
                                            : RmiColors.whiteColor),
                              ),
                              const Spacer(),

                              ///Resend OTP button
                              WidgetUtils.appButton(
                                  isLoading: verifyEmailViewModel
                                      .isResendEmailOtpLoading.value,
                                  width: Dimensions.screenWidth(context) * 0.23,
                                  onPressed: () {
                                    if (verifyEmailViewModel
                                            .secondsRemaining.value ==
                                        0) {
                                      verifyEmailViewModel.resendOtpToEmail();
                                      verifyEmailViewModel.emailOtpController
                                          .clear();
                                    } else {}
                                  },
                                  context: context,
                                  disabled: verifyEmailViewModel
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
                          enabled: verifyEmailViewModel.isValidEmailOtp.value,
                          onPressed: () {
                            if (verifyEmailViewModel.isValidEmailOtp.value) {
                              verifyEmailViewModel.initiateVerifyEmailOTP();
                              Get.to(() => EmailSuccessfullyChangedView());
                            }
                          },
                          width: Dimensions.screenWidth(context),
                          buttonLabel: Labels.verifyOtp,
                          isLoading: verifyEmailViewModel
                              .isVerifyingEmailOtpLoading.value,
                          context: context),
                      WidgetUtils.verticalSpacing(
                          Dimensions.keyBoardHeight(context)),
                    ],
            ),
          ),
        ));
  }
}
