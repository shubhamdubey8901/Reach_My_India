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

class DdePendingController extends GetxController {
  final RxInt expandedTileIndex = (-1).obs;
  final TextEditingController searchController = TextEditingController();

  final RxString searchQuery = ''.obs;
  final RxString fetchedUserCode = ''.obs;
  var isFetchingPendingTransactions = true.obs;
  var detailsList = {}.obs;
  var statusList = {}.obs;
  var allPendingTransactions = [].obs;

  var selectedFilter = 'Pending'.obs;
  var tabsData = ['All', 'Completed', 'Pending'].obs;
  int get selectedFilterIndex => tabsData.indexOf(selectedFilter.value);


  void setFilter(String filter) async {
    selectedFilter.value = filter;
    await fetchAllPendingTransactions(
        userCode: fetchedUserCode.value,
        ESignStatus: filter == 'All'
            ? ''
            : filter == "Completed"
                ? 'Y'
                : 'N');
  }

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
    isFetchingPendingTransactions.value = true;
    fetchedUserCode.value =
        await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
                key: SharedPreferenceKeys.userCode) ??
            '';

    if (fetchedUserCode.value.isNotEmpty) {
      print('fetchedUserCode.value : ${fetchedUserCode.value}');
      await fetchAllPendingTransactions(
          userCode: fetchedUserCode.value,
          ESignStatus: HelperKeys.pendingEsign);
    }
  }

  Future<void> fetchAllPendingTransactions({
    required String userCode,
    required String ESignStatus,
  }) async {
    try {
      isFetchingPendingTransactions.value = true ;
      Map<String, dynamic> responseJson = await networkApiServices.postApi(
          url: ApiUrls.getDDETransESignStatusApi,
          body: {
            "Usercode": fetchedUserCode.value,
            "ESignStatus": ESignStatus
          });

      print({"Usercode": fetchedUserCode.value, "ESignStatus": ESignStatus});
      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
        ///Api success
        List data = responseJson[ApiResponseKeys.responseData];
        if (data.isNotEmpty) {
          allPendingTransactions.value = data.reversed.toList();
        } else {
          allPendingTransactions.value = data;
        }
        isFetchingPendingTransactions.value = false;
      } else {
        isFetchingPendingTransactions.value = false;
        allPendingTransactions.value = [];
      /*  WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.reason].toString());*/
      }
    } on NoInternetException catch (e) {
      isFetchingPendingTransactions.value = false;
      WidgetUtils.showNoInternetPopUp();
    } on RequestTimeOutException catch (e) {
      isFetchingPendingTransactions.value = false;;
      WidgetUtils.showRequestTimeoutPopUp();
    } on FetchDataException catch (e) {
      isFetchingPendingTransactions.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isFetchingPendingTransactions.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  List get filteredTransactions {
    if (searchQuery.isEmpty) return allPendingTransactions.value;
    return allPendingTransactions.value.where((transaction) {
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
