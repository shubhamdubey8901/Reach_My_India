import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/keys.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/sharedpreference_services.dart';
import 'package:reachmyindia_repo/data/static_data.dart';
import 'package:reachmyindia_repo/exceptions/exceptions.dart';
import 'package:reachmyindia_repo/network/api_helper.dart';
import 'package:reachmyindia_repo/network/network_api_services.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/remote_urls.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class TransactionHistoryViewModel extends GetxController {
  final RxInt expandedTileIndex = (-1).obs;
  final TextEditingController searchController = TextEditingController();

  final RxString searchQuery = ''.obs;
  final RxString fetchedUserCode = ''.obs;
  var isFetchingAllTransactions = true.obs;
  var detailsList = {}.obs;
  var statusList = {}.obs;
  var allTransactions = [].obs;

  NetworkApiServices networkApiServices = NetworkApiServices();
  SharedPreferencesService sharedPreferencesService =
      SharedPreferencesService();

  void toggleTile(int index) {
    if (expandedTileIndex.value == index) {
      expandedTileIndex.value = -1;
    } else {
      expandedTileIndex.value = index;
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchUserCode();
  }

  fetchUserCode() async {
    isFetchingAllTransactions.value = true;
    fetchedUserCode.value =
        await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
                key: SharedPreferenceKeys.userCode) ??
            '';

    if (fetchedUserCode.value.isNotEmpty) {
      print('fetchedUserCode.value : ${fetchedUserCode.value}');
      await fetchAllTransactions(userCode: fetchedUserCode.value);
    }
  }

  Future<void> fetchAllTransactions({
    required String userCode,
  }) async {
    try {
      Map<String, dynamic> responseJson = await networkApiServices.postApi(
          url: ApiUrls.fetchActivitiesApiUrl,
          body: {"Usercode": fetchedUserCode.value});
      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
        ///Api success
        List data = responseJson[ApiResponseKeys.responseData];
        if (data.isNotEmpty) {
          allTransactions.value = data.reversed.toList();
        } else {
          allTransactions.value = data;
          // Get.toNamed(PathName.documentDetails);
        }
        isFetchingAllTransactions.value = false;
      } else if (responseJson[ApiResponseKeys.responseVal] ==
          ApiResponse.failure) {
        isFetchingAllTransactions.value = false;
      } else {
        isFetchingAllTransactions.value = false;
        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.reason].toString());
      }
    } on NoInternetException catch (e) {
      isFetchingAllTransactions.value = false;
      WidgetUtils.showNoInternetPopUp();
    } on RequestTimeOutException catch (e) {
      isFetchingAllTransactions.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on FetchDataException catch (e) {
      isFetchingAllTransactions.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isFetchingAllTransactions.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  List get filteredTransactions {
    if (searchQuery.isEmpty) return allTransactions.value;
    return allTransactions.value.where((transaction) {
      final description =
          transaction[ApiResponseKeys.tranNo]?.toString().toLowerCase() ?? '';
      final status =
          transaction[ApiResponseKeys.tranStatus]?.toString().toLowerCase() ??
              '';
      final query = searchQuery.value.toLowerCase();
      return description.contains(query) || status.contains(query);
    }).toList();
  }
}
