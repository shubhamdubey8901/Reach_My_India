import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/data/static_data.dart';
import 'package:reachmyindia_repo/features/digital_signature/entity_details/viewmodel/entity_view_model.dart';
import 'package:reachmyindia_repo/features/digital_signature/signatory_details/model/legal_constitution_of_party_model/legal_constitution_of_party_model.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dateformatter.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/validator.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class EntityDetailsView extends StatelessWidget {
  EntityDetailsView({super.key});

  EntityViewModel entityViewModel = Get.put(EntityViewModel());

  //EntityViewModel entityViewModel = Get.find<EntityViewModel>();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: WidgetUtils.rmiColumn(
        children: [
          Obx(() {
            return WidgetUtils.rmiContainer(
                padding: const EdgeInsets.all(15),
                margin: const EdgeInsets.all(20),
                child: WidgetUtils.rmiColumn(children: [
                  WidgetUtils.text(
                    title: Labels.entityDetails,
                    textStyle: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(
                            fontSize: RmiFontSize.bodyMedium,
                            color: RmiColors.fontDarkGrey,
                            fontWeight: FontWeight.w700,
                            fontFamily: AppFontFamily.plusJakartaSans),
                  ),
                  WidgetUtils.verticalSpacer(14),
                  WidgetUtils.appTextField(
                    controller: entityViewModel.entityNameController,
                    textCapitalization: TextCapitalization.characters,
                    labelText: Labels.name,
                    context: context,
                    cursorHeight: 12,
                    enabled: true,
                    errorMessage: entityViewModel.nameError.value.isNotEmpty
                        ? entityViewModel.nameError.value
                        : null,
                    focusNode: entityViewModel.entityNameFocusNode,
                    keyboardType: TextInputType.name,
                    inputFormatter: [LengthLimitingTextInputFormatter(100)],
                    onChanged: (value) {
                      entityViewModel.EntityName.value = value;
                      entityViewModel.validateNameField();
                    },
                    floatingLabelStyle: RmiTextStyles.floatingLabelTextStyle(context),
                  ),
                  WidgetUtils.verticalSpacer(14),
                  WidgetUtils.appTextField(
                      controller: entityViewModel.entityEmailIdController,
                      labelText: '${Labels.email} *',
                      textCapitalization: TextCapitalization.none,
                      context: context,
                      cursorHeight: 12,
                      enabled: true,
                      errorMessage:
                          entityViewModel.entityEmailIdError.value.isNotEmpty
                              ? entityViewModel.entityEmailIdError.value
                              : null,
                      focusNode: entityViewModel.entityEmailIdFocusNode,
                      keyboardType: TextInputType.emailAddress,
                      onChanged: (value) {
                        entityViewModel.EntityEmailId.value = value;
                        entityViewModel.validateEmail();
                      },
                    floatingLabelStyle: RmiTextStyles.floatingLabelTextStyle(context),
                  ),
                  WidgetUtils.verticalSpacer(14),
                  WidgetUtils.appTextField(
                      controller: entityViewModel.entityContactNoController,
                      labelText: Labels.contactNumber,
                      context: context,
                      cursorHeight: 12,
                      enabled: true,
                      inputFormatter: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                        LengthLimitingTextInputFormatter(10)
                      ],
                      errorMessage:
                          entityViewModel.entityContactNoError.value.isNotEmpty
                              ? entityViewModel.entityContactNoError.value
                              : null,
                      focusNode: entityViewModel.entityContactNoFocusNode,
                      keyboardType: TextInputType.phone,
                      onChanged: (value) {
                        entityViewModel.EntityContactNo.value = value;
                        entityViewModel.validateMobileNumberField();
                      },
                      floatingLabelStyle: RmiTextStyles.floatingLabelTextStyle(context),
                    prefixIcon: Image.asset(
                        PngImagePath.indianFlagPng
                    ),
                  ),
                  WidgetUtils.verticalSpacer(10),

                  ///Legal Constitution Of Party
                  WidgetUtils.text(
                    title: Labels.legalConstitutionOfTheParty,
                    textStyle: RmiTextStyles.separateLabelStyle(context),
                  ),
                  WidgetUtils.verticalSpacer(5),
                  entityViewModel.isFetchingLegalConstitutionType.value
                      ? WidgetUtils.showLoadingIndicator()
                      : WidgetUtils.rmiDynamicDropdown<
                          LegalConstutionOfPartyModel>(
                          context: context,
                          items: entityViewModel.legalConstitutionOfPartyList,
                          itemBuilder: (legalConstitutionOfParty) =>
                              WidgetUtils.text(
                                  title:
                                      legalConstitutionOfParty.LegalConstName,
                                  textStyle: Theme.of(context)
                                      .textTheme
                                      .headlineMedium
                                      ?.copyWith(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: RmiColors.lightBlackColor)),
                          hint: entityViewModel
                                  .EntityLegalConstitution.value.isNotEmpty
                              ? entityViewModel.EntityLegalConstitution.value
                              : Labels.select,
                          onChanged: (LegalConstutionOfPartyModel? selected) {
                            entityViewModel
                                .setSelectedLegalConstitutionOfParty(selected);
                            entityViewModel.EntityLegalConstitution.value =
                                selected!.LegalConstName;
                            // entityViewModel.validateEntity(entityPanNumber: entityViewModel.EntityPANNumber.value);
                            debugPrint(entityViewModel
                                .selectedLegalConstitutionOfParty
                                .value
                                ?.LegalConstName
                                .toString());
                          },
                          selectedValue: entityViewModel
                              .selectedLegalConstitutionOfParty.value,
                          textStyle: RmiTextStyles.smallTextStyle(context),
                        ),
                  WidgetUtils.verticalSpacer(15),
                  WidgetUtils.appTextField(
                    controller: entityViewModel.entityPANNumberController,
                    textCapitalization: TextCapitalization.characters,
                    labelText: Labels.panNumber,
                    context: context,
                    cursorHeight: 12,
                    enabled: entityViewModel
                        .EntityLegalConstitution.value.isNotEmpty,
                    errorMessage:
                        entityViewModel.entityPANNumberError.value.isNotEmpty
                            ? entityViewModel.entityPANNumberError.value
                            : null,
                    focusNode: entityViewModel.entityPANNumberFocusNode,
                    onChanged: (value) {
                      entityViewModel.EntityPANNumber.value = value;
                      entityViewModel.validatePanNumber();
                      if (value.length > 3) {
                        entityViewModel.validateEntity(entityPanNumber: value);
                      }
                    },
                    floatingLabelStyle: RmiTextStyles.floatingLabelTextStyle(context),
                  ),
                  WidgetUtils.verticalSpacer(10),
                  WidgetUtils.text(
                    title: Labels.dateOfIncorporationOfTheCompany,
                    textStyle: RmiTextStyles.separateLabelStyle(context),
                  ),
                  WidgetUtils.verticalSpacer(5),
                  GestureDetector(
                    onTap: () async {
                      await entityViewModel.showDatePickerToPick(context);
                    },
                    child: WidgetUtils.rectangularContainer(
                        borderRadius: BorderRadius.circular(10),
                        borderColor: RmiColors.borderColor,
                        height: 50,
                        width: Dimensions.screenWidth(context),
                        child: WidgetUtils.rmiRow(children: [
                          Image.asset(PngImagePath.calendar),
                          WidgetUtils.horizontalSpacing(10),
                          WidgetUtils.text(
                            title: entityViewModel
                                    .pickedFormattedDate.value.isNotEmpty
                                ? entityViewModel.pickedFormattedDate.value
                                : Labels.selectDate,
                            textStyle: RmiTextStyles.smallTextStyle(context),
                          ),
                          const Spacer(),
                          Image.asset(PngImagePath.dropdown_arrow),
                        ])),
                  ),
                  WidgetUtils.verticalSpacer(14),
                  WidgetUtils.appTextField(
                    controller:
                        entityViewModel.registeredOfficeAddressController,
                    textCapitalization: TextCapitalization.words,
                    labelText: Labels.registeredOfficeAddress,
                    context: context,
                    cursorHeight: 12,
                    enabled: true,
                    errorMessage: entityViewModel
                            .registeredOfficeAddressError.value.isNotEmpty
                        ? entityViewModel.registeredOfficeAddressError.value
                        : null,
                    focusNode: entityViewModel.registeredOfficeAddressFocusNode,
                    keyboardType: TextInputType.streetAddress,
                    onChanged: (value) {
                      entityViewModel.RegisteredOfficeAddress.value = value;
                      entityViewModel.validateAddress();
                    },
                    inputFormatter:
                        RmiTextInputFormatter.addressInputFormatter(),
                    floatingLabelStyle: RmiTextStyles.floatingLabelTextStyle(context),
                  ),
                  WidgetUtils.verticalSpacer(14),
                  WidgetUtils.appTextField(
                      controller: entityViewModel
                          .registeredOfficeAddressPinCodeController,
                      textCapitalization: TextCapitalization.words,
                      labelText: Labels.registeredOfficeAddressPinCode,
                      context: context,
                      cursorHeight: 12,
                      enabled: true,
                      inputFormatter: [
                        LengthLimitingTextInputFormatter(6),
                        FilteringTextInputFormatter.digitsOnly
                      ],
                      errorMessage: entityViewModel
                              .registeredOfficeAddressPinCodeError
                              .value
                              .isNotEmpty
                          ? entityViewModel
                              .registeredOfficeAddressPinCodeError.value
                          : null,
                      focusNode: entityViewModel
                          .registeredOfficeAddressPinCodeFocusNode,
                      keyboardType: TextInputType.number,
                      onChanged: (value) {
                        entityViewModel.RegisteredOfficeAddressPinCode.value =
                            value;
                        entityViewModel.validatepinCodeField();
                      },floatingLabelStyle: RmiTextStyles.floatingLabelTextStyle(context),),
                  WidgetUtils.verticalSpacer(14),
                  WidgetUtils.rmiRow(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignMent: MainAxisAlignment.start,
                    children: [
                      Checkbox(
                        value: entityViewModel.isCommunicationAddressSame.value,
                        onChanged: (value) {
                          entityViewModel.toggleCommunicationAddress(value);
                        },
                      ),
                      WidgetUtils.text(
                        title: Labels.sameAsRegisteredOfficeAddress,
                        textStyle: RmiTextStyles.floatingLabelTextStyle(context),
                      ),
                    ],
                  ),
                  WidgetUtils.verticalSpacer(14),
                  WidgetUtils.appTextField(
                    controller: entityViewModel.communicationAddressController,
                    textCapitalization: TextCapitalization.words,
                    labelText: Labels.communicationAddress,
                    context: context,
                    cursorHeight: 12,
                    enabled: !entityViewModel.isCommunicationAddressSame.value,
                    // Disable when checked
                    errorMessage: entityViewModel
                            .communicationAddressError.value.isNotEmpty
                        ? entityViewModel.communicationAddressError.value
                        : null,
                    focusNode: entityViewModel.communicationAddressFocusNode,
                    keyboardType: TextInputType.streetAddress,
                    onChanged: (value) {
                      if (!entityViewModel.isCommunicationAddressSame.value) {
                        entityViewModel.CommunicationAddress.value = value;
                        entityViewModel.validateCommunicationAddress();
                      }
                    },
                    inputFormatter:
                        RmiTextInputFormatter.addressInputFormatter(),
                    floatingLabelStyle: RmiTextStyles.floatingLabelTextStyle(context),
                  ),
                  WidgetUtils.verticalSpacer(14),
                  WidgetUtils.appTextField(
                    controller:
                        entityViewModel.communicationAddressPinCodeController,
                    textCapitalization: TextCapitalization.words,
                    labelText: Labels.communicationAddressPinCode,
                    context: context,
                    cursorHeight: 12,
                    enabled: !entityViewModel.isCommunicationAddressSame.value,
                    // Disable when checked
                    errorMessage: entityViewModel
                            .communicationAddressPinCodeError.value.isNotEmpty
                        ? entityViewModel.communicationAddressPinCodeError.value
                        : null,
                    focusNode:
                        entityViewModel.communicationAddressPinCodeFocusNode,
                    keyboardType: TextInputType.number,
                    onChanged: (value) {
                      if (!entityViewModel.isCommunicationAddressSame.value) {
                        entityViewModel.CommunicationAddressPinCode.value =
                            value;
                        entityViewModel.validateCommunicationPinCode();
                      }
                    },
                    inputFormatter: [
                      LengthLimitingTextInputFormatter(6),
                      FilteringTextInputFormatter.digitsOnly
                    ],
                    floatingLabelStyle: RmiTextStyles.floatingLabelTextStyle(context),
                  ),
                  WidgetUtils.verticalSpacer(14),
                  WidgetUtils.customElevatedButton(
                    color: RmiColors.buttonColor,
                    context: context,
                    text: Labels.continueButton,
                    textColor: RmiColors.backgroundWhite,
                    isEnabled: entityViewModel.isDetailsReadyToSubmit(),
                    onPressed: () {
                      if (entityViewModel
                          .entityPANNumberError.value.isNotEmpty) {
                        WidgetUtils.showToast(
                            message: entityViewModel.entityPANNumberError.value
                                .toString());
                      } else {
                        entityViewModel.updateEntityDetails();
                      }
                      /*Get.offNamed(PathName.staticPaymentPage);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: WidgetUtils.text(
                            title: 'Details Saved Successfully!',
                            textStyle: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: RmiColors.backgroundWhite,
                                ),
                          ),
                          backgroundColor: RmiColors.buttonColor,
                          duration: const Duration(seconds: 2),
                        ),
                      );*/
                    },
                  ),
                ]));
          }),
          WidgetUtils.verticalSpacing(10),
        ],
      ),
    );
  }
}
