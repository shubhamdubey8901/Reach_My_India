import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/data/rmi_sqflite_db/database_helper.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/keys.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/sharedpreference_services.dart';
import 'package:reachmyindia_repo/data/static_data.dart';
import 'package:reachmyindia_repo/exceptions/exceptions.dart';
import 'package:reachmyindia_repo/features/digital_signature/model/article_model/article_model.dart';
import 'package:reachmyindia_repo/features/digital_signature/model/truecopy_dde_signing/truecopy_dde_signing_model.dart';
import 'package:reachmyindia_repo/features/digital_signature/signatory_details/viewmodel/signatory_controller.dart';
import 'package:reachmyindia_repo/features/digital_signature/tabbars/viewmodels/tabbar_viewmodel.dart';
import 'package:reachmyindia_repo/helper/string_helper.dart';
import 'package:reachmyindia_repo/network/api_helper.dart';
import 'package:reachmyindia_repo/network/network_api_services.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/utils/api_params.dart';
import 'package:reachmyindia_repo/utils/remote_urls.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class StampPaperDetailsViewModel extends GetxController {
  final fetchedState = ''.obs;
  var availableArticleCodes = <String>['Select Article Code *'].obs;
  var availableDigitalCodes = <String>[''].obs;
  var articles = <Article>[].obs;
  var stampDutyPaidByList = <String>['Select'].obs;
  var isFetchingArticleCodes = true.obs;
  var enableStampDutyKeyboard = true.obs;

  var isFetchingStampDutyAmount = false.obs;

  final NetworkApiServices networkApiServices = NetworkApiServices();
  final SharedPreferencesService sharedPreferencesService =
      SharedPreferencesService();
  final DatabaseHelper _dbHelper = DatabaseHelper();
  var selectedStampDutyPaidBy = StaticData.stampDutyPaidByLists[1].obs;
  var selectedPurposeOfAffidavit = 'Select'.obs;
  TextEditingController stampDutyAmountController = TextEditingController();
  TextEditingController considerationPriceController = TextEditingController();
  TextEditingController descOfAgreementController = TextEditingController();
  var descOfAgreement = ''.obs;
  var considerationPrice = ''.obs;
  var fetchedArticleCode = ''.obs;
  var fetchedTrueCopyTransNo = ''.obs;
  var isFetchingPartyData = true.obs;
  var isStampPaperRequired = false.obs;

  final isFormValid = false.obs;

  final TabbarViewmodel tabbarViewModel = Get.put(TabbarViewmodel());

  SignatoryDetailsViewModel signatoryDetailsViewModel =
      Get.put(SignatoryDetailsViewModel());

  final tooltipKey = GlobalKey<TooltipState>();

  @override
  void onInit() {
    retrieveTrueCopyTransNo();
    fetchStateFromDocumentDetailsDB();
    fetchFirstPartyName().then((success) {
      fetchSecondPartyName();
    });
    super.onInit();
    //Added by Shubham
    ever(isFormValid, (bool valid) {
      if (!valid) {
        tabbarViewModel.markTabAsIncompleted();
      }
    });
  }

  @override
  void onReady() {
    super.onReady();
    Future.delayed(const Duration(milliseconds: 300), () {
      tooltipKey.currentState?.ensureTooltipVisible();
    });
  }

  Future<void> fetchStateFromDocumentDetailsDB() async {
    try {
      TrueCopyDDESigningModel data =
          await _dbHelper.queryAllDataFromTrueCopyDDESigning();

      print(
          '************Fetched from DB queryAllDataFromTrueCopyDDESigning************');
      print('$data');
      print('************************');
      if (data != null) {
        print("Fetched data from database: $data");
        fetchedState.value = data.State.toString();
        print('fetchedState : ${fetchedState.value}');
        if (fetchedState.value.isNotEmpty) {
          await fetchArticleCodes();
        }
        //Todo: Implement fetching details from local DB and show
        if (data.ArticleCode.isNotEmpty) {
          fetchedArticleCode.value = data.ArticleCode.toString();
          debugPrint(
              'fetchedArticleCode from DB : ${fetchedArticleCode.value}');
          if (fetchedArticleCode.value.isNotEmpty) {
            fetchArticleDetailsByArticleDigitalCode(
                digitalCode: fetchedArticleCode.value);
          }
          // selectedArticle.value =, ArticleNo: ArticleNo, ArticleDescription: ArticleDescription, StampDutyCalcType: StampDutyCalcType, StampDutyCalcValue: StampDutyCalcValue, StampDutyCalcMaxValue: StampDutyCalcMaxValue, StampDutyCalculationRequied: StampDutyCalculationRequied)'Select' ;
        }
        if (data.EStampFlag.isNotEmpty && data.EStampFlag != "N") {
          isStampPaperRequired.value = true;
        } else {
          isStampPaperRequired.value = false;
        }
        print('EStampFlag : ${data.EStampFlag}');
        print('consideration price : ${data.ConsiderationPrice}');
        if (data.ConsiderationPrice.toString().isNotEmpty) {
          considerationPriceController.text =
              data.ConsiderationPrice.toString();
          considerationPrice.value = data.ConsiderationPrice.toString();
        }
        if (data.StampDutyAmount.toString().isNotEmpty) {
          stampDutyAmountController.text = data.StampDutyAmount.toString();
        }
        if (data.PurposeOfAffidavit.toString().isNotEmpty) {
          selectedPurposeOfAffidavit.value = data.PurposeOfAffidavit.toString();
        }
        if (data.StampDutyPaidBy.isNotEmpty) {
          if (data.StampDutyPaidBy == "FP") {
            selectedStampDutyPaidBy.value = StaticData.stampDutyPaidByLists[1];
          } else if (data.StampDutyPaidBy == "SP") {
            selectedStampDutyPaidBy.value = StaticData.stampDutyPaidByLists[2];
          } else {
            // selectedStampDutyPaidBy.value = StaticData.stampDutyPaidByLists[0];
          }
        }
        if (data.DescriptionOfDocument.isNotEmpty) {
          descOfAgreementController.text = data.DescriptionOfDocument;
        }
      } else {
        print("No data found.");
      }
    } catch (e) {
      print("Error loading details: $e");
    }
  }

  Future<void> fetchArticleCodes() async {
    try {
      Map<String, dynamic> responseJson = await networkApiServices
          .postApi(url: ApiUrls.fetchArticleCodesApiUrl, body: {
        ApiBodyKey.stateCode: fetchedState.value,
      });
      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
        ///Api success
        isFetchingArticleCodes.value = false;
        List<dynamic> fetchedData =
            await responseJson[ApiResponseKeys.responseData];
        debugPrint("$fetchedData");
        ApiResponseData responseData = ApiResponseData.fromJson(responseJson);
        articles.assignAll(responseData.articles);
      } else if (responseJson[ApiResponseKeys.responseVal] ==
          ApiResponse.failure) {
        ///No data
        isFetchingArticleCodes.value = false;
      } else {
        isFetchingArticleCodes.value = false;
        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.reason].toString());
      }
    } on NoInternetException catch (e) {
      isFetchingArticleCodes.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on RequestTimeOutException catch (e) {
      isFetchingArticleCodes.value = false;
      WidgetUtils.showRequestTimeoutPopUp();
    } on FetchDataException catch (e) {
      isFetchingArticleCodes.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isFetchingArticleCodes.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  Future<void> fetchArticleDetailsByArticleDigitalCode(
      {required String digitalCode}) async {
    try {
      Map<String, dynamic> responseJson = await networkApiServices
          .postApi(url: ApiUrls.fetchArticleCodesApiUrl, body: {
        ApiBodyKey.stateCode: fetchedState.value,
        ApiBodyKey.digitalCode: digitalCode,
      });
      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
        ///Api success
        isFetchingArticleCodes.value = false;
        List<dynamic> fetchedData =
            await responseJson[ApiResponseKeys.responseData];
        debugPrint("$fetchedData");
        ApiResponseData responseData = ApiResponseData.fromJson(responseJson);
        selectedArticle.value = responseData.articles[0];
        debugPrint(
            'selectedArticle : ${selectedArticle.value?.ArticleDescription}');
      } else if (responseJson[ApiResponseKeys.responseVal] ==
          ApiResponse.failure) {
        ///No data
        isFetchingArticleCodes.value = false;
      } else {
        isFetchingArticleCodes.value = false;
        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.reason].toString());
      }
    } on NoInternetException catch (e) {
      isFetchingArticleCodes.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on RequestTimeOutException catch (e) {
      isFetchingArticleCodes.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on FetchDataException catch (e) {
      isFetchingArticleCodes.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isFetchingArticleCodes.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  Future<void> retrieveTrueCopyTransNo() async {
    var trueCopyTransNo =
        (await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
                key: SharedPreferenceKeys.trueCopyTranNo)) ??
            '';
    fetchedTrueCopyTransNo.value = trueCopyTransNo;
    print('Fetched trueCopyTransNo from preferences : $trueCopyTransNo');
  }

  Future<void> calculateStampDutyAmount(
      {required String considerationPrice}) async {
    try {
      isFetchingStampDutyAmount.value = true;
      Map<String, dynamic> responseJson = await networkApiServices
          .postApi(url: ApiUrls.calculateStampDutyAmountApiUrl, body: {
        ApiBodyKey.stateCode: fetchedState.value,
        ApiBodyKey.DDEUniqueId: fetchedTrueCopyTransNo.value,
        ApiBodyKey.articleDigitalCode:
            selectedArticle.value?.DigitalCode.toString(),
        ApiBodyKey.considerationPrice: considerationPrice,
      });
      stampDutyAmountController.text = '......';
      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
        ///Api success
        isFetchingStampDutyAmount.value = false;
        var fetchedData = await responseJson[ApiResponseKeys.responseData];
        stampDutyAmountController.text =
            fetchedData["CalculatedStampDutyAmount"].toString() != null &&
                    fetchedData["CalculatedStampDutyAmount"]
                        .toString()
                        .isNotEmpty
                ? fetchedData["CalculatedStampDutyAmount"].toString()
                : '';
        enableStampDutyKeyboard.value = false;
        if (kDebugMode) {
          print("$fetchedData");
        }
      } else {
        isFetchingStampDutyAmount.value = false;
        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.reason].toString());
      }
    } on NoInternetException catch (e) {
      isFetchingStampDutyAmount.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on RequestTimeOutException catch (e) {
      isFetchingStampDutyAmount.value = false;
    } on FetchDataException catch (e) {
      isFetchingStampDutyAmount.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isFetchingStampDutyAmount.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
      Get.offAllNamed(RouteName.loginScreen);
    }
  }

  Future<void> fetchFirstPartyName() async {
    TrueCopyDDESigningModel data =
        await _dbHelper.queryAllDataFromTrueCopyDDESigning();
    if (data.FirstPartyName.isNotEmpty) {
      print("First party name: ${data.FirstPartyName}");
      print("******************************");
      stampDutyPaidByList.value.add(data.FirstPartyName);
      print(stampDutyPaidByList.value);
    } else {
      debugPrint('First party data not found');
    }
  }

  Future<void> fetchSecondPartyName() async {
    TrueCopyDDESigningModel data =
        await _dbHelper.queryAllDataFromTrueCopyDDESigning();
    if (data.SecondPartyName.isNotEmpty) {
      print("Second party name: ${data.SecondPartyName}");
      print("******************************");
      stampDutyPaidByList.value.add(data.SecondPartyName);
      isFetchingPartyData.value = false;
      print(stampDutyPaidByList.value);
    } else {
      debugPrint('First party data not found');
    }

    isFetchingPartyData.value = false;
  }

  Future<void> handleStampPaperContinue() async {
    try {
      debugPrint('Initiate save Stamp paper details in DB');
      TrueCopyDDESigningModel existingRecords =
          await _dbHelper.queryAllDataFromTrueCopyDDESigning();

      debugPrint('*******************');
      debugPrint(fetchedState.value);
      debugPrint(considerationPrice.value);
      debugPrint(
        (considerationPrice.value.isNotEmpty &&
                    ((fetchedState.value == "MP" ||
                        fetchedState.value == "MH" ||
                        fetchedState.value == "WB"))
                ? StringHelper.formatDouble(
                        double.parse(considerationPrice.value))
                    .toString()
                : StringHelper.doubleToInt(
                    double.parse(considerationPrice.value)))
            .toString(),
      );
      TrueCopyDDESigningModel updatedModel = existingRecords.copyWith(
        ArticleCode: selectedArticle.value!.DigitalCode.toString(),
        ConsiderationPrice: considerationPrice.value,
        DescriptionOfDocument: descOfAgreementController.text,
        PurposeOfAffidavit: selectedPurposeOfAffidavit.value.isNotEmpty &&
                selectedPurposeOfAffidavit.value !=
                    StaticData.purposeOfAffidavitLists[0]
            ? selectedPurposeOfAffidavit.value
            : '',

        ///StampDutyPaidBy value should be Name of party
        StampDutyPaidBy:
            selectedStampDutyPaidBy.value == 'First Party' ? "FP" : "SP",
        StampDutyAmount: stampDutyAmountController.text,
      );

      debugPrint(descOfAgreementController.text);
      debugPrint('*******************Latest model ************ $updatedModel');

      await _dbHelper
          .insertOrUpdateTrueCopyDDESigningData(
              trueCopyDDESigningModel: updatedModel)
          .then((success) {
        debugPrint("Stamp Paper Details saved successfully.");
        tabbarViewModel.markTabAsCompleted(1);
        tabbarViewModel.markTabAsCompleted(2);
        tabbarViewModel.markTabAsCompleted(3);
        tabbarViewModel.nextTab();
      });
      signatoryDetailsViewModel.onInit();
      signatoryDetailsViewModel.resetAllFields();
    } catch (e) {
      WidgetUtils.showToast(message: 'Error saving Stamp Paper Details');
      debugPrint("Error saving details: $e");
    }
  }

  // Selected article
  var selectedArticle = Rxn<Article>();

  void setSelectedArticle(Article? article) {
    selectedArticle.value = article;
  }

  bool isValidArticle() {
    debugPrint(
        'Valid article : ${selectedArticle.value == null ? false : selectedArticle.value!.ArticleDescription.toString().isNotEmpty && selectedArticle.value?.ArticleDescription.toString() == 'Affidavit ' && selectedPurposeOfAffidavit.value != null && selectedPurposeOfAffidavit.value.isNotEmpty && selectedPurposeOfAffidavit.value != 'Select' ? true : selectedArticle.value!.ArticleDescription.isNotEmpty && selectedArticle.value?.ArticleDescription.toString() != 'Affidavit ' ? true : false}');
    return selectedArticle.value == null
        ? false
        : selectedArticle.value!.ArticleDescription.toString().isNotEmpty &&
                selectedArticle.value?.ArticleDescription.toString() ==
                    'Affidavit ' &&
                selectedPurposeOfAffidavit.value != null &&
                selectedPurposeOfAffidavit.value.isNotEmpty &&
                selectedPurposeOfAffidavit.value != 'Select'
            ? true
            : selectedArticle.value!.ArticleDescription.isNotEmpty &&
                    selectedArticle.value?.ArticleDescription.toString() !=
                        'Affidavit '
                ? true
                : false;
  }

  bool isValidConsiderationPrice() {
    return considerationPrice.value.length > 1 &&
        considerationPriceController.text.length > 1;
  }

  bool isValidStampDutyAmount() {
    return stampDutyAmountController.text.length > 1;
  }

  bool isPriceGreaterThanTen({required String amount}) {
    try {
      double price = double.parse(amount);
      print("Valid price format: ${price > 10.0}");
      return price >= 10.0;
    } catch (e) {
      print("Invalid price format: $amount");
      return false;
    }
  }

  bool isValidDescOfAgreement() {
    return descOfAgreementController.text.length > 3 &&
        descOfAgreementController.text != "Please select purpose  of Affidavit";
  }

  bool isValidStampDutyPaidBy() {
    print(selectedStampDutyPaidBy.value);
    return (selectedStampDutyPaidBy.value.isNotEmpty &&
        selectedStampDutyPaidBy.value != StaticData.stampDutyPaidByLists[0]);
  }

  bool isValidPurposeOfAffidavit() {
    return (selectedPurposeOfAffidavit.value.isNotEmpty &&
        selectedPurposeOfAffidavit.value !=
            StaticData.purposeOfAffidavitLists[0]);
  }

//Added by Shubham
  void validateForm() {
    if (isStampPaperRequired.value) {
      isFormValid.value = isValidArticle() &&
          isValidConsiderationPrice() &&
          isValidStampDutyAmount() &&
          isValidStampDutyPaidBy() &&
          isValidDescOfAgreement();
    } else {
      isFormValid.value = isValidArticle() &&
          isValidConsiderationPrice() &&
          isValidDescOfAgreement();
    }
  }

  void resetAlFields() {
    stampDutyAmountController.clear();
    considerationPriceController.clear();
    descOfAgreementController.clear();
    //selectedStampDutyPaidBy.value = 'Select';
    selectedPurposeOfAffidavit.value = 'Select';
    selectedArticle.value = null;
  }
}
