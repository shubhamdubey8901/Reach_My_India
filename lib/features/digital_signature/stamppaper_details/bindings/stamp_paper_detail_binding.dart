import 'package:get/get.dart';
import 'package:reachmyindia_repo/features/digital_signature/stamppaper_details/viewmodel/stamp_paper_viewmodel.dart';

class StampPaperDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => StampPaperDetailsViewModel());
  }
}
