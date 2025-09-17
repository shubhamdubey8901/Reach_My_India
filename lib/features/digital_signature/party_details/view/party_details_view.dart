// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/data/static_data.dart';
import 'package:reachmyindia_repo/features/dashboard/view/dashboard_view.dart';
import 'package:reachmyindia_repo/features/digital_signature/party_details/view/helper/first_partydetails_card.dart';
import 'package:reachmyindia_repo/features/digital_signature/party_details/view/helper/second_partydetails_card.dart';
import 'package:reachmyindia_repo/features/digital_signature/party_details/viewmodel/party_details_controller.dart';
import 'package:reachmyindia_repo/features/digital_signature/signatory_details/viewmodel/signatory_controller.dart';
import 'package:reachmyindia_repo/features/digital_signature/stamppaper_details/view/stamp_paper_details_view.dart';
import 'package:reachmyindia_repo/features/digital_signature/stamppaper_details/viewmodel/stamp_paper_viewmodel.dart';
import 'package:reachmyindia_repo/features/digital_signature/tabbars/viewmodels/tabbar_viewmodel.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class PartyDetailsView extends StatelessWidget {
  PartyDetailsView({super.key});

  PartyDetailsController partyDetailsController =
      Get.put(PartyDetailsController());

  StampPaperDetailsViewModel stampPaperDetailsViewModel =
      Get.put(StampPaperDetailsViewModel());

  //   PartyDetailsController partyDetailsController = Get.find<PartyDetailsController>();

  TabbarViewmodel tabbarViewModel = Get.put(TabbarViewmodel());

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
          backgroundColor: RmiColors.backgroundColor,
          body: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 30.0, vertical: 15.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  WidgetUtils.rmiContainer(
                    color: RmiColors.backgroundYellow,
                    padding: const EdgeInsets.all(8),
                    alignment: Alignment.center,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        WidgetUtils.text(
                            maxLines: 1,
                            title: Labels.firstAndSecondText,
                            textStyle: const TextStyle(
                                color: RmiColors.fontDarkGrey,
                                fontSize: 12,
                                fontWeight: FontWeight.w600)),
                        WidgetUtils.text(
                            title: Labels.theseDetailsText,
                            maxLines: 1,
                            textStyle: const TextStyle(
                                color: RmiColors.fontDarkGrey,
                                fontSize: 12,
                                fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                  WidgetUtils.verticalSpacer(15),
                  FirstPartyDetailsCard(),
                  WidgetUtils.verticalSpacing(15),
                  SecondPartyDetailsCard(),
                  Visibility(
                      visible: partyDetailsController
                              .isFirstPartyFormCompleted.value &&
                          partyDetailsController
                              .isSecondPartyFormCompleted.value,
                      child: WidgetUtils.rmiColumn(children: [
                        WidgetUtils.verticalSpacer(30),
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: WidgetUtils.customElevatedButton(
                            context: context,
                            color: RmiColors.buttonColor,
                            textColor: RmiColors.backgroundWhite,
                            text: Labels.continueButton,
                            isEnabled: (partyDetailsController
                                            .firstPartyFormVisible.value !=
                                        true ||
                                    partyDetailsController
                                            .secondPartyformVisible.value !=
                                        true) &&
                                partyDetailsController
                                    .isFirstPartyFormCompleted.value &&
                                partyDetailsController
                                    .isSecondPartyFormCompleted.value &&
                                partyDetailsController.isEditing.value == false &&
                                partyDetailsController.secondPartyIsEditing.value == false,
                            onPressed: () {
                              stampPaperDetailsViewModel.onInit();
                              tabbarViewModel.isTabsRestricted.value = true;
                              tabbarViewModel.markTabAsCompleted(2);
                              tabbarViewModel.nextTab();
                            },
                          ),
                        ),
                        WidgetUtils.verticalSpacer(15),
                      ])),
                ],
              ),
            ),
          ),
        ));
  }
}
