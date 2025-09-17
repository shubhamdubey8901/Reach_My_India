abstract class PdfRepository {
  Future<void> downloadPdf(
      {required String url,
      required String fileName,
      required Function(double) onProgress,
      String? message});

  Future<void> downloadAndSharePdf(
      String url, String fileName, Function(double) onProgress);

  Future<void> downloadAndViewWordFile(
      {required String url, required String fileName});

  Future<void> showProgressNotification({required int progress});

  Future<void> showCompleteNotification(
      {required String filePath, String? message});

  Future<void> downloadPdfFromWebView(
      {required String url, required String fileName});
}
