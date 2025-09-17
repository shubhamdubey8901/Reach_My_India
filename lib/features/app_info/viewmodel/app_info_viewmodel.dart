import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';

class AppInfoViewModel extends GetxController {
  var appVersion = ''.obs;
  var buildNumber = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchVersionInfo();
  }

  Future<void> fetchVersionInfo() async {
    PackageInfo info = await PackageInfo.fromPlatform();
    appVersion.value = info.version;
    buildNumber.value = info.buildNumber;
  }
}