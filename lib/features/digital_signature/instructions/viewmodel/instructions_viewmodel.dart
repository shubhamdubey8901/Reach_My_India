import 'package:get/get.dart';
import 'package:reachmyindia_repo/data/static_data.dart';
import 'package:reachmyindia_repo/exceptions/exceptions.dart';
import 'package:reachmyindia_repo/network/api_helper.dart';
import 'package:reachmyindia_repo/network/network_api_services.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/remote_urls.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class InstructionController extends GetxController {
  var instructions = <dynamic>[].obs;
  RxString searchQuery = ''.obs;
  NetworkApiServices networkApiServices = NetworkApiServices();
  var isFetchingSampleInstructions = true.obs;

  var sampleDocumentsDataList = [].obs;

  @override
  void onInit() {
    super.onInit();
    fetchFaqS();
  }

  Future<void> fetchFaqS() async {
    try {
      Map<String, dynamic> responseJson =
          await networkApiServices.postApi(url: ApiUrls.getAppFAQs, body: {});
      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
        ///Api success
        var data = responseJson[ApiResponseKeys.responseData];
        instructions.value =
            data.map((e) => {...e, "isExpanded": false}).toList();
        isFetchingSampleInstructions.value = false;
      } else if (responseJson[ApiResponseKeys.responseVal] ==
          ApiResponse.failure) {
        isFetchingSampleInstructions.value = false;
      } else {
        isFetchingSampleInstructions.value = false;
        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.reason].toString());
      }
    } on NoInternetException catch (e) {
      isFetchingSampleInstructions.value = false;
      WidgetUtils.showNoInternetPopUp();
    } on RequestTimeOutException catch (e) {
      isFetchingSampleInstructions.value = false;
    } on FetchDataException catch (e) {
      isFetchingSampleInstructions.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isFetchingSampleInstructions.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  void loadInstructions() {}

  void toggleExpand(int index) {
    for (var i = 0; i < instructions.length; i++) {
      if (i == index) {
        instructions[i][Labels.isExpanded] =
            !(instructions[i][Labels.isExpanded] ?? false);
      } else {
        instructions[i][Labels.isExpanded] = false;
      }
    }
    instructions.refresh();
  }

  /*List<Map<String, dynamic>> get filteredInstructions =>
      instructions
          .where((item) =>
          (item["question"] as String)
              .toLowerCase()
              .contains(searchQuery.value.toLowerCase()))
          .toList();*/

  List<Map<String, dynamic>> get filteredInstructions {
    return List<Map<String, dynamic>>.generate(
      instructions.length,
      (i) => {"index": i, "data": instructions[i]},
    )
        .where((item) => ((item["data"]?["FAQQuestion"] ?? "") as String)
            .toLowerCase()
            .contains(searchQuery.value.toLowerCase()))
        .toList();
  }
}
