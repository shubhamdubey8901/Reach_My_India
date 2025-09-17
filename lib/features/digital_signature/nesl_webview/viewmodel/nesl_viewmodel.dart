import 'package:get/get.dart';
import 'package:reachmyindia_repo/features/pdf_download/repository/pdf_repo_impl.dart';
import 'package:reachmyindia_repo/features/pdf_download/viewmodel/pdf_download_viewmodel.dart';
import 'package:reachmyindia_repo/helper/string_helper.dart';
import 'package:reachmyindia_repo/main.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:webview_flutter/webview_flutter.dart';

class NeslViewModel extends GetxController {
  final webViewController = WebViewController().obs;
  var arguments = Get.arguments;
  final PdfViewModel pdfViewModel = Get.put(
    PdfViewModel(PdfRepositoryImpl(flutterLocalNotificationsPlugin)),
  );


  @override
  void onInit() {
    // TODO: implement onInit
    print(arguments['esignLink']);
    webViewController.value = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // Update loading bar.
          },
          onPageStarted: (String url) {
            print('started url : $url');
          },
          onPageFinished: (String url) {
            print('Page finished url : $url');
          },
          onHttpError: (HttpResponseError error) {
            print('error :  $error');
          },
          onWebResourceError: (WebResourceError error) {},
          onNavigationRequest: (NavigationRequest request) {
            print('*****************');
            print(request.url);
            print('*****************');
            if (request.url.endsWith('.pdf')) {
              print("request.url: ${request.url}");
              pdfViewModel.downloadPdfFromWebview(url:request.url, fileName: StringHelper.extractFileName(request.url));
              return NavigationDecision.prevent; // optional: stop loading PDF in WebView
            }
            return NavigationDecision.navigate;
          },
          /*onNavigationRequest: (NavigationRequest request) {
            if (request.url.startsWith('https://www.youtube.com/')) {
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },*/
        ),
      )
      ..loadRequest(Uri.parse(arguments['esignLink']));
  }
}
