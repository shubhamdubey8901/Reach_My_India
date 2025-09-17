import 'package:get/get.dart';
import 'package:reachmyindia_repo/features/digital_signature/entity_details/viewmodel/entity_view_model.dart';

class EntityDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => EntityViewModel());
  }
}
