import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/sharedpreference_services.dart';
import 'package:reachmyindia_repo/features/auth/view/registration/email/email_view.dart';
import 'package:reachmyindia_repo/features/auth/view/registration/mobile/mobile_view.dart';
import 'package:reachmyindia_repo/features/auth/view/registration/verified/verified_screen.dart';
import 'package:reachmyindia_repo/features/auth/viewmodel/verify_email_viewmodel.dart';
import 'package:reachmyindia_repo/features/auth/viewmodel/verify_mobile_viewmodel.dart';
import 'package:reachmyindia_repo/network/network_api_services.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';
import 'package:easy_stepper/easy_stepper.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {

  final verifyEmailViewModel = Get.put(VerifyEmailOtpViewModel(
      networkApiServices: NetworkApiServices(),
      sharedPreferencesService: SharedPreferencesService()));

  final verifyMobileViewModel = Get.put(VerifyMobileOtpViewModel(
      networkApiServices: NetworkApiServices(),
      sharedPreferencesService: SharedPreferencesService()));

  TextEditingController emailController = TextEditingController();

  OtpFieldController emailOtpController = OtpFieldController();

  List<String> otpSplitList = [];

  int activeStep2 = 0;

  int reachedStep = 0;

  int upperBound = 5;

  double progress = 0.2;


  Set<int> reachedSteps = <int>{0, 2, 4, 5};

  void increaseProgress() {
    if (progress < 1) {
      // setState(() => progress += 0.2);
    } else {
      //setState(() => progress = 0);
    }
  }



  @override
  Widget build(BuildContext context) {
    return Obx(() => WidgetUtils.rmiAuthScaffold(
          context: context,
          widgetLists: [
            ///CUSTOM STEPPER
            Visibility(
              visible: Dimensions.keyBoardHeight(context) == 0 ,
              child: Container(
                height: 55,
                alignment: Alignment.center,
                child: EasyStepper(
                    activeStep:
                    verifyEmailViewModel.activeStep.value < 1
                        ? verifyEmailViewModel.activeStep.value
                        : verifyMobileViewModel.activeStep.value,
                    borderThickness: 1,
                    disableScroll: true,
                    lineStyle: LineStyle(
                      lineLength: 110,
                      lineSpace: 0,
                      progress: verifyEmailViewModel
                          .isEmailOTPSent.value &&
                          verifyEmailViewModel.activeStep.value == 0
                          ? 0.5
                          : verifyMobileViewModel
                          .isMobileOTPSent.value &&
                          verifyMobileViewModel
                              .activeStep.value ==
                              1
                          ? 0.5
                          : 0.1,
                      progressColor: RmiColors.stepperActiveColor,
                      lineType: LineType.normal,
                      activeLineColor: RmiColors.stepperInActiveColor,
                      defaultLineColor: RmiColors.stepperInActiveColor,
                      finishedLineColor: RmiColors.stepperActiveColor,
                      lineThickness: 5,
                    ),
                    activeStepTextColor: RmiColors.stepperActiveColor,
                    enableStepTapping: false,
                    finishedStepTextColor: RmiColors.stepperActiveColor,
                    titlesAreLargerThanSteps: true,
                    internalPadding: 0,
                    alignment: Alignment.center,
                    showLoadingAnimation: false,
                    stepRadius: 10,
                    showStepBorder: false,
                    padding: EdgeInsets.zero,
                    steps: [
                      EasyStep(
                          enabled: 0 <=
                              verifyEmailViewModel.activeStep.value + 1,
                          topTitle: true,
                          customStep: CircleAvatar(
                            backgroundColor: 0 <=
                                verifyEmailViewModel
                                    .activeStep.value
                                ? RmiColors.stepperActiveColor
                                : RmiColors.stepperInActiveColor,
                          ),
                          title: "Awaiting authorization",
                          customTitle: SizedBox(
                            width: double.infinity,
                            child: Center(
                                child: WidgetUtils.text(
                                    title: "EMAIL",
                                    textStyle: Theme.of(context)
                                        .textTheme
                                        .titleSmall)),
                          )),
                      EasyStep(
                          enabled: 1 <=
                              verifyEmailViewModel.activeStep.value + 1,
                          topTitle: true,
                          customStep: CircleAvatar(
                            backgroundColor: 1 <=
                                verifyEmailViewModel
                                    .activeStep.value
                                ? RmiColors.stepperActiveColor
                                : RmiColors.stepperInActiveColor,
                          ),
                          customTitle: SizedBox(
                            width: double.infinity,
                            child: Center(
                              child: WidgetUtils.text(
                                  title: "MOBILE",
                                  textStyle: Theme.of(context)
                                      .textTheme
                                      .titleSmall),
                            ),
                          )),
                      EasyStep(
                          enabled:
                          verifyMobileViewModel.activeStep.value ==
                              2,
                          topTitle: true,
                          customStep: CircleAvatar(
                            backgroundColor: verifyMobileViewModel
                                .activeStep.value ==
                                2
                                ? RmiColors.stepperActiveColor
                                : RmiColors.stepperInActiveColor,
                          ),
                          customTitle: Center(
                            child: WidgetUtils.text(
                                title: "COMPLETED",
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .titleSmall),
                          )),
                    ],
                    onStepReached: (index) => setState(() {
                      print(verifyEmailViewModel.activeStep.value);
                      verifyEmailViewModel.activeStep.value = index;
                    })),
              ),
            ),
            Expanded(
              child: IndexedStack(
                index: verifyEmailViewModel.activeStep.value < 1
                    ? verifyEmailViewModel.activeStep.value
                    : verifyMobileViewModel.activeStep.value,
                children: [
                  ///Email verification
                  EmailAuthView(),

                  ///Mobile verification
                  MobileAuthView(),

                  ///Successful screen
                  const EmailMobileVerifiedScreen()
                ],
              ),
            ),
          ],
        ));
  }
}
