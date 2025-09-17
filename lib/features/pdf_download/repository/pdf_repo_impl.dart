import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:open_file/open_file.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';
import 'package:share_plus/share_plus.dart';
import 'pdf_repository.dart';

class PdfRepositoryImpl extends PdfRepository {
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin;

  PdfRepositoryImpl(this.flutterLocalNotificationsPlugin);

  @override
  Future<void> downloadAndSharePdf(
      String url, String fileName, Function(double) onProgress) async {
    var status = await Permission.notification.status;
    print(status.isGranted);
    if (status.isGranted) {
      initiatePdfDownloadAndShare(url, fileName, onProgress);
    } else {
      await Permission.notification.request().then((status) {
        if (status.isGranted) {
          initiatePdfDownloadAndShare(url, fileName, onProgress);
        } else {
          WidgetUtils.showSnackbar(
              description:
                  'You can provide notification access in settings too.');
        }
      });
    }
  }

  initiatePdfDownload(
      {required String url,
      required String fileName,
      required Function(double) onProgress,
      String? message}) async {
    /// Check if the file already exists
    /*    if (await file.exists()) {
      WidgetUtils.showToast(message: "Already downloaded!");
      return;
    }*/

    final response =
        await http.Client().send(http.Request('GET', Uri.parse(url)));
    if (response.statusCode == 200) {
      // final directory = await pathP.DownloadsPathProvider.downloadsDirectory;
      Directory directory;
      if (Platform.isAndroid) {
        directory =
            Directory('/storage/emulated/0/Download'); // Downloads folder
      } else {
        directory = await getApplicationDocumentsDirectory(); // iOS fallback
      }
      final filePath = '${directory.path}/$fileName';
      final file = File(filePath);
      final raf = file.openSync(mode: FileMode.write);

      int total = response.contentLength ?? 0;
      int received = 0;
      response.stream.listen((value) {
        if (kDebugMode) {
          print(value);
        }
        raf.writeFromSync(value);
        received += value.length;
        onProgress(received / total!);
        showProgressNotification(progress: (received / total * 100).toInt());
        if (kDebugMode) {
          print((received / total * 100).toInt());
        }
        if ((received / total * 100).toInt() == 100) {
          cancelNotification(0);
          showCompleteNotification(filePath: filePath, message: message);
          print('canceled & showed');
        }
      }).onDone(() async {
        cancelNotification(0);
        showCompleteNotification(filePath: filePath, message: message);
        print('canceled & showed');
        await raf.close();
        if (kDebugMode) {
          print('filePath $filePath');
        }
      });
    } else if (response.statusCode == 404) {
      WidgetUtils.showSnackbar(description: 'Resource not found (404)');
    } else {
      WidgetUtils.showSnackbar(description: 'Failed to download PDF');
    }
  }

  initiatePdfDownloadWithoutDownloadPercentage(
      {required String url, required String fileName, String? message}) async {
    final directory = await getApplicationDocumentsDirectory();
    final filePath = '${directory.path}/$fileName';
    final file = File(filePath);

    /// Check if the file already exists
/*    if (await file.exists()) {
      WidgetUtils.showToast(message: "Already downloaded!");
      return;
    }*/

    final response =
        await http.Client().send(http.Request('GET', Uri.parse(url)));
    if (response.statusCode == 200) {
      Directory directory;
      if (Platform.isAndroid) {
        directory =
            Directory('/storage/emulated/0/Download'); // Downloads folder
      } else {
        directory = await getApplicationDocumentsDirectory(); // iOS fallback
      }
      final filePath = '${directory.path}/$fileName';
      final file = File(filePath);
      final raf = file.openSync(mode: FileMode.write);

      response.stream.listen((value) {
        if (kDebugMode) {
          print(value);
        }
        raf.writeFromSync(value);
      }).onDone(() async {
        showCompleteNotification(filePath: filePath, message: message);
        cancelNotification(0);
        print('canceled & showed');
        await raf.close();
        if (kDebugMode) {
          print('filePath $filePath');
        }
      });
    } else if (response.statusCode == 404) {
      WidgetUtils.showSnackbar(description: 'Resource not found (404)');
    } else {
      WidgetUtils.showSnackbar(description: 'Failed to download PDF');
    }
  }

  initiatePdfDownloadAndShare(
      String url, String fileName, Function(double) onProgress) async {
    Directory directory;
    if (Platform.isAndroid) {
      directory = Directory('/storage/emulated/0/Download'); // Downloads folder
    } else {
      directory = await getApplicationDocumentsDirectory(); // iOS fallback
    }
    final filePath = '${directory.path}/$fileName';
    final file = File(filePath);

    /// Check if the file already exists
    if (await file.exists()) {
      await sharePdf(filePath);
      // WidgetUtils.showToast(message: "Already downloaded!");
      return;
    } else {
      final response =
          await http.Client().send(http.Request('GET', Uri.parse(url)));
      if (response.statusCode == 200) {
        // final directory = await getApplicationDocumentsDirectory();
        // final filePath = '${directory.path}/$fileName';
        //final file = File(filePath);

        int total = response.contentLength ?? 0;
        int received = 0;
        final raf = file.openSync(mode: FileMode.write);
        response.stream.listen((value) async {
          if (kDebugMode) {
            print(value);
          }
          received += value.length;
          onProgress(received / total!);
          // showProgressNotification(progress: (received / total * 100).toInt());
          if (kDebugMode) {
            print((received / total * 100).toInt());
          }
          if ((received / total * 100).toInt() == 100) {
            //cancelNotification(0);
            //showCompleteNotification(filePath: filePath);
            raf.writeFromSync(value);
            if (kDebugMode) {
              print('canceled & showed');
            }
          }
        }).onDone(() async {
          /* cancelNotification(0);
          showCompleteNotification(filePath: filePath);*/
          if (kDebugMode) {
            print('canceled & showed');
          }
          await sharePdf(filePath);
          await raf.close();
          if (kDebugMode) {
            print('filePath $filePath');
          }
        });
      } else if (response.statusCode == 404) {
        WidgetUtils.showSnackbar(description: 'Resource not found (404)');
      } else {
        WidgetUtils.showSnackbar(description: 'Failed to download PDF');
      }
    }
  }
  Future<void> sharePdf(String filePath) async {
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

  @override
  Future<void> showProgressNotification({required int progress}) async {
    AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
      'download_channel',
      'Downloads',
      channelDescription: 'Channel for showing download progress',
      importance: Importance.max,
      priority: Priority.high,
      showProgress: true,
      maxProgress: 100,
      progress: progress,
    );
    NotificationDetails platformChannelSpecifics =
        NotificationDetails(android: androidPlatformChannelSpecifics);
    await flutterLocalNotificationsPlugin.show(
      0,
      'Downloading File',
      'Progress: $progress%',
      platformChannelSpecifics,
      payload: null,
    );
  }

  Future<void> cancelNotification(int id) async {
    await flutterLocalNotificationsPlugin.cancel(id);
  }

  @override
  Future<void> showCompleteNotification(
      {required String filePath, String? message}) async {
    print("filePath $filePath");

    const BigPictureStyleInformation bigPictureStyleInformation =
        BigPictureStyleInformation(DrawableResourceAndroidBitmap('rmi_icon'),
            largeIcon: DrawableResourceAndroidBitmap('rmi_icon'),
            contentTitle: 'Download Complete',
            summaryText: 'Tap to view the document');
    AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
      'download_channel',
      'Downloads',
      channelDescription: 'Channel for showing download progress',
      importance: Importance.max,
      priority: Priority.high,
      styleInformation: bigPictureStyleInformation,
      playSound: true,
      enableVibration: true,
      vibrationPattern: Int64List.fromList([0, 500, 100, 500]),
      icon: 'rmi_icon',
      largeIcon: const DrawableResourceAndroidBitmap('rmi_icon'),
      color: RmiColors.primaryColor,
      colorized: true,
    );
    NotificationDetails platformChannelSpecifics =
        NotificationDetails(android: androidPlatformChannelSpecifics);
    await flutterLocalNotificationsPlugin.show(
      1,
      'Download Complete',
      message ?? 'Receipt has been downloaded successfully.',
      platformChannelSpecifics,
      payload: filePath,
    );
  }

  @override
  Future<void> downloadPdfFromWebView(
      {required String url, required String fileName}) async {
    var status = await Permission.notification.status;
    print(status.isGranted);
    if (status.isGranted) {
      initiatePdfDownloadWithoutDownloadPercentage(
          url: url,
          fileName: fileName,
          message: 'Signed Agreement downloaded successfully');
    } else {
      await Permission.notification.request().then((status) {
        if (status.isGranted) {
          initiatePdfDownloadWithoutDownloadPercentage(
              url: url,
              fileName: fileName,
              message: 'Signed Agreement downloaded successfully');
        } else {
          WidgetUtils.showSnackbar(
              description:
                  'You can provide notification access in settings too.');
        }
      });
    }
  }

  @override
  Future<void> downloadPdf(
      {required String url,
      required String fileName,
      required Function(double p1) onProgress,
      String? message}) async {
    var status = await Permission.notification.status;
    print(status.isGranted);
    if (status.isGranted) {
      initiatePdfDownload(
        url: url,
        fileName: fileName,
        message: message,
        onProgress: onProgress,
      );
    } else {
      await Permission.notification.request().then((status) {
        if (status.isGranted) {
          initiatePdfDownload(
              url: url, fileName: fileName, onProgress: onProgress);
        } else {
          WidgetUtils.showSnackbar(
              description:
                  'You can provide notification access in settings too.');
        }
      });
    }
  }

  @override
  Future<void> downloadAndViewWordFile(
      {required String url, required String fileName}) async {
    Directory directory;
    if (Platform.isAndroid) {
      directory = Directory('/storage/emulated/0/Download'); // Downloads folder
    } else {
      directory = await getApplicationDocumentsDirectory(); // iOS fallback
    }
    final filePath = '${directory.path}/$fileName';
    final file = File(filePath);
    debugPrint('Url : $url');
    /// Check if the file already exists
    if (await file.exists()) {
      final result = await OpenFile.open(filePath);

      if (result.type == ResultType.noAppToOpen) {
        WidgetUtils.showToast(
          message: "No app found to open word files.",
        );
      } else if (result.type == ResultType.error) {
        WidgetUtils.showToast(
          message: "Error opening file: ${result.message}",
        );
      } else {
        debugPrint("File opened successfully: ${result.message}");
      }
      return;
    } else {
      final response =
          await http.Client().send(http.Request('GET', Uri.parse(url)));
      if (response.statusCode == 200) {
        // final directory = await getApplicationDocumentsDirectory();
        // final filePath = '${directory.path}/$fileName';
        //final file = File(filePath);

        int total = response.contentLength ?? 0;
        int received = 0;
        final raf = file.openSync(mode: FileMode.write);
        response.stream.listen((value) async {
          if (kDebugMode) {
            print(value);
          }
          received += value.length;
          if (kDebugMode) {
            print((received / total * 100).toInt());
          }
          if ((received / total * 100).toInt() == 100) {
            raf.writeFromSync(value);
            if (kDebugMode) {
              print('canceled & showed');
            }
          }
        }).onDone(() async {
          /* cancelNotification(0);
          showCompleteNotification(filePath: filePath);*/
          if (kDebugMode) {
            print('canceled & showed');
          }
          final result = await OpenFile.open(filePath);
          if (result.type == ResultType.noAppToOpen) {
            WidgetUtils.showToast(
              message: "No app found to open word files.",
            );
          } else if (result.type == ResultType.error) {
            WidgetUtils.showToast(
              message: "Error opening file: ${result.message}",
            );
          } else {
            debugPrint("File opened successfully: ${result.message}");
          }
          await raf.close();
          if (kDebugMode) {
            print('filePath $filePath');
          }
        });
      } else if (response.statusCode == 404) {
        WidgetUtils.showSnackbar(description: 'Resource not found (404)');
      } else {
        WidgetUtils.showSnackbar(description: 'Failed to download PDF');
      }
    }
  }
}
