import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

import 'package:reachmyindia_repo/features/share_pdf/viewmodel/share_pdf_viewmodel.dart';
import 'package:reachmyindia_repo/features/transaction_history/viewmodel/transaction_history_details_viewmodel.dart';

class ScreenshotViewModel extends GetxController {
  GlobalKey globalKey = GlobalKey();

  SharePdfViewModel sharePdfViewModel = SharePdfViewModel();
  TransactionHistoryDetailsViewmodel transactionHistoryDetailsViewmodel = TransactionHistoryDetailsViewmodel();

  Future<void> captureScreenshot({required String transNo}) async {
    try {
      RenderRepaintBoundary boundary =
          globalKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
      ui.Image image = await boundary.toImage();
      ByteData? byteData =
          await image.toByteData(format: ui.ImageByteFormat.png);
      Uint8List pngBytes = byteData!.buffer.asUint8List();

      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/failed_$transNo.png');
      await file.writeAsBytes(pngBytes);
      await sharePdfViewModel.shareFile(filePath: file.path);
      if (kDebugMode) {
        print("Screenshot saved: ${file.path}");
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error capturing screenshot: $e");
      }
    }
  }
}
