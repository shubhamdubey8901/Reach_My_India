
import 'package:get/get.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/sharedpreference_services.dart';
import 'package:reachmyindia_repo/features/digital_signature/document_details/viewmodel/document_details_viewmodel.dart';

class DocumentDetailBinding extends Bindings {

  SharedPreferencesService sharedPreferencesService = SharedPreferencesService();
  @override
  void dependencies() {
    Get.lazyPut(() => DocumentDetailsViewModel());
  }
}
