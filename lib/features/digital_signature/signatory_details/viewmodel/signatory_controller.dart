import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/data/rmi_sqflite_db/database_helper.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/keys.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/sharedpreference_services.dart';
import 'package:reachmyindia_repo/exceptions/exceptions.dart';
import 'package:reachmyindia_repo/features/digital_signature/model/truecopy_dde_signing/truecopy_dde_signing_model.dart';
import 'package:reachmyindia_repo/features/digital_signature/signatory_details/model/dde_document_type_model/dde_document_type_model.dart';
import 'package:reachmyindia_repo/features/digital_signature/signatory_details/model/legal_constitution_of_party_model/legal_constitution_of_party_model.dart';
import 'package:reachmyindia_repo/features/digital_signature/signatory_details/model/party_types_model/party_types_model.dart';
import 'package:reachmyindia_repo/features/digital_signature/signatory_details/model/signatory_model/signatory_model.dart';
import 'package:reachmyindia_repo/features/digital_signature/tabbars/viewmodels/tabbar_viewmodel.dart';
import 'package:reachmyindia_repo/network/api_helper.dart';
import 'package:reachmyindia_repo/network/network_api_services.dart';
import 'package:reachmyindia_repo/utils/api_params.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dateformatter.dart';
import 'package:reachmyindia_repo/utils/remote_urls.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class SignatoryDetailsViewModel extends GetxController {
  TextEditingController signatoryNameController = TextEditingController();

  // FocusNode nameFocusNode = FocusNode();
  TextEditingController signatoryIdProofController = TextEditingController();

  // FocusNode idProofFocusNode = FocusNode();
  TextEditingController signatoryMobileNumberController =
      TextEditingController();

  // FocusNode mobileNumberFocusNode = FocusNode();
  TextEditingController signatoryEmailController = TextEditingController();

  // FocusNode emailFocusNode = FocusNode();
  TextEditingController signatoryDobController = TextEditingController();

  // FocusNode dobFocusNode = FocusNode();
  TextEditingController signatoryRelationshipController =
      TextEditingController();

  // FocusNode relationshipFocusNode = FocusNode();
  TextEditingController signatorySelectedProofController =
      TextEditingController();

  // FocusNode selectedProofFocusNode = FocusNode();
  TextEditingController signatorySelectedPartyController =
      TextEditingController();

  // FocusNode selectedPartyFocusNode = FocusNode();
  TextEditingController signatoryGenderController = TextEditingController();

  // FocusNode signatoryGenderFocusNode = FocusNode();
  TextEditingController signatoryKycIdentificationNoController =
      TextEditingController();
  TextEditingController signatoryCINOfEntityController =
      TextEditingController();
  TextEditingController signatoryPermAddressController =
      TextEditingController();
  TextEditingController signatoryPermPincodeController =
      TextEditingController();

  // FocusNode signatoryKycIdentificationNoFocusNode = FocusNode();
  // FocusNode signatoryCINOfEntityNoFocusNode = FocusNode();
  // FocusNode signatoryPermAddressFocusNode = FocusNode();
  // FocusNode signatoryPermPincodeFocusNode = FocusNode();

  RxBool isEditing = false.obs;
  RxBool enableFirstPartySwitch = false.obs;
  RxBool restrictedFirstPartySwitch = false.obs;
  RxBool restrictedSecondPartySwitch = false.obs;
  RxBool enableSecondPartySwitch = false.obs;
  RxBool formVisible = true.obs;
  RxBool isSavingSignatorySuccess = false.obs;
  RxBool hasData = false.obs;
  Rxn<DateTime> selectedDate = Rxn<DateTime>();
  RxString signatoryNameError = ''.obs;
  RxString signatoryIdProofNumberError = ''.obs;
  RxString signatoryMobileNumberError = ''.obs;
  RxString signatoryEmailError = ''.obs;
  RxString dobError = ''.obs;
  RxString relationshipError = ''.obs;
  RxString partyError = ''.obs;
  RxString kycIdentificationNoError = ''.obs;
  RxString cINOfEntityNoError = ''.obs;
  RxString permAddressError = ''.obs;
  RxString permPincodeError = ''.obs;
  RxString genderError = ''.obs;

  RxString signatoryName = ''.obs;
  RxString kycIdentificationNo = ''.obs;
  RxString cinOfEntityNo = ''.obs;
  RxString permAddress = ''.obs;
  RxString permPincode = ''.obs;
  RxString signatoryIDProofValue = ''.obs;
  RxString signatoryMobileNo = ''.obs;
  RxString signatoryEmailId = ''.obs;
  RxString signatoryDobOrDateOfIncorporation = ''.obs;
  RxString signatoryDobOrDateOfIncorporationForApi = ''.obs;
  RxString signatoryGender = Labels.male.obs;
  RxString fetchedSignatoryTypeForApi = '1'.obs;
  RxString fetchedSignatoryTypeForIndividualApi = '0'.obs;

  //For Now Making The Value Of RelationshipWithParty Constant, Can Be Change Later
  RxString signatoryRelationshipWithParty = 'Customer'.obs;
  RxString idProofTypeHint = 'Select ID Proof *'.obs;
  RxString signatoryIdProofType = ''.obs;
  RxString signatoryPartyType = ''.obs;
  RxString minimumSignatoryRequired = ''.obs;
  RxString pickedFormattedDate = ''.obs;
  RxString selectedFirstPartyIdType = ''.obs;
  RxString selectedSecondPartyIdType = ''.obs;
  var isEntitySelected = false.obs;
  var isEsignRequired = false.obs;
  var showSignatoryForm = false.obs;

  final DatabaseHelper _dbHelper = DatabaseHelper();

  static const int maxInstances = 8;

  NetworkApiServices networkApiServices = NetworkApiServices();
  SharedPreferencesService sharedPreferencesService =
      SharedPreferencesService();
  RxString ddeUniqueId = ''.obs;

  var isFetchingPartyType = true.obs;
  var isFetchingSignatories = true.obs;
  var showPopulateFromPartyDetailSection = false.obs;
  var populatedFromFistParty = false.obs;
  var selectedPopulatedFromFirstParty = false.obs;
  var populatedFromSecondParty = false.obs;
  var selectedPopulatedFromSecondParty = false.obs;
  var isSavingSignatory = false.obs;
  var isDeletingParticipantId = false.obs;
  var isHavingPartyDetails = false.obs;
  var isFetchingLegalConstitutionType = true.obs;
  var isFetchingDdeDocuments = true.obs;
  var fetchedPartyTypes = <PartyTypesModel>[].obs;
  var fetchedAddedSignatories = <SignatoryModel>[].obs;
  var legalConstitutionOfPartyList = <LegalConstutionOfPartyModel>[].obs;
  var selectedLegalConstitutionOfParty = Rxn<LegalConstutionOfPartyModel>();
  var ddeDocumentTypesList = <DdeDocumentTypeModel>[].obs;
  var selectedDdeDocumentType = Rxn<DdeDocumentTypeModel>();
  var selectedPartyType = Rxn<PartyTypesModel>();

  var loadingIndex = Rxn<int>();

  var isMandatory = false.obs;

  final TabbarViewmodel tabbarViewmodel = Get.put(TabbarViewmodel());

  void setLoadingIndex(int? index) {
    loadingIndex.value = index;
    if (kDebugMode) {
      print('loadingIndex.value : ${loadingIndex.value}');
    }
  }

  @override
  void onInit() {
    enableFirstPartySwitch.value = false;
    enableSecondPartySwitch.value = false;
    fetchDDEDocumentsTypes();
    retrieveTrueCopyTransNo();
    updateMinimumSignatoryRequired();
    // checkPopulatedFromFirstParty();
  }

/*
  Future<void> checkPopulatedFromFirstParty() async {
    populatedFromFistParty.value =
        (await sharedPreferencesService.retrieveBoolValueFromSharedPreferences(
                key: SharedPreferenceKeys.isPopulatedFromFirstParty)) ??
            false;
    populatedFromSecondParty.value =
        (await sharedPreferencesService.retrieveBoolValueFromSharedPreferences(
                key: SharedPreferenceKeys.isPopulatedFromSecondParty)) ??
            false;
    fetchedSignatoryTypeForIndividualApi.value =
        await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
                key: SharedPreferenceKeys.signatoryType) ??
            '1';
    if (kDebugMode) {
      print('PopulatedFromFistParty.value : ${populatedFromFistParty.value}');
      print('PopulatedFromFistParty.value : ${populatedFromSecondParty.value}');
      print('fetchedSignatoryTypeForIndividualApi.value  ${fetchedSignatoryTypeForIndividualApi.value}');
    }
  }
*/

  Future<void> clearPopulateFromController() async {
    populatedFromFistParty.value = false;
    populatedFromSecondParty.value = false;
    await setPopulatedFrom(
        sharePreferenceKey: SharedPreferenceKeys.isPopulatedFromFirstParty,
        isPopulated: false);
    await setPopulatedFrom(
        sharePreferenceKey: SharedPreferenceKeys.isPopulatedFromSecondParty,
        isPopulated: false);
  }

  Future<void> setPopulatedFrom(
      {required String sharePreferenceKey, required bool isPopulated}) async {
    await sharedPreferencesService.saveBoolValueInSharedPreferences(
        key: sharePreferenceKey, value: isPopulated);
  }

  Future<void> retrieveTrueCopyTransNo() async {
    ddeUniqueId.value =
        (await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
                key: SharedPreferenceKeys.trueCopyTranNo)) ??
            '';
    if (ddeUniqueId.value.isNotEmpty) {
      await callFetchAddedSignatoriesApi(isAddMorePressed: false);
    }
    final data = await _dbHelper.queryAllDataFromTrueCopyDDESigning();
    if (data != null) {
      if (data.FirstPartyName != '' && data.FirstPartyName != null) {
        isHavingPartyDetails.value = true;
        debugPrint(
            'enableFirstPartySwitch.value : ${enableFirstPartySwitch.value}');
        debugPrint(
            'enableSecondPartySwitch.value : ${enableSecondPartySwitch.value}');
/*        if (enableFirstPartySwitch.value != false &&
            enableSecondPartySwitch.value != false) {
          showPopulateFromPartyDetailSection.value = true;
        }*/
      } else {
        showPopulateFromPartyDetailSection.value = false;
      }
      if (data.ArticleCode.isNotEmpty && data.ArticleCode == "0004") {
        minimumSignatoryRequired.value = 'Add at least one signatory';
      } else {
        minimumSignatoryRequired.value = 'Add at least two signatories';
      }
    } else {
      showPopulateFromPartyDetailSection.value = false;
      isHavingPartyDetails.value = false;
    }

/*    fetchedSignatoryTypeForApi.value =
        (await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
                key: SharedPreferenceKeys.signatoryType)) ??
            '1';*/
    if (kDebugMode) {
      print('ddeUniqueId.value : ${ddeUniqueId.value}');
      print('Fetched ddeUniqueId : ${ddeUniqueId.value}');
      print('FetchedSignatoryTypeForApi : ${fetchedSignatoryTypeForApi.value}');
    }
  }

  setSignatoryTypeValue({required String signatoryTypeValue}) async {
    await sharedPreferencesService.saveStrValueInSharedPreferences(
        key: SharedPreferenceKeys.signatoryType, value: signatoryTypeValue);
  }

  updateFirstPartyType() async {
    signatoryIdProofType.value = '';
    final data = await _dbHelper.queryAllDataFromTrueCopyDDESigning();
    signatoryNameController.text = data.FirstPartyName ?? '';
    signatoryName.value = data.FirstPartyName ?? '';
    signatoryIdProofType.value = data.FPOfficiallyValidDocumentType ?? '';
    permPincode.value = data.FirstPartyPincode ?? '';
    signatoryPermPincodeController.text = data.FirstPartyPincode ?? '';
    signatoryIdProofController.text =
        data.FPOfficiallyValidDocumentIDValue ?? '';
    signatoryIDProofValue.value = data.FPOfficiallyValidDocumentIDValue ?? '';
    if (signatoryIdProofType.value.isNotEmpty) {
      DdeDocumentTypeModel? result = ddeDocumentTypesList.value.firstWhere(
        (doc) => doc.DocumentValue == signatoryIdProofType.value,
        orElse: () => const DdeDocumentTypeModel(
            Id: '', DocumentName: '', DocumentValue: ''),
      );
      fetchedSignatoryTypeForApi.value = "1";
      setSelectedDdeDocuments(result);
    } else {
      signatoryIdProofType.value = '';
      setSelectedDdeDocuments(null);
    }

    print('data.FirstPartyName');
    print(data.FirstPartyName);
  }

  updateSecondPartyType() async {
    signatoryIdProofType.value = '';
    final data = await _dbHelper.queryAllDataFromTrueCopyDDESigning();
    signatoryNameController.text = data.SecondPartyName ?? '';
    signatoryName.value = data.SecondPartyName ?? '';
    signatoryIdProofType.value = data.SPOfficiallyValidDocumentType ?? '';
    permPincode.value = data.SecondPartyPincode ?? '';
    signatoryPermPincodeController.text = data.SecondPartyPincode ?? '';
    if (signatoryIdProofType.value.isNotEmpty) {
      DdeDocumentTypeModel? result = ddeDocumentTypesList.value.firstWhere(
        (doc) => doc.DocumentValue == signatoryIdProofType.value,
        orElse: () =>
            DdeDocumentTypeModel(Id: '', DocumentName: '', DocumentValue: ''),
      );
      setSelectedDdeDocuments(result);
    } else {
      signatoryIdProofType.value = '';
      setSelectedDdeDocuments(null);
    }
    signatoryIdProofController.text =
        data.SPOfficiallyValidDocumentIDValue ?? '';
    signatoryIDProofValue.value = data.SPOfficiallyValidDocumentIDValue ?? '';
    fetchedSignatoryTypeForApi.value = "2";
  }

  Future<void> fetchPartyTypesByType(
      {required String individualOrEntity}) async {
    try {
      Map<String, dynamic> responseJson = await networkApiServices
          .postApi(url: ApiUrls.fetchDDEPartyTypeApiUrl, body: {
        ApiBodyKey.type: individualOrEntity,
      });
      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
        ///Api success
        PartyDetailsResponseData responseData =
            PartyDetailsResponseData.fromJson(responseJson);
        fetchedPartyTypes.assignAll(responseData.partyTypes);
        selectedPartyType.value = fetchedPartyTypes.first;
        signatoryPartyType.value = fetchedPartyTypes.first.PartyName.toString();
        isFetchingPartyType.value = false;
      } else if (responseJson[ApiResponseKeys.responseVal] ==
          ApiResponse.failure) {
        ///Api failure
        isFetchingPartyType.value = false;
        fetchedPartyTypes.value = [];
      } else {
        isFetchingPartyType.value = false;

        fetchedPartyTypes.value = [];
        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.reason].toString());
      }
    } on NoInternetException catch (e) {
      fetchedPartyTypes.value = [];
      isFetchingPartyType.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on RequestTimeOutException catch (e) {
      isFetchingPartyType.value = false;
      fetchedPartyTypes.value = [];
      WidgetUtils.showRequestTimeoutPopUp();
    } on FetchDataException catch (e) {
      fetchedPartyTypes.value = [];
      isFetchingPartyType.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      fetchedPartyTypes.value = [];
      isFetchingPartyType.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  Future<void> callFetchAddedSignatoriesApi(
      {required bool isAddMorePressed}) async {
    print('callFetchAddedSignatoriesApi called');
    try {
      isFetchingSignatories.value = true;
      Map<String, dynamic> responseJson = await networkApiServices
          .postApi(url: ApiUrls.fetchAddedSignatoryDetailsApiUrl, body: {
        ApiBodyKey.uniqueID: ddeUniqueId.value,
      });
      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
        // await checkPopulatedFromFirstParty();

        ///Api success
        isFetchingSignatories.value = false;
        List<dynamic> fetchedData =
            await responseJson[ApiResponseKeys.responseData];
        debugPrint("$fetchedData");
        SignatoryApiResponseData responseData =
            SignatoryApiResponseData.fromJson(responseJson);
        fetchedAddedSignatories.assignAll(responseData.signatories);
        if (fetchedAddedSignatories.isNotEmpty) {
          if (isEntitySelected.value || isEsignRequired.value) {
            enableFirstPartySwitch.value = true;
            enableSecondPartySwitch.value = false;
            restrictedFirstPartySwitch.value = false;
            restrictedSecondPartySwitch.value = false;
            showPopulateFromPartyDetailSection.value = true;

            for (var signatory in fetchedAddedSignatories) {
              ///Logic for if populated from first party
              if (signatory.SignatoryType == '1') {
                if (isEntitySelected.value || isEsignRequired.value) {
                  showPopulateFromPartyDetailSection.value = true;
                  enableSecondPartySwitch.value = true;
                  enableFirstPartySwitch.value = false;
                  restrictedSecondPartySwitch.value = false;
                  restrictedFirstPartySwitch.value = true;
                  // updateSecondPartyType();
                }
              }

              ///Note: logic to manage if  populated and saved from 2nd party
              if (signatory.SignatoryType == '2') {
                enableSecondPartySwitch.value = false;
                restrictedSecondPartySwitch.value = true;
                showPopulateFromPartyDetailSection.value = true;
                if (enableFirstPartySwitch.value == true) {
                  showPopulateFromPartyDetailSection.value = true;
                  restrictedSecondPartySwitch.value = true;
                  restrictedFirstPartySwitch.value = false;
                  enableSecondPartySwitch.value = false;
                  enableFirstPartySwitch.value = true;
                  fetchedSignatoryTypeForApi.value = "1";
                  updateFirstPartyType();
                } else {
                  enableSecondPartySwitch.value = false;
                  restrictedSecondPartySwitch.value = true;
                  showPopulateFromPartyDetailSection.value = false;
                  enableFirstPartySwitch.value = false;
                  restrictedFirstPartySwitch.value = true;
                  fetchedSignatoryTypeForApi.value = "3";
                  // updateFirstPartyType();
                }
              }

              if (signatory.SignatoryType == '3') {
                ///Additional signatories
                if (enableFirstPartySwitch.value == true) {
                  showPopulateFromPartyDetailSection.value = true;
                  enableFirstPartySwitch.value = true;
                  restrictedFirstPartySwitch.value = false;
                  updateFirstPartyType();
                } else {
                  showPopulateFromPartyDetailSection.value = false;
                  enableFirstPartySwitch.value = false;
                  restrictedFirstPartySwitch.value = true;
                  await clearPartyDetailsPopulated();
                }
                if (enableSecondPartySwitch.value == true) {
                  showPopulateFromPartyDetailSection.value = true;
                  enableSecondPartySwitch.value = true;
                  restrictedSecondPartySwitch.value = false;
                  updateSecondPartyType();
                } else {
                  if (enableFirstPartySwitch.value == true) {
                    showPopulateFromPartyDetailSection.value = true;
                    enableFirstPartySwitch.value = true;
                    restrictedFirstPartySwitch.value = false;
                    updateFirstPartyType();
                  } else {
                    showPopulateFromPartyDetailSection.value = false;
                    enableSecondPartySwitch.value = false;
                    restrictedSecondPartySwitch.value = true;
                    await clearPartyDetailsPopulated();
                  }
                }
              }
            }

            ///Note : If user populated from both the parties
            if (enableFirstPartySwitch.value == false &&
                enableSecondPartySwitch.value == false) {
              showPopulateFromPartyDetailSection.value = false;
              fetchedSignatoryTypeForApi.value = "3";
              enableFirstPartySwitch.value = false;
              enableSecondPartySwitch.value = false;
              restrictedFirstPartySwitch.value = true;
              restrictedSecondPartySwitch.value = true;
              await clearPartyDetailsPopulated();
            }

            if (enableFirstPartySwitch.value == true) {
              if (enableSecondPartySwitch.value == true) {
                showPopulateFromPartyDetailSection.value = true;
                restrictedSecondPartySwitch.value = false;
                restrictedFirstPartySwitch.value = false;
                fetchedSignatoryTypeForApi.value = "1";
              } else {
                if (restrictedFirstPartySwitch.value == false) {
                  showPopulateFromPartyDetailSection.value = true;
                  restrictedSecondPartySwitch.value = true;
                  restrictedFirstPartySwitch.value = false;
                  enableFirstPartySwitch.value = true;
                  enableSecondPartySwitch.value = false;
                  fetchedSignatoryTypeForApi.value = "1";
                  updateFirstPartyType();
                } else {
                  showPopulateFromPartyDetailSection.value = false;
                }
              }
            } else {
              if (restrictedSecondPartySwitch.value == false) {
                showPopulateFromPartyDetailSection.value = true;
                enableSecondPartySwitch.value = true;
                enableFirstPartySwitch.value = false;
                restrictedSecondPartySwitch.value = false;
                restrictedFirstPartySwitch.value = true;
                updateSecondPartyType();
              } else {
                showPopulateFromPartyDetailSection.value = false;
              }
            }
            if (restrictedSecondPartySwitch.value) {
              if (restrictedFirstPartySwitch.value) {
                showPopulateFromPartyDetailSection.value = false;
              } else {
                showPopulateFromPartyDetailSection.value = true;
                enableFirstPartySwitch.value = true;
                enableSecondPartySwitch.value = false;
              }
            } else {
              showPopulateFromPartyDetailSection.value = true;
              enableFirstPartySwitch.value = false;
              enableSecondPartySwitch.value = true;
              restrictedSecondPartySwitch.value = false;
              restrictedFirstPartySwitch.value = true;
            }
            if (enableFirstPartySwitch.value == false &&
                enableSecondPartySwitch.value == true) {
              showPopulateFromPartyDetailSection.value = true;
              enableSecondPartySwitch.value = true;
              enableFirstPartySwitch.value = false;
              restrictedSecondPartySwitch.value = false;
              restrictedFirstPartySwitch.value = true;
              update();
            }
            if (isAddMorePressed) {
              showSignatoryForm.value = true;
            } else {
              showSignatoryForm.value = false;
            }
          } else {
            fetchedSignatoryTypeForIndividualApi.value =
                await sharedPreferencesService
                        .retrieveStrValueFromSharedPreferences(
                            key: SharedPreferenceKeys.signatoryType) ??
                    '0';
          }
          if (kDebugMode) {
            print(
                'enableFirstPartySwitch.value : ${enableFirstPartySwitch.value}\n'
                'enableSecondPartySwitch.value : ${enableSecondPartySwitch.value}');
          }
        } else {
          await clearPopulateFromController();
          isFetchingSignatories.value = false;
          fetchedAddedSignatories.value = [];
          fetchedSignatoryTypeForIndividualApi.value = '0';
          await sharedPreferencesService.saveStrValueInSharedPreferences(
              key: SharedPreferenceKeys.signatoryType,
              value: fetchedSignatoryTypeForIndividualApi.value);
          showSignatoryForm.value = true;
          if (isEntitySelected.value || isEsignRequired.value) {
            showPopulateFromPartyDetailSection.value = true;
            enableFirstPartySwitch.value = true;
            enableSecondPartySwitch.value = false;
            restrictedFirstPartySwitch.value = false;
            restrictedSecondPartySwitch.value = false;
            fetchedSignatoryTypeForApi.value = '1';
            updateFirstPartyType();
          }
          debugPrint('${fetchedAddedSignatories.value}');
        }
      } else if (responseJson[ApiResponseKeys.responseVal] ==
          ApiResponse.failure) {
        ///No data
        if (isEntitySelected.value || isEsignRequired.value) {
          await clearPopulateFromController();
          isFetchingSignatories.value = false;
          fetchedAddedSignatories.value = [];
          showSignatoryForm.value = true;
          showPopulateFromPartyDetailSection.value = true;
          enableFirstPartySwitch.value = true;
          enableSecondPartySwitch.value = false;
          restrictedFirstPartySwitch.value = false;
          restrictedSecondPartySwitch.value = false;
          fetchedSignatoryTypeForApi.value = '1';
          updateFirstPartyType();
        } else {
          fetchedSignatoryTypeForIndividualApi.value = '0';
          await sharedPreferencesService.saveStrValueInSharedPreferences(
              key: SharedPreferenceKeys.signatoryType, value: "0");
          showPopulateFromPartyDetailSection.value = false;
          isFetchingSignatories.value = false;
          fetchedAddedSignatories.value = [];
          showSignatoryForm.value = true;
          debugPrint('${fetchedAddedSignatories.value}');
        }
        debugPrint(
            'fetchedAddedSignatories.value ${fetchedAddedSignatories.value}');
      } else {
        isFetchingSignatories.value = false;
        await clearPopulateFromController();
        fetchedAddedSignatories.value = [];
        showSignatoryForm.value = true;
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

  String getSignatoryLabel(int index) {
    const ordinalLabels = [
      "First",
      "Second",
      "Third",
      "Fourth",
      "Fifth",
      "Sixth",
      "Seventh",
      "Eighth"
    ];
    return index < ordinalLabels.length
        ? "${ordinalLabels[index]} signatory"
        : "Signatory ${index + 1}"; // Fallback for larger numbers
  }

  Future<void> fetchDDEDocumentsTypes() async {
    try {
      Map<String, dynamic> responseJson = await networkApiServices
          .postApi(url: ApiUrls.fetchDDEDocumentTypes, body: {});
      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
        ///Api success
        isFetchingDdeDocuments.value = false;
        List<dynamic> fetchedData =
            await responseJson[ApiResponseKeys.responseData];
        //debugPrint("$fetchedData");
        DocumentResponse responseData = DocumentResponse.fromJson(responseJson);
        ddeDocumentTypesList.assignAll(responseData.ResponseData);
        debugPrint('$ddeDocumentTypesList');
      } else {
        isFetchingDdeDocuments.value = false;
        ddeDocumentTypesList.value = [];
        //Todo: Will handle response failure later
        // WidgetUtils.showSnackbar(
        //     description: responseJson[ApiResponseKeys.reason].toString());
      }
    } on NoInternetException catch (e) {
      isFetchingDdeDocuments.value = false;
      ddeDocumentTypesList.value = [];
      WidgetUtils.showSnackbar(description: e.toString());
    } on RequestTimeOutException catch (e) {
      isFetchingDdeDocuments.value = false;
      ddeDocumentTypesList.value = [];
      WidgetUtils.showSnackbar(description: e.toString());
    } on FetchDataException catch (e) {
      ddeDocumentTypesList.value = [];
      isFetchingDdeDocuments.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      ddeDocumentTypesList.value = [];
      isFetchingDdeDocuments.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  Future<void> fetchLegalConstitutionOfThePartyByType(
      {required String individualOrEntity}) async {
    try {
      Map<String, dynamic> responseJson = await networkApiServices
          .postApi(url: ApiUrls.fetchDDELegalConstitutionsApiUrl, body: {
        ApiBodyKey.type: individualOrEntity,
      });
      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
        ///Api success
        isFetchingLegalConstitutionType.value = false;
        List<dynamic> fetchedData =
            await responseJson[ApiResponseKeys.responseData];
        // debugPrint("$fetchedData");
        LegalConstitutionOfPartyResponse responseData =
            LegalConstitutionOfPartyResponse.fromJson(responseJson);
        legalConstitutionOfPartyList.assignAll(responseData.responseData);
        selectedLegalConstitutionOfParty.value =
            legalConstitutionOfPartyList.first;
        print('selectedLegalConstitutionOfParty.value');
        print(selectedLegalConstitutionOfParty.value);
        // debugPrint('${legalConstitutionOfPartyList.value}');
      } else {
        isFetchingLegalConstitutionType.value = false;
        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.reason].toString());
      }
    } on NoInternetException catch (e) {
      isFetchingLegalConstitutionType.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on RequestTimeOutException catch (e) {
      isFetchingLegalConstitutionType.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on FetchDataException catch (e) {
      isFetchingLegalConstitutionType.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isFetchingLegalConstitutionType.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  Future<void> deleteParticipantDetailsByParticipantId(
      {required String participantId}) async {
    try {
      isDeletingParticipantId.value = true;
      Map<String, dynamic> responseJson = await networkApiServices
          .postApi(url: ApiUrls.deleteParticipantDtls, body: {
        ApiBodyKey.participantId: participantId,
      });
      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
        ///Api success
        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.responseData].toString());
        await callFetchAddedSignatoriesApi(isAddMorePressed: false).then((success) {
          Timer(const Duration(seconds: 2), () {
            isDeletingParticipantId.value = false;
            setLoadingIndex(null);
            if ((isEntitySelected.value || isEsignRequired.value)) {
              showSignatoryForm.value = false;
              /*  if (fetchedAddedSignatories.isEmpty) {
                showSignatoryForm.value = true;
              } else {
                showSignatoryForm.value = false;
              }*/
              showPopulateFromPartyDetailSection.value = true;
            } else {
              showPopulateFromPartyDetailSection.value = false;

            }
          });
        });

        // await checkPopulatedFromFirstParty();
      } else {
        isDeletingParticipantId.value = false;
        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.reason].toString());
      }
    } on NoInternetException catch (e) {
      isDeletingParticipantId.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on RequestTimeOutException catch (e) {
      isDeletingParticipantId.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on FetchDataException catch (e) {
      isDeletingParticipantId.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isDeletingParticipantId.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }

    tabbarViewmodel.markTabAsIncompleted();
  }

  void setSelectedParty(PartyTypesModel? partyType) {
    selectedPartyType.value = partyType;
  }

  void setSelectedDdeDocuments(DdeDocumentTypeModel? documentType) {
    selectedDdeDocumentType.value = documentType;
  }

  void setSelectedLegalConstitutionOfParty(
      LegalConstutionOfPartyModel? legalConstitutionOfParty) {
    selectedLegalConstitutionOfParty.value = legalConstitutionOfParty;
  }

  Future<void> saveDetails() async {
    print((isEntitySelected.value || isEsignRequired.value)
        ? json.encode({
            "PartyName": signatoryName.value ?? '',
            "CKYC": signatoryKycIdentificationNoController.text ?? '',
            "DDEUniqueId": ddeUniqueId.value,
            "OfficialValidDocIDValue": signatoryIDProofValue.value ?? '',
            "OfficialValidDocType": signatoryIdProofType.value,
            "OfficialValidDocTypeName": '',
            "PartyCIN": cinOfEntityNo.value ?? '',
            "PartyLegalConstitution":
                selectedLegalConstitutionOfParty.value!.LegalConstName ?? '',
            "PartyType": signatoryPartyType.value,
            "PartyPermAddress": signatoryPermAddressController.text ?? '',
            "PartyPermPincode": signatoryPermPincodeController.text ?? '',
            "RelationshipWithParty": 'Customer',
            //signatoryRelationshipWithParty.value ?? '',
            "PartyPrimaryEmailId": signatoryEmailId.value,
            "PartyPrimaryMobileNo": signatoryMobileNo.value,
            "SignatoryDOB": signatoryDobOrDateOfIncorporationForApi.value,
            "SignatoryGender": signatoryGender.value == Labels.male ? 'M' : 'F',
            "SignatoryType": fetchedSignatoryTypeForApi.value,
          })
        : json.encode({
            "PartyName": signatoryName.value ?? '',
            "CKYC": signatoryKycIdentificationNoController.text ?? '',
            "DDEUniqueId": ddeUniqueId.value,
            "OfficialValidDocIDValue": signatoryIDProofValue.value ?? '',
            "OfficialValidDocType": signatoryIdProofType.value,
            "PartyType": signatoryPartyType.value,
            "RelationshipWithParty": 'Customer',
            //signatoryRelationshipWithParty.value ?? '',
            "OfficialValidDocTypeName": '',
            "PartyCIN": '',
            "PartyLegalConstitution":
                selectedLegalConstitutionOfParty.value!.LegalConstName ?? '',
            "PartyPermAddress": '',
            "PartyPermPincode": '',
            "PartyPrimaryEmailId": signatoryEmailId.value,
            "PartyPrimaryMobileNo": signatoryMobileNo.value,
            "SignatoryDOB": signatoryDobOrDateOfIncorporationForApi.value,
            "SignatoryGender": signatoryGender.value == Labels.male ? 'M' : 'F',
            "SignatoryType": await sharedPreferencesService
                    .retrieveStrValueFromSharedPreferences(
                        key: SharedPreferenceKeys.signatoryType) ??
                '0',
            "PartyPermAddress": signatoryPermAddressController.text ?? '',
            "PartyPermPincode": signatoryPermPincodeController.text ?? '',
          }));
    try {
      isSavingSignatory.value = true;
      fetchedSignatoryTypeForIndividualApi.value =
          await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
                  key: SharedPreferenceKeys.signatoryType) ??
              '0';
      fetchedSignatoryTypeForIndividualApi.value =
          ((int.parse(fetchedSignatoryTypeForIndividualApi.value) < 2)
                  ? (int.parse(fetchedSignatoryTypeForIndividualApi.value) + 1)
                  : 3)
              .toString();
      Map<String, dynamic> responseJson = await networkApiServices.postApi(
          url: ApiUrls.saveSignatoryDetailsApiUrl,
          body: (isEntitySelected.value || isEsignRequired.value)
              ? {
                  "PartyName": signatoryName.value ?? '',
                  "CKYC": signatoryKycIdentificationNoController.text ?? '',
                  "DDEUniqueId": ddeUniqueId.value,
                  "OfficialValidDocIDValue": signatoryIDProofValue.value ?? '',
                  "OfficialValidDocType": signatoryIdProofType.value,
                  "OfficialValidDocTypeName": '',
                  "PartyCIN": cinOfEntityNo.value ?? '',
                  "PartyLegalConstitution":
                      selectedLegalConstitutionOfParty.value!.LegalConstName ??
                          '',
                  "PartyType": signatoryPartyType.value,
                  "PartyPermAddress": signatoryPermAddressController.text ?? '',
                  "PartyPermPincode": signatoryPermPincodeController.text ?? '',
                  "RelationshipWithParty": 'Customer',
                  //signatoryRelationshipWithParty.value ?? '',
                  "PartyPrimaryEmailId": signatoryEmailId.value,
                  "PartyPrimaryMobileNo": signatoryMobileNo.value,
                  "SignatoryDOB": signatoryDobOrDateOfIncorporationForApi.value,
                  "SignatoryGender":
                      signatoryGender.value == Labels.male ? 'M' : 'F',
                  "SignatoryType": fetchedSignatoryTypeForApi.value,
                }
              : {
                  "PartyName": signatoryName.value ?? '',
                  "CKYC": signatoryKycIdentificationNoController.text ?? '',
                  "DDEUniqueId": ddeUniqueId.value,
                  "OfficialValidDocIDValue": signatoryIDProofValue.value ?? '',
                  "OfficialValidDocType": signatoryIdProofType.value,
                  "PartyType": signatoryPartyType.value,
                  "RelationshipWithParty": 'Customer',
                  //signatoryRelationshipWithParty.value ?? '',
                  "OfficialValidDocTypeName": '',
                  "PartyCIN": '',
                  "PartyLegalConstitution":
                      selectedLegalConstitutionOfParty.value!.LegalConstName ??
                          '',
                  "PartyPermAddress": '',
                  "PartyPermPincode": '',
                  "PartyPrimaryEmailId": signatoryEmailId.value,
                  "PartyPrimaryMobileNo": signatoryMobileNo.value,
                  "SignatoryDOB": signatoryDobOrDateOfIncorporationForApi.value,
                  "SignatoryGender":
                      signatoryGender.value == Labels.male ? 'M' : 'F',
                  "SignatoryType": fetchedSignatoryTypeForIndividualApi.value,
                  "PartyPermAddress": signatoryPermAddressController.text ?? '',
                  "PartyPermPincode": signatoryPermPincodeController.text ?? '',
                });

      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
        ///Api success
/*        await checkPopulatedFromFirstParty();*/
        if (isEntitySelected.value || isEsignRequired.value) {
          ///Handle entity
/*          sharedPreferencesService.saveStrValueInSharedPreferences(
              key: SharedPreferenceKeys.signatoryType,
              value: (int.parse(await sharedPreferencesService
                  .retrieveStrValueFromSharedPreferences(
                  key: SharedPreferenceKeys.signatoryType) ??
                  fetchedSignatoryTypeForApi.value) +
                  1)
                  .toString());*/
/*          if (enableSecondPartySwitch.value == false
              ) {
            if(enableSecondPartySwitch.value == false){
              showPopulateFromPartyDetailSection.value = false;
              fetchedSignatoryTypeForApi.value = "3";
            }
          }*/
        } else {
          ///Handle Individual & stamp paper required as no
          print('QUERIED SIGNATORY TYPE AFTER SAVING DETAILS');
          print(await sharedPreferencesService
              .retrieveStrValueFromSharedPreferences(
                  key: SharedPreferenceKeys.signatoryType));
/*          fetchedSignatoryTypeForIndividualApi.value =
              await sharedPreferencesService
                      .retrieveStrValueFromSharedPreferences(
                          key: SharedPreferenceKeys.signatoryType) ??
                  '0';
          await sharedPreferencesService.saveStrValueInSharedPreferences(
              key: SharedPreferenceKeys.signatoryType,
              value: ((int.parse(fetchedSignatoryTypeForIndividualApi.value) <
                          2)
                      ? (int.parse(fetchedSignatoryTypeForIndividualApi.value) +
                          1)
                      : 3)
                  .toString());
          fetchedSignatoryTypeForIndividualApi.value =
              await sharedPreferencesService
                      .retrieveStrValueFromSharedPreferences(
                          key: SharedPreferenceKeys.signatoryType) ??
                  '';

          if (kDebugMode) {
            print('Individual& stamp paper no');
            print(fetchedSignatoryTypeForIndividualApi.value);
          }*/
        }
        await sharedPreferencesService.saveStrValueInSharedPreferences(
            key: SharedPreferenceKeys.signatoryType,
            value: fetchedSignatoryTypeForIndividualApi.value);

        print(
            'Saved in Shared Preference :${fetchedSignatoryTypeForIndividualApi.value}, after saved api success');

        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.responseData].toString());
        //Edited by Shubham
        resetAllFields();
        setLoadingIndex(null);
        await retrieveTrueCopyTransNo().then((success) {
          Timer(const Duration(seconds: 2), () {
            isSavingSignatorySuccess.value = true;
            isSavingSignatory.value = false;
            enableFirstPartySwitch.value = false;
            enableSecondPartySwitch.value = false;
            showSignatoryForm.value = false;
          });
        });
      } else {
        isSavingSignatory.value = false;
        showSignatoryForm.value = false;
        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.reason].toString());
      }
    } on NoInternetException catch (e) {
      isSavingSignatory.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on RequestTimeOutException catch (e) {
      isSavingSignatory.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on FetchDataException catch (e) {
      isSavingSignatory.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isSavingSignatory.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  updateMinimumSignatoryRequired() async {
    try {
      ddeUniqueId.value =
          (await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
                  key: SharedPreferenceKeys.trueCopyTranNo)) ??
              '';
      print('ddeUniqueId.value : ${ddeUniqueId.value}');
      final data = await _dbHelper.queryAllDataFromTrueCopyDDESigning();
      if (data != null) {
        if (data.ArticleCode.isNotEmpty && data.ArticleCode == "0004") {
          minimumSignatoryRequired.value = 'Add at least one signatory';
        } else {
          minimumSignatoryRequired.value = 'Add at least two signatories';
        }
        if (data.EStampFlag.isNotEmpty && data.EStampFlag == "Y") {
          isEsignRequired.value = true;
        }
        else if (data.EStampFlag.isNotEmpty && data.EStampFlag == "N") {
          isEsignRequired.value = false;
        } else {
          isEsignRequired.value = false;
        }
        print('data.IndividualOrCommercial.isNotEmpty ${data.IndividualOrCommercial.isNotEmpty}');
        if (data.IndividualOrCommercial.isNotEmpty) {
          print('data.IndividualOrCommercial ${data.IndividualOrCommercial}');
          await fetchPartyTypesByType(
                  individualOrEntity: data.IndividualOrCommercial)
              .then((success) {
            fetchLegalConstitutionOfThePartyByType(
                individualOrEntity: data.IndividualOrCommercial);
          });
          print("data.IndividualOrCommercial == HelperKeys.entityApiKey");
          print(data.IndividualOrCommercial == HelperKeys.entityApiKey);
          if (data.IndividualOrCommercial == HelperKeys.entityApiKey) {
            isEntitySelected.value = true;
          } else {
            isEntitySelected.value = false;
          }
          if (kDebugMode) {
            print('isEntitySelected.value ${isEntitySelected.value}');
          }
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error fetching details: $e");
      }
    }
  }

  showDatePickerToPick(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      String formattedDate =
          DateTimeFormatter.formatDateForSignatoryApi(formatTime: pickedDate);
      pickedFormattedDate.value = formattedDate;
      signatoryDobOrDateOfIncorporation.value = formattedDate;
      signatoryDobOrDateOfIncorporationForApi.value =
          DateTimeFormatter.formatDateForSignatoryApi(formatTime: pickedDate);
      WidgetUtils.closeKeyboard(context: context);
      print(
          "Signatory DOB updated: ${signatoryDobOrDateOfIncorporation.value}");
    }
  }

  bool isDetailsReadyToSubmit() {
    print("************************");
    print("isEntitySelected.value ${isEntitySelected.value}");
    if (selectedLegalConstitutionOfParty.value != null) {
      print(selectedLegalConstitutionOfParty.value!.LegalConstName.isNotEmpty);
    }
    print("************************");
    bool handleSelectedLegalConstitutionOfParty = (isEntitySelected.value ==
                true &&
            selectedLegalConstitutionOfParty.value != null &&
            selectedLegalConstitutionOfParty.value!.LegalConstName.isNotEmpty
        ? true
        : selectedLegalConstitutionOfParty.value != null &&
                selectedLegalConstitutionOfParty
                    .value!.LegalConstName.isNotEmpty
            ? true
            : false);
    print(
        'handleSelectedLegalConstitutionOfParty : $handleSelectedLegalConstitutionOfParty');
    final bool isReady = signatoryNameController.text.isNotEmpty &&
        signatoryIdProofController.text.isNotEmpty &&
        signatoryIdProofType.value.isNotEmpty &&
        signatoryPartyType.value.isNotEmpty &&
        signatoryMobileNo.value.isNotEmpty &&

        ///Note: making email optional for all participants
        //signatoryEmailId.value.isNotEmpty &&
        // signatoryRelationshipWithParty.isNotEmpty &&
        signatoryDobOrDateOfIncorporation.value.isNotEmpty &&
        signatoryDobOrDateOfIncorporation.value != 'Select' &&
        signatoryGender.value.isNotEmpty &&
        handleSelectedLegalConstitutionOfParty &&
        signatoryMobileNumberError.value.isEmpty &&
        signatoryEmailError.value.isEmpty &&
        kycIdentificationNoError.value.isEmpty &&
        cINOfEntityNoError.value.isEmpty &&
        permAddressError.value.isEmpty &&
        permPincodeError.value.isEmpty;

    if (!isReady) {
      if (kDebugMode) {
        print('signatoryName : ${signatoryName.value}');
        print('signatoryPartyType : ${signatoryPartyType.value}');
        print('signatoryIDProofValue : ${signatoryIDProofValue.value}');
        print('signatoryIdProofType : ${signatoryIdProofType.value}');
        print('Email : ${signatoryEmailId.value}');
        print('Mobile : ${signatoryMobileNo.value}');
        print(
            'signatoryRelationshipWithParty : ${signatoryRelationshipWithParty.value}');
        print(
            'signatoryDobOrDateOfIncorporation : ${signatoryDobOrDateOfIncorporation.value}');
        print('signatoryGender : ${signatoryGender.value}');
        debugPrint("Form is not ready to submit. Check the following:");
      }
    }

    return isReady;
  }

  void validateAddress() {
    if (permAddress.value.isEmpty) {
      permAddressError.value = '';
      // } else if (permAddress.value.length < 3 && permAddress.value.length > 300) {
    } else if (permAddress.value.length < 3 || permAddress.value.length > 300) {
      permAddressError.value = 'Enter valid Address';
    } else {
      permAddressError.value = '';
    }
  }

  void validateidProofNumberField() {
    if (signatoryIdProofType.value.isEmpty) {
      signatoryIdProofNumberError.value = 'Please select an ID Proof';
      return;
    }

    switch (signatoryIdProofType.value) {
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
        signatoryIdProofNumberError.value =
            signatoryIDProofValue.value.isEmpty ||
                    signatoryIdProofController.text.isEmpty
                ? 'Voter ID is required'
                : !RegExp(r'^[A-Z,a-z]{3}[0-9]{7}$')
                        .hasMatch(signatoryIDProofValue.value)
                    ? 'Invalid Voter ID '
                    : '';
        break;

      case 'panno':
        signatoryIdProofNumberError.value =
            signatoryIDProofValue.value.isEmpty ||
                    signatoryIdProofController.text.isEmpty
                ? 'PAN Card number is required'
                : !RegExp(r'^[A-Z,a-z]{5}[0-9]{4}[A-Z,a-z]{1}$')
                        .hasMatch(signatoryIDProofValue.value)
                    ? 'Invalid PAN Card '
                    : '';
        break;
      case 'driving license':
        signatoryIdProofNumberError.value = signatoryIDProofValue
                    .value.isEmpty ||
                signatoryIdProofController.text.isEmpty
            ? 'Driving License is required'
            : !RegExp(r'^[A-Z]{2}\d{13}$').hasMatch(signatoryIDProofValue.value)
                ? 'Invalid Driving License'
                : '';
        break;

      case 'passport':
        signatoryIdProofNumberError.value = signatoryIDProofValue
                    .value.isEmpty ||
                signatoryIdProofController.text.isEmpty
            ? 'Passport Number is required'
            : !RegExp(r'^[A-Z][0-9]{7}$').hasMatch(signatoryIDProofValue.value)
                ? 'Invalid Passport Number'
                : '';
        break;

      /*     case 'others':
        signatoryIdProofNumberError.value = signatoryIDProofValue.value.isEmpty
            ? 'Enter other ID details'
            : signatoryIDProofValue.value.length == 12 ||
            signatoryIDProofValue.value.length < 3 ||
            signatoryIDProofValue.value.length > 30
                ? 'Please enter valid other ID'
                : '';
        break;*/
      case 'others':
        signatoryIdProofNumberError.value =
            signatoryIDProofValue.value.isEmpty ||
                    signatoryIdProofController.text.isEmpty
                ? 'Enter other ID details'
                : !RegExp(r'^(?!\d{12,}$)[A-Za-z0-9\- ]{3,25}$')
                        .hasMatch(signatoryIDProofValue.value)
                    ? 'Please enter valid other ID'
                    : '';
        break;

      default:
        signatoryIdProofNumberError.value = '';
    }
  }

  void validatemobileNumberField() {
    signatoryMobileNumberError.value = signatoryMobileNo.value.isEmpty
        ? 'Mobile Number is required'
        : !RegExp(r'^[6789]\d{9}$').hasMatch(signatoryMobileNo.value)
            ? 'Enter a valid mobile number '
            : '';
  }

  void validateEmail() {
    signatoryEmailError.value = signatoryEmailId.value.isEmpty
        ? ''
        : !RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
                .hasMatch(signatoryEmailId.value)
            ? 'Enter a valid email address'
            : '';
  }

/*
  @override
  void onClose() {
    //disposeControllers();
    super.onClose();
  }
*/

  clearPartyDetailsPopulated() async {
    signatoryNameController.clear();
    signatoryNameController.text = '';
    signatoryIdProofController.clear();
    signatoryIdProofController.text = '';
    signatoryPermPincodeController.clear();
    signatoryPermPincodeController.text = '';
    selectedDdeDocumentType.value = null;
    signatoryIDProofValue.value = '';
    signatoryName.value = '';
    permPincode.value = '';
    signatoryNameError.value = '';
    signatoryIdProofNumberError.value = '';
    permPincodeError.value = '';
  }

  void resetAllFields() async {
    signatoryNameController.clear();
    signatoryIdProofController.clear();
    signatoryMobileNumberController.clear();
    signatoryEmailController.clear();
    signatoryKycIdentificationNoController.clear();
    signatoryPermAddressController.clear();
    signatoryPermPincodeController.clear();
    signatorySelectedProofController.clear();
    signatorySelectedPartyController.clear();
    signatoryCINOfEntityController.clear();

    signatoryDobOrDateOfIncorporation.value = 'Select';
    pickedFormattedDate.value = '';
    signatoryPartyType.value = '';
    signatoryIdProofType.value = '';
    signatoryRelationshipWithParty.value = '';

    selectedDdeDocumentType.value = null;
    updateMinimumSignatoryRequired();
    signatoryIDProofValue.value = '';
    cinOfEntityNo.value = '';
    signatoryName.value = '';
    signatoryMobileNo.value = '';
    signatoryEmailId.value = '';
    kycIdentificationNo.value = '';
    permAddress.value = '';
    permPincode.value = '';

    signatoryNameError.value = '';
    signatoryIdProofNumberError.value = '';
    permPincodeError.value = '';
    signatoryEmailError.value = '';
    signatoryMobileNumberError.value = '';
    kycIdentificationNoError.value = '';
    cINOfEntityNoError.value = '';
    permAddressError.value = '';
  }

  void validateNameField() {
    final name = signatoryName.value;

    if (name.isEmpty) {
      signatoryNameError.value = 'Name is required';
    } else if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(name)) {
      signatoryNameError.value = 'Name can only contain letters and spaces';
      // } else if (name.length < 2) {
      //Modified by Shubham to restrict Name to accept at least 3 characters
      // } else if (name.length < 3) {
    } else if (name.length < 3 || name.length > 100) {
      // signatoryNameError.value = 'Invalid Name';
      signatoryNameError.value = 'Enter valid name';
    } else {
      signatoryNameError.value = '';
    }
  }

  void validateKycIdentificationNo() {
    final kyc = kycIdentificationNo.value;

    if (kyc.isEmpty) {
      // kycIdentificationNoError.value = 'KYC number is required';
      kycIdentificationNoError.value = '';
    } else if (!RegExp(r'^[0-9]{8,14}$').hasMatch(kyc)) {
      kycIdentificationNoError.value = 'Invalid KYC identification number';
    } else {
      kycIdentificationNoError.value = '';
    }
  }

  void validateCINOfTheEntityNo() {
    final cin = cinOfEntityNo.value;

    if (cin.isEmpty) {
      // cINOfEntityNoError.value = 'CIN number is required';
      cINOfEntityNoError.value = '';
    } else if (!RegExp(r'^[LU][0-9]{5}[A-Z]{2}[0-9]{4}[A-Z]{3}[0-9]{6}$')
        .hasMatch(cin)) {
      cINOfEntityNoError.value = 'Invalid CIN number';
    } else {
      cINOfEntityNoError.value = '';
    }
  }

  void validatePermPinCode() {
    if (permPincode.value.isEmpty) {
      permPincodeError.value = '';
    } else if (permPincode.value.length != 6) {
      permPincodeError.value = 'Invalid Pincode';
    } else {
      permPincodeError.value = '';
    }
  }
}
