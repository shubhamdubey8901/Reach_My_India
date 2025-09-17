import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/features/digital_signature/dde_pending/viewmodel/dde_pending_controller.dart';
import 'package:reachmyindia_repo/features/digital_signature/transaction_details/viewmodel/transaction_details_viewmodel.dart';
import 'package:reachmyindia_repo/features/pdf_download/repository/pdf_repo_impl.dart';
import 'package:reachmyindia_repo/features/pdf_download/viewmodel/pdf_download_viewmodel.dart';
import 'package:reachmyindia_repo/helper/string_helper.dart';
import 'package:reachmyindia_repo/main.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/remote_urls.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';
import 'package:pdfrx/pdfrx.dart' as pdfr;

class TransactionDetailsView extends StatelessWidget {
  TransactionDetailsView({super.key});

  final DdePendingController ddePendingController =
  Get.put(DdePendingController());

  final TransactionDetailController transactionDetailController =
  Get.put(TransactionDetailController());

  final PdfViewModel pdfViewModel = Get.put(
    PdfViewModel(PdfRepositoryImpl(flutterLocalNotificationsPlugin)),
  );

  @override
  Widget build(BuildContext context) {
    return WidgetUtils.rmiScaffold(
      appbar: WidgetUtils.rmiAppbar(
          leading: IconButton(
              onPressed: () {
                Get.back();
              },
              icon: SvgPicture.asset(SvgImagePath.backIcon)),
          bgColor: RmiColors.lightBgThemeColor,
          titleWidget: WidgetUtils.text(
              title: Labels.transactionDetails,
              textStyle: Theme
                  .of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: RmiColors.fontDarkGrey,
                  fontSize: 16))),
      body: Obx(() =>
          WidgetUtils.rmiContainer(
            padding: const EdgeInsets.all(15),
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.zero),
              color: RmiColors.whiteColor,
            ),
            child: transactionDetailController.isFetchingTranDetails.value
                ? WidgetUtils.showLoadingIndicator()
                : WidgetUtils.rmiColumn(
              mainAxisAlignMent: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: WidgetUtils.rmiColumn(
                      children: [
                        WidgetUtils.rmiRow(
                          mainAxisAlignMent:
                          MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            WidgetUtils.text(
                              title: transactionDetailController
                                  .transNo.value,
                              textStyle: Theme
                                  .of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: RmiColors.fontDarkGrey,
                                  fontSize: 14),
                            ),
                            WidgetUtils.text(
                              title: transactionDetailController
                                  .transStatus.value,
                              textStyle: Theme
                                  .of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14,
                                  color: getStatusColor(
                                      transactionDetailController
                                          .transStatus.value
                                          .toLowerCase())),
                            ),
                          ],
                        ),
                        WidgetUtils.verticalSpacer(15),
                        WidgetUtils.dashedLineDivider(),
                        WidgetUtils.verticalSpacer(10),
                        WidgetUtils.text(
                          title: 'Signatory Details',
                          textStyle: Theme
                              .of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: RmiColors.fontDarkGrey,
                              fontSize: 16),
                        ),
                        WidgetUtils.verticalSpacer(10),
                        WidgetUtils.horizontalDivider(dividerColor: RmiColors
                            .containerBorderColor),
                        WidgetUtils.verticalSpacer(5),
                        ///If Esign completed
                        Visibility(
                          visible: transactionDetailController
                              .isESignCompleted.value,
                          child: WidgetUtils.rmiColumn(children: [
                            WidgetUtils.verticalSpacer(10),
                            WidgetUtils.rmiRow(
                                mainAxisAlignMent:
                                MainAxisAlignment.center,
                                crossAxisAlignment:
                                CrossAxisAlignment.center,
                                children: [
                                  WidgetUtils.svgAssetImage(
                                      imagePath:
                                      SvgImagePath.checkCircle),
                                  WidgetUtils.horizontalSpacing(15),
                                  SizedBox(
                                      width: Dimensions.screenWidth(
                                          context) *
                                          0.7,
                                      child: WidgetUtils.text(
                                          title:
                                          'Agreement signing is successfully completed by all signatories',
                                          textStyle: Theme
                                              .of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                              color: RmiColors
                                                  .darkGreyColor,
                                              fontSize: 14)))
                                ]),
                            WidgetUtils.verticalSpacer(20),
                            WidgetUtils.horizontalDivider(
                                dividerColor:
                                RmiColors.containerBorderColor),
                            WidgetUtils.verticalSpacer(10),
                          ]),
                        ),
                        ///Participant details
                        ListView(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          children: transactionDetailController
                              .transactionDetails
                              .asMap()
                              .entries
                              .map<Widget>((entry) {
                            final index = entry.key;
                            final participant = entry.value;
                            return WidgetUtils.rmiContainer(
                              padding: const EdgeInsets.all(0),
                              child: ListTile(
                                contentPadding: const EdgeInsets.all(0),
                                subtitle: WidgetUtils.rmiColumn(
                                    children: [
                                WidgetUtils.rmiColumn(
                                  children: [
                                    if (participant.entries.any((entry) => entry.key.toString() == 'signtryName'))
                                      WidgetUtils.text(
                                        title: participant.entries
                                            .firstWhere((entry) => entry.key.toString() == 'signtryName')
                                            .value
                                            .toString(),
                                        textStyle: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                          color: RmiColors.fontDarkGrey,
                                          fontFamily: AppFontFamily.plusJakartaSans,
                                          fontWeight: FontWeight.w800,
                                          fontSize: 15,
                                        ),
                                      ),
                                    WidgetUtils.verticalSpacing(5)
                                  ],
                                ),
                                WidgetUtils.rmiColumn(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: participant.entries
                                      .map<Widget>((entry) {
                                    return entry.key == "seqNo" ||
                                        entry.key == "docData" ||
                                        entry.key == "signtryName" ||
                                        (entry.key ==
                                            'filePath' &&
                                            entry.value
                                                .toString()
                                                .isEmpty)
                                        ? const SizedBox()
                                        : WidgetUtils.rmiRow(
                                      mainAxisAlignMent:
                                      MainAxisAlignment
                                          .start,
                                      crossAxisAlignment:
                                      CrossAxisAlignment
                                          .center,
                                      children: [
                                        WidgetUtils.text(
                                          title:
                                          '${entry.key
                                              .toString() == "rltnshp"
                                              ? 'Relationship of the Party'
                                              : entry.key.toString() ==
                                              "esignStatus"
                                              ? 'Esign Status'
                                              : entry.key.toString() ==
                                              "estampStatus"
                                              ? 'EStamp Status'
                                              : entry.key.toString() ==
                                              "esignDate" ? 'ESign Date' : entry
                                              .key.toString() == "estampDate"
                                              ? 'EStamp Date'
                                              : entry.key.toString() ==
                                              "filePath"
                                              ? 'Signed Document of the Party'
                                              : entry.key.toString() == "pan"
                                              ? 'Officially Valid Document ID'
                                              : entry.key} :  ',
                                          textStyle:
                                          Theme
                                              .of(context)
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(
                                            color: RmiColors
                                                .fontDarkGrey,
                                            fontFamily:
                                            AppFontFamily
                                                .plusJakartaSans,
                                            fontWeight:
                                            FontWeight
                                                .w400,
                                            fontSize:
                                            12,
                                          ),
                                        ),
                                        entry.value
                                            .toString()
                                            .contains(
                                            '.pdf')
                                            ? WidgetUtils
                                            .rmiRow(
                                          children: [
                                            WidgetUtils
                                                .appButton(
                                              isLoading:
                                              false,
                                              width: 50,
                                              height: 30,
                                              shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                  BorderRadius.circular(6)),
                                              disabled:
                                              false,
                                              color: RmiColors
                                                  .primaryColor,
                                              buttonLabelStyle: Theme
                                                  .of(
                                                  context)
                                                  .textTheme
                                                  ?.headlineMedium
                                                  ?.copyWith(
                                                  fontSize:
                                                  11,
                                                  color:
                                                  RmiColors.whiteColor,
                                                  fontWeight: FontWeight.w500),
                                              context:
                                              context,
                                              padding: const EdgeInsets
                                                  .symmetric(
                                                  horizontal:
                                                  10),
                                              onPressed:
                                                  () {
                                                WidgetUtils.showPDFPopUp(
                                                    filePath: ApiUrls
                                                        .uatImageUrl +
                                                        entry
                                                            .value,
                                                    context:
                                                    context);
                                              },
                                              buttonLabel:
                                              ' View ',
                                            ),
                                            WidgetUtils
                                                .horizontalSpacing(
                                                5),
                                            WidgetUtils
                                                .appButton(
                                              isLoading:
                                              false,
                                              width: 50,
                                              height: 30,
                                              shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                  BorderRadius.circular(6)),
                                              disabled:
                                              false,
                                              color: RmiColors
                                                  .primaryColor,
                                              buttonLabelStyle: Theme
                                                  .of(
                                                  context)
                                                  .textTheme
                                                  ?.headlineMedium
                                                  ?.copyWith(
                                                  fontSize:
                                                  11,
                                                  color:
                                                  RmiColors.whiteColor,
                                                  fontWeight: FontWeight.w500),
                                              context:
                                              context,
                                              padding: const EdgeInsets
                                                  .symmetric(
                                                  horizontal:
                                                  10),
                                              onPressed:
                                                  () async {
                                                await pdfViewModel.downloadPdf(
                                                    ApiUrls.uatImageUrl +
                                                        entry.value,
                                                    StringHelper.getFileName(
                                                        entry.value),
                                                    'Signed agreement downloaded successfully');
                                              },
                                              buttonLabel:
                                              ' Download ',
                                            ),
                                          ],
                                        )
                                            : WidgetUtils.text(
                                          title: entry.value
                                              .toString() ==
                                              'null'
                                              ? 'NA'
                                              : entry
                                              .value
                                              .toString(),
                                          textStyle: Theme
                                              .of(
                                              context)
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(
                                            color: entry.value ==
                                                'Pending'
                                                ? CupertinoColors
                                                .systemYellow
                                                : entry.value == 'Success'
                                                ? CupertinoColors.systemGreen
                                                : RmiColors.fontDarkGrey,
                                            fontFamily:
                                            AppFontFamily
                                                .plusJakartaSans,
                                            fontWeight:
                                            FontWeight
                                                .w600,
                                            fontSize:
                                            13,
                                          ),
                                        ),
                                      ],
                                    );
                                  }).toList(),
                                ),
                                WidgetUtils.verticalSpacer(15),
                                WidgetUtils.horizontalDivider(
                                    dividerColor: RmiColors
                                        .containerBorderColor),
                                ],
                              ),
                            ),);
                          }).toList(),
                        ),
                        WidgetUtils.verticalSpacer(10),
                      ],
                    ),
                  ),
                ),
                Visibility(
                  visible:
                  !transactionDetailController.isESignCompleted.value,
                  child: InkWell(
                    onTap: () async {
                      if (transactionDetailController
                          .isRetriggeringNESLlLink.value) {} else {
                        await transactionDetailController
                            .retriggerEsignLinkToMob(
                            tranNo: transactionDetailController
                                .transNo.value);
                      }
                    },
                    child: WidgetUtils.rmiContainer(
                      padding: const EdgeInsets.all(0),
                      color: RmiColors.transparent,
                      child: WidgetUtils.rmiRow(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          transactionDetailController
                              .isRetriggeringNESLlLink.value
                              ? SizedBox(
                              height: 25,
                              width: 25,
                              child:
                              WidgetUtils.showLoadingIndicator())
                              : SvgPicture.asset(
                            SvgImagePath.attachmentLinkIcon,
                            width: 12,
                            height: 12,
                          ),
                          WidgetUtils.horizontalSpacer(10),
                          WidgetUtils.text(
                              title: Labels.resendNESLLink,
                              textStyle: Theme
                                  .of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                  fontFamily:
                                  AppFontFamily.plusJakartaSans,
                                  decorationStyle:
                                  TextDecorationStyle.solid,
                                  decoration:
                                  TextDecoration.underline,
                                  decorationColor:
                                  RmiColors.webLinkColor,
                                  decorationThickness: 2,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: RmiColors.webLinkColor)),
                        ],
                      ),
                    ),
                  ),
                ),
                WidgetUtils.verticalSpacer(15),
                Visibility(
                  visible:
                  !transactionDetailController.isESignCompleted.value,
                  child: WidgetUtils.rmiColumn(
                    children: [
                      WidgetUtils.rmiContainer(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: RmiColors.backgroundYellow,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: WidgetUtils.text(
                          title:
                          'To complete your Digital Signature Agreement, please proceed  to the Next Signatory Agreement Signing.',
                          textStyle: Theme
                              .of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: RmiColors.fontDarkGrey),
                        ),
                      ),
                      WidgetUtils.verticalSpacer(20),
                      WidgetUtils.gradientAppButton(
                          enabled: !(transactionDetailController
                              .isFetchingTranDetails.value ||
                              transactionDetailController
                                  .isRetriggeringNESLlLink.value),
                          width: Dimensions.screenWidth(context),
                          onPressed: () async {
                            await transactionDetailController
                                .retrieveESignLink(
                                tranNo: transactionDetailController
                                    .transNo.value);
                          },
                          height: 45,
                          buttonLabel: 'Continue to NESL Website',
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                          isLoading: transactionDetailController
                              .isRetrievingESignLink.value,
                          context: context)
                    ],
                  ),
                ),
                WidgetUtils.verticalSpacing(10),
                WidgetUtils.rmiCMSLogoWithText(context: context),
              ],
            ),
          )),
    );
  }

  void showUrlPDFDialog(
      {required String filePath, required BuildContext context}) async {
    //File file = new File.fromUri(Uri.parse(fullPath));
    // PDFDocument document = await PDFDocument.fromFile(file);
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              InkWell(
                onTap: () => Get.back(),
                child: WidgetUtils.svgAssetImage(
                    imagePath: SvgImagePath.close, height: 40, width: 40),
              ),
              WidgetUtils.verticalSpacing(10),
              filePath.isEmpty || filePath == null
                  ? WidgetUtils.networkImage(
                imagePath: NetworkImagePath.noImageFound,
                height: Dimensions.screenHeight(context) * 0.4,
                width: Dimensions.screenWidth(context) * 0.8,
              )
                  : SizedBox(
                  height: Dimensions.screenHeight(context) * 0.7,
                  width: Dimensions.screenWidth(context),
                  child: pdfr.PdfViewer.uri(Uri.parse(
                      StringHelper.replaceDoubleSlash(filePath)))),
              WidgetUtils.verticalSpacing(10),
            ],
          ),
        ),
      ),
    );
  }
}

Color getStatusColor(String status) {
  switch (status.toLowerCase()) {
    case 'pending':
      return RmiColors.statusPendingColor;
    case 'processing':
      return RmiColors.statusProcessingColor;
    case 'success':
      return RmiColors.statusSuccessColor;
    default:
      return Colors.grey;
  }
}
