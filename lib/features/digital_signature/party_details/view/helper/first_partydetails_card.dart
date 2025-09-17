import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/data/static_data.dart';
import 'package:reachmyindia_repo/features/digital_signature/party_details/viewmodel/party_details_controller.dart';
import 'package:reachmyindia_repo/features/digital_signature/signatory_details/model/dde_document_type_model/dde_document_type_model.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';

import 'package:reachmyindia_repo/utils/widget_utils.dart';

class FirstPartyDetailsCard extends StatelessWidget {
  FirstPartyDetailsCard({
    super.key,
  });

  PartyDetailsController partyDetailController =
      Get.put(PartyDetailsController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return WidgetUtils.rmiAnimatedContainer(
        child: WidgetUtils.rmiColumn(
          // mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ///Title
            Visibility(
              visible: partyDetailController.firstPartyFormVisible.value,
              child: WidgetUtils.rmiRow(
                mainAxisAlignMent: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  WidgetUtils.text(
                    title: Labels.firstPartyDetails,
                    textStyle: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(
                            color: RmiColors.fontGrey,
                            fontSize: RmiFontSize.fontSizeCommon,
                            fontWeight: FontWeight.w600),
                  ),
                  if (partyDetailController.isEditing.value &&
                      partyDetailController.firstPartyFormVisible.value &&
                      partyDetailController
                          .firstPartyNameController.text.isNotEmpty)
                    Visibility(
                      visible: partyDetailController
                          .isFirstPartyDetailsReadyToSubmit(),
                      child: WidgetUtils.rmiIconButton(
                        icon: const Icon(
                          Icons.close,
                        ),
                        onPressed: () {
                          partyDetailController.firstPartyFormVisible.value =
                              false;
                          partyDetailController.isEditing.value = false;
                          partyDetailController
                              .isFirstPartyFormCompleted.value = true;
                        },
                      ),
                    ),
                ],
              ),
            ),
            Visibility(
              visible: partyDetailController.firstPartyFormVisible.value,
              child: WidgetUtils.verticalSpacer(10),
            ),

            ///Body
            if (partyDetailController.firstPartyFormVisible.value) ...[
              WidgetUtils.appTextField(
                controller: partyDetailController.firstPartyNameController,
                labelText: Labels.name,
                context: context,
                inputFormatter: [
                  FilteringTextInputFormatter.deny(RegExp(r'[0-9]')),
                  LengthLimitingTextInputFormatter(40)
                ],
                errorMessage: partyDetailController.nameError.value.isNotEmpty
                    ? partyDetailController.nameError.value
                    : null,
                focusNode: partyDetailController.nameFocusNode,
                keyboardType: TextInputType.name,
                textCapitalization: TextCapitalization.sentences,
                onChanged: (value) {
                  partyDetailController.firstPartyName.value = value;
                  partyDetailController.validateNameField();
                },
              ),
              WidgetUtils.verticalSpacer(8),
              WidgetUtils.rmiRow(
                children: [
                  Expanded(
                    flex: 3,
                    child: WidgetUtils.rmiDynamicDropdown<DdeDocumentTypeModel>(
                      context: context,
                      items: partyDetailController.ddeDocumentTypesList,
                      itemBuilder: (documentType) => WidgetUtils.text(
                          title: documentType.DocumentName,
                          textStyle: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: RmiColors.lightBlackColor)),
                      hint:
                          partyDetailController.firstPartyHint.value.isNotEmpty
                              ? partyDetailController.firstPartyHint.value
                              : 'Select ID',
                      onChanged: (DdeDocumentTypeModel? selected) {
                        partyDetailController
                            .setFPSelectedDdeDocuments(selected);
                        partyDetailController.FPOfficiallyValidDocumentType
                            .value = selected!.DocumentValue.toString();
                        partyDetailController.firstPartyIdProofType.value =
                            selected.DocumentValue.toString();
                        //Commented & added by Shubham
                        debugPrint(partyDetailController
                            .selectedFPDdeDocumentType.value
                            .toString());
                        if (partyDetailController
                                .selectedFPDdeDocumentType.value
                                .toString() !=
                            selected.DocumentName.toString()) {
                          partyDetailController
                              .firstPartyIdProofController.text = '';
                          partyDetailController
                              .FPOfficiallyValidDocumentIDValue.value = '';
                        }
                        partyDetailController.firstPartyIdProofController.text =
                            '';
                        partyDetailController
                            .FPOfficiallyValidDocumentIDValue.value = '';

                        partyDetailController.validateFPIdProofNumberField();
                      },
                      selectedValue:
                          partyDetailController.selectedFPDdeDocumentType.value,
                    ),
                  ),
                  WidgetUtils.horizontalSpacer(10),
                  Expanded(
                    flex: 4,
                    child: WidgetUtils.appTextField(
                      errorFontSize: 12,
                      enabled:
                          partyDetailController.firstPartyIdProofType.value !=
                              'Select ID',
                      focusNode: partyDetailController.idProofFocusNode,
                      /*inputFormatter: [
                        FilteringTextInputFormatter.allow(
                            RegExp(r'[A-Z, 0-9]')),
                      ],*/
                      context: context,
                      controller:
                          partyDetailController.firstPartyIdProofController,
                      onChanged: (value) {
                        partyDetailController.FPOfficiallyValidDocumentIDValue
                            .value = value.toString();
                        partyDetailController.validateFPIdProofNumberField();
                      },
                      hintText: 'Please enter',
                      labelText: partyDetailController
                          .firstPartyIdProofLabelText.value,
                      //'ID Proof Number *',
                      textCapitalization: TextCapitalization.characters,
                      errorMessage: partyDetailController
                              .idProofNumberError.value.isNotEmpty
                          ? partyDetailController.idProofNumberError.value
                          : null,
                    ),
                  ),
                ],
              ),

              ///Commenting mobile no for now
              /*WidgetUtils.verticalSpacer(10),
              WidgetUtils.appTextField(
                context: context,
                controller: controller.firstPartyMobileNumberController,
                focusNode: controller.mobileNumberFocusNode,
                errorMessage: controller.mobileNumberError.value.isNotEmpty
                    ? controller.mobileNumberError.value
                    : null,
                keyboardType: TextInputType.phone,
                labelText: Labels.mobNumber,
                inputFormatter: [
                  FilteringTextInputFormatter.allow(RegExp(r'[A-Z, 0-9]')),
                ],
                onChanged: (value) {
                  controller.mobileNumber.value = value;
                  controller.validatemobileNumberField();
                },
              ),*/
              WidgetUtils.verticalSpacer(10),
              WidgetUtils.appTextField(
                context: context,
                controller: partyDetailController.firstPartyPinCodeController,
                focusNode: partyDetailController.pinCodeFocusNode,
                inputFormatter: [
                  FilteringTextInputFormatter.allow(RegExp(r'[A-Z,0-9]')),
                ],
                keyboardType: TextInputType.number,
                errorMessage: partyDetailController
                        .firstPartyPinCodeError.value.isNotEmpty
                    ? partyDetailController.firstPartyPinCodeError.value
                    : null,
                labelText:
                    partyDetailController.firstPartyPinCodeHintText.value,
                onChanged: (value) {
                  partyDetailController.FirstPartyPincode.value = value;
                  partyDetailController.validateFirstPartyPinCodeField();
                },
              ),
              WidgetUtils.verticalSpacer(20),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: WidgetUtils.customElevatedButton(
                  context: context,
                  color: RmiColors.buttonColor,
                  textColor: RmiColors.backgroundWhite,
                  text: Labels.addFirstParty,
                  isEnabled:
                      partyDetailController.isFirstPartyDetailsReadyToSubmit(),
                  onPressed: () {
                    partyDetailController.handleFirstPartyFormSubmission();
                  },
                ),
              ),
            ]

            ///If already completed first party
            else ...[
              Visibility(
                visible: !partyDetailController.firstPartyFormVisible.value &&
                    partyDetailController.isFirstPartyFormCompleted.value,
                child: WidgetUtils.rmiColumn(
                  children: [
                    WidgetUtils.text(
                      title: Labels.firstParty,
                      textStyle: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(
                              color: RmiColors.fontGrey,
                              fontSize: RmiFontSize.fontSizeS,
                              fontWeight: FontWeight.w600),
                    ),
                    WidgetUtils.rmiRow(
                        mainAxisAlignMent: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          WidgetUtils.svgAssetImage(
                              imagePath: SvgImagePath.checkCircle,
                              height: 25,
                              width: 25),
                          WidgetUtils.horizontalSpacing(10),
                          Expanded(
                            child: WidgetUtils.text(
                              maxLines: 3,
                              title: partyDetailController.firstPartyName.value,
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    color: RmiColors.darkGreyColor,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ),
                          WidgetUtils.rmiIconButton(
                            icon: SvgPicture.asset(
                              SvgImagePath.delete,
                            ),
                            onPressed: partyDetailController
                                .deleteAllDetailsAndOpenForm,
                          ),
                          Visibility(
                            visible: !partyDetailController
                                    .secondPartyformVisible.value ||
                                !partyDetailController
                                        .secondPartyIsEditing.value,
                            child: WidgetUtils.rmiIconButton(
                              icon: SvgPicture.asset(SvgImagePath.edit),
                              onPressed: () async {
                                await partyDetailController.loadDetails();
                                partyDetailController
                                    .firstPartyFormVisible.value = true;
                                partyDetailController.isEditing.value = true;
                                if (partyDetailController
                                    .secondPartyname.value.isNotEmpty) {
                                  partyDetailController
                                      .secondPartyformVisible.value = false;
                                }
                                if (partyDetailController
                                        .secondPartyname.value.isNotEmpty) {
                                  partyDetailController
                                      .secondPartyIsEditing.value = false;
                                }
                              },
                            ),
                          ),
                        ]),
                  ],
                ),
              ),
            ]
          ],
        ),
      );
    });
  }
}
