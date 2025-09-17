import 'dart:io';

import 'package:easy_pdf_viewer/easy_pdf_viewer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/exceptions/exceptions.dart';
import 'package:reachmyindia_repo/features/digital_signature/dde_pending/viewmodel/dde_pending_controller.dart';
import 'package:reachmyindia_repo/helper/string_helper.dart';
import 'package:reachmyindia_repo/network/api_helper.dart';
import 'package:reachmyindia_repo/network/network_api_services.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/utils/api_params.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/remote_urls.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';
import 'package:pdfrx/pdfrx.dart' as pdfr;

class TransactionDetailController extends GetxController {
  var args = Get.arguments;

  List<Map<String, dynamic>> transactionDetails = [];
  var isFetchingTranDetails = true.obs;
  var isRetriggeringNESLlLink = false.obs;
  var isRetrievingESignLink = false.obs;
  var transNo = ''.obs;

  var transStatus = ''.obs;

  var isESignCompleted = false.obs;

  NetworkApiServices networkApiServices = NetworkApiServices();

  String getParticipantLabel(int index) {
    const ordinalLabels = [
      "First",
      "Second",
      "Third",
      "Fourth",
      "Fifth",
      "Sixth",
      "Seventh",
      "Eighth"
    ];
    return index < ordinalLabels.length
        ? "${ordinalLabels[index]} Signatory Details"
        : "Signatory ${index + 1}";
  }

  @override
  void onInit() {
    super.onInit();
    print(args['tranId']);
    if (args['tranId'].toString().isNotEmpty) {
      fetchTransactionsDetails(tranNo: args['tranId']);
    }
  }

  void loadStaticData() {
    //transactionDetails = ddePendingController.detailsList['Participants'];
    //statusDetails = ddePendingController.statusList['Status'];
  }

  Future<void> fetchTransactionsDetails({
    required String tranNo,
  }) async {
    try {
      Map<String, dynamic> responseJson = await networkApiServices.postApi(
          url: ApiUrls.transactionDetailsByTranNo,
          body: {"TranNo": tranNo.toString()});
      if (responseJson[ApiResponseKeys.statusMessage] == 'Success') {
        ///Api success
        isFetchingTranDetails.value = false;
        transactionDetails = List<Map<String, dynamic>>.from(
            responseJson[ApiResponseKeys.docStatus]);
        final List<dynamic> docStatusList = responseJson['docStatus'];
        isESignCompleted.value =
            docStatusList.every((doc) => doc['esignStatus'] == "Success");
        print('isESignCompleted ${isESignCompleted.value}');
        transNo.value = responseJson[ApiResponseKeys.RMITranNo];
        transStatus.value =
            responseJson[ApiResponseKeys.status] == 'S' ? 'Success' : '';
        Map<String, dynamic> fetchedData = {};
        print(fetchedData);
      } else {
        isFetchingTranDetails.value = false;
        Get.offNamed(RouteName.rmiBottomNavigationBar);
        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.statusMessage].toString());
      }
    } on NoInternetException catch (e) {
      isFetchingTranDetails.value = false;
      WidgetUtils.showNoInternetPopUp();
    } on RequestTimeOutException catch (e) {
      isFetchingTranDetails.value = false;
      WidgetUtils.showRequestTimeoutPopUp();
    } on FetchDataException catch (e) {
      isFetchingTranDetails.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isFetchingTranDetails.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  Future<void> retriggerEsignLinkToMob({
    required String tranNo,
  }) async {
    try {
      isRetriggeringNESLlLink.value = true;
      Map<String, dynamic> responseJson = await networkApiServices.postApi(
          url: ApiUrls.retriggerEsignLinkApi,
          body: {"TranNo": tranNo.toString()});
      if (responseJson[ApiResponseKeys.status] == 'S') {
        ///Api success
        isRetriggeringNESLlLink.value = false;
        WidgetUtils.showToast(
            message:
                "NESL link has been sent to your mobile number.Please check and continue agreement signing.");
      } else {
        isRetriggeringNESLlLink.value = false;
        WidgetUtils.showToast(
            message: responseJson[ApiResponseKeys.reason].toString());
      }
    } on NoInternetException catch (e) {
      isRetriggeringNESLlLink.value = false;
      WidgetUtils.showNoInternetPopUp();
    } on RequestTimeOutException catch (e) {
      isRetriggeringNESLlLink.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on FetchDataException catch (e) {
      isRetriggeringNESLlLink.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isRetriggeringNESLlLink.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  Future<void> retrieveESignLink({required String tranNo}) async {
    try {
      isRetrievingESignLink.value = true;
      print(tranNo);
      Map<String, dynamic> responseJson = await networkApiServices
          .postApi(url: ApiUrls.retrieveESignLinkApiUrl, body: {
        ApiBodyKey.tranNo: tranNo,
      });
      if (responseJson[ApiResponseKeys.status] == ApiResponse.successS) {
        ///Api success
        isRetrievingESignLink.value = false;
        if (responseJson["esignLink"].toString().isNotEmpty) {
          Get.offAllNamed(PathName.webviewPage, arguments: responseJson);
        }
      } else {
        isRetrievingESignLink.value = false;
        WidgetUtils.showSnackbar(
            description:
                responseJson[ApiResponseKeys.statusMessage].toString());
      }
    } on NoInternetException catch (e) {
      isRetrievingESignLink.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on RequestTimeOutException catch (e) {
      isRetrievingESignLink.value = false;
    } on FetchDataException catch (e) {
      isRetrievingESignLink.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isRetrievingESignLink.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  void showPDFDialog(
      {required String filePath, required BuildContext context}) async {
    //File file = new File.fromUri(Uri.parse(fullPath));
    // PDFDocument document = await PDFDocument.fromFile(file);
    PDFDocument doc = await PDFDocument.fromFile(File(filePath));
    Get.dialog(
      barrierDismissible: true,
      barrierColor: RmiColors.transparent,
      Align(
        alignment: Alignment.center,
        child: WidgetUtils.rmiContainer(
            height: Dimensions.screenHeight(context) * 0.6,
            width: Dimensions.screenWidth(context) * 0.9,
            padding: const EdgeInsets.all(15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.arrow_back,
                          color: RmiColors.primaryColor,
                          size: 20,
                        ),
                        WidgetUtils.horizontalSpacing(10),
                        WidgetUtils.text(
                            title: 'Back',
                            textStyle: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(color: RmiColors.primaryColor)),
                      ],
                    )),
                Expanded(
                  child: Container(
                      height: 300,
                      width: Dimensions.screenWidth(context),
                      child: PDFViewer(
                        enableSwipeNavigation: true,
                        document: doc,
                      )),
                ),
              ],
            )),
      ),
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
              //                                                       ///Show pdf
              //                                                       NetworkImagePath
              //                                                           .noImageFound2
              //                                                       :

              filePath.isEmpty || filePath == null
                  ? WidgetUtils.networkImage(
                      imagePath: NetworkImagePath.noImageFound,
                      height: Dimensions.screenHeight(context) * 0.4,
                      width: Dimensions.screenWidth(context) * 0.8,
                    )
                  : SizedBox(
                      height: Dimensions.screenHeight(context) * 0.5,
                      width: Dimensions.screenWidth(context) * 0.85,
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
