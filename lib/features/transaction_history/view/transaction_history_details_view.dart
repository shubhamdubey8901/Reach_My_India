import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/features/pdf_download/repository/pdf_repo_impl.dart';
import 'package:reachmyindia_repo/features/pdf_download/viewmodel/pdf_download_viewmodel.dart';
import 'package:reachmyindia_repo/features/screenshot/controller/screenshot_controller.dart';
import 'package:reachmyindia_repo/features/share_pdf/viewmodel/share_pdf_viewmodel.dart';
import 'package:reachmyindia_repo/features/transaction_history/viewmodel/transaction_history_details_viewmodel.dart';
import 'package:reachmyindia_repo/helper/string_helper.dart';
import 'package:reachmyindia_repo/main.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dateformatter.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/remote_urls.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class TransactionHistoryDetailsView extends StatelessWidget {
  TransactionHistoryDetailsView({super.key});

  final TransactionHistoryDetailsViewmodel transactionHistoryDetailsViewmodel =
      Get.put(TransactionHistoryDetailsViewmodel());

  final PdfViewModel pdfViewModel = Get.put(
    PdfViewModel(PdfRepositoryImpl(flutterLocalNotificationsPlugin)),
  );

  final SharePdfViewModel sharePdfViewModel = Get.put(
    SharePdfViewModel(),
  );

  final ScreenshotViewModel screenshotViewModel =
      Get.put(ScreenshotViewModel());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        resizeToAvoidBottomInset: false,
        body: WidgetUtils.dashboardBodyUI(
          bgColor: RmiColors.whiteColor,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          height: Dimensions.screenHeight(context),
          padding: const EdgeInsets.only(top: 20),
          context: context,
          isLoading:
              transactionHistoryDetailsViewmodel.isFetchingDetails.value,
          widgetLists: [
            RepaintBoundary(
              key: screenshotViewModel.globalKey,

              child: Column(
                children: [
                  /// Place your full successful content here, like:
                  ///Appbar
                  WidgetUtils.rmiContainer(
                    height: 80,
                    margin: EdgeInsets.zero,
                    padding: const EdgeInsets.only(top: 20, left: 30,right: 20),
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.zero,
                      color: RmiColors.whiteColor,
                    ),
                    width: Dimensions.screenWidth(context),
                    child: WidgetUtils.rmiRow(
                      mainAxisAlignMent: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        WidgetUtils.assetImage(
                            imagePath: PngImagePath.logo,
                            height: 40,
                            width: 100),
                        const Spacer(),
                        WidgetUtils.assetImage(
                            imagePath: PngImagePath.cmsLogo,
                            height: 40,
                            width: 100),
                      ],
                    ),
                  ),
                  WidgetUtils.rmiContainer(
                    height: 70,
                    padding: EdgeInsets.zero,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.zero,
                      color: transactionHistoryDetailsViewmodel.status.value
                                  .toString()
                                  .toLowerCase() ==
                              "success"
                          ? Colors.green
                          : RmiColors.redColor,
                    ),
                    width: Dimensions.screenWidth(context),
                    child: WidgetUtils.rmiColumn(
                      mainAxisAlignMent: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        WidgetUtils.text(
                          title: transactionHistoryDetailsViewmodel
                                      .status.value ==
                                  "success"
                              ? "Transaction Successful"
                              : 'Transaction Failed',
                          textStyle: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: RmiColors.whiteColor,
                                  fontSize: 16),
                        ),
                        WidgetUtils.verticalSpacing(3),
                        WidgetUtils.text(
                            title: transactionHistoryDetailsViewmodel
                                    .paymentDate.value
                                    .toString()
                                    .isNotEmpty
                                ? DateTimeFormatter.formatDateForPayment(
                                    formatTime: DateTime.parse(
                                        transactionHistoryDetailsViewmodel
                                            .paymentDate.value))
                                : '',
                            textStyle: Theme.of(context)
                                .textTheme
                                .headlineMedium
                                ?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    color: RmiColors.whiteColor,
                                    fontSize: 12)),
                      ],
                    ),
                  ),

                  ///Todo: Error scenario need to be developed and managed ,Banner showing error
                  /* Visibility(
                  visible: payuSuccessResponse['ErrorMessage'].toString() !=
                      "No Error",
                  child: WidgetUtils.rmiContainer(
                    margin: const EdgeInsets.all(10),
                    padding: const EdgeInsets.all(15),
                    color: RmiColors.whiteColor,
                    child: Text(
                      payuSuccessResponse['ErrorMessage'] +
                          '. If the amount was deducted, it will be reversed to your bank account shortly. Please check your payment method or try again later. If you need assistance, feel free to contact your bank or our support team',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: RmiColors.darkGreyColor,
                          fontSize: 14),
                    ),
                  ),
                                ),*/
                  WidgetUtils.verticalSpacer(20),
                  WidgetUtils.text(
                      title: transactionHistoryDetailsViewmodel
                          .serviceName.value,
                      textStyle: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(
                              fontFamily: AppFontFamily.plusJakartaSans,
                              fontWeight: FontWeight.w600,
                              color: RmiColors.darkGreyColor,
                              fontSize: 16)),

                  ///Payment details section
                  WidgetUtils.rmiContainer(
                    padding: const EdgeInsets.all(25),
                    child: WidgetUtils.rmiColumn(
                      children: [
                        WidgetUtils.text(
                            title: 'Transaction ID '.toString(),
                            textStyle: Theme.of(context)
                                .textTheme
                                .headlineMedium
                                ?.copyWith(
                                    fontFamily:
                                        AppFontFamily.plusJakartaSans,
                                    fontWeight: FontWeight.w500,
                                    color: RmiColors.darkGreyColor,
                                    fontSize: 14)),
                        WidgetUtils.verticalSpacer(5),
                        WidgetUtils.text(
                            title: transactionHistoryDetailsViewmodel
                                .paymentId.value,
                            textStyle: Theme.of(context)
                                .textTheme
                                .headlineMedium
                                ?.copyWith(
                                    fontFamily:
                                        AppFontFamily.plusJakartaSans,
                                    fontWeight: FontWeight.w600,
                                    color: RmiColors.darkGreyColor,
                                    fontSize: 12)),
                        WidgetUtils.verticalSpacer(15),
                        WidgetUtils.dashedLineDivider(),
                        WidgetUtils.verticalSpacer(15),
                        WidgetUtils.rmiRow(
                          mainAxisAlignMent: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            WidgetUtils.text(
                                title: 'Application No: ',
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(
                                        fontFamily:
                                            AppFontFamily.plusJakartaSans,
                                        fontWeight: FontWeight.w400,
                                        color: RmiColors.highlighter,
                                        fontSize: 14)),
                            WidgetUtils.text(
                                title: transactionHistoryDetailsViewmodel
                                    .applicationNo.value,
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(
                                        fontFamily:
                                            AppFontFamily.plusJakartaSans,
                                        fontWeight: FontWeight.w700,
                                        color: RmiColors.darkGreyColor,
                                        fontSize: 14)),
                          ],
                        ),
                        WidgetUtils.verticalSpacer(10),
                        WidgetUtils.rmiRow(
                            mainAxisAlignMent: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              WidgetUtils.text(
                                  title: 'Consumer Name : '.toString(),
                                  textStyle: Theme.of(context)
                                      .textTheme
                                      .headlineMedium
                                      ?.copyWith(
                                          fontFamily:
                                              AppFontFamily.plusJakartaSans,
                                          fontWeight: FontWeight.w400,
                                          color: RmiColors.darkGreyColor,
                                          fontSize: 14)),
                              WidgetUtils.text(
                                  title: transactionHistoryDetailsViewmodel
                                      .consumerName.value,
                                  textStyle: Theme.of(context)
                                      .textTheme
                                      .headlineMedium
                                      ?.copyWith(
                                          fontFamily:
                                              AppFontFamily.plusJakartaSans,
                                          fontWeight: FontWeight.w700,
                                          color: RmiColors.darkGreyColor,
                                          fontSize: 14)),
                            ]),
                        Visibility(
                          visible: transactionHistoryDetailsViewmodel
                                  .consumerEmail.value !=
                              "NA",
                          child: WidgetUtils.rmiRow(
                              mainAxisAlignMent: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                WidgetUtils.text(
                                    title: 'Email : '.toString(),
                                    textStyle: Theme.of(context)
                                        .textTheme
                                        .headlineMedium
                                        ?.copyWith(
                                            fontFamily: AppFontFamily
                                                .plusJakartaSans,
                                            fontWeight: FontWeight.w400,
                                            color: RmiColors.darkGreyColor,
                                            fontSize: 14)),
                                WidgetUtils.text(
                                    title:
                                        transactionHistoryDetailsViewmodel
                                            .consumerEmail.value,
                                    textStyle: Theme.of(context)
                                        .textTheme
                                        .headlineMedium
                                        ?.copyWith(
                                            fontFamily: AppFontFamily
                                                .plusJakartaSans,
                                            fontWeight: FontWeight.w700,
                                            color: RmiColors.darkGreyColor,
                                            fontSize: 14)),
                              ]),
                        ),
                        WidgetUtils.verticalSpacer(10),
                        WidgetUtils.rmiRow(
                            mainAxisAlignMent: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              WidgetUtils.text(
                                  title: 'Mobile Number : '.toString(),
                                  textStyle: Theme.of(context)
                                      .textTheme
                                      .headlineMedium
                                      ?.copyWith(
                                          fontFamily:
                                              AppFontFamily.plusJakartaSans,
                                          fontWeight: FontWeight.w400,
                                          color: RmiColors.darkGreyColor,
                                          fontSize: 14)),
                              WidgetUtils.text(
                                  title:
                                      '+91-${transactionHistoryDetailsViewmodel.consumerMobile.value}',
                                  textStyle: Theme.of(context)
                                      .textTheme
                                      .headlineMedium
                                      ?.copyWith(
                                          fontFamily:
                                              AppFontFamily.plusJakartaSans,
                                          fontWeight: FontWeight.w700,
                                          color: RmiColors.darkGreyColor,
                                          fontSize: 14)),
                            ]),
                        WidgetUtils.verticalSpacer(15),
                        WidgetUtils.dashedLineDivider(),
                        Visibility(
                          visible: transactionHistoryDetailsViewmodel
                              .gatewayBankName.value.isNotEmpty,
                          child: WidgetUtils.rmiColumn(
                            children: [
                              WidgetUtils.verticalSpacing(10),
                              WidgetUtils.text(
                                  title: 'Payment Details',
                                  textStyle: Theme.of(context)
                                      .textTheme
                                      .headlineMedium
                                      ?.copyWith(
                                          fontFamily:
                                              AppFontFamily.plusJakartaSans,
                                          fontWeight: FontWeight.w700,
                                          color: RmiColors.highlighter,
                                          fontSize: 14)),
                              WidgetUtils.verticalSpacer(10),
                              WidgetUtils.rmiRow(
                                mainAxisAlignMent:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment:
                                    CrossAxisAlignment.center,
                                children: [
                                  WidgetUtils.text(
                                      title: 'Bank name :',
                                      textStyle: Theme.of(context)
                                          .textTheme
                                          .headlineMedium
                                          ?.copyWith(
                                              fontFamily: AppFontFamily
                                                  .plusJakartaSans,
                                              fontWeight: FontWeight.w400,
                                              color:
                                                  RmiColors.darkGreyColor,
                                              fontSize: 14)),
                                  WidgetUtils.text(
                                      title: transactionHistoryDetailsViewmodel
                                                  .gatewayBankName.value ==
                                              "SBIB"
                                          ? "State Bank Of India"
                                          : transactionHistoryDetailsViewmodel
                                              .gatewayBankName.value,
                                      textStyle: Theme.of(context)
                                          .textTheme
                                          .headlineMedium
                                          ?.copyWith(
                                              fontFamily: AppFontFamily
                                                  .plusJakartaSans,
                                              fontWeight: FontWeight.w700,
                                              color:
                                                  RmiColors.darkGreyColor,
                                              fontSize: 14)),
                                ],
                              ),
                              WidgetUtils.verticalSpacing(10),
                              WidgetUtils.rmiRow(
                                mainAxisAlignMent:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment:
                                    CrossAxisAlignment.center,
                                children: [
                                  WidgetUtils.text(
                                      title: 'Payment Mode :',
                                      textStyle: Theme.of(context)
                                          .textTheme
                                          .headlineMedium
                                          ?.copyWith(
                                              fontFamily: AppFontFamily
                                                  .plusJakartaSans,
                                              fontWeight: FontWeight.w400,
                                              color:
                                                  RmiColors.darkGreyColor,
                                              fontSize: 14)),
                                  WidgetUtils.text(
                                      title: transactionHistoryDetailsViewmodel
                                                  .gatewayPaymentMode
                                                  .value ==
                                              "NB"
                                          ? "Net Banking"
                                          : transactionHistoryDetailsViewmodel
                                              .gatewayPaymentMode.value,
                                      textStyle: Theme.of(context)
                                          .textTheme
                                          .headlineMedium
                                          ?.copyWith(
                                              fontFamily: AppFontFamily
                                                  .plusJakartaSans,
                                              fontWeight: FontWeight.w700,
                                              color:
                                                  RmiColors.darkGreyColor,
                                              fontSize: 14)),
                                ],
                              ),
                              WidgetUtils.verticalSpacer(10),
                              WidgetUtils.rmiRow(
                                mainAxisAlignMent:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment:
                                    CrossAxisAlignment.center,
                                children: [
                                  WidgetUtils.text(
                                      title: 'Status',
                                      textStyle: Theme.of(context)
                                          .textTheme
                                          .headlineMedium
                                          ?.copyWith(
                                              fontFamily: AppFontFamily
                                                  .plusJakartaSans,
                                              fontWeight: FontWeight.w400,
                                              color: RmiColors.highlighter,
                                              fontSize: 14)),
                                  WidgetUtils.text(
                                      title:
                                          transactionHistoryDetailsViewmodel
                                              .gatewayStatus.value,
                                      textStyle: Theme.of(context)
                                          .textTheme
                                          .headlineMedium
                                          ?.copyWith(
                                              fontFamily: AppFontFamily
                                                  .plusJakartaSans,
                                              fontWeight: FontWeight.w700,
                                              color:
                                                  RmiColors.darkGreyColor,
                                              fontSize: 14)),
                                ],
                              ),
                              WidgetUtils.verticalSpacer(10),
                              WidgetUtils.rmiRow(
                                mainAxisAlignMent:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment:
                                    CrossAxisAlignment.center,
                                children: [
                                  Flexible(
                                    flex: 3,
                                    child: WidgetUtils.text(
                                      title: 'Bank TxnId',
                                      //maxLines: 2,
                                      textStyle: Theme.of(context)
                                          .textTheme
                                          .headlineMedium
                                          ?.copyWith(
                                              fontFamily: AppFontFamily
                                                  .plusJakartaSans,
                                              fontWeight: FontWeight.w400,
                                              color: RmiColors.highlighter,
                                              fontSize: 14),
                                    ),
                                  ),
                                  // Value
                                  Flexible(
                                    flex: 7,
                                    child: WidgetUtils.text(
                                      title:
                                          transactionHistoryDetailsViewmodel
                                              .gatewayBankTxnId.value,
                                      //maxLines: 2,
                                      textStyle: Theme.of(context)
                                          .textTheme
                                          .headlineMedium
                                          ?.copyWith(
                                              fontFamily: AppFontFamily
                                                  .plusJakartaSans,
                                              fontWeight: FontWeight.w700,
                                              color:
                                                  RmiColors.darkGreyColor,
                                              fontSize: 12),
                                      textAlign: TextAlign.end,
                                    ),
                                  ),
                                ],
                              ),
                              WidgetUtils.verticalSpacing(15),
                              WidgetUtils.dashedLineDivider(),
                            ],
                          ),
                        ),
                        WidgetUtils.verticalSpacing(15),
                        WidgetUtils.rmiRow(
                          mainAxisAlignMent: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            WidgetUtils.text(
                                title: 'Facilitation Charges :',
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(
                                        fontFamily:
                                            AppFontFamily.plusJakartaSans,
                                        fontWeight: FontWeight.w400,
                                        color: RmiColors.darkGreyColor,
                                        fontSize: 14)),
                            WidgetUtils.text(
                                title: transactionHistoryDetailsViewmodel
                                    .totalFacilitationCharge.value,
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(
                                        fontFamily:
                                            AppFontFamily.plusJakartaSans,
                                        fontWeight: FontWeight.w700,
                                        color: RmiColors.darkGreyColor,
                                        fontSize: 14)),
                          ],
                        ),
                        WidgetUtils.verticalSpacing(10),
                        WidgetUtils.rmiRow(
                          mainAxisAlignMent: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            WidgetUtils.text(
                                title: 'Convenience Charges :',
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(
                                        fontFamily:
                                            AppFontFamily.plusJakartaSans,
                                        fontWeight: FontWeight.w400,
                                        color: RmiColors.highlighter,
                                        fontSize: 14)),
                            WidgetUtils.text(
                                title: transactionHistoryDetailsViewmodel
                                    .totalConvinienceFee.value,
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(
                                        fontFamily:
                                            AppFontFamily.plusJakartaSans,
                                        fontWeight: FontWeight.w700,
                                        color: RmiColors.darkGreyColor,
                                        fontSize: 14)),
                          ],
                        ),
                        WidgetUtils.verticalSpacer(10),
                        WidgetUtils.rmiRow(
                          mainAxisAlignMent: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            WidgetUtils.text(
                                title: 'Transaction Amount :',
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(
                                        fontFamily:
                                            AppFontFamily.plusJakartaSans,
                                        fontWeight: FontWeight.w400,
                                        color: RmiColors.highlighter,
                                        fontSize: 14)),
                            WidgetUtils.text(
                                title: transactionHistoryDetailsViewmodel
                                    .totalAmount.value,
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(
                                        fontFamily:
                                            AppFontFamily.plusJakartaSans,
                                        fontWeight: FontWeight.w700,
                                        color: RmiColors.darkGreyColor,
                                        fontSize: 14)),
                          ],
                        ),
                        WidgetUtils.verticalSpacer(15),
                        WidgetUtils.horizontalDivider(
                            dividerColor:
                                RmiColors.lightGray.withOpacity(0.3)),
                        WidgetUtils.verticalSpacer(15),
                        WidgetUtils.rmiRow(
                          mainAxisAlignMent: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            WidgetUtils.text(
                                title: transactionHistoryDetailsViewmodel
                                            .status.value
                                            .toString()
                                            .toLowerCase() ==
                                        "success"
                                    ? 'Total Amount paid'
                                    : "Amount to be paid",
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(
                                        fontFamily:
                                            AppFontFamily.plusJakartaSans,
                                        fontWeight: FontWeight.w600,
                                        color: RmiColors.highlighter,
                                        fontSize: 14)),
                            WidgetUtils.text(
                                title: transactionHistoryDetailsViewmodel
                                    .paidAmount.value,
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(
                                        fontFamily:
                                            AppFontFamily.plusJakartaSans,
                                        fontWeight: FontWeight.w700,
                                        color: RmiColors.darkGreyColor,
                                        fontSize: 14)),
                          ],
                        ),
                        WidgetUtils.verticalSpacer(20),
                        WidgetUtils.dashedLineDivider()
                      ],
                    ),
                  ),
                ],
              ),
            ),
            WidgetUtils.verticalSpacing(10),
            Visibility(
              visible:
              !transactionHistoryDetailsViewmodel.sharePressed.value,
              child: Column(
                children: [
                  ///Download and share
                  Visibility(
                    visible: true,
                    child: WidgetUtils.rmiRow(
                        mainAxisAlignMent: MainAxisAlignment.center,
                        children: [
                          Visibility(
                            visible: transactionHistoryDetailsViewmodel
                                .receiptPath.value
                                .toString()
                                .isNotEmpty,
                            child: Padding(
                              padding: const EdgeInsets.only(right: 50.0),
                              child: activitiesButton(
                                  context: context,
                                  title: 'Download\nReceipt',
                                  onPressed: () async {
                                    await pdfViewModel.downloadPdf(
                                        transactionHistoryDetailsViewmodel
                                            .receiptPdfUrl.value,
                                        StringHelper.getFileName(
                                            transactionHistoryDetailsViewmodel
                                                .receiptPath.value),null);
                                  },
                                  svgPath: SvgImagePath.downloadReciept),
                            ),
                          ),
                          Visibility(
                            visible: !transactionHistoryDetailsViewmodel
                                .sharePressed.value,
                            child: activitiesButton(
                                context: context,
                                title: 'Share\nReceipt',
                                onPressed: () async {
                                  if (transactionHistoryDetailsViewmodel
                                      .paymentStatusMessage.value
                                      .toString()
                                      .toLowerCase() ==
                                      "success") {
                                    await pdfViewModel.downloadPdfAndShare(
                                        ApiUrls.uatImageUrl +
                                            transactionHistoryDetailsViewmodel
                                                .receiptPath.value,
                                        StringHelper.getFileName(
                                            transactionHistoryDetailsViewmodel
                                                .receiptPath.value));
                                  } else {
                                    transactionHistoryDetailsViewmodel
                                        .sharePressed.value = true;
                                    Future.delayed(
                                        const Duration(seconds: 1),
                                            () async {
                                          await screenshotViewModel
                                              .captureScreenshot(
                                              transNo:
                                              transactionHistoryDetailsViewmodel
                                                  .applicationNo.value
                                                  .toString())
                                              .then((s) {
                                            Future.delayed(
                                                const Duration(seconds: 3), () {
                                              transactionHistoryDetailsViewmodel
                                                  .sharePressed.value = false;
                                            });
                                          });
                                        });
                                  }
                                },
                                svgPath: SvgImagePath.shareReciept),
                          ),
                        ]),
                  ),
                  WidgetUtils.verticalSpacer(20),
                  WidgetUtils.gradientAppButton(
                      onPressed: () {
                        Get.back();
                      },
                      width: Dimensions.screenWidth(context) - 40,
                      context: context,
                      buttonLabel: 'Back',
                      enabled: true,
                      isLoading: false),
                  WidgetUtils.verticalSpacer(10),
                ],
              ),
            ),
            WidgetUtils.rmiCMSLogoWithText(context: context),
            WidgetUtils.verticalSpacing(20),
          ],
        ),
      );
    });
  }

  Widget activitiesButton(
      {required BuildContext context,
      required String svgPath,
      required String title,
      required VoidCallback onPressed}) {
    return InkWell(
      onTap: onPressed,
      child: WidgetUtils.rmiColumn(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            WidgetUtils.svgAssetImage(imagePath: svgPath, height: 40),
            WidgetUtils.verticalSpacing(8),
            WidgetUtils.text(
                title: title,
                textAlign: TextAlign.center,
                textStyle: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontSize: 12,
                    color: RmiColors.darkGreyColor,
                    fontWeight: FontWeight.w500))
          ]),
    );
  }
}
