import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/data/static_data.dart';
import 'package:reachmyindia_repo/features/digital_signature/party_details/viewmodel/party_details_controller.dart';
import 'package:reachmyindia_repo/features/digital_signature/signatory_details/model/dde_document_type_model/dde_document_type_model.dart';
import 'package:reachmyindia_repo/features/digital_signature/tabbars/viewmodels/tabbar_viewmodel.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class SecondPartyDetailsCard extends StatelessWidget {
  SecondPartyDetailsCard({super.key});

  final PartyDetailsController controller = Get.put(PartyDetailsController());
  final TabbarViewmodel tabbarViewmodel = Get.put(TabbarViewmodel());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return WidgetUtils.rmiAnimatedContainer(
        child: WidgetUtils.rmiColumn(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Visibility(
              visible: controller.secondPartyformVisible.value ||
                  controller.secondPartyIsEditing.value,
              child: WidgetUtils.rmiRow(
                mainAxisAlignMent: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  WidgetUtils.text(
                    title: Labels.secondPartyDetails,
                    textStyle: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(
                            color: RmiColors.fontGrey,
                            fontSize: RmiFontSize.fontSizeCommon,
                            fontWeight: FontWeight.w600),
                  ),
                  if (controller.secondPartyIsEditing.value &&
                      controller.secondPartyformVisible.value &&
                      controller.secondPartyNameController.text.isNotEmpty)
                    Visibility(
                      visible:
                          controller.secondPartyDetailsReadyToSubmit() == true,
                      child: WidgetUtils.rmiIconButton(
                        icon: const Icon(
                          Icons.close,
                        ),
                        onPressed: () {
                          controller.secondPartyformVisible.value = false;
                          controller.secondPartyIsEditing.value = false;
                          controller.isSecondPartyFormCompleted.value = true;
                        },
                      ),
                    ),
                ],
              ),
            ),
            if (controller.secondPartyformVisible.value
                // && controller.isFirstPartyFormCompleted.value
                ) ...[
              const SizedBox(height: 10),
              WidgetUtils.appTextField(
                controller: controller.secondPartyNameController,
                inputFormatter: [
                  FilteringTextInputFormatter.deny(RegExp(r'[0-9]')),
                  LengthLimitingTextInputFormatter(40)
                ],
                labelText: Labels.name,
                context: context,
                errorMessage: controller.secondPartynameError.value.isNotEmpty
                    ? controller.secondPartynameError.value
                    : null,
                focusNode: controller.secondPartynameFocusNode,
                keyboardType: TextInputType.text,
                textCapitalization: TextCapitalization.sentences,
                onChanged: (value) {
                  controller.secondPartyname.value = value;
                  controller.secondPartyValidateNameField();
                },
              ),
              WidgetUtils.verticalSpacer(8),
              WidgetUtils.rmiRow(children: [
                Expanded(
                  flex: 3,
                  child: WidgetUtils.rmiDynamicDropdown<DdeDocumentTypeModel>(
                    context: context,
                    items: controller.ddeDocumentTypesList,
                    itemBuilder: (documentType) => WidgetUtils.text(
                        title: documentType.DocumentName,
                        textStyle: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: RmiColors.lightBlackColor)),
                    hint: controller.secondPartyHint.value.isNotEmpty
                        ? controller.secondPartyHint.value
                        : 'Select ID',
                    onChanged: (DdeDocumentTypeModel? selected) {
                      controller.setSPSelectedDdeDocuments(selected);
                      controller.SPOfficiallyValidDocumentType.value =
                          selected!.DocumentValue.toString();
                      controller.secondPartyIdProofType.value =
                          selected.DocumentValue.toString();

                      debugPrint(controller.selectedSPDdeDocumentType.value
                          .toString());
                      if (controller.selectedSPDdeDocumentType.value !=
                          selected.DocumentValue.toString()) {
                        controller.secondPartyIdProofController.text = '';
                        controller.secondPartyidProofNumber.value = '';
                      }
                      //Commented & added by Shubham
                      controller.validateSPIdProofNumberField();
                    },
                    selectedValue: controller.selectedSPDdeDocumentType.value,
                  ),

                  /*WidgetUtils.rmiDropDown1(
                    context: context,
                    value: controller.secondPartyselectedProof.value.toString(),
                    items: StaticData.proofs,
                    onDropDownChanged: (value) {
                      print(value);

                      controller.secondPartyselectedProof.value =
                          value.toString();
                      controller.secondPartyValidateIdProofNumberField();
                      debugPrint(
                          "Error: ${controller.secondPartyidProofNumberError.value}");
                    },
                  ),*/
                ),
                WidgetUtils.horizontalSpacer(10),
                Expanded(
                  flex: 4,
                  child: WidgetUtils.appTextField(
                    focusNode: controller.secondPartyidProofFocusNode,
                    /*inputFormatter: [
                      FilteringTextInputFormatter.allow(
                          RegExp(r'[A-Z, 0-9]')),
                    ],*/
                    context: context,
                    controller: controller.secondPartyIdProofController,
                    onChanged: (value) {
                      controller.secondPartyidProofNumber.value =
                          value.toString();
                      controller.validateSPIdProofNumberField();
                    },
                    hintText: 'Enter ID Proof',
                    labelText: controller.secondPartyIdProofLabelText.value,
                    textCapitalization: TextCapitalization.characters,
                    errorMessage: controller
                            .secondPartyidProofNumberError.value.isNotEmpty
                        ? controller.secondPartyidProofNumberError.value
                        : null,
                  ),
                ),
              ]),
              WidgetUtils.verticalSpacer(10),

              ///Commenting mobile no for now
/*              WidgetUtils.appTextField(
                context: context,
                controller: controller.secondPartyMobileNumberController,
                inputFormatter: [
                  FilteringTextInputFormatter.allow(RegExp(r'[A-Z,0-9]')),
                ],
                focusNode: controller.secondPartymobileNumberFocusNode,
                errorMessage:
                    controller.secondPartymobileNumberError.value.isNotEmpty
                        ? controller.secondPartymobileNumberError.value
                        : null,
                keyboardType: TextInputType.phone,
                labelText: Labels.mobNumber,
                onChanged: (value) {
                  controller.secondPartymobileNumber.value = value;
                  controller.secondPartyvalidatemobileNumberField();
                },
              ),
              WidgetUtils.verticalSpacer(10),*/
              WidgetUtils.appTextField(
                context: context,
                controller: controller.secondPartyPinCodeController,
                inputFormatter: [
                  FilteringTextInputFormatter.allow(RegExp(r'[A-Z,0-9]')),
                ],
                focusNode: controller.secondPartypinCodeFocusNode,
                keyboardType: TextInputType.number,
                errorMessage:
                    controller.secondPartypinCodeError.value.isNotEmpty
                        ? controller.secondPartypinCodeError.value
                        : null,
                labelText: controller.secondPartyPinCodeHintText.value,
                onChanged: (value) {
                  controller.secondPartypinCode.value = value;
                  controller.validateSecondPartyPinCodeField();
                },
              ),
              WidgetUtils.verticalSpacer(20),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: WidgetUtils.customElevatedButton(
                  context: context,
                  text: Labels.addSecondParty,
                  color: RmiColors.buttonColor,
                  textColor: RmiColors.backgroundWhite,
                  isEnabled: controller.secondPartyDetailsReadyToSubmit(),
                  onPressed: () {
                    controller.secondPartyHandleFormSubmission();
                  },
                ),
              ),
            ] else ...[
              Visibility(
                visible: controller.isSecondPartyFormCompleted.value &&
                    controller.secondPartyformVisible.value == false,
                child: WidgetUtils.rmiColumn(
                  children: [
                    WidgetUtils.text(
                      title: Labels.secondParty,
                      textStyle: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(
                              color: RmiColors.fontGrey,
                              fontSize: RmiFontSize.fontSizeS),
                    ),
                    WidgetUtils.rmiRow(
                        mainAxisAlignMent: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          WidgetUtils.svgAssetImage(
                              imagePath: SvgImagePath.checkCircle,
                              height: 25,
                              width: 25),
                          WidgetUtils.horizontalSpacing(5),

                          Expanded(
                            child: WidgetUtils.text(
                              maxLines: 2,
                              title: controller.secondPartyname.value.isEmpty ? controller.secondPartyNameController.text : controller.secondPartyname.value,
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                    color: RmiColors.darkGreyColor,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ),
                          // Shubham changing the value of spacing due to render pixel error
                          WidgetUtils.rmiIconButton(
                            icon: SvgPicture.asset(
                              SvgImagePath.delete,
                            ),
                            onPressed: controller
                                .secondPartyDeleteAllDetailsAndOpenForm,
                          ),
                          Visibility(
                            visible: !controller.isEditing.value,
                            child: WidgetUtils.rmiIconButton(
                              icon: SvgPicture.asset(SvgImagePath.edit),
                              onPressed: () async {
                                await controller.loadDetails();
                                controller.secondPartyformVisible.value = true;
                                controller.secondPartyIsEditing.value = true;
                                if(controller.secondPartyIdProofType.isEmpty){
                                  controller.secondPartyidProofNumberError.value = '';
                                  controller.secondPartyIdProofType.value = '' ;
                                }
                                tabbarViewmodel.markTabAsIncompleted();
                              },
                            ),
                          ),
                        ]),
                  ],
                ),
              )
            ],
          ],
        ),
      );
    });
  }
}
