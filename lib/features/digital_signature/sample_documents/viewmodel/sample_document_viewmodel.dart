import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:reachmyindia_repo/exceptions/exceptions.dart';
import 'package:reachmyindia_repo/features/digital_signature/sample_documents/model/sample_document_response_model.dart';
import 'package:reachmyindia_repo/features/pdf_download/repository/pdf_repo_impl.dart';
import 'package:reachmyindia_repo/features/pdf_download/viewmodel/pdf_download_viewmodel.dart';
import 'package:reachmyindia_repo/helper/string_helper.dart';
import 'package:reachmyindia_repo/main.dart';
import 'package:reachmyindia_repo/network/api_helper.dart';
import 'package:reachmyindia_repo/network/network_api_services.dart';
import 'package:reachmyindia_repo/utils/remote_urls.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class SampleDocumentViewmodel extends GetxController {
  var documents = <DocumentData>[].obs;
  final RxString searchQuery = ''.obs;
  final TextEditingController searchController = TextEditingController();
  NetworkApiServices networkApiServices = NetworkApiServices();
  var isFetchingSampleDocuments = true.obs;

  final PdfViewModel pdfViewModel = Get.put(
    PdfViewModel(PdfRepositoryImpl(flutterLocalNotificationsPlugin)),
  );

  @override
  void onInit() {
    super.onInit();
    fetchDocuments();
  }

  Future<void> fetchDocuments() async {
    try {
      Map<String, dynamic> responseJson = await networkApiServices
          .postApi(url: ApiUrls.fetchDDESampleDocuments, body: {});
      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
        ///Api success
        isFetchingSampleDocuments.value = false;

        ///Todo: implement fetch docs
        SampleDocumentResponseModel responseData =
            SampleDocumentResponseModel.fromJson(responseJson);
        documents.assignAll(responseData.ResponseData);
        debugPrint('${documents.value}');
      } else if (responseJson[ApiResponseKeys.responseVal] ==
          ApiResponse.failure) {
        isFetchingSampleDocuments.value = false;
      } else {
        isFetchingSampleDocuments.value = false;
        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.reason].toString());
      }
    } on NoInternetException catch (e) {
      isFetchingSampleDocuments.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on RequestTimeOutException catch (e) {
      isFetchingSampleDocuments.value = false;
      WidgetUtils.showRequestTimeoutPopUp();
    } on FetchDataException catch (e) {
      isFetchingSampleDocuments.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isFetchingSampleDocuments.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  List<DocumentData> get filteredDocuments {
    if (searchQuery.value.isEmpty) {
      return documents;
    }
    return documents.where((doc) {
      final title = (doc.DocumentName ?? "").toString().toLowerCase();
      return title.contains(searchQuery.value.toLowerCase());
    }).toList();
  }

  void viewDocument({required String url, required BuildContext context}) {
    if (url.contains('.pdf')) {
      WidgetUtils.showPDFPopUp(
          filePath: ApiUrls.uatImageUrl + url, context: context);
    } else if (url.contains('.docx') || url.contains('.doc')) {
      checkStoragePermission(url: ApiUrls.uatImageUrl + url);
    } else {}
    print("View: $url");
  }

  Future<void> checkStoragePermission({required String url}) async {
    var status = await Permission.manageExternalStorage.status;

    if (status.isGranted) {
      pdfViewModel.downloadWordAndOpen(
          url: url, fileName: StringHelper.getSampleDocFileName(url));
    } else if (status.isDenied) {
      // Request permission
      var result = await Permission.manageExternalStorage.request();
      if (result.isGranted) {
        print("Permission granted after request");
      } else if (result.isPermanentlyDenied) {
        showSettingsToast();
      }
    } else if (status.isPermanentlyDenied) {
      showSettingsToast();
    }
  }

  void showSettingsToast() {
    WidgetUtils.showToast(
      message:
          "Permission permanently denied. Please open app settings to enable it.",
    );
  }

  void downloadDocument(
      {required String url, required BuildContext context}) async {
    await pdfViewModel.downloadPdf(
        '${ApiUrls.uatImageUrl}/${StringHelper.sanitizePath(url)}',
        StringHelper.getSampleDocFileName(url),
        'Document downloaded successfully');
  }
}
