import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/features/digital_signature/party_details/viewmodel/party_details_controller.dart';
import 'package:reachmyindia_repo/features/digital_signature/signatory_details/viewmodel/signatory_controller.dart';
import 'package:reachmyindia_repo/features/digital_signature/tabbars/viewmodels/tabbar_viewmodel.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';
import 'signatory_form.dart';

class SignatoryDetails extends StatelessWidget {
  SignatoryDetails({super.key});

  final TabbarViewmodel tabbarViewmodel = Get.put(TabbarViewmodel());

  // PartyDetailsController partyDetailsController = Get.find<PartyDetailsController>();

  final SignatoryDetailsViewModel signatoryController =
      Get.put(SignatoryDetailsViewModel());

  // Get.find<SignatoryController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() => WidgetUtils.rmiScaffold(
          bgColor: RmiColors.backgroundColor,
          body: Padding(
            padding: const EdgeInsets.all(20.0),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: RefreshIndicator(
                triggerMode: RefreshIndicatorTriggerMode.anywhere,
                onRefresh: () async {
                  await signatoryController.fetchedAddedSignatories();
                },
                child: WidgetUtils.rmiColumn(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ///Banner
                    WidgetUtils.rmiContainer(
                      color: RmiColors.backgroundYellow,
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(
                          vertical: 15, horizontal: 15),
                      child: WidgetUtils.text(
                          title: signatoryController
                              .minimumSignatoryRequired.value,
                          textStyle: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(
                                  color: RmiColors.fontDarkGrey,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13)),
                    ),
                    WidgetUtils.verticalSpacer(10),
                    Obx(() => signatoryController
                            .fetchedAddedSignatories.isNotEmpty
                        ? ListView.builder(
                            padding: EdgeInsets.zero,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: signatoryController
                                .fetchedAddedSignatories.length,
                            itemBuilder: (context, index) {
                              var fetchedData = signatoryController
                                  .fetchedAddedSignatories[index];
                              var signatoryIndex =
                                  int.parse(fetchedData.SignatoryType);
                              print('signatoryIndex:$signatoryIndex');
                              //Added by Shubham
                              final isMale = fetchedData.SignatoryGender == 'M';
                              return Obx(() => WidgetUtils.rmiAnimatedContainer(
                                    margin: const EdgeInsets.only(bottom: 10),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Visibility(
                                          visible: (signatoryController
                                                  .loadingIndex.value !=
                                              index),
                                          child: (signatoryController
                                                      .isEntitySelected.value ||
                                                  signatoryController
                                                      .isEsignRequired.value)
                                              ? WidgetUtils.text(
                                                  title: (signatoryIndex < 3
                                                      ? signatoryController
                                                          .getSignatoryLabel(
                                                              signatoryIndex > 0
                                                                  ? signatoryIndex -
                                                                      1
                                                                  : 0)
                                                      : "Additional Signatory"),

                                                  ///Earlier implementation
                                                  /*   (signatoryController
                                                        .isEntitySelected
                                                        .value ||
                                                    signatoryController
                                                        .isEsignRequired.value)
                                                ? (signatoryIndex < 3
                                                    ? signatoryController
                                                        .getSignatoryLabel(
                                                            signatoryIndex > 0
                                                                ? signatoryIndex -
                                                                    1
                                                                : 0)
                                                    : "Additional Signatory")
                                                : signatoryController
                                                    .getSignatoryLabel(index),*/
                                                  textStyle: Theme.of(context)
                                                      .textTheme
                                                      .titleMedium
                                                      ?.copyWith(
                                                          color: RmiColors
                                                              .fontGrey,
                                                          fontSize: RmiFontSize
                                                              .fontSizeCommon,
                                                          fontWeight:
                                                              FontWeight.w600),
                                                )
                                              : const SizedBox.shrink(),
                                        ),
                                        WidgetUtils.rmiRow(
                                            mainAxisAlignMent:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              WidgetUtils.svgAssetImage(
                                                  imagePath:
                                                      SvgImagePath.checkCircle,
                                                  height: 25,
                                                  width: 25),
                                              WidgetUtils.horizontalSpacer(
                                                  10.0),
                                              WidgetUtils.rmiColumn(children: [
                                                Visibility(
                                                  visible: (signatoryController
                                                          .loadingIndex.value ==
                                                      index),
                                                  child: WidgetUtils.text(
                                                    title: (signatoryController
                                                                .isEntitySelected
                                                                .value ||
                                                            signatoryController
                                                                .isEsignRequired
                                                                .value)
                                                        ? (signatoryIndex < 3
                                                            ? signatoryController
                                                                .getSignatoryLabel(
                                                                    signatoryIndex >
                                                                            0
                                                                        ? signatoryIndex -
                                                                            1
                                                                        : 0)
                                                            : "Additional Signatory")
                                                        : ''
                                                    /*   (index < 2
                                                            ? signatoryController
                                                                .getSignatoryLabel(
                                                                    index)
                                                            : "Additional Signatory")*/
                                                    ,
                                                    textStyle: Theme.of(context)
                                                        .textTheme
                                                        .titleMedium
                                                        ?.copyWith(
                                                            color: RmiColors
                                                                .fontGrey,
                                                            fontSize: RmiFontSize
                                                                .fontSizeCommon,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w600),
                                                  ),
                                                ),
                                                Visibility(
                                                  visible: (signatoryController
                                                          .loadingIndex.value !=
                                                      index),
                                                  child: WidgetUtils.text(
                                                    title:
                                                        fetchedData.PartyName,
                                                    textStyle: Theme.of(context)
                                                        .textTheme
                                                        .titleMedium
                                                        ?.copyWith(
                                                            color: RmiColors
                                                                .fontGrey,
                                                            fontSize: RmiFontSize
                                                                .fontSizeCommon,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w600),
                                                  ),
                                                ),
                                              ]),
                                              const Spacer(),
                                              signatoryController.loadingIndex
                                                              .value ==
                                                          index &&
                                                      signatoryController
                                                          .isDeletingParticipantId
                                                          .value
                                                  ? WidgetUtils
                                                      .showLoadingIndicator()
                                                  : Visibility(
                                                      visible:
                                                          !signatoryController
                                                              .showSignatoryForm
                                                              .value,
                                                      child: WidgetUtils
                                                          .rmiIconButton(
                                                        icon: SvgPicture.asset(
                                                          SvgImagePath.delete,
                                                        ),
                                                        onPressed: () {
                                                          signatoryController
                                                              .showSignatoryForm
                                                              .value = false;
                                                          signatoryController
                                                              .setLoadingIndex(
                                                                  index);
                                                          signatoryController.deleteParticipantDetailsByParticipantId(
                                                              participantId:
                                                                  signatoryController
                                                                      .fetchedAddedSignatories[
                                                                          index]
                                                                      .ParticipantID);
                                                        },
                                                      ),
                                                    ),
                                              signatoryController
                                                          .loadingIndex.value ==
                                                      index
                                                  ? WidgetUtils.rmiIconButton(
                                                      icon: const Icon(Icons
                                                          .keyboard_arrow_up_rounded),
                                                      onPressed: () async {
                                                        signatoryController
                                                            .setLoadingIndex(
                                                                null);
                                                      },
                                                    )
                                                  : WidgetUtils.rmiIconButton(
                                                      icon: SvgPicture.asset(
                                                          SvgImagePath
                                                              .arrowCircle),
                                                      onPressed: () async {
                                                        signatoryController
                                                            .setLoadingIndex(
                                                                index);
                                                      },
                                                    ),
                                            ]),
                                        Visibility(
                                            visible: signatoryController
                                                        .loadingIndex.value ==
                                                    index &&
                                                signatoryController
                                                        .isDeletingParticipantId
                                                        .value !=
                                                    true,
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                WidgetUtils.verticalSpacer(8),
                                                WidgetUtils.appTextField(
                                                  //controller: signatoryController.signatoryNameController,
                                                  textCapitalization:
                                                      TextCapitalization.words,
                                                  labelText: Labels.name,
                                                  hintText:
                                                      fetchedData.PartyName,
                                                  context: context,
                                                  cursorHeight: 12,
                                                  enabled: false,
                                                  hintStyle: Theme.of(context)
                                                      .textTheme
                                                      .titleMedium
                                                      ?.copyWith(
                                                          color: RmiColors
                                                              .darkGreyColor,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 14),
                                                  keyboardType:
                                                      TextInputType.name,
                                                  onChanged: (value) {},
                                                ),
                                                WidgetUtils.verticalSpacer(8),
                                                WidgetUtils.rmiRow(children: [
                                                  Expanded(
                                                    flex: 3,
                                                    child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          WidgetUtils.text(
                                                            title:
                                                                Labels.idProof,
                                                            textStyle: Theme.of(
                                                                    context)
                                                                .textTheme
                                                                .headlineMedium
                                                                ?.copyWith(
                                                                  color: RmiColors
                                                                      .fontDarkGrey,
                                                                  fontSize: 13,
                                                                ),
                                                          ),
                                                          WidgetUtils
                                                              .verticalSpacer(
                                                                  8),
                                                          helperContainer(
                                                            context: context,
                                                            child: WidgetUtils
                                                                .text(
                                                              title: fetchedData
                                                                          .OfficialValidDocType ==
                                                                      'panno'
                                                                  ? Labels
                                                                      .panCard
                                                                  : fetchedData
                                                                              .OfficialValidDocType ==
                                                                          'driving license'
                                                                      ? Labels
                                                                          .drivingLicense
                                                                      : Labels
                                                                          .others,
                                                              textStyle: Theme.of(
                                                                      context)
                                                                  .textTheme
                                                                  .headlineMedium
                                                                  ?.copyWith(
                                                                    color: RmiColors
                                                                        .fontDarkGrey,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    fontSize:
                                                                        13,
                                                                  ),
                                                            ),
                                                          ),
                                                        ]),
                                                  ),
                                                  WidgetUtils.horizontalSpacer(
                                                      10),
                                                  Expanded(
                                                      flex: 3,
                                                      child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            WidgetUtils.text(
                                                              title: Labels
                                                                  .idProofNumber,
                                                              textStyle: Theme.of(
                                                                      context)
                                                                  .textTheme
                                                                  .headlineMedium
                                                                  ?.copyWith(
                                                                    color: RmiColors
                                                                        .fontDarkGrey,
                                                                    fontSize:
                                                                        13,
                                                                  ),
                                                            ),
                                                            WidgetUtils
                                                                .verticalSpacer(
                                                                    8),
                                                            helperContainer(
                                                              context: context,
                                                              child: WidgetUtils
                                                                  .text(
                                                                title: fetchedData
                                                                    .OfficialValidDocIDValue,
                                                                textStyle: Theme.of(
                                                                        context)
                                                                    .textTheme
                                                                    .headlineMedium
                                                                    ?.copyWith(
                                                                      color: RmiColors
                                                                          .fontDarkGrey,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                      fontSize:
                                                                          13,
                                                                    ),
                                                              ),
                                                            ),
                                                          ])),
                                                ]),
                                                WidgetUtils.verticalSpacer(15),
                                                WidgetUtils.appTextField(
                                                  context: context,
                                                  cursorHeight: 12,
                                                  enabled: true,
                                                  hintStyle: Theme.of(context)
                                                      .textTheme
                                                      .titleMedium
                                                      ?.copyWith(
                                                          color: RmiColors
                                                              .darkGreyColor,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 14),
                                                  keyboardType: TextInputType
                                                      .emailAddress,
                                                  labelText: Labels.email,
                                                  onChanged: (value) {},
                                                  hintText: fetchedData
                                                          .PartyPrimaryEmailId
                                                      .toLowerCase(),
                                                ),
                                                WidgetUtils.verticalSpacer(15),
                                                WidgetUtils.appTextField(
                                                    context: context,
                                                    cursorHeight: 12,
                                                    enabled: false,
                                                    keyboardType:
                                                        TextInputType.phone,
                                                    labelText:
                                                        Labels.mobileNumber,
                                                    hintStyle: Theme.of(context)
                                                        .textTheme
                                                        .titleMedium
                                                        ?.copyWith(
                                                            color: RmiColors
                                                                .darkGreyColor,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 14),
                                                    onChanged: (value) {},
                                                    hintText: fetchedData
                                                        .PartyPrimaryMobileNo),
                                                WidgetUtils.verticalSpacer(15),
                                                WidgetUtils.appTextField(
                                                    context: context,
                                                    hintStyle: Theme.of(context)
                                                        .textTheme
                                                        .titleMedium
                                                        ?.copyWith(
                                                            color: RmiColors
                                                                .darkGreyColor,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 14),
                                                    controller: signatoryController
                                                        .signatoryRelationshipController
                                                      ..text = Labels.customer,
                                                    // Set the constant value for now can change later
                                                    enabled: false,
                                                    labelText:
                                                        Labels.relationshipType,
                                                    onChanged: (value) {},
                                                    labelStyle:
                                                        Theme.of(context)
                                                            .textTheme
                                                            .titleMedium
                                                            ?.copyWith(
                                                                fontSize: 12)),
                                                WidgetUtils.verticalSpacer(15),
                                                WidgetUtils.text(
                                                  title: Labels
                                                      .dobOrDateOfIncorporation,
                                                  textStyle: Theme.of(context)
                                                      .textTheme
                                                      .headlineMedium
                                                      ?.copyWith(
                                                        color: RmiColors
                                                            .fontDarkGrey,
                                                        fontSize: 13,
                                                      ),
                                                ),
                                                WidgetUtils.verticalSpacer(10),
                                                GestureDetector(
                                                  onTap: () async {
                                                    //await signatoryController.showDatePickerToPick(context);
                                                  },
                                                  child: WidgetUtils
                                                      .rectangularContainer(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                          borderColor: RmiColors
                                                              .borderColor,
                                                          height: 50,
                                                          width: Dimensions
                                                              .screenWidth(
                                                                  context),
                                                          child: WidgetUtils
                                                              .rmiRow(
                                                                  children: [
                                                                Image.asset(
                                                                    PngImagePath
                                                                        .calendar),
                                                                WidgetUtils
                                                                    .horizontalSpacing(
                                                                        10),
                                                                WidgetUtils
                                                                    .text(
                                                                  title: fetchedData
                                                                      .SignatoryDOB,
                                                                  textStyle: Theme.of(
                                                                          context)
                                                                      .textTheme
                                                                      .titleSmall
                                                                      ?.copyWith(
                                                                          fontSize:
                                                                              13,
                                                                          fontWeight:
                                                                              FontWeight.w600),
                                                                ),
                                                                const Spacer(),
                                                              ])),
                                                ),
                                                WidgetUtils.verticalSpacer(15),
                                                WidgetUtils.text(
                                                  title: Labels.partyType,
                                                  textStyle: Theme.of(context)
                                                      .textTheme
                                                      .headlineMedium
                                                      ?.copyWith(
                                                        color: RmiColors
                                                            .fontDarkGrey,
                                                        fontSize: 13,
                                                      ),
                                                ),
                                                WidgetUtils.verticalSpacer(8),
                                                helperContainer(
                                                  context: context,
                                                  child: WidgetUtils.text(
                                                    title:
                                                        fetchedData.PartyType,
                                                    textStyle: Theme.of(context)
                                                        .textTheme
                                                        .headlineMedium
                                                        ?.copyWith(
                                                          color: RmiColors
                                                              .fontDarkGrey,
                                                          fontSize: 13,
                                                        ),
                                                  ),
                                                ),
                                                WidgetUtils.verticalSpacer(10),

                                                ///Legal Constitution Of Party
                                                WidgetUtils.verticalSpacer(5),
                                                WidgetUtils.text(
                                                  title: Labels
                                                      .legalConstitutionOfTheParty,
                                                  textStyle: Theme.of(context)
                                                      .textTheme
                                                      .headlineMedium
                                                      ?.copyWith(
                                                        color: RmiColors
                                                            .fontDarkGrey,
                                                        fontSize: 13,
                                                      ),
                                                ),
                                                WidgetUtils.verticalSpacer(10),
                                                helperContainer(
                                                  context: context,
                                                  child: WidgetUtils.text(
                                                    title: fetchedData
                                                        .PartyLegalConstitution,
                                                    textStyle: Theme.of(context)
                                                        .textTheme
                                                        .headlineMedium
                                                        ?.copyWith(
                                                          color: RmiColors
                                                              .fontDarkGrey,
                                                          fontSize: 13,
                                                        ),
                                                  ),
                                                ),
                                                WidgetUtils.verticalSpacer(15),

                                                ///KYC Identification Number
                                                WidgetUtils.appTextField(
                                                    labelText: Labels
                                                        .kYCIdentificationNumber,
                                                    context: context,
                                                    hintText: fetchedData.CKYC,
                                                    onChanged: (value) {},
                                                    cursorHeight: 12,
                                                    enabled: false,
                                                    hintStyle: Theme.of(context)
                                                        .textTheme
                                                        .titleSmall
                                                        ?.copyWith(
                                                            color: RmiColors
                                                                .darkGreyColor)),
                                                WidgetUtils.verticalSpacer(15),

                                                ///Permanent/Registered Address of the party
                                                WidgetUtils.appTextField(
                                                    textCapitalization:
                                                        TextCapitalization
                                                            .words,
                                                    labelText: Labels
                                                        .permanentRegisteredAddressOfTheParty,
                                                    context: context,
                                                    maxLines: 3,
                                                    cursorHeight: 12,
                                                    enabled: false,
                                                    keyboardType:
                                                        TextInputType.name,
                                                    onChanged: (value) {},
                                                    hintText: fetchedData
                                                        .PartyPermAddress,
                                                    hintStyle: Theme.of(context)
                                                        .textTheme
                                                        .titleSmall
                                                        ?.copyWith(
                                                            color: RmiColors
                                                                .darkGreyColor)),
                                                WidgetUtils.verticalSpacer(10),

                                                ///Permanent/Registered Address Pincode
                                                WidgetUtils.appTextField(
                                                    labelText: Labels
                                                        .permanentRegisteredPincode,
                                                    context: context,
                                                    cursorHeight: 12,
                                                    enabled: false,
                                                    keyboardType:
                                                        TextInputType.phone,
                                                    onChanged: (value) {},
                                                    hintText: fetchedData
                                                        .PartyPermPincode,
                                                    hintStyle: Theme.of(context)
                                                        .textTheme
                                                        .titleSmall
                                                        ?.copyWith(
                                                            color: RmiColors
                                                                .darkGreyColor)),

                                                ///If entity selected
                                                Visibility(
                                                  visible: signatoryController
                                                      .isEntitySelected.value,
                                                  child: WidgetUtils.rmiColumn(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      WidgetUtils
                                                          .verticalSpacer(15),

                                                      ///CIN of the Entity
                                                      WidgetUtils.appTextField(
                                                          textCapitalization:
                                                              TextCapitalization
                                                                  .characters,
                                                          labelText: Labels
                                                              .cINOfTheEntity,
                                                          context: context,
                                                          cursorHeight: 12,
                                                          enabled: false,
                                                          keyboardType:
                                                              TextInputType
                                                                  .name,
                                                          onChanged: (value) {},
                                                          hintText: fetchedData
                                                              .PartyCIN,
                                                          hintStyle: Theme.of(
                                                                  context)
                                                              .textTheme
                                                              .titleSmall
                                                              ?.copyWith(
                                                                  color: RmiColors
                                                                      .darkGreyColor)),
                                                    ],
                                                  ),
                                                ),
                                                WidgetUtils.verticalSpacer(10),
                                                WidgetUtils.text(
                                                  title: Labels.gender,
                                                  textStyle: Theme.of(context)
                                                      .textTheme
                                                      .titleSmall
                                                      ?.copyWith(
                                                          color: RmiColors
                                                              .fontDarkGrey,
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.w600),
                                                ),
                                                WidgetUtils.verticalSpacer(8),
                                                /*WidgetUtils.toggleWidget(
                                                    toggleTitle1: fetchedData
                                                                .SignatoryGender ==
                                                            'M'
                                                        ? Labels.male
                                                        : Labels.female,
                                                    onToggleTitle1: () {},
                                                    onToggleTitle2: () {},
                                                    toggledSecond:
                                                        signatoryController
                                                                .signatoryGender
                                                                .value ==
                                                            Labels.female,
                                                    toggleTitle2: fetchedData
                                                                .SignatoryGender ==
                                                            'M'
                                                        ? Labels.female
                                                        : Labels.male,
                                                    context: context),*/
                                                //Modified by Shubham
                                                WidgetUtils.toggleWidget(
                                                  toggleTitle1: Labels.male,
                                                  toggleTitle2: Labels.female,
                                                  toggledSecond: !isMale,
                                                  onToggleTitle1: () {
                                                    signatoryController
                                                        .signatoryGender
                                                        .value = Labels.male;
                                                  },
                                                  onToggleTitle2: () {
                                                    signatoryController
                                                        .signatoryGender
                                                        .value = Labels.female;
                                                  },
                                                  context: context,
                                                ),
                                                WidgetUtils.verticalSpacer(20),
                                              ],
                                            ))
                                      ],
                                    ),
                                  ));
                            })
                        : const SizedBox.shrink()),
                    Visibility(
                        visible: signatoryController.showSignatoryForm.value,
                        child: SignatoryDetailCard()),
                    Obx(
                      () => Visibility(
                        visible: !signatoryController.showSignatoryForm.value ||
                            !(signatoryController
                                    .fetchedAddedSignatories.length ==
                                8),
                        child: GestureDetector(
                          onTap: () async {
                            if (!signatoryController
                                .isFetchingSignatories.value) {
                              await signatoryController
                                  .updateMinimumSignatoryRequired();
                              signatoryController.showSignatoryForm.value =
                                  true;
                              if (signatoryController
                                  .fetchedAddedSignatories.isNotEmpty) {
                                await signatoryController
                                    .callFetchAddedSignatoriesApi(
                                        isAddMorePressed: true);
                              } else {
                                await signatoryController
                                    .callFetchAddedSignatoriesApi(
                                        isAddMorePressed: false);
                              }
                            }
                          },
                          child: WidgetUtils.rmiAnimatedContainer(
                            padding: const EdgeInsets.all(12),
                            context: context,
                            child: Row(
                              children: [
                                WidgetUtils.horizontalSpacing(5),
                                WidgetUtils.text(
                                    title: signatoryController
                                            .fetchedAddedSignatories.isNotEmpty
                                        ? Labels.addMore
                                        : Labels.addSignatory,
                                    textStyle: Theme.of(context)
                                        .textTheme
                                        .titleSmall
                                        ?.copyWith(
                                            color: RmiColors.darkGreyColor,
                                            fontSize: 13)),
                                const Spacer(),
                                (signatoryController
                                            .isFetchingSignatories.value ||
                                        signatoryController
                                            .isFetchingDdeDocuments.value ||
                                        signatoryController
                                            .isFetchingPartyType.value ||
                                        signatoryController
                                            .isFetchingLegalConstitutionType
                                            .value)
                                    ? WidgetUtils.showLoadingIndicator()
                                    : const Icon(
                                        Icons.add,
                                        size: 25,
                                        color: RmiColors.darkGreyColor,
                                      )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    WidgetUtils.verticalSpacing(10),
                    Visibility(
                      visible: !signatoryController.showSignatoryForm.value,
                      child: WidgetUtils.gradientAppButton(
                        width: Dimensions.screenWidth(context),
                        buttonLabelStyle: Theme.of(context)
                            .textTheme
                            .titleSmall
                            ?.copyWith(
                                fontSize: 13, color: RmiColors.whiteColor),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        context: context,
                        buttonLabel: Labels.continueLbl,
                        enabled: true,
                        isLoading: false,
                        onPressed: () async {
                          final readyToSubmit = (signatoryController
                                          .minimumSignatoryRequired.value ==
                                      'Add at least two signatories' &&
                                  signatoryController
                                          .fetchedAddedSignatories.length >=
                                      2) ||
                              (signatoryController
                                          .minimumSignatoryRequired.value ==
                                      'Add at least one signatory' &&
                                  signatoryController
                                      .fetchedAddedSignatories.isNotEmpty);
                          if (!readyToSubmit) {
                            if (signatoryController
                                        .minimumSignatoryRequired.value ==
                                    'Add at least two signatories' &&
                                signatoryController
                                        .fetchedAddedSignatories.length <
                                    2) {
                              WidgetUtils.showToast(
                                  message: "Add at least two signatories");
                            } else if (signatoryController
                                        .minimumSignatoryRequired.value ==
                                    'Add at least one signatory' &&
                                signatoryController
                                    .fetchedAddedSignatories.isNotEmpty) {
                              WidgetUtils.showToast(
                                  message: "Add at least one signatory ");
                            }
                            return;
                          }

                          if (signatoryController.isEntitySelected.value) {
                            tabbarViewmodel.markTabAsCompleted(1);
                            tabbarViewmodel.markTabAsCompleted(2);
                            tabbarViewmodel.markTabAsCompleted(3);
                            tabbarViewmodel.markTabAsCompleted(4);
                            tabbarViewmodel.nextTab();
                          } else {
                            tabbarViewmodel.markTabAsCompleted(1);
                            tabbarViewmodel.markTabAsCompleted(2);
                            tabbarViewmodel.markTabAsCompleted(3);
                            tabbarViewmodel.markTabAsCompleted(4);
                            Get.toNamed(RouteName.ddeChargesPaymentScreen);
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ));
  }

  Container helperContainer(
      {required BuildContext context, required Widget child}) {
    return Container(
      width: Dimensions.screenWidth(context),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: RmiColors.borderColor)),
      child: child,
    );
  }
}
