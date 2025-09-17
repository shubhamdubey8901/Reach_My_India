import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';
import 'package:reachmyindia_repo/features/consent/viewmodel/consent_viewmodel.dart';

class TermsAndConditionsPage extends StatelessWidget {
  TermsAndConditionsPage({super.key});

  ConsentViewModel consentViewModel = Get.put(ConsentViewModel());

  @override
  Widget build(BuildContext context) {
    return WidgetUtils.rmiAuthScaffold(
        topPadding: 20,
        context: context,
        title: 'Terms & \nConditions',
        widgetLists: [
          Obx(() => consentViewModel.isFetchingTermsAndConditions.value
              ? Center(child: WidgetUtils.showLoadingIndicator())
              : Expanded(
                  child:
                      WidgetUtils.rmiAuthUIBody(context: context, widgetLists: [
                    WidgetUtils.text(
                        title: consentViewModel.tncLabelText.value,
                        textStyle: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: RmiColors.darkGreyColor)),
                    WidgetUtils.verticalSpacing(11),
                    Padding(
                      padding: const EdgeInsets.only(left: 5.0),
                      child: Obx(
                        () => WidgetUtils.rmiRow(children: [
                          WidgetUtils.rmiCheckBox(
                              activeColor: RmiColors.primaryColor,
                              checkBoxValue: consentViewModel.isChecked.value,
                              onChanged: (value) =>
                                  consentViewModel.handleCheckboxChange(
                                      value: !consentViewModel.isChecked.value,
                                      consentViewModel: consentViewModel)),
                          WidgetUtils.horizontalSpacing(10),
                          Expanded(
                            child: WidgetUtils.text(
                                title: Labels.acceptTnCContent,
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(
                                        color: RmiColors.darkGreyColor,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 13)),
                          )
                        ]),
                      ),
                    ),
                    WidgetUtils.horizontalSpacing(20),
                    Obx(
                      () => WidgetUtils.gradientAppButton(
                        enabled: consentViewModel.isChecked.value,
                        isLoading: false,
                        onPressed: () {
                          if (consentViewModel.isChecked.value) {
                            consentViewModel.setTncAsAccepted();
                          }
                        },
                        buttonLabel: Labels.acceptAndContinue,
                        context: context,
                        width: Dimensions.screenWidth(context),
                      ),
                    ),
                        WidgetUtils.verticalSpacing(10),
                        WidgetUtils.rmiCMSLogoWithText(context: context)
                  ]),
                ))
        ],);
  }
}
