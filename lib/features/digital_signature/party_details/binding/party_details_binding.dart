import 'package:get/get.dart';
import 'package:reachmyindia_repo/features/digital_signature/party_details/viewmodel/party_details_controller.dart';

class PartyDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PartyDetailsController());
  }
}
