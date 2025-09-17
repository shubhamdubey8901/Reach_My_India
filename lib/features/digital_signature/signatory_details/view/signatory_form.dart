import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/keys.dart';
import 'package:reachmyindia_repo/features/digital_signature/entity_details/viewmodel/entity_view_model.dart';
import 'package:reachmyindia_repo/features/digital_signature/signatory_details/model/dde_document_type_model/dde_document_type_model.dart';
import 'package:reachmyindia_repo/features/digital_signature/signatory_details/model/legal_constitution_of_party_model/legal_constitution_of_party_model.dart';
import 'package:reachmyindia_repo/features/digital_signature/signatory_details/model/party_types_model/party_types_model.dart';
import 'package:reachmyindia_repo/features/digital_signature/signatory_details/viewmodel/signatory_controller.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/validator.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class SignatoryDetailCard extends StatelessWidget {
  SignatoryDetailCard({super.key});

  SignatoryDetailsViewModel signatoryController =
      Get.put(SignatoryDetailsViewModel());

  EntityViewModel entityViewModel = Get.put(EntityViewModel());

  @override
  Widget build(BuildContext context) {
    return Obx(() => signatoryController.isFetchingPartyType.value
        ? Center(child: WidgetUtils.showLoadingIndicator())
        : WidgetUtils.rmiAnimatedContainer(
            margin: const EdgeInsetsDirectional.only(bottom: 10),
            child: WidgetUtils.rmiColumn(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      WidgetUtils.text(
                        title: Labels.signatoryDetails,
                        textStyle:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: RmiColors.fontGrey,
                                  fontSize: RmiFontSize.bodyMedium,
                                ),
                      ),
                      const Spacer(),
                      WidgetUtils.rmiIconButton(
                        icon: const Icon(Icons.keyboard_arrow_up_rounded),
                        onPressed: () async {
                          signatoryController.showSignatoryForm.value = false;
                        },
                      )
                    ],
                  ),
                  Obx(
                    () => Visibility(
                        visible: signatoryController
                            .showPopulateFromPartyDetailSection.value && (signatoryController.isEntitySelected.value || signatoryController.isEsignRequired.value) ,
                        child: WidgetUtils.rmiRow(
                          children: [
                            WidgetUtils.text(
                              title: Labels.populateFrom,
                              textStyle:
                                  RmiTextStyles.semiBoldTextStyle(context),
                            ),
                            WidgetUtils.horizontalSpacing((Dimensions.screenWidth(context) <= 360 &&
                                Dimensions.screenHeight(context) <= 592)
                                ? 5
                                : 10,),
                            const Spacer(),
                           Obx(()=> WidgetUtils.toggleWidgetsWithoutNoInitialSelection(
                             // restrictedFirstParty: false,
                             // restrictedSecondParty: false,
                             //!firstPartyPopulated
/*                              firstPartyPopulated: ,
                              secondPartyPopulated: signatoryController
                                  .populatedFromSecondParty.value,*/
                               enableFirstPartySwitch: signatoryController
                                   .enableFirstPartySwitch.value,
                               // && (!signatoryController.populatedFromFistParty.value),
                               enableSecondPartySwitch: signatoryController
                                   .enableSecondPartySwitch.value,
                               //&&  (!signatoryController.populatedFromSecondParty.value),
                               width: (Dimensions.screenWidth(context) <= 360 &&
                                   Dimensions.screenHeight(context) <= 592)
                                   ? 160
                                   : 170,
                               onToggleTitle1: () async {
                                 if (!signatoryController
                                     .restrictedFirstPartySwitch.value) {
                                   signatoryController
                                       .enableFirstPartySwitch.value = true;
                                   signatoryController
                                       .enableSecondPartySwitch.value = false;
                                   signatoryController
                                       .fetchedSignatoryTypeForApi.value = "1";
                                   await signatoryController
                                       .updateFirstPartyType();
                                 }
                               },
                               onToggleTitle2: () async {
                                 if (!signatoryController
                                     .restrictedSecondPartySwitch.value) {
                                   signatoryController
                                       .enableSecondPartySwitch.value = true;
                                   signatoryController
                                       .enableFirstPartySwitch.value = false;
                                   signatoryController
                                       .fetchedSignatoryTypeForApi.value = "2";
                                   await signatoryController
                                       .updateSecondPartyType();
                                 }
                               },
                               toggleTitle1: 'First party',
                               toggleTitle2: 'Second party',
                               context: context),),
                            WidgetUtils.horizontalSpacing(7),
                          ],
                        )),
                  ),
                  WidgetUtils.verticalSpacing(7),

                  ///Name
                  WidgetUtils.appTextField(
                    controller: signatoryController.signatoryNameController,
                    textCapitalization: TextCapitalization.words,
                    labelText: Labels.name,
                    labelStyle: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(
                            fontSize: 12,
                            color: RmiColors.fontDarkGrey,
                            fontWeight: FontWeight.w700),
                    context: context,
                    cursorHeight: 12,
                    enabled: true,
                    hintText: Labels.enterSignatoryName,
                    errorMessage:
                        signatoryController.signatoryNameError.value.isNotEmpty
                            ? signatoryController.signatoryNameError.value
                            : null,
                    // focusNode: signatoryController.nameFocusNode,
                    keyboardType: TextInputType.name,
                    onChanged: (value) {
                      signatoryController.signatoryName.value = value;
                      signatoryController.validateNameField();
                    },
                    floatingLabelStyle:
                        RmiTextStyles.floatingLabelTextStyle(context),
                  ),
                  WidgetUtils.verticalSpacer(8),
                  WidgetUtils.rmiRow(children: [
                    Expanded(
                      flex: 3,
                      child:
                          WidgetUtils.rmiDynamicDropdown<DdeDocumentTypeModel>(
                        context: context,
                        items: signatoryController.ddeDocumentTypesList,
                        itemBuilder: (documentType) => WidgetUtils.text(
                            title: documentType.DocumentName,
                            textStyle: Theme.of(context)
                                .textTheme
                                .headlineMedium
                                ?.copyWith(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: RmiColors.lightBlackColor)),
                        hint: signatoryController.idProofTypeHint.value,
                        onChanged: (DdeDocumentTypeModel? selected) {
                          signatoryController.setSelectedDdeDocuments(selected);
                          signatoryController.signatoryIdProofType.value =
                              selected!.DocumentValue.toString();
                          debugPrint(signatoryController
                              .signatoryIdProofType.value
                              .toString());
                          signatoryController.signatoryIdProofController.text =
                              '';
                          // signatoryController
                          //     .signatoryIdProofNumberError.value = '';
                          signatoryController.validateidProofNumberField();
                        },
                        selectedValue:
                            signatoryController.selectedDdeDocumentType.value,
                      ),
                    ),
                    WidgetUtils.horizontalSpacer(10),
                    Expanded(
                      flex: 3,
                      child: WidgetUtils.appTextField(
                        // focusNode: signatoryController.idProofFocusNode,
                        context: context,
                        enabled: signatoryController
                            .signatoryIdProofType.value.isNotEmpty,
                        controller:
                            signatoryController.signatoryIdProofController,
                        onChanged: (value) {
                          signatoryController.signatoryIDProofValue.value =
                              value.toString().toUpperCase();
                          signatoryController.validateidProofNumberField();
                        },
                        hintText: Labels.enterIDProof,
                        textCapitalization: TextCapitalization.characters,
                        hintStyle: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(
                                color: RmiColors.fontDarkGrey,
                                fontSize: 12,
                                fontWeight: FontWeight.w400),
                        labelText: Labels.idProofNumber,
                        labelStyle: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(
                                fontSize: 12,
                                color: RmiColors.fontDarkGrey,
                                fontWeight: FontWeight.w700),
                        errorMessage: signatoryController
                                .signatoryIdProofNumberError.value.isNotEmpty
                            ? signatoryController
                                .signatoryIdProofNumberError.value
                            : null,
                        errorFontSize: 11,
                        floatingLabelStyle:
                            RmiTextStyles.floatingLabelTextStyle(context),
                      ),
                    ),
                  ]),
                  WidgetUtils.verticalSpacer(10),
                  WidgetUtils.appTextField(
                    context: context,
                    controller: signatoryController.signatoryEmailController,
                    // focusNode: signatoryController.emailFocusNode,
                    cursorHeight: 12,
                    enabled: true,
                    errorMessage:
                        signatoryController.signatoryEmailError.value.isNotEmpty
                            ? signatoryController.signatoryEmailError.value
                            : null,
                    keyboardType: TextInputType.emailAddress,
                    textCapitalization: TextCapitalization.none,
                    labelText: Labels.email,
                    labelStyle: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(
                            fontSize: 12,
                            color: RmiColors.fontDarkGrey,
                            fontWeight: FontWeight.w700),
                    hintText: Labels.enterSignatoryEmail,
                    onChanged: (value) {
                      signatoryController.signatoryEmailId.value = value;
                      signatoryController.validateEmail();
                    },
                    floatingLabelStyle:
                        RmiTextStyles.floatingLabelTextStyle(context),
                  ),
                  WidgetUtils.verticalSpacer(15),
                  WidgetUtils.appTextField(
                    context: context,
                    controller:
                        signatoryController.signatoryMobileNumberController,
                    // focusNode: signatoryController.mobileNumberFocusNode,
                    inputFormatter: [
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                      LengthLimitingTextInputFormatter(10)
                    ],
                    cursorHeight: 12,
                    enabled: true,
                    hintText: Labels.enterSignatoryMobileNumber,
                    errorMessage: signatoryController
                            .signatoryMobileNumberError.value.isNotEmpty
                        ? signatoryController.signatoryMobileNumberError.value
                        : null,
                    keyboardType: TextInputType.phone,
                    labelText: Labels.mobNumber,
                    labelStyle: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(
                            fontSize: 12,
                            color: RmiColors.fontDarkGrey,
                            fontWeight: FontWeight.w700),
                    onChanged: (value) {
                      signatoryController.signatoryMobileNo.value = value;
                      signatoryController.validatemobileNumberField();
                    },
                    floatingLabelStyle:
                        RmiTextStyles.floatingLabelTextStyle(context),
                    prefixIcon: Image.asset(
                        PngImagePath.indianFlagPng
                    ),
                  ),
                  WidgetUtils.verticalSpacer(15),
                  WidgetUtils.appTextField(
                    context: context,
                    controller:
                        signatoryController.signatoryRelationshipController
                          ..text = Labels.customer,
                    // Set the static value
                    enabled: false,
                    // Disable the field to prevent user input
                    labelText: Labels.relationshipType,
                    onChanged: (value) {},
                    labelStyle: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(
                            fontSize: 12,
                            color: RmiColors.fontDarkGrey,
                            fontWeight: FontWeight.w700),
                    floatingLabelStyle:
                        RmiTextStyles.floatingLabelTextStyle(context),
                  ),
                  WidgetUtils.verticalSpacer(15),
                  WidgetUtils.text(
                    title: Labels.dobOrDateOfIncorporation,
                    textStyle: RmiTextStyles.semiBoldTextStyle(context),
                  ),
                  WidgetUtils.verticalSpacer(10),
                  GestureDetector(
                    onTap: () async {
                      WidgetUtils.closeKeyboard(context: context);
                      await signatoryController.showDatePickerToPick(context);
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
                              title: signatoryController
                                      .pickedFormattedDate.value.isNotEmpty
                                  ? signatoryController
                                      .pickedFormattedDate.value
                                  : Labels.selectDate,
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .headlineMedium
                                  ?.copyWith(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600)),
                          const Spacer(),
                          Image.asset(PngImagePath.dropdown_arrow),
                        ])),
                  ),
                  WidgetUtils.verticalSpacer(15),
                  WidgetUtils.text(
                    title: Labels.partyType,
                    textStyle: RmiTextStyles.semiBoldTextStyle(context),
                  ),
                  WidgetUtils.verticalSpacer(5),
                  WidgetUtils.rmiDynamicDropdown<PartyTypesModel>(
                    context: context,
                    items: signatoryController.fetchedPartyTypes,
                    itemBuilder: (partyType) => WidgetUtils.text(
                        title: partyType.PartyName,
                        textStyle: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            )),
                    hint: Labels.select,
                    onChanged: (PartyTypesModel? selected) {
                      signatoryController.setSelectedParty(selected);
                      signatoryController.signatoryPartyType.value =
                          selected!.PartyName.toString();
                      debugPrint(signatoryController
                          .selectedPartyType.value?.PartyName
                          .toString());
                    },
                    selectedValue: signatoryController.selectedPartyType.value,
                  ),
                  WidgetUtils.verticalSpacer(10),

                  ///Legal Constitution Of Party
                  WidgetUtils.verticalSpacer(5),
                  WidgetUtils.text(
                    title: Labels.legalConstitutionOfTheParty,
                    textStyle: RmiTextStyles.semiBoldTextStyle(context),
                  ),
                  WidgetUtils.verticalSpacer(5),
                  signatoryController.isFetchingLegalConstitutionType.value
                      ? WidgetUtils.showLoadingIndicator()
                      : WidgetUtils.rmiDynamicDropdown<
                          LegalConstutionOfPartyModel>(
                          context: context,
                          items:
                              signatoryController.legalConstitutionOfPartyList,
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
                          hint: 'Select',
                          onChanged: (LegalConstutionOfPartyModel? selected) {
                            signatoryController
                                .setSelectedLegalConstitutionOfParty(selected);
                            debugPrint(signatoryController
                                .selectedLegalConstitutionOfParty
                                .value
                                ?.LegalConstName
                                .toString());
                          },
                          selectedValue: signatoryController
                              .selectedLegalConstitutionOfParty.value,
                        ),
                  WidgetUtils.verticalSpacer(15),

                  ///Permanent/Registered Address of the party
                  WidgetUtils.appTextField(
                    controller:
                        signatoryController.signatoryPermAddressController,
                    textCapitalization: TextCapitalization.words,
                    labelText: Labels.permanentRegisteredAddressOfTheParty,
                    labelStyle: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(
                            fontSize: 12,
                            color: RmiColors.fontDarkGrey,
                            fontWeight: FontWeight.w700),
                    context: context,
                    maxLines: 3,
                    cursorHeight: 12,
                    enabled: true,
                    hintText: Labels.enterSignatoryPermanentAddress,
                    errorMessage:
                        signatoryController.permAddressError.value.isNotEmpty
                            ? signatoryController.permAddressError.value
                            : null,
                    keyboardType: TextInputType.name,
                    inputFormatter:
                        RmiTextInputFormatter.addressInputFormatter(),
                    onChanged: (value) {
                      signatoryController.permAddress.value = value;
                      signatoryController.validateAddress();
                    },
                    floatingLabelStyle:
                        RmiTextStyles.floatingLabelTextStyle(context),
                  ),
                  WidgetUtils.verticalSpacer(15),

                  ///Permanent/Registered Address Pincode
                  WidgetUtils.appTextField(
                    controller:
                        signatoryController.signatoryPermPincodeController,
                    labelText: Labels.permanentRegisteredPincode,
                    context: context,
                    cursorHeight: 12,
                    labelStyle: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(
                            fontSize: 12,
                            color: RmiColors.fontDarkGrey,
                            fontWeight: FontWeight.w700),
                    enabled: true,
                    hintText: Labels.enterParticipantPermanentAddressPincode,
                    errorMessage:
                        signatoryController.permPincodeError.value.isNotEmpty
                            ? signatoryController.permPincodeError.value
                            : null,
                    // focusNode: signatoryController.signatoryPermPincodeFocusNode,
                    keyboardType: TextInputType.phone,
                    inputFormatter: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(6)
                    ],
                    onChanged: (value) {
                      signatoryController.permPincode.value = value;
                      signatoryController.validatePermPinCode();
                    },
                    floatingLabelStyle:
                        RmiTextStyles.floatingLabelTextStyle(context),
                  ),
                  WidgetUtils.verticalSpacer(15),

                  ///KYC Identification Number
                  WidgetUtils.appTextField(
                    controller: signatoryController
                        .signatoryKycIdentificationNoController,
                    labelText: Labels.kYCIdentificationNumber,
                    labelStyle: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(
                            fontSize: 12,
                            color: RmiColors.fontDarkGrey,
                            fontWeight: FontWeight.w700),
                    context: context,
                    inputFormatter: [LengthLimitingTextInputFormatter(14)],
                    cursorHeight: 12,
                    enabled: true,
                    hintText: Labels.enterParticipantKYCIdentificationNumber,
                    errorMessage: signatoryController
                            .kycIdentificationNoError.value.isNotEmpty
                        ? signatoryController.kycIdentificationNoError.value
                        : null,
                    // focusNode: signatoryController.signatoryKycIdentificationNoFocusNode,
                    keyboardType: TextInputType.phone,
                    onChanged: (value) {
                      signatoryController.kycIdentificationNo.value = value;
                      signatoryController.validateKycIdentificationNo();
                    },
                    floatingLabelStyle:
                        RmiTextStyles.floatingLabelTextStyle(context),
                  ),
                  WidgetUtils.verticalSpacer(15),

                  ///CIN OF ENTITY
                  Visibility(
                    visible: signatoryController.isEntitySelected.value,
                    child: WidgetUtils.rmiColumn(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ///CIN of the Entity
                        WidgetUtils.appTextField(
                          controller: signatoryController
                              .signatoryCINOfEntityController,
                          textCapitalization: TextCapitalization.characters,
                          labelText: Labels.cINOfTheEntity,
                          labelStyle: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(
                                  fontSize: 12,
                                  color: RmiColors.fontDarkGrey,
                                  fontWeight: FontWeight.w700),
                          inputFormatter: [
                            LengthLimitingTextInputFormatter(30)
                          ],
                          context: context,
                          cursorHeight: 12,
                          enabled: true,
                          errorMessage: signatoryController
                                  .cINOfEntityNoError.value.isNotEmpty
                              ? signatoryController.cINOfEntityNoError.value
                              : null,
                          // focusNode: signatoryController.signatoryCINOfEntityNoFocusNode,
                          keyboardType: TextInputType.name,
                          onChanged: (value) {
                            signatoryController.cinOfEntityNo.value = value;
                            signatoryController.validateCINOfTheEntityNo();
                          },
                          floatingLabelStyle:
                              RmiTextStyles.floatingLabelTextStyle(context),
                        ),
                        WidgetUtils.verticalSpacer(15),
                      ],
                    ),
                  ),
                  WidgetUtils.verticalSpacer(10),
                  WidgetUtils.text(
                    title: Labels.gender,
                    textStyle: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(
                            color: RmiColors.fontDarkGrey,
                            fontSize: 12,
                            fontWeight: FontWeight.w600),
                  ),
                  WidgetUtils.verticalSpacer(8),
                  WidgetUtils.toggleWidget(
                      toggleTitle1: Labels.male,
                      onToggleTitle1: () {
                        signatoryController.signatoryGender.value = Labels.male;
                      },
                      onToggleTitle2: () {
                        signatoryController.signatoryGender.value =
                            Labels.female;
                      },
                      toggledSecond:
                          signatoryController.signatoryGender.value ==
                              Labels.female,
                      toggleTitle2: Labels.female,
                      context: context),
                  WidgetUtils.verticalSpacer(20),
                  WidgetUtils.gradientAppButton(
                    width: Dimensions.screenWidth(context),
                    buttonLabelStyle: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(fontSize: 13, color: RmiColors.whiteColor),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    context: context,
                    buttonLabel: Labels.addSignatoryDetails,
                    // enabled: signatoryController.isDetailsReadyToSubmit(),
                    enabled: signatoryController.signatoryEmailError.value ==
                            'Email is required' ||
                        signatoryController.isDetailsReadyToSubmit(),
                    isLoading: signatoryController.isSavingSignatory.value,
                    onPressed: () async {
                      signatoryController.saveDetails().then((success) {
                        if (signatoryController
                            .isSavingSignatorySuccess.value) {
                          print('Refreshed');
                          entityViewModel.onInit();
                        }
                      });
                    },
                  )
                ])));
  }
}
