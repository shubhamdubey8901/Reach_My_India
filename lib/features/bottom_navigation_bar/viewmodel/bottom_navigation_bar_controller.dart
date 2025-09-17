import 'package:get/get.dart';
import 'package:reachmyindia_repo/features/digital_signature/instructions/viewmodel/instructions_viewmodel.dart';
import 'package:reachmyindia_repo/features/transaction_history/viewmodel/transaction_history_viewmodel.dart';

class BottomNavigationBarController extends GetxController {
 TransactionHistoryViewModel transactionHistoryViewModel = Get.put(TransactionHistoryViewModel());
 InstructionController instructionController = Get.put(InstructionController());
  var currentIndex = 1.obs;

  void changeTabIndex(int index) {
    if (index == 2) {
      transactionHistoryViewModel.onInit();
      currentIndex.value = index;
    }if(index == 0 ){
      print('currentIndex.value:${currentIndex.value}');
      instructionController.onInit();
      currentIndex.value = index;
    } else {

      currentIndex.value = index;
    }
  }
}
