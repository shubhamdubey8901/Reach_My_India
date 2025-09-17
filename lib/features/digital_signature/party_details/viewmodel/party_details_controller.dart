// ignore_for_file: avoid_print

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/data/rmi_sqflite_db/database_helper.dart';
import 'package:reachmyindia_repo/data/rmi_sqflite_db/db_helper_constants.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/keys.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/sharedpreference_services.dart';
import 'package:reachmyindia_repo/exceptions/exceptions.dart';
import 'package:reachmyindia_repo/features/dashboard/view/dashboard_helper.dart';
import 'package:reachmyindia_repo/features/digital_signature/model/truecopy_dde_signing/truecopy_dde_signing_model.dart';

// import 'package:reachmyindia_repo/features/digital_signature/party_details/db_helper/db_helper.dart';
import 'package:reachmyindia_repo/features/digital_signature/party_details/model/party_details_model.dart';
import 'package:reachmyindia_repo/features/digital_signature/signatory_details/model/dde_document_type_model/dde_document_type_model.dart';
import 'package:reachmyindia_repo/features/digital_signature/signatory_details/model/signatory_model/signatory_model.dart';
import 'package:reachmyindia_repo/features/digital_signature/signatory_details/viewmodel/signatory_controller.dart';
import 'package:reachmyindia_repo/features/digital_signature/stamppaper_details/viewmodel/stamp_paper_viewmodel.dart';
import 'package:reachmyindia_repo/features/digital_signature/tabbars/viewmodels/tabbar_viewmodel.dart';
import 'package:reachmyindia_repo/network/api_helper.dart';
import 'package:reachmyindia_repo/network/network_api_services.dart';
import 'package:reachmyindia_repo/utils/api_params.dart';
import 'package:reachmyindia_repo/utils/remote_urls.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class PartyDetailsController extends GetxController {
  final firstPartyNameController = TextEditingController();
  final firstPartyIdProofController = TextEditingController();

  ///Commenting mobile no for now
  //final firstPartyMobileNumberController = TextEditingController();
  final firstPartyPinCodeController = TextEditingController();
  final firstPartySelectedProofController = TextEditingController();

  final secondPartyNameController = TextEditingController();
  final secondPartyIdProofController = TextEditingController();

  ///Commenting mobile no for now
  final secondPartyMobileNumberController = TextEditingController();
  final secondPartyPinCodeController = TextEditingController();
  final secondPartySelectedProofController = TextEditingController();

  final nameFocusNode = FocusNode();
  final idProofFocusNode = FocusNode();
  SignatoryDetailsViewModel signatoryDetailsViewModel =
  SignatoryDetailsViewModel();

  ///Commenting mobile no for now
  //final mobileNumberFocusNode = FocusNode();
  final pinCodeFocusNode = FocusNode();
  RxBool isEditing = false.obs;

  final secondPartynameFocusNode = FocusNode();
  final secondPartyidProofFocusNode = FocusNode();

  ///Commenting mobile no for now
  //final secondPartymobileNumberFocusNode = FocusNode();
  final secondPartypinCodeFocusNode = FocusNode();
  RxBool secondPartyIsEditing = false.obs;
  RxBool firstPartyIdProofMandatory = true.obs;
  RxBool secondPartyIdProofMandatory = true.obs;

  RxString nameError = ''.obs;
  RxString idProofNumberError = ''.obs;

  ///Commenting mobile no for now
  //RxString mobileNumberError = ''.obs;
  RxString firstPartyPinCodeError = ''.obs;

  RxString secondPartynameError = ''.obs;
  RxString secondPartyidProofNumberError = ''.obs;

  ///Commenting mobile no for now
  //RxString secondPartymobileNumberError = ''.obs;
  //RxString secondPartymobileNumber = ''.obs;

  RxString secondPartypinCodeError = ''.obs;

  var isFormValid = false.obs;
  var firstPartyFormVisible = false.obs;

  var secondPartyisFormValid = false.obs;
  var secondPartyformVisible = false.obs;
  var secondPartydetailsSubmitted = false.obs;

  // RxList<PartyDetailsModel> partyDetailsList = <PartyDetailsModel>[].obs;
  var partyDetails = TrueCopyDDESigningModel().obs;

  RxString firstPartyName = ''.obs;
  RxString FPOfficiallyValidDocumentIDValue = ''.obs;

  ///Commenting mobile no for now
  //RxString mobileNumber = ''.obs;
  RxString FirstPartyPincode = ''.obs;
  RxString FPOfficiallyValidDocumentType = ''.obs;
  RxString SPOfficiallyValidDocumentType = ''.obs;

  final DatabaseHelper _dbHelper = DatabaseHelper();

  var isFirstPartyFormSubmitted = false.obs;
  RxBool isFormSubmitted = false.obs;
  RxBool isFetchingDdeDocuments = true.obs;
  var isseconpartydetailssubmitted = false.obs;
  var isFirstPartyFormCompleted = false.obs;
  var isSecondPartyFormCompleted = false.obs;
  var isFirstPartyPinCodeMandatory = false.obs;
  var isSecondPartyPinCodeMandatory = false.obs;
  var firstPartyPinCodeHintText = 'Pin Code'.obs;

  var firstPartyIdProofLabelText = 'ID Proof Number *'.obs;

  var secondPartyIdProofLabelText = 'ID Proof Number *'.obs;

  var secondPartyPinCodeHintText = 'Pin Code'.obs;

  //  RxList<PartyDetailsModel> seconPartyDetailsList = <PartyDetailsModel>[].obs;

  RxString secondPartyname = ''.obs;
  RxString secondPartyidProofNumber = ''.obs;

  ///Commenting mobile no for now
  //  RxString secondPartymobileNumber = ''.obs;
  RxString secondPartypinCode = ''.obs;
  RxString secondPartyselectedProof = ''.obs;

  // final DatabaseHelper _dbHelper = DatabaseHelper();

  RxBool secondPartyisDataStored = false.obs;
  NetworkApiServices networkApiServices = NetworkApiServices();
  SharedPreferencesService sharedPreferencesService = SharedPreferencesService();
  var ddeDocumentTypesList = <DdeDocumentTypeModel>[].obs;
  var selectedFPDdeDocumentType = Rxn<DdeDocumentTypeModel>();
  var selectedSPDdeDocumentType = Rxn<DdeDocumentTypeModel>();
  var firstPartyIdProofType = ''.obs;
  var firstPartyHint = ''.obs;
  var secondPartyHint = ''.obs;
  var secondPartyIdProofType = ''.obs;
  var isFetchingSignatories = false.obs;
  var isClearingParticipants = false.obs;
  var isDocumentUploading = false.obs;
  var fetchedTrueCopyTransNo = ''.obs;
  var fetchedAddedSignatories = <SignatoryModel>[].obs;

  //Added by Shubham
  final TabbarViewmodel tabbarViewModel = Get.put(TabbarViewmodel());

  Future<void> retrieveTrueCopyTransNo() async {
    var trueCopyTransNo =
        (await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
            key: SharedPreferenceKeys.trueCopyTranNo)) ??
            '';
    print('Fetched trueCopyTransNo from preferences : $trueCopyTransNo');
    fetchedTrueCopyTransNo.value = trueCopyTransNo;
    print('Fetched trueCopyTransNo from preferences : $trueCopyTransNo');
  }

  @override
  void onInit() async {
    super.onInit();
    loadDetails();
    fetchDDEDocumentsTypes();
    retrieveTrueCopyTransNo();
    // await checkTableAndToggleForm();
    isFirstPartyFormCompleted.value = await hasFirstPartyDataInTable();
    isSecondPartyFormCompleted.value = await hasSecondPartyDataInTable();
    seconPartyinitializeFormListeners();
    //Added by Shubham to restrict Tab switching
    if (!isFirstPartyFormCompleted.value && !isSecondPartyFormCompleted.value) {
      tabbarViewModel.markTabAsIncompleted();
    }
  }

  void setFPSelectedDdeDocuments(DdeDocumentTypeModel? documentType) {
    selectedFPDdeDocumentType.value = documentType;
  }

  void setSPSelectedDdeDocuments(DdeDocumentTypeModel? documentType) {
    selectedSPDdeDocumentType.value = documentType;
  }

  Future<void> fetchDDEDocumentsTypes() async {
    try {
      Map<String, dynamic> responseJson = await networkApiServices
          .postApi(url: ApiUrls.fetchDDEDocumentTypes, body: {});
      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
        ///Api success
        isFetchingDdeDocuments.value = false;
        DocumentResponse responseData = DocumentResponse.fromJson(responseJson);
        ddeDocumentTypesList.assignAll(responseData.ResponseData);
        // debugPrint('${ddeDocumentTypesList.value}');
      } else if (responseJson[ApiResponseKeys.responseVal] ==
          ApiResponse.failure) {
        isFetchingDdeDocuments.value = false;
        ddeDocumentTypesList.value = [];
      } else {
        isFetchingDdeDocuments.value = false;
        ddeDocumentTypesList.value = [];
        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.reason].toString());
      }
    } on NoInternetException catch (e) {
      isFetchingDdeDocuments.value = false;
      ddeDocumentTypesList.value = [];
      WidgetUtils.showSnackbar(description: e.toString());
    } on RequestTimeOutException catch (e) {
      isFetchingDdeDocuments.value = false;
      ddeDocumentTypesList.value = [];
      WidgetUtils.showRequestTimeoutPopUp();
    } on FetchDataException catch (e) {
      isFetchingDdeDocuments.value = false;
      ddeDocumentTypesList.value = [];
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isFetchingDdeDocuments.value = false;
      ddeDocumentTypesList.value = [];
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  void seconPartyinitializeFormListeners() {
    secondPartyNameController.addListener(secondPartyValidateNameField);
    if (secondPartyIdProofMandatory.value) {
      secondPartyIdProofController.addListener(validateSPIdProofNumberField);
    }

    ///Commenting mobile no for now
    /*secondPartyMobileNumberController
        .addListener(secondPartyvalidatemobileNumberField);*/
    secondPartyPinCodeController.addListener(validateSecondPartyPinCodeField);
  }

  void initializeFirstPartyListeners() {
    firstPartyNameController.addListener(validateNameField);
    if (firstPartyIdProofMandatory.value) {
      firstPartyIdProofController.addListener(validateFPIdProofNumberField);
    }
    //firstPartyMobileNumberController.addListener(validatemobileNumberField);
    firstPartyPinCodeController.addListener(validateFirstPartyPinCodeField);
  }

  void toggleFormVisibility() {
    firstPartyFormVisible.value = !firstPartyFormVisible.value;
    isFormSubmitted.value = true;
  }

  void handleFirstPartyFormSubmission() async {
    if (isFirstPartyDetailsReadyToSubmit()) {
      await saveFirstPartyDetails();
      await loadDetails();
      print('isEditing.value : ${isEditing.value}');
      if (isEditing.value) {
        checkParticipantsAndClearAll();
      }
      isEditing.value = false;
      signatoryDetailsViewModel.signatoryNameController.clear();
      signatoryDetailsViewModel.signatoryName.value = '';
      signatoryDetailsViewModel.signatoryIdProofType.value = '';
      signatoryDetailsViewModel.signatoryIdProofController.clear();
      signatoryDetailsViewModel.signatoryIDProofValue.value = '';
      signatoryDetailsViewModel.signatoryPermPincodeController.clear();
      signatoryDetailsViewModel.permPincode.value = '';
    }
  }

  Future<void> checkParticipantsAndClearAll() async {
    try {
      print('checkParticipantsAndClearAll called');
      isFetchingSignatories.value = true;
      Map<String, dynamic> responseJson = await networkApiServices
          .postApi(url: ApiUrls.fetchAddedSignatoryDetailsApiUrl, body: {
        ApiBodyKey.uniqueID: fetchedTrueCopyTransNo.value,
      });
      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
        ///Api success
        List<dynamic> fetchedData =
        await responseJson[ApiResponseKeys.responseData];
        debugPrint("$fetchedData");
        SignatoryApiResponseData responseData =
        SignatoryApiResponseData.fromJson(responseJson);
        fetchedAddedSignatories.assignAll(responseData.signatories);
        if (fetchedAddedSignatories.isNotEmpty) {
          await clearAllParticipantsTransactionId();
        }
        signatoryDetailsViewModel.onInit();
        debugPrint('${fetchedAddedSignatories.value}');
        isFetchingSignatories.value = false;
      } else if (responseJson[ApiResponseKeys.responseVal] ==
          ApiResponse.failure) {
        ///Api success
        fetchedAddedSignatories.value = [];
        debugPrint('${fetchedAddedSignatories.value}');
        isFetchingSignatories.value = false;
        signatoryDetailsViewModel.onInit();
      } else {
        fetchedAddedSignatories.value = [];
        isFetchingSignatories.value = false;
        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.reason].toString());
      }
    } on NoInternetException catch (e) {
      fetchedAddedSignatories.value = [];
      isFetchingSignatories.value = false;
      //WidgetUtils.showNoInternetPopUp();
    } on RequestTimeOutException catch (e) {
      isFetchingSignatories.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on FetchDataException catch (e) {
      isFetchingSignatories.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isFetchingSignatories.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  Future<void> clearAllParticipantsTransactionId() async {
    try {
      isClearingParticipants.value = true;
      var responseJson = await networkApiServices
          .postApi(url: ApiUrls.deleteSignatoriesByUniqueIdApi, body: {
        ApiBodyKey.uniqueID: fetchedTrueCopyTransNo.value,
      });
      if (responseJson[ApiResponseKeys.status] == ApiResponse.successS) {
        signatoryDetailsViewModel.onInit();
      } else {
        isDocumentUploading.value = false;
      }
    } on NoInternetException catch (e) {
      isClearingParticipants.value = false;
      WidgetUtils.showNoInternetPopUp();
    } on RequestTimeOutException catch (e) {
      isClearingParticipants.value = false;
      WidgetUtils.showRequestTimeoutPopUp();
    } on FetchDataException catch (e) {
      isClearingParticipants.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isClearingParticipants.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  bool isFirstPartyDetailsReadyToSubmit() {
    print(
        'isFirstPartyPinCodeMandatory is mandatory ${isFirstPartyPinCodeMandatory
            .value}');
    print(
        'firstPartyIdProofMandatory is mandatory ${firstPartyIdProofMandatory
            .value}');
    print("************");

    return (firstPartyName.value.isNotEmpty ||
        firstPartyNameController.text.isNotEmpty) &&
        (firstPartyIdProofMandatory.value
            ? FPOfficiallyValidDocumentType.value.isNotEmpty
            : true) &&

        ///Commenting mobile no for now
        //mobileNumber.value.isNotEmpty &&
        (isFirstPartyPinCodeMandatory.value
            ? firstPartyPinCodeController.text.isNotEmpty
            : true) &&
        (firstPartyIdProofMandatory.value
            ? firstPartyIdProofController.text.isNotEmpty
            : true) &&
        nameError.value.isEmpty &&
        idProofNumberError.value.isEmpty &&

        ///Commenting mobile no for now
        //mobileNumberError.value.isEmpty &&
        firstPartyPinCodeError.value.isEmpty;
  }

  void deleteAllDetailsAndOpenForm() async {
    await loadDetails();
    await firstPartyDeleteAllDetails();
    await loadDetails();
    isEditing.value = false;
    tabbarViewModel.markTabAsIncompleted();
    if (secondPartyname.isNotEmpty) {
      secondPartyformVisible.value = false;
      secondPartyIsEditing.value = false;
    }
  }

  Future<bool> hasFirstPartyDataInTable() async {
    TrueCopyDDESigningModel data =
    await _dbHelper.queryAllDataFromTrueCopyDDESigning();
    print("******************************");
    return data.FirstPartyName.isNotEmpty &&
        (firstPartyIdProofMandatory.value
            ? data.FPOfficiallyValidDocumentType.isNotEmpty
            : true) &&
        (firstPartyIdProofMandatory.value
            ? data.FPOfficiallyValidDocumentIDValue.isNotEmpty
            : true);
    // (isFirstPartyPinCodeMandatory.value ? data.FirstPartyPincode.isNotEmpty : true) &&
    // && data.FPOfficiallyValidDocumentType.isNotEmpty;
  }

  Future<bool> hasSecondPartyDataInTable() async {
    TrueCopyDDESigningModel data =
    await _dbHelper.queryAllDataFromTrueCopyDDESigning();
    print("Fetched data from Second party table: $data");
    secondPartyname.value =
    data.SecondPartyName.isNotEmpty ? data.SecondPartyName : '';
    return data.SecondPartyName.isNotEmpty &&
        (secondPartyIdProofMandatory.value
            ? data.SPOfficiallyValidDocumentIDValue.isNotEmpty
            : true) &&
        (isSecondPartyPinCodeMandatory.value
            ? data.SecondPartyPincode.isNotEmpty
            : true) &&
        (secondPartyIdProofMandatory.value
            ? data.SPOfficiallyValidDocumentType.isNotEmpty
            : true);
  }

  Future<void> saveFirstPartyDetails() async {
    try {
      TrueCopyDDESigningModel existingRecords =
      await _dbHelper.queryAllDataFromTrueCopyDDESigning();

      TrueCopyDDESigningModel updatedModel = existingRecords.copyWith(
          FirstPartyName: firstPartyNameController.text.toString(),
          FPOfficiallyValidDocumentIDValue:
          firstPartyIdProofController.text.isNotEmpty
              ? firstPartyIdProofController.text
              : FPOfficiallyValidDocumentIDValue.value,

          ///Commenting mobile no for now
          //PartyPrimaryMobileNo: mobileNumber.value,
          FPOfficiallyValidDocumentType:
          FPOfficiallyValidDocumentType.value.toString(),
          FirstPartyPincode: firstPartyPinCodeController.text.isNotEmpty
              ? firstPartyPinCodeController.text
              : '');

      debugPrint('*******************Latest model ************ $updatedModel');

      await _dbHelper
          .insertOrUpdateTrueCopyDDESigningData(
          trueCopyDDESigningModel: updatedModel)
          .then((success) {
        print("First Party Details saved successfully.");
        fetchTrueCopyDDESigningModel();
        print('existingRecords');
        print('$existingRecords');
        print('partyDetails.value');
        print(partyDetails.value);
        if (partyDetails.value != null) {
          debugPrint("Saved Data:");
          debugPrint("FirstPartyName: ${partyDetails.value.FirstPartyName}");
          debugPrint(
              "FPOfficiallyValidDocumentIDValue: ${partyDetails.value
                  .FPOfficiallyValidDocumentIDValue}");
          // debugPrint(
          //     "PartyPrimaryMobileNo: ${partyDetails.value.PartyPrimaryMobileNo}");
          debugPrint(
              "FirstPartyPincode: ${partyDetails.value.FirstPartyPincode}");
          debugPrint(
              "FPOfficiallyValidDocumentType: ${partyDetails.value
                  .FPOfficiallyValidDocumentType}");

          isFirstPartyFormCompleted.value = true;
          firstPartyFormVisible.value = false;
          isFormSubmitted.value = true;
          // resetFirstPartyFields();
          loadDetails();
        } else {
          print("No record found in the database.");
        }
      });
    } catch (e) {
      print("Error saving details: $e");
    }
  }

  Future<void> fetchTrueCopyDDESigningModel() async {
    final fetchedModel = await _dbHelper.queryAllDataFromTrueCopyDDESigning();
    if (fetchedModel != null) {
      partyDetails.value = fetchedModel;
    }
  }

  void editDetails() {
    loadDetails().then((_) {
      firstPartyNameController.text = firstPartyName.value.toString();
      firstPartyIdProofController.text =
          FPOfficiallyValidDocumentIDValue.value.toString();

      ///Commenting mobile no for now
      //firstPartyMobileNumberController.text = mobileNumber.value.toString();
      firstPartyPinCodeController.text = FirstPartyPincode.value.toString();
      firstPartySelectedProofController.text =
          FPOfficiallyValidDocumentType.value.toString();

      firstPartyFormVisible.value = true;
    });
  }

  void validateNameField() {
    nameError.value =
    firstPartyName.value.isEmpty || firstPartyNameController.text.isEmpty
        ? 'Name is required'
        : !RegExp(r"^[A-Za-z-' ]+$").hasMatch(firstPartyName.value) ||
        // (!RegExp(r"^[A-Za-z-' ]{4,}$")
        //Modified by Shubham
        (!RegExp(r"^[A-Za-z-' ]{3,}$")
            .hasMatch(firstPartyNameController.text))
    // ? 'Invalid Name'
        ? 'Enter valid name'
        : '';
  }

/*
  void validateIdProofNumberField() {
    if (FPOfficiallyValidDocumentType.value.isEmpty) {
      idProofNumberError.value = 'Please select an ID Proof';
      return;
    }

    switch (FPOfficiallyValidDocumentType.value) {
      case 'Aadhaar Card':
        idProofNumberError.value =
            FPOfficiallyValidDocumentIDValue.value.isEmpty
                ? 'Enter Aadhaar Number'
                : !RegExp(r'^\d{12}$')
                        .hasMatch(FPOfficiallyValidDocumentIDValue.value)
                    ? 'Enter valid Aadhaar ID'
                    : '';
        break;

      case 'Voter ID Card':
        idProofNumberError.value =
            FPOfficiallyValidDocumentIDValue.value.isEmpty
                ? 'Enter Voter ID '
                : !RegExp(r'^[A-Z,a-z]{3}[0-9]{7}$')
                        .hasMatch(FPOfficiallyValidDocumentIDValue.value)
                    ? 'Invalid VOTER ID'
                    : '';
        break;

      case 'PAN Card':
        idProofNumberError.value =
            FPOfficiallyValidDocumentIDValue.value.isEmpty
                ? 'Enter PAN number'
                : !RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]$')
                        .hasMatch(FPOfficiallyValidDocumentIDValue.value)
                    ? 'Enter valid Pan number'
                    : '';
        break;

      case 'Passport':
        idProofNumberError.value =
            FPOfficiallyValidDocumentIDValue.value.isEmpty
                ? 'Enter Passport Number'
                : !RegExp(r'^[A-Z][0-9]{7}$')
                        .hasMatch(FPOfficiallyValidDocumentIDValue.value)
                    ? 'Enter valid Passport'
                    : '';
        break;

      default:
        idProofNumberError.value = '';
    }
  }
*/

  void validateFPIdProofNumberField() {
    if (FPOfficiallyValidDocumentType.value.isEmpty) {
      idProofNumberError.value = 'Please select an ID Proof';
      return;
    }

    switch (firstPartyIdProofType.value) {
    ///Will add Aadhaar later
/*
      case 'Aadhaar Card':
        signatoryIdProofNumberError.value = signatoryIDProofValue.value.isEmpty
            ? 'Aadhaar Number is required'
            : !RegExp(r'^\d{12}$').hasMatch(signatoryIDProofValue.value)
                ? 'Invalid Aadhaar Number'
                : '';
        break;
*/

      case 'voter id':
        idProofNumberError.value =
        FPOfficiallyValidDocumentIDValue.value.isEmpty ||
            firstPartyIdProofController.text.isEmpty
            ? 'Voter ID is required'
            : !RegExp(r'^[A-Z,a-z]{3}[0-9]{7}$')
            .hasMatch(FPOfficiallyValidDocumentIDValue.value)
            ? 'Invalid Voter ID '
            : '';
        break;

      case 'panno':
        idProofNumberError.value =
        FPOfficiallyValidDocumentIDValue.value.isEmpty ||
            firstPartyIdProofController.text.isEmpty
            ? 'PAN number is required'
            : !RegExp(r'^[A-Z,a-z]{5}[0-9]{4}[A-Z,a-z]{1}$')
            .hasMatch(FPOfficiallyValidDocumentIDValue.value)
            ? 'Invalid PAN Card '
            : '';
        break;
    /*    case 'driving license':
        idProofNumberError.value =
            FPOfficiallyValidDocumentIDValue.value.isEmpty
                ? 'Driving License is required'
                : !RegExp(r'^[A-Z,a-z]{5}[0-9]{4}[A-Z,a-z]{1}$')
                        .hasMatch(FPOfficiallyValidDocumentType.value)
                    ? 'Invalid Driving License'
                    : '';
        break;*/
      case 'driving license':
        idProofNumberError.value =
        FPOfficiallyValidDocumentIDValue.value.isEmpty ||
            firstPartyIdProofController.text.isEmpty
            ? 'Driving license is required'
            : !RegExp(r'^[A-Z]{2}\d{13}$')
            .hasMatch(FPOfficiallyValidDocumentIDValue.value)
            ? 'Invalid Driving License'
            : '';
        break;

      case 'passport':
        idProofNumberError.value =
        FPOfficiallyValidDocumentIDValue.value.isEmpty ||
            firstPartyIdProofController.text.isEmpty
            ? 'Passport is required'
            : !RegExp(r'^[A-Z][0-9]{7}$')
            .hasMatch(FPOfficiallyValidDocumentIDValue.value)
            ? 'Invalid Passport Number'
            : '';
        break;

/*      case 'others':
        idProofNumberError.value =
            FPOfficiallyValidDocumentIDValue.value.isEmpty
                ? 'Enter other ID details'
                : FPOfficiallyValidDocumentIDValue.value.length == 12 ||
                        FPOfficiallyValidDocumentIDValue.value.length < 3 ||
                        FPOfficiallyValidDocumentIDValue.value.length > 30
                    ? 'Please enter valid other ID'
                    : '';
        break;*/
      case 'others':
        idProofNumberError.value =
        FPOfficiallyValidDocumentIDValue.value.isEmpty ||
            firstPartyIdProofController.text.isEmpty
            ? 'Other ID is required'
            : !RegExp(r'^(?!\d{12,}$)[A-Za-z0-9\- ]{3,25}$')
            .hasMatch(FPOfficiallyValidDocumentIDValue.value)
            ? 'Please enter valid other ID'
            : '';
        break;

      default:
        idProofNumberError.value = '';
    }
  }

  void validateSPIdProofNumberField() {
    if (secondPartyIdProofMandatory.value &&
        secondPartyidProofNumber.value.isEmpty &&
        secondPartyIdProofType.value == '') {
      secondPartyidProofNumberError.value = 'Please enter ID';
      return;
    }

    switch (secondPartyIdProofType.value) {
    ///Will add Aadhaar later
/*
      case 'Aadhaar Card':
        signatoryIdProofNumberError.value = signatoryIDProofValue.value.isEmpty
            ? 'Aadhaar Number is required'
            : !RegExp(r'^\d{12}$').hasMatch(signatoryIDProofValue.value)
                ? 'Invalid Aadhaar Number'
                : '';
        break;
*/

      case 'voter id':
        secondPartyidProofNumberError.value =
        secondPartyidProofNumber.value.isEmpty ||
            secondPartyIdProofController.text.isEmpty
            ? 'Voter ID is required'
            : !RegExp(r'^[A-Z,a-z]{3}[0-9]{7}$')
            .hasMatch(secondPartyidProofNumber.value)
            ? 'Invalid Voter ID '
            : '';
        break;

      case 'panno':
        secondPartyidProofNumberError.value =
        secondPartyidProofNumber.value.isEmpty ||
            secondPartyIdProofController.text.isEmpty
            ? 'PAN number is required'
            : !RegExp(r'^[A-Z,a-z]{5}[0-9]{4}[A-Z,a-z]{1}$')
            .hasMatch(secondPartyidProofNumber.value)
            ? 'Invalid PAN Card '
            : '';
        break;
    /*     case 'driving license':
        secondPartyidProofNumberError.value =
            secondPartyidProofNumber.value.isEmpty
                ? 'Driving License is required'
                : !RegExp(r'^[A-Z,a-z]{5}[0-9]{4}[A-Z,a-z]{1}$')
                        .hasMatch(secondPartyidProofNumber.value)
                    ? 'Invalid Driving License'
                    : '';
        break;*/
      case 'driving license':
        secondPartyidProofNumberError.value =
        secondPartyidProofNumber.value.isEmpty ||
            secondPartyIdProofController.text.isEmpty
            ? 'Driving License is required'
            : !RegExp(r'^[A-Z]{2}\d{13}$')
            .hasMatch(secondPartyidProofNumber.value)
            ? 'Invalid Driving License'
            : '';
        break;

      case 'passport':
        secondPartyidProofNumberError.value =
        secondPartyidProofNumber.value.isEmpty ||
            secondPartyIdProofController.text.isEmpty
            ? 'Passport is required'
            : !RegExp(r'^[A-Z][0-9]{7}$')
            .hasMatch(secondPartyidProofNumber.value)
            ? 'Invalid Passport Number'
            : '';
        break;

/*      case 'others':
        secondPartyidProofNumberError.value =
            secondPartyidProofNumber.value.isEmpty
                ? 'Enter other ID details'
                : secondPartyidProofNumber.value.length == 12 ||
                        secondPartyidProofNumber.value.length < 3 ||
                        secondPartyidProofNumber.value.length > 30
                    ? 'Please enter valid other ID'
                    : '';
        break;*/
      case 'others':
        secondPartyidProofNumberError.value =
        (secondPartyidProofNumber.value.isEmpty ||
            secondPartyIdProofController.text.isEmpty)
            ? 'Enter other ID details'
            : !RegExp(r'^(?!\d{12,}$)[A-Za-z0-9\- ]{3,25}$')
            .hasMatch(secondPartyidProofNumber.value)
            ? 'Please enter valid other ID'
            : '';
        break;

      default:
        secondPartyidProofNumberError.value = '';
    }
  }

  ///Commenting mobile no for now
  /* void validatemobileNumberField() {
    mobileNumberError.value = mobileNumber.value.isEmpty
        ? 'Mobile Number is required'
        : !RegExp(r'^[6789]\d{9}$').hasMatch(mobileNumber.value)
            ? 'Invalid Mobile Number'
            : '';
  }*/

  void validateFirstPartyPinCodeField() {
    if (isFirstPartyPinCodeMandatory.value) {
      firstPartyPinCodeError.value = FirstPartyPincode.value.isEmpty
          ? 'Pin Code is required'
          : !RegExp(r'^[0-9]{6}$').hasMatch(FirstPartyPincode.value)
          ? 'Invalid PinCode'
          : '';
    } else {
      if (firstPartyPinCodeController.text.isNotEmpty) {
        firstPartyPinCodeError.value = FirstPartyPincode.value.isEmpty
            ? 'Pin Code is required'
            : !RegExp(r'^[0-9]{6}$').hasMatch(FirstPartyPincode.value)
            ? 'Invalid PinCode'
            : '';
      } else {
        firstPartyPinCodeError.value = '';
      }
    }
  }

  void validateSecondPartyPinCodeField() {
    if (isSecondPartyPinCodeMandatory.value) {
      secondPartypinCodeError.value = secondPartypinCode.value.isEmpty
          ? 'Pin Code is required'
          : !RegExp(r'^[0-9]{6}$').hasMatch(secondPartypinCode.value)
          ? 'Invalid PinCode'
          : '';
    } else {
      if (secondPartypinCode.value.isNotEmpty) {
        secondPartypinCodeError.value = secondPartypinCode.value.isEmpty
            ? 'Pin Code is required'
            : !RegExp(r'^[0-9]{6}$').hasMatch(secondPartypinCode.value)
            ? 'Invalid PinCode'
            : '';
      } else {
        secondPartypinCodeError.value = '';
      }
    }
  }

  bool secondPartyDetailsReadyToSubmit() {
    return (secondPartyname.value.isNotEmpty ||
        secondPartyNameController.text.isNotEmpty) &&

        ///Commenting mobile no for now
        // secondPartymobileNumber.value.isNotEmpty &&
        (secondPartyIdProofMandatory.value
            ? SPOfficiallyValidDocumentType.value.isNotEmpty
            : true) &&
        (isSecondPartyPinCodeMandatory.value
            ? secondPartyPinCodeController.text.isNotEmpty
            : true) &&
        secondPartynameError.value.isEmpty &&
        secondPartypinCodeError.value.isEmpty &&
        secondPartyidProofNumberError.value.isEmpty;

    ///Commenting mobile no for now
    // secondPartymobileNumberError.value.isEmpty &&
    // && secondPartypinCodeError.value.isEmpty;
  }

  Future<void> loadDetails() async {
    try {
      TrueCopyDDESigningModel data =
      await _dbHelper.queryAllDataFromTrueCopyDDESigning();

      print('************Load details************');
      print('************Fetched from DB************');
      print('$data');
      print('************************');

      if (data != null) {
        print("Fetched data from database: $data");

        ///This is the pincode of the first/ second party in the debt agreement,
        ///currently mandatory for West Bengal (WB) & Madhya Pradesh (MP) states.
        if (data.State.isNotEmpty &&
            (data.State != 'KA' && data.State != 'RJ' && data.State != 'MH')) {
          isFirstPartyPinCodeMandatory.value = true;
          isSecondPartyPinCodeMandatory.value = true;
          firstPartyPinCodeHintText.value = 'Pin Code *';
          secondPartyPinCodeHintText.value = 'Pin Code *';
          firstPartyHint.value = "Select ID *";
          secondPartyHint.value = "Select ID *";
        } else {
          isFirstPartyPinCodeMandatory.value = false;
          isSecondPartyPinCodeMandatory.value = false;
          firstPartyPinCodeHintText.value = 'Pin Code';
          secondPartyPinCodeHintText.value = 'Pin Code';
          firstPartyHint.value = "Select ID";
          secondPartyHint.value = "Select ID";
        }

        if (data.State.isNotEmpty && (data.State != "WB")) {
          firstPartyIdProofMandatory.value = false;
          firstPartyIdProofLabelText.value = 'ID Proof Number';
          secondPartyIdProofMandatory.value = false;
          secondPartyIdProofLabelText.value = 'ID Proof Number';
        } else {
          firstPartyIdProofMandatory.value = true;
          firstPartyIdProofLabelText.value = 'ID Proof Number *';
          secondPartyIdProofMandatory.value = true;
          secondPartyIdProofLabelText.value = 'ID Proof Number *';
        }

        ///Fetching First Party
        if (await hasFirstPartyDataInTable()) {
          firstPartyNameController.text = data.FirstPartyName.toString();
          firstPartyName.value = data.FirstPartyName.toString();
          if (data.FPOfficiallyValidDocumentType == "panno") {
            FPOfficiallyValidDocumentType.value =
                data.FPOfficiallyValidDocumentType;
            firstPartyHint.value = "Pan Number";
          } else if (data.FPOfficiallyValidDocumentType == "driving license") {
            FPOfficiallyValidDocumentType.value =
                data.FPOfficiallyValidDocumentType;
            firstPartyHint.value = "Driving License";
          } else if (data.FPOfficiallyValidDocumentType == "voter id") {
            FPOfficiallyValidDocumentType.value =
                data.FPOfficiallyValidDocumentType;
            firstPartyHint.value = "Voter Id";
          } else if (data.FPOfficiallyValidDocumentType == "passport") {
            FPOfficiallyValidDocumentType.value =
                data.FPOfficiallyValidDocumentType;
            firstPartyHint.value = "Passport";
          } else if (data.FPOfficiallyValidDocumentType == "others") {
            FPOfficiallyValidDocumentType.value =
                data.FPOfficiallyValidDocumentType;
            firstPartyHint.value = "Others";
          }
          firstPartyIdProofController.text =
          data.FPOfficiallyValidDocumentIDValue.isNotEmpty
              ? data.FPOfficiallyValidDocumentIDValue
              : '';
          firstPartyPinCodeController.text =
          data.FirstPartyPincode.isNotEmpty ? data.FirstPartyPincode : '';
          FirstPartyPincode.value =
          data.FirstPartyPincode.isNotEmpty ? data.FirstPartyPincode : '';
          debugPrint('First party details found');
          //isFirstFormCompleted.value = true;

          ///If first party data is there in DB
          firstPartyFormVisible.value = false;
          isFirstPartyFormCompleted.value = true;
          //secondPartyformVisible.value = true;
        } else {
          firstPartyFormVisible.value = true;
          secondPartyformVisible.value = false;
          isFirstPartyFormCompleted.value = false;
        }

        ///Fetching Second Party

        if (await hasSecondPartyDataInTable()) {
          secondPartyname.value = data.SecondPartyName.toString();
          secondPartyNameController.text = data.SecondPartyName.toString();
          secondPartypinCode.value = data.SecondPartyPincode.toString();
          secondPartyidProofNumber.value =
              data.SPOfficiallyValidDocumentIDValue.toString();

          ///Commenting mobile no for now
          //secondPartymobileNumber.value = '';
          secondPartyselectedProof.value =
              data.SPOfficiallyValidDocumentType.toString();

          if (data.SPOfficiallyValidDocumentType == "panno") {
            SPOfficiallyValidDocumentType.value =
                data.SPOfficiallyValidDocumentType;
            secondPartyHint.value = "Pan Number";
          } else if (data.SPOfficiallyValidDocumentType == "driving license") {
            SPOfficiallyValidDocumentType.value =
                data.SPOfficiallyValidDocumentType;
            secondPartyHint.value = "Driving License";
          } else if (data.SPOfficiallyValidDocumentType == "voter id") {
            SPOfficiallyValidDocumentType.value =
                data.SPOfficiallyValidDocumentType;
            secondPartyHint.value = "Voter Id";
          } else if (data.SPOfficiallyValidDocumentType == "passport") {
            SPOfficiallyValidDocumentType.value =
                data.SPOfficiallyValidDocumentType;
            secondPartyHint.value = "Passport";
          } else if (data.SPOfficiallyValidDocumentType == "others") {
            SPOfficiallyValidDocumentType.value =
                data.SPOfficiallyValidDocumentType;
            secondPartyHint.value = "Others";
          }

          secondPartyIdProofController.text =
              data.SPOfficiallyValidDocumentIDValue.toString();
          if (secondPartyIdProofType.value == "Select ID" &&
              secondPartyIdProofController.text.isEmpty) {
            secondPartyidProofNumberError.value = '';
          }
          secondPartyPinCodeController.text =
              data.SecondPartyPincode.toString();
          secondPartyNameController.text = data.SecondPartyName.toString();
          debugPrint('Second party details found');
          secondPartyformVisible.value = false;
          isSecondPartyFormCompleted.value = true;
        } else {
          secondPartyformVisible.value = true;
          secondPartydetailsSubmitted.value = false;
          isSecondPartyFormCompleted.value = false;
        }

        if (isFirstPartyDetailsReadyToSubmit()) {
          isFirstPartyFormCompleted.value = true;
          firstPartyFormVisible.value = false;
        }

        if (secondPartyDetailsReadyToSubmit()) {
          isSecondPartyFormCompleted.value = true;
          secondPartyformVisible.value = false;
        }
        // partyDetailsList.add(TrueCopyDDESigningModel.fromJson(data));

        debugPrint(
            "Fetched data for first party: Name=${firstPartyName
                .value}}, ID Proof=$FPOfficiallyValidDocumentIDValue,Pincode=$FirstPartyPincode, Proof Type=$FPOfficiallyValidDocumentType");
        debugPrint(
            "Fetched data for Second party : Name=${secondPartyname
                .value}, ID Proof=${data
                .SPOfficiallyValidDocumentIDValue}, Pincode=${data
                .SecondPartyPincode}, Proof Type=${data
                .SPOfficiallyValidDocumentType}");
      } else {
        print("No data found.");
      }

      print("Details loaded successfully.");
    } catch (e) {
      print("Error loading details: $e");
    }
  }

  void resetFirstPartyFields() {
    firstPartyName.value = '';
    FPOfficiallyValidDocumentIDValue.value = '';

    ///Commenting mobile no for now
    //mobileNumber.value = '';
    FirstPartyPincode.value = '';
    FPOfficiallyValidDocumentType.value = '';

    firstPartyNameController.clear();
    firstPartyIdProofController.clear();

    ///Commenting mobile no for now
    //firstPartyMobileNumberController.clear();
    //mobileNumberError.value = '';

    firstPartyPinCodeController.clear();
    firstPartySelectedProofController.clear();

    nameError.value = '';
    idProofNumberError.value = '';
    firstPartyPinCodeError.value = '';

    selectedFPDdeDocumentType.value = null;
  }

  void secondPartyHandleFormSubmission() async {
    if (secondPartyDetailsReadyToSubmit()) {
      secondPartySaveDetails();
      await loadDetails();
      secondPartyIsEditing.value = true;
      if(secondPartyIsEditing.value){
        await checkParticipantsAndClearAll();
      }
      secondPartyIsEditing.value = false;
      signatoryDetailsViewModel.signatoryNameController.text = '';
      signatoryDetailsViewModel.signatoryName.value = '';
      signatoryDetailsViewModel.signatoryIdProofType.value = '';
      signatoryDetailsViewModel.signatoryIdProofController.text = '';
      signatoryDetailsViewModel.signatoryIDProofValue.value = '';
      signatoryDetailsViewModel.signatoryPermPincodeController.text = '';
      signatoryDetailsViewModel.permPincode.value = '';
      isEditing.value = false;
    }
  }

  void secondPartyDeleteAllDetailsAndOpenForm() async {
    await secondPartyDeleteAllDetails();
    await loadDetails();
    secondPartyisDataStored.value = false;
    secondPartyIdProofType.value = '';
    //Added by Shubham
    tabbarViewModel.markTabAsIncompleted();
    secondPartyIsEditing.value = false;
  }

  Future<void> secondPartySaveDetails() async {
    try {
      TrueCopyDDESigningModel existingRecords =
      await _dbHelper.queryAllDataFromTrueCopyDDESigning();

      TrueCopyDDESigningModel updatedModel = existingRecords.copyWith(
        SecondPartyName: secondPartyname.value,
        SPOfficiallyValidDocumentIDValue: secondPartyidProofNumber.value,
        SecondPartyPincode: secondPartypinCode.value,
        SPOfficiallyValidDocumentType: SPOfficiallyValidDocumentType.value,
      );
      debugPrint('*******************Latest model ************ $updatedModel');

      await _dbHelper
          .insertOrUpdateTrueCopyDDESigningData(
          trueCopyDDESigningModel: updatedModel)
          .then((success) async {
        partyDetails.value =
        await _dbHelper.queryAllDataFromTrueCopyDDESigning();
        debugPrint("*****************Fetched Data**********************");
        debugPrint('${partyDetails.value}');

        ///Clearing all controller after success
        secondPartyformVisible.value = false;
        secondPartydetailsSubmitted.value = true;
        isFirstPartyFormCompleted.value = await hasFirstPartyDataInTable();
        print(
            'isFirstPartyFormCompleted.value : ${isFirstPartyFormCompleted
                .value}');
        isSecondPartyFormCompleted.value = await hasSecondPartyDataInTable();
        print(
            'isSecondPartyFormCompleted.value : ${isSecondPartyFormCompleted
                .value}');
        secondPartyResetFields();
        print('secondPartyname.value : ${secondPartyname.value}');
        loadDetails();
      });
    } catch (e) {
      print("Error saving details: $e");
      WidgetUtils.showToast(message: 'Something went wrong');
    }
  }

  Future<void> firstPartyDeleteAllDetails() async {
    try {
      TrueCopyDDESigningModel existingRecords =
      await _dbHelper.queryAllDataFromTrueCopyDDESigning();

      TrueCopyDDESigningModel updatedModel = existingRecords.copyWith(
          FirstPartyName: '',
          FPOfficiallyValidDocumentIDValue: '',
          FirstPartyPincode: '',
          FPOfficiallyValidDocumentType: '');
      debugPrint(
          '*******************Latest deleted second party model ************ $updatedModel');

      await _dbHelper
          .insertOrUpdateTrueCopyDDESigningData(
          trueCopyDDESigningModel: updatedModel)
          .then((success) async {
        partyDetails.value =
        await _dbHelper.queryAllDataFromTrueCopyDDESigning();
        debugPrint("*****************Fetched Data**********************");
        debugPrint('${partyDetails.value}');
        debugPrint('After clearing second party : ${partyDetails.value}');

        ///Clearing all controller after success
        firstPartyFormVisible.value = true;
        isFirstPartyFormSubmitted.value = false;
        isFirstPartyFormCompleted.value = await hasFirstPartyDataInTable();
        isSecondPartyFormCompleted.value = await hasSecondPartyDataInTable();
        resetFirstPartyFields();
      });
    } catch (e) {
      print("Error deleting details: $e");
    }
  }

  Future<void> secondPartyDeleteAllDetails() async {
    try {
      TrueCopyDDESigningModel existingRecords =
      await _dbHelper.queryAllDataFromTrueCopyDDESigning();

      TrueCopyDDESigningModel updatedModel = existingRecords.copyWith(
          SecondPartyName: '',
          SPOfficiallyValidDocumentIDValue: '',
          SecondPartyPincode: '',
          SPOfficiallyValidDocumentType: '');
      debugPrint(
          '*******************Latest deleted second party model ************ $updatedModel');

      await _dbHelper
          .insertOrUpdateTrueCopyDDESigningData(
          trueCopyDDESigningModel: updatedModel)
          .then((success) async {
        partyDetails.value =
        await _dbHelper.queryAllDataFromTrueCopyDDESigning();
        debugPrint("*****************Fetched Data**********************");
        debugPrint('${partyDetails.value}');
        debugPrint('After clearing second party : ${partyDetails.value}');

        ///Clearing all controller after success
        secondPartyformVisible.value = true;
        secondPartydetailsSubmitted.value = false;
        isFirstPartyFormCompleted.value = await hasFirstPartyDataInTable();
        isSecondPartyFormCompleted.value = await hasSecondPartyDataInTable();
        secondPartyResetFields();
      });
    } catch (e) {
      print("Error deleting details: $e");
    }
  }

  /*void secondPartyValidateNameField() {
    nameError.value = secondPartyname.value.isEmpty || secondPartyNameController.text.isEmpty
        ? 'Name is required'
        : !RegExp(r"^[A-Za-z-' ]+$").hasMatch(secondPartyname.value)||
        (!RegExp(r"^[A-Za-z-' ]+$")
            .hasMatch(secondPartyNameController.text))
            ? 'Invalid Name'
            : '';
  }*/
  // Modified by Shubham
  void secondPartyValidateNameField() {
    secondPartynameError.value =
    secondPartyname.value.isEmpty || secondPartyNameController.text.isEmpty
        ? 'Name is required'
        : !RegExp(r"^[A-Za-z-' ]+$").hasMatch(secondPartyname.value) ||
        (!RegExp(r"^[A-Za-z-' ]{3,}$")
            .hasMatch(secondPartyNameController.text))
        ? 'Enter valid name'
        : '';
  }

  /* void secondPartyValidateIdProofNumberField() {
    if (secondPartyselectedProof.value.isEmpty) {
      secondPartyidProofNumberError.value = 'Please select an ID Proof';
      return;
    }

    switch (secondPartyselectedProof.value) {
      case 'Aadhaar Card':
        secondPartyidProofNumberError.value =
            secondPartyidProofNumber.value.isEmpty
                ? 'Enter Aadhaar Number'
                : !RegExp(r'^\d{12}$').hasMatch(secondPartyidProofNumber.value)
                    ? 'Invalid Aadhaar Card Number'
                    : '';
        break;

      case 'Voter ID Card':
        secondPartyidProofNumberError.value =
            secondPartyidProofNumber.value.isEmpty
                ? 'Enter Voter ID'
                : !RegExp(r'^[A-Z,a-z]{3}[0-9]{7}$')
                        .hasMatch(secondPartyidProofNumber.value)
                    ? 'Invalid VOTER ID'
                    : '';
        break;

      case 'PAN Card':
        secondPartyidProofNumberError.value =
            secondPartyidProofNumber.value.isEmpty
                ? 'Enter Pan number'
                : !RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]$')
                        .hasMatch(secondPartyidProofNumber.value)
                    ? 'Invalid PAN Card Number'
                    : '';
        break;

      case 'Passport':
        secondPartyidProofNumberError.value =
            secondPartyidProofNumber.value.isEmpty
                ? 'Enter Passport Number'
                : !RegExp(r'^[A-Z][0-9]{7}$')
                        .hasMatch(secondPartyidProofNumber.value)
                    ? 'Invalid Passport'
                    : '';
        break;

      default:
        secondPartyidProofNumberError.value = '';
    }
  }

*/
  /* void secondPartyvalidatemobileNumberField() {
    secondPartymobileNumberError.value = secondPartymobileNumber.value.isEmpty
        ? 'Mobile Number is required'
        : !RegExp(r'^[6789]\d{9}$').hasMatch(secondPartymobileNumber.value)
            ? 'Invalid Mobile Number'
            : '';
  }*/

  void secondPartyResetFields() {
    secondPartyname.value = '';
    secondPartyidProofNumber.value = '';

    ///Commenting mobile no for now
    //secondPartymobileNumber.value = '';
    secondPartypinCode.value = '';
    secondPartyselectedProof.value = '';
    // Modified by Shubham for fixing Bug RMIMOB-060
    SPOfficiallyValidDocumentType.value = '';
    secondPartyNameController.clear();
    secondPartyIdProofController.clear();
    secondPartyMobileNumberController.clear();
    secondPartyPinCodeController.clear();
    secondPartySelectedProofController.clear();
    secondPartyIdProofType.value = '';
    secondPartynameError.value = '';
    secondPartyidProofNumberError.value = '';

    ///Commenting mobile no for now
    //secondPartymobileNumberError.value = '';
    secondPartypinCodeError.value = '';

    selectedSPDdeDocumentType.value = null;
  }

  bool secondPartyHasFormData() {
    return secondPartyname.value.isNotEmpty &&

        ///Commenting mobile no for now
        //secondPartymobileNumber.value.isNotEmpty &&
        secondPartyselectedProof.value.isNotEmpty &&
        secondPartyidProofNumber.value.isNotEmpty &&
        secondPartypinCode.value.isNotEmpty;
  }
}
