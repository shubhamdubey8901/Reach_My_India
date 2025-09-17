import 'package:get/get.dart';
import 'package:reachmyindia_repo/features/pdf_download/repository/pdf_repository.dart';

class PdfViewModel extends GetxController {
  final PdfRepository pdfRepository;
  var downloadProgress = 0.0.obs;

  PdfViewModel(this.pdfRepository);

  Future<void> downloadPdf(String url, String fileName, String? message) async {
    await pdfRepository.downloadPdf(
        url: url,
        fileName: fileName,
        message: message,
        onProgress: (progress) {
          downloadProgress.value = progress;
        });
  }

  Future<void> downloadPdfAndShare(String url, String fileName) async {
    await pdfRepository.downloadAndSharePdf(url, fileName, (progress) {
      downloadProgress.value = progress;
    });
  }

  Future<void> downloadPdfFromWebview(
      {required String url, required String fileName}) async {
    await pdfRepository.downloadPdfFromWebView(url: url, fileName: fileName);
  }

  Future<void> downloadWordAndOpen(
      {required String url, required String fileName}) async {
    print("Executing downloadWordAndOpen ");
    await pdfRepository.downloadAndViewWordFile(url: url, fileName: fileName);
  }
}
