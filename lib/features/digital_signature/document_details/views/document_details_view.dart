import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:open_file/open_file.dart';
import 'package:reachmyindia_repo/components/dotted_container.dart';
import 'package:reachmyindia_repo/features/auth/view/verify_otp.dart';
import 'package:reachmyindia_repo/features/digital_signature/document_details/viewmodel/document_details_viewmodel.dart';
import 'package:reachmyindia_repo/features/digital_signature/party_details/viewmodel/party_details_controller.dart';
import 'package:reachmyindia_repo/features/digital_signature/tabbars/viewmodels/tabbar_viewmodel.dart';
import 'package:reachmyindia_repo/features/loading_overlay/view/loading_overlay_view.dart';
import 'package:reachmyindia_repo/helper/string_helper.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/remote_urls.dart';
import 'package:reachmyindia_repo/utils/validator.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';
import 'package:file_picker/file_picker.dart';

class DocumentDetailsView extends StatelessWidget {
  DocumentDetailsView({super.key});

  final DocumentDetailsViewModel documentDetailsViewModel =
      Get.put(DocumentDetailsViewModel());

  // final DocumentDetailsViewModel documentDetailsViewModel = Get.find<DocumentDetailsViewModel>();

  final TabbarViewmodel tabbarViewModel = Get.put(TabbarViewmodel());
  final PartyDetailsController partyDetailsController =
      Get.put(PartyDetailsController());

  @override
  Widget build(BuildContext context) {
    return Obx(() => SafeArea(
      child: WidgetUtils.rmiScaffold(
          body: !documentDetailsViewModel.isFetchingStates.value
              ? Stack(
                  children: [
                    WidgetUtils.digitalSignBodyUI(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      context: context,
                      widgetLists: [
                        ///pdfFormatsDownloadView
                        WidgetUtils.rmiContainer(
                          height: 70,
                          padding: const EdgeInsets.all(10),
                          alignment: Alignment.center,
                          width: Dimensions.screenWidth(context),
                          child: WidgetUtils.rmiColumn(
                              mainAxisAlignMent: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Get.toNamed(PathName.sampleDocumentView);
                                  },
                                  child: WidgetUtils.rmiRow(
                                      mainAxisAlignMent: MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        WidgetUtils.text(
                                            title: 'Don’t have an agreement ?',
                                            textStyle: Theme.of(context)
                                                .textTheme
                                                .headlineMedium
                                                ?.copyWith(
                                                    color: RmiColors
                                                        .newFontLightGreyColor,
                                                    fontWeight: FontWeight.w600,
                                                    fontSize:
                                                        Dimensions.screenWidth(
                                                                    context) >
                                                                360
                                                            ? 12
                                                            : 11)),
                                        WidgetUtils.horizontalSpacing(9),
                                        WidgetUtils.text(
                                          title: 'Download format',
                                          textStyle: Theme.of(context)
                                              .textTheme
                                              .headlineMedium
                                              ?.copyWith(
                                                  color: RmiColors.textBlueColor1,
                                                  fontWeight: FontWeight.w600,
                                                  fontSize:
                                                      Dimensions.screenWidth(
                                                                  context) >
                                                              360
                                                          ? 12
                                                          : 11),
                                        ),
                                        WidgetUtils.horizontalSpacing(5),
                                        SvgPicture.asset(
                                          SvgImagePath.circleArrow,
                                          height: 15,
                                        ),
                                      ]),
                                ),
                                WidgetUtils.verticalSpacing(10),
                                WidgetUtils.text(
                                  title:
                                      'Download your format fill it out, and upload the PDF.',
                                  textStyle: Theme.of(context)
                                      .textTheme
                                      .headlineMedium
                                      ?.copyWith(
                                          color: RmiColors.newFontLightGreyColor
                                              .withOpacity(0.8),
                                          fontWeight: FontWeight.w500,
                                          fontSize:
                                              Dimensions.screenWidth(context) >
                                                      360
                                                  ? 10
                                                  : 9),
                                ),
                              ]),
                        ),
                        WidgetUtils.verticalSpacer(10),
                        WidgetUtils.rectangularContainer(
                            height: (documentDetailsViewModel
                                        .ddeUploadDocsList.value.isEmpty
                                    ? 340
                                    : 380) +
                                (documentDetailsViewModel
                                        .ddeUploadDocsList.value.length *
                                    35),
                            borderRadius: BorderRadius.circular(8),
                            color: RmiColors.whiteColor,
                            width: Dimensions.screenWidth(context),
                            child: WidgetUtils.rmiColumn(
                                mainAxisAlignMent: MainAxisAlignment.start,
                                children: [
                                  WidgetUtils.titleBoldText(
                                      context: context,
                                      title: Labels.uploadYourAgreement),
                                  WidgetUtils.verticalSpacing(15),
                                  SizedBox(
                                    height: 60,
                                    child: GestureDetector(
                                      onTap: () async {
                                        await documentDetailsViewModel
                                            .checkPermissionAndPickFile();
                                      },
                                      child: DashedBorderContainer(
                                        dashWidth: 10.0,
                                        dashSpace: 3.0,
                                        strokeWidth: 1.0,
                                        borderColor: const Color(0xff8DBCD3),
                                        borderRadius: 5.0,
                                        child: Container(
                                          alignment: Alignment.center,
                                          height: 45,
                                          margin: const EdgeInsets.all(2),
                                          width: Dimensions.screenWidth(context),
                                          child: documentDetailsViewModel
                                                  .fileName.value.isNotEmpty
                                              ? Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Expanded(
                                                      child: Center(
                                                        child: WidgetUtils.text(
                                                            title:
                                                                documentDetailsViewModel
                                                                    .fileName
                                                                    .value,
                                                            textStyle: Theme
                                                                    .of(context)
                                                                .textTheme
                                                                .titleSmall
                                                                ?.copyWith(
                                                                    color: RmiColors
                                                                        .textBlueColor,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    fontSize:
                                                                        11)),
                                                      ),
                                                    ),
                                                    WidgetUtils.horizontalSpacing(
                                                        10),
                                                    InkWell(
                                                      onTap: () async {
                                                        if (kDebugMode) {
                                                          print(
                                                              documentDetailsViewModel
                                                                  .filePath
                                                                  .value);
                                                        }
                                                        print(documentDetailsViewModel
                                                                .filePath.value
                                                                .contains(
                                                                    '.doc') ||
                                                            documentDetailsViewModel
                                                                .filePath.value
                                                                .contains(
                                                                    '.docx'));
                                                        if (documentDetailsViewModel
                                                                .filePath.value
                                                                .contains(
                                                                    '.doc') ||
                                                            documentDetailsViewModel
                                                                .filePath.value
                                                                .contains(
                                                                    '.docx')) {
                                                          WidgetUtils.showToast(
                                                              message:
                                                                  'Currently, we are not accepting Word (.docx) files. '
                                                                  'To ensure proper formatting and compatibility, '
                                                                  'please convert your Word document to PDF before uploading.');
                                                          /* OpenFile.open(
                                                              documentDetailsViewModel
                                                                  .filePath
                                                                  .value);*/
                                                        } else {
                                                          WidgetUtils.showPDFFilePopUp(
                                                              filePath:
                                                                  documentDetailsViewModel
                                                                      .filePath
                                                                      .toString(),
                                                              context: context);
                                                        }
                                                      },
                                                      child: WidgetUtils
                                                          .svgAssetImage(
                                                              imagePath:
                                                                  SvgImagePath
                                                                      .eyeIcon,
                                                              width: 30,
                                                              height: 30),
                                                    ),
                                                    WidgetUtils.horizontalSpacing(
                                                        10),
                                                    InkWell(
                                                      onTap: () {
                                                        documentDetailsViewModel
                                                            .fileName.value = '';
                                                      },
                                                      child: WidgetUtils
                                                          .svgAssetImage(
                                                              imagePath:
                                                                  SvgImagePath
                                                                      .delete_red,
                                                              width: 30,
                                                              height: 30),
                                                    ),
                                                    WidgetUtils.horizontalSpacing(
                                                        8),
                                                  ],
                                                )
                                              : WidgetUtils.text(
                                                  title: Labels.tapToUploadPdf,
                                                  textStyle: Theme.of(context)
                                                      .textTheme
                                                      .titleSmall
                                                      ?.copyWith(
                                                          color: RmiColors
                                                              .textBlueColor,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 11)),
                                        ),
                                      ),
                                    ),
                                  ),
                                  WidgetUtils.verticalSpacing(10),
                                  WidgetUtils.text(
                                      title: Labels.pleaseUploadPdfBetween,
                                      textStyle: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                              fontSize: 9,
                                              color: RmiColors.darkGreyColor)),
                                  WidgetUtils.verticalSpacing(10),
      
                                  ///Document description
                                  WidgetUtils.titleBoldText(
                                      context: context,
                                      title: '${Labels.docDescription} *'),
                                  WidgetUtils.verticalSpacing(10),
                                  SizedBox(
                                    height: 80,
                                    child: WidgetUtils.appTextField(
                                      controller: documentDetailsViewModel
                                          .docDetailsController,
                                      textCapitalization:
                                          TextCapitalization.words,
                                      context: context,
                                      maxLines: 3,
                                      maxLength: 100,
                                      cursorHeight: 12,
                                      enabled: true,
                                      keyboardType: TextInputType.name,
                                      onChanged: (value) {
                                        documentDetailsViewModel
                                            .docDetailsController.text = value;
                                        documentDetailsViewModel
                                            .docDescription.value = value;
                                        documentDetailsViewModel
                                            .validateDescriptionField();
                                      },
                                      hintText: 'Enter document description',
                                      hintStyle: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                              color: documentDetailsViewModel
                                                      .docDetailsController
                                                      .text
                                                      .isNotEmpty
                                                  ? RmiColors.darkGreyColor
                                                  : RmiColors.greyColor,
                                              fontSize: 12,
                                              fontWeight: documentDetailsViewModel
                                                      .docDetailsController
                                                      .text
                                                      .isNotEmpty
                                                  ? FontWeight.w500
                                                  : FontWeight.w500),
                                      //Added by Shubham to show error in Description(if any special character used).
                                      errorMessage: documentDetailsViewModel
                                              .docDescriptionError
                                              .value
                                              .isNotEmpty
                                          ? documentDetailsViewModel
                                              .docDescriptionError.value
                                          : null,
                                      errorTextStyle: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                              color: RmiColors.errorTextColor,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 11),
                                    ),
                                  ),
                                  WidgetUtils.verticalSpacing(10),
                                  WidgetUtils.gradientAppButton(
                                    width: double.infinity,
                                    height: 45,
                                    enabled: documentDetailsViewModel
                                            .fileName.value.isNotEmpty &&
                                        !documentDetailsViewModel
                                            .isDocumentUploading.value
                                        //Modified to disable upload button if any error is there
                                        &&
                                        documentDetailsViewModel
                                            .docDescriptionError.value.isEmpty,
                                    isLoading: documentDetailsViewModel
                                        .isDocumentUploading.value,
                                    onPressed: () async {
                                      if (documentDetailsViewModel
                                              .docDetailsController
                                              .text
                                              .isNotEmpty ||
                                          documentDetailsViewModel
                                              .docDescription.value.isNotEmpty) {
                                        await documentDetailsViewModel
                                            .handleUploadButton(context);
                                      } else {
                                        WidgetUtils.showToast(
                                            message:
                                                'Please enter document description to continue');
                                      }
                                    },
                                    context: context,
                                    buttonLabel: 'Upload',
                                    buttonLabelStyle: Theme.of(context)
                                        .textTheme
                                        .titleSmall
                                        ?.copyWith(
                                            fontSize: 13,
                                            color: RmiColors.whiteColor),
                                  ),
                                  documentDetailsViewModel
                                          .ddeUploadDocsList.value.isNotEmpty
                                      ? WidgetUtils.rmiColumn(
                                          children: [
                                            WidgetUtils.verticalSpacing(15),
                                            WidgetUtils.titleBoldText(
                                                context: context,
                                                title: documentDetailsViewModel
                                                            .ddeUploadDocsList
                                                            .value
                                                            .length >
                                                        1
                                                    ? Labels.uploadedDocuments
                                                    : 'Uploaded Document'),
                                            WidgetUtils.verticalSpacing(5),
                                            ListView.builder(
                                                shrinkWrap: true,
                                                physics:
                                                    const NeverScrollableScrollPhysics(),
                                                itemCount:
                                                    documentDetailsViewModel
                                                        .ddeUploadDocsList
                                                        .value
                                                        .length,
                                                itemBuilder: (context, index) {
                                                  return SizedBox(
                                                    height: 35,
                                                    width: Dimensions.screenWidth(
                                                        context),
                                                    child: WidgetUtils.rmiRow(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      children: [
                                                        WidgetUtils.svgAssetImage(
                                                            imagePath:
                                                                SvgImagePath
                                                                    .checkCircle,
                                                            height: 20,
                                                            width: 20),
                                                        WidgetUtils
                                                            .horizontalSpacing(8),
                                                        Expanded(
                                                          child: WidgetUtils.text(
                                                              textStyle: Theme.of(
                                                                      context)
                                                                  .textTheme
                                                                  .titleSmall
                                                                  ?.copyWith(
                                                                      fontSize:
                                                                          11,
                                                                      color: RmiColors
                                                                          .textBlueColor1),
                                                              title: StringHelper
                                                                  .removePrefix(
                                                                documentDetailsViewModel
                                                                    .ddeUploadDocsList
                                                                    .value[index]
                                                                    .DocumentPath
                                                                    .toUpperCase(),
                                                              )),
                                                        ),
                                                        WidgetUtils
                                                            .horizontalSpacing(8),
                                                        InkWell(
                                                          onTap: () {
                                                            WidgetUtils.showPDFPopUp(
                                                                filePath: ApiUrls
                                                                        .uatImageUrl +
                                                                    documentDetailsViewModel
                                                                        .ddeUploadDocsList
                                                                        .value[
                                                                            index]
                                                                        .DocumentPath,
                                                                context: context);
                                                          },
                                                          child: WidgetUtils
                                                              .svgAssetImage(
                                                                  imagePath:
                                                                      SvgImagePath
                                                                          .eyeIcon,
                                                                  width: 25,
                                                                  height: 25),
                                                        ),
                                                        WidgetUtils
                                                            .horizontalSpacing(
                                                                15),
                                                        Obx(() => GestureDetector(
                                                              onTap: () async {
                                                                if (!documentDetailsViewModel
                                                                    .isDeletingDocument
                                                                    .value) {
                                                                  documentDetailsViewModel
                                                                      .deletingIndex
                                                                      .value = index;
      
                                                                  await documentDetailsViewModel.handleDeletePdf(
                                                                      docId: documentDetailsViewModel
                                                                          .ddeUploadDocsList
                                                                          .value[
                                                                              index]
                                                                          .DocumentId
                                                                          .toString());
                                                                  documentDetailsViewModel
                                                                      .deletingIndex
                                                                      .value = -1;
                                                                }
                                                              },
                                                              child: documentDetailsViewModel
                                                                          .isDeletingDocument
                                                                          .value &&
                                                                      documentDetailsViewModel
                                                                              .deletingIndex
                                                                              .value ==
                                                                          index
                                                                  ? SizedBox(
                                                                      width: 20,
                                                                      height: 20,
                                                                      child: WidgetUtils
                                                                          .showLoadingIndicator())
                                                                  : Container(
                                                                      padding:
                                                                          const EdgeInsets
                                                                              .all(
                                                                              3),
                                                                      height: 25,
                                                                      width: 25,
                                                                      child: WidgetUtils
                                                                          .svgAssetImage(
                                                                        imagePath:
                                                                            SvgImagePath
                                                                                .delete_red,
                                                                      ),
                                                                    ),
                                                            )),
                                                      ],
                                                    ),
                                                  );
                                                }),
                                          ],
                                        )
                                      : const SizedBox.shrink(),
                                ])),
                        WidgetUtils.verticalSpacing(10),
                        WidgetUtils.rectangularContainer(
                            height: 290,
                            padding: const EdgeInsets.all(15),
                            alignment: Alignment.topLeft,
                            width: Dimensions.screenWidth(context),
                            child: WidgetUtils.rmiColumn(
                                mainAxisAlignMent: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  WidgetUtils.titleBoldText(
                                      context: context,
                                      title: Labels.eSignRequiredOrNot),
                                  WidgetUtils.verticalSpacing(7),
                                  WidgetUtils.toggleWidget(
                                      onToggleTitle1: () {
                                        documentDetailsViewModel
                                            .eSignRequired.value = HelperKeys.yes;
                                      },
                                      onToggleTitle2: () {
                                        WidgetUtils.showToast(
                                            message: Labels.eSignIsMandatory);
                                      },
                                      toggleTitle1: 'Yes',
                                      toggledSecond: documentDetailsViewModel
                                              .eSignRequired.value !=
                                          HelperKeys.yes,
                                      toggleTitle2: 'No',
                                      context: context),
                                  WidgetUtils.verticalSpacing(7),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      WidgetUtils.titleBoldText(
                                          context: context,
                                          title: Labels.individualOrEntity),
                                      WidgetUtils.titleBoldText(
                                          context: context,
                                          title: Labels.stampPaperNeeded),
                                    ],
                                  ),
                                  WidgetUtils.verticalSpacing(7),
                                  Row(
                                    children: [
                                      Expanded(
                                          child: WidgetUtils.toggleWidget(
                                              onToggleTitle1: () async {
                                                await documentDetailsViewModel
                                                    .clearDB();
                                                await documentDetailsViewModel
                                                    .checkParticipantsAndClearAll();
                                                documentDetailsViewModel
                                                        .individualEntity.value =
                                                    HelperKeys.individual;
                                                print(
                                                    'documentDetailsViewModel.individualEntity.value : ${documentDetailsViewModel.individualEntity.value}');
      
                                                documentDetailsViewModel
                                                    .selectedState
                                                    .value = 'Select';
      
                                                ///Moving this to continue on press
                                                tabbarViewModel.updateTabsList(
                                                    entityOrIndividual:
                                                        Labels.individual,
                                                    stampPaperRequired:
                                                        documentDetailsViewModel
                                                            .stampPaperRequired
                                                            .value);
                                              },
                                              onToggleTitle2: () async {
                                                await documentDetailsViewModel
                                                    .clearDB();
                                                documentDetailsViewModel
                                                    .individualEntity
                                                    .value = HelperKeys.entity;
                                                await documentDetailsViewModel
                                                    .checkParticipantsAndClearAll();
                                                documentDetailsViewModel
                                                    .selectedState
                                                    .value = 'Select';
                                                print(
                                                    'documentDetailsViewModel.individualEntity.value : ${documentDetailsViewModel.individualEntity.value}');
      
                                                ///Moving this to continue on press
                                                tabbarViewModel.updateTabsList(
                                                    entityOrIndividual:
                                                        Labels.entity,
                                                    stampPaperRequired:
                                                        documentDetailsViewModel
                                                            .stampPaperRequired
                                                            .value);
                                              },
                                              toggleTitle1: Labels.individual,
                                              toggledSecond:
                                                  documentDetailsViewModel
                                                          .individualEntity
                                                          .value ==
                                                      HelperKeys.entity,
                                              toggleTitle2: Labels.entity,
                                              context: context)),
                                      WidgetUtils.horizontalSpacing(15),
                                      Expanded(
                                          child: WidgetUtils.toggleWidget(
                                              toggleTitle1: Labels.no,
                                              onToggleTitle1: () async {
                                                await documentDetailsViewModel
                                                    .clearDB();
                                                documentDetailsViewModel
                                                    .stampPaperRequired
                                                    .value = HelperKeys.no;
                                                await documentDetailsViewModel
                                                    .checkParticipantsAndClearAll();
      
                                                ///Moving this to continue on press
                                                tabbarViewModel.updateTabsList(
                                                    entityOrIndividual:
                                                        documentDetailsViewModel
                                                            .individualEntity
                                                            .value,
                                                    stampPaperRequired:
                                                        documentDetailsViewModel
                                                            .stampPaperRequired
                                                            .value);
                                                documentDetailsViewModel
                                                    .selectedState
                                                    .value = 'Select';
                                              },
                                              onToggleTitle2: () async {
                                                await documentDetailsViewModel
                                                    .clearDB();
                                                documentDetailsViewModel
                                                    .stampPaperRequired
                                                    .value = HelperKeys.yes;
                                                await documentDetailsViewModel
                                                    .checkParticipantsAndClearAll();
                                                tabbarViewModel.updateTabsList(
                                                    entityOrIndividual:
                                                        documentDetailsViewModel
                                                            .individualEntity
                                                            .value,
                                                    stampPaperRequired:
                                                        documentDetailsViewModel
                                                            .stampPaperRequired
                                                            .value);
                                                documentDetailsViewModel
                                                    .selectedState
                                                    .value = 'Select';
                                              },
                                              toggledSecond:
                                                  documentDetailsViewModel
                                                          .stampPaperRequired
                                                          .value ==
                                                      HelperKeys.yes,
                                              toggleTitle2: Labels.yes,
                                              context: context)),
                                    ],
                                  ),
                                  WidgetUtils.verticalSpacing(7),
                                  WidgetUtils.titleBoldText(
                                      context: context,
                                      title: Labels.selectState),
                                  WidgetUtils.verticalSpacing(7),
                                  WidgetUtils.rmiDropdown(
                                    dataList: documentDetailsViewModel
                                        .availableStates.value,
                                    context: context,
                                    onChanged: (value) async {
                                      if (value != null) {
                                        documentDetailsViewModel
                                            .selectedState.value = value;
                                        await documentDetailsViewModel.clearDB();
                                      }
                                    },
                                    selectedValue: documentDetailsViewModel
                                            .selectedState.value.isEmpty
                                        ? documentDetailsViewModel
                                            .selectedState.value[0]
                                        : documentDetailsViewModel
                                            .selectedState.value,
                                  ),
                                  WidgetUtils.verticalSpacing(7),
                                ])),
                        WidgetUtils.verticalSpacing(15),
      
                        ///Continue button
                        WidgetUtils.gradientAppButton(
                          isLoading: documentDetailsViewModel.onContinue.value,
                          enabled: true,
                          width: Dimensions.screenWidth(context),
                          onPressed: () async {
                            if (documentDetailsViewModel.onContinue.value) {
                            } else {
                              documentDetailsViewModel.onContinue.value = true;
      
                              final docsUploaded = documentDetailsViewModel
                                  .ddeUploadDocsList.value.isNotEmpty;
                              final stateSelected =
                                  documentDetailsViewModel.selectedState.value !=
                                      'Select';
                              final docDetailsFilled = documentDetailsViewModel
                                  .docDetailsController.text.isNotEmpty;
      
                              if (!docsUploaded) {
                                WidgetUtils.showToast(
                                    message:
                                        "Please upload the document to continue");
                                documentDetailsViewModel.onContinue.value = false;
                                return;
                              }
                              if (!stateSelected) {
                                WidgetUtils.showToast(
                                    message: "Please select state to continue");
                                documentDetailsViewModel.onContinue.value = false;
                                return;
                              }
                              documentDetailsViewModel.handleContinue().then((_) {
                                if (partyDetailsController
                                        .secondPartyIsEditing.value ==
                                    true) {
                                  partyDetailsController
                                      .secondPartyIsEditing.value = false;
                                  partyDetailsController
                                      .secondPartyformVisible.value = false;
                                }
                              }).whenComplete(() {
                                documentDetailsViewModel.onContinue.value = false;
                                Timer(const Duration(seconds: 2), () {
                                  documentDetailsViewModel.onContinue.value =
                                      false;
                                });
                              });
                            }
                          },
                          context: context,
                          buttonLabel: Labels.continueLbl,
                        ),
                        WidgetUtils.verticalSpacing(5),
                      ],
                    ),
                    Visibility(
                        visible:
                            documentDetailsViewModel.isFetchingSignatories.value,
                        child: const LoadingOverlayView()),
                  ],
                )
              : WidgetUtils.showLoadingIndicator()),
    ));
  }
}
