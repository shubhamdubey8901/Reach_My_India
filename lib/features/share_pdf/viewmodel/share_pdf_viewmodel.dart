import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/features/pdf_download/repository/pdf_repo_impl.dart';
import 'package:reachmyindia_repo/features/pdf_download/viewmodel/pdf_download_viewmodel.dart';
import 'package:reachmyindia_repo/main.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class SharePdfViewModel extends GetxController {
  final PdfViewModel pdfViewModel = Get.put(
    PdfViewModel(PdfRepositoryImpl(flutterLocalNotificationsPlugin)),
  );

  Future<void> sharePdf(String pdfUrl, String fileName) async {
    final directory = await getApplicationDocumentsDirectory();
    final filePath = '${directory.path}/$fileName';
    final file = File(filePath);

    if (!file.existsSync()) {
      if (kDebugMode) {
        print("File not found, downloading...");
      }
      await pdfViewModel.downloadPdf(pdfUrl, filePath,null);
    } else {
      if (kDebugMode) {
        print("File already exists, sharing...");
      }
    }
    try {
     // await Share.shareXFiles([XFile(filePath)], text: "Check out this PDF!");
    await sharePdfLts(filePath);
    } catch (e) {
      if (kDebugMode) {
        print("Error sharing file: $e");
      }
    }
  }

  Future<void> sharePdfLts(String filePath) async {
    final params = ShareParams(
      text: "Check out this PDF!",
      files: [XFile(filePath)],
    );
    final result = await SharePlus.instance.share(params);
    if (result.status == ShareResultStatus.success) {
      debugPrint("Shared successfully!");
    } else {
      debugPrint("Share dismissed or failed: ${result.status}");
    }
  }


  Future<void> sharePdfIncludingPathName(String pdfUrl, String fileName,String? filePath) async {
    final directory = await getApplicationDocumentsDirectory();
    final filePath1 = filePath ?? '${directory.path}/$fileName';
    final file = File(filePath1);

    if (!file.existsSync()) {
      if (kDebugMode) {
        print("File not found, downloading...");
      }
      await pdfViewModel.downloadPdf(pdfUrl, filePath1,null);
     // await Share.shareFiles([filePath], text: "Check out this PDF!");
    } else {
      if (kDebugMode) {
        print("File already exists, sharing...");
      }
      await sharePdfLts(filePath1);
    }
    try {
      await sharePdfLts(filePath1);
    } catch (e) {
      if (kDebugMode) {
        print("Error sharing file: $e");
      }
    }
  }

  Future<void> shareFile({required String filePath}) async {
    final file = File(filePath);

    if (await file.exists()) {
      await sharePdfLts(filePath);
    } else {
      if (kDebugMode) {
        print("File not found at: $filePath");
      }
    }
  }

}
