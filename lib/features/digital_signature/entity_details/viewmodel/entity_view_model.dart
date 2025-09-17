import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/data/rmi_sqflite_db/database_helper.dart';
import 'package:reachmyindia_repo/exceptions/exceptions.dart';
import 'package:reachmyindia_repo/features/digital_signature/ddeESign/viewmodel/dde_signing_view_model.dart';
import 'package:reachmyindia_repo/features/digital_signature/model/truecopy_dde_signing/truecopy_dde_signing_model.dart';
import 'package:reachmyindia_repo/features/digital_signature/signatory_details/model/legal_constitution_of_party_model/legal_constitution_of_party_model.dart';
import 'package:reachmyindia_repo/network/api_helper.dart';
import 'package:reachmyindia_repo/network/network_api_services.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/utils/api_params.dart';
import 'package:reachmyindia_repo/utils/dateformatter.dart';
import 'package:reachmyindia_repo/utils/remote_urls.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EntityViewModel extends GetxController {
  TextEditingController entityNameController = TextEditingController();
  TextEditingController entityEmailIdController = TextEditingController();
  TextEditingController entityContactNoController = TextEditingController();
  TextEditingController entityPANNumberController = TextEditingController();
  TextEditingController entityLegalConstitutionController =
  TextEditingController();
  TextEditingController dateOfIncorporationController = TextEditingController();
  TextEditingController registeredOfficeAddressController =
  TextEditingController();
  TextEditingController registeredOfficeAddressPinCodeController =
  TextEditingController();
  TextEditingController communicationAddressController =
  TextEditingController();
  TextEditingController communicationAddressPinCodeController =
  TextEditingController();

  FocusNode entityNameFocusNode = FocusNode();
  FocusNode entityPANNumberFocusNode = FocusNode();
  FocusNode entityLegalConstitutionFocusNode = FocusNode();
  FocusNode dateOfIncorporationFocusNode = FocusNode();
  FocusNode entityEmailIdFocusNode = FocusNode();
  FocusNode entityContactNoFocusNode = FocusNode();
  FocusNode registeredOfficeAddressFocusNode = FocusNode();
  FocusNode registeredOfficeAddressPinCodeFocusNode = FocusNode();
  FocusNode communicationAddressFocusNode = FocusNode();
  FocusNode communicationAddressPinCodeFocusNode = FocusNode();

  RxString EntityName = ''.obs;
  RxString EntityPANNumber = ''.obs;
  RxString EntityLegalConstitution = ''.obs;
  RxString DateOfIncorporation = ''.obs;
  RxString EntityEmailId = ''.obs;
  RxString EntityContactNo = ''.obs;
  RxString RegisteredOfficeAddress = ''.obs;
  RxString RegisteredOfficeAddressPinCode = ''.obs;
  RxString CommunicationAddress = ''.obs;
  RxString CommunicationAddressPinCode = ''.obs;

  RxString nameError = ''.obs;
  RxString entityPANNumberError = ''.obs;
  RxString entityLegalConstitutionError = ''.obs;
  RxString dateOfIncorporationError = ''.obs;
  RxString entityEmailIdError = ''.obs;
  RxString entityContactNoError = ''.obs;
  RxString registeredOfficeAddressError = ''.obs;
  RxString registeredOfficeAddressPinCodeError = ''.obs;
  RxString communicationAddressError = ''.obs;
  RxString communicationAddressPinCodeError = ''.obs;

  final DatabaseHelper _dbHelper = DatabaseHelper();
  RxBool hasData = false.obs;
  RxBool isCommunicationAddressSame = false.obs;
  RxBool isFetchingLegalConstitutionType = true.obs;
  var legalConstitutionOfPartyList = <LegalConstutionOfPartyModel>[].obs;
  var selectedLegalConstitutionOfParty = Rxn<LegalConstutionOfPartyModel>();

  RxString pickedFormattedDate = ''.obs;
  Rxn<DateTime> selectedDate = Rxn<DateTime>();
  NetworkApiServices networkApiServices = NetworkApiServices();

/*  EntityViewModel() {
    _initializeControllers();
  }*/

  @override
  void onInit() {
    super.onInit();
    fetchEntityDetails();
    setupListeners();
    //Added by Shubham
    if (hasData.value == false) {
      clearAllFields();
      isCommunicationAddressSame.value = false;
    }
  }


  void validateEntity({required String entityPanNumber}) {
    if (selectedLegalConstitutionOfParty.value?.LegalConstName ==
        "Proprietorship" &&
        entityPanNumber[3].toString().toUpperCase() != "P") {
      entityPANNumberError.value =
      "4th letter of the Entity PAN Number should be P when Party Legal Constition is Proprietorship";
    }
    else if ((selectedLegalConstitutionOfParty.value?.LegalConstName ==
        "Partnership" ||
        selectedLegalConstitutionOfParty.value?.LegalConstName == "LLP") &&
        entityPanNumber[3].toString().toUpperCase() != "F") {
      entityPANNumberError.value =
      "4th letter of the Entity PAN Number should be F when Party Legal Constition is Partnership";
    }
    else if ((selectedLegalConstitutionOfParty.value?.LegalConstName ==
        "Public Ltd" ||
        selectedLegalConstitutionOfParty.value?.LegalConstName ==
            "Private Ltd") &&
        (entityPanNumber[3].toString().toUpperCase() != "C" &&
            entityPanNumber[3].toString().toUpperCase() != "E")) {
      entityPANNumberError.value =
      "4th letter of the Entity PAN Number should be C or E when Party Legal Constition is Public Ltd or Private Ltd";
    }
    else
    if (selectedLegalConstitutionOfParty.value?.LegalConstName == "Trust" &&
        entityPanNumber[3].toString().toUpperCase() != "T") {
      entityPANNumberError.value =
      "4th letter of the Entity PAN Number should be T when Party Legal Constition is Trust";
    }
    else if (selectedLegalConstitutionOfParty.value?.LegalConstName == "HUF" &&
        entityPanNumber[3].toString().toUpperCase() != "H") {
      entityPANNumberError.value =
      "4th letter of the Entity PAN Number should be H when Party Legal Constition is HUF";
    }
    else if (selectedLegalConstitutionOfParty.value?.LegalConstName ==
        "Association of Persons" &&
        entityPanNumber[3].toString().toUpperCase() != "A") {
      entityPANNumberError.value =
      "4th letter of the Entity PAN Number should be A when Party Legal Constition is Association of Persons";
    }
    else if (selectedLegalConstitutionOfParty.value?.LegalConstName ==
        "Government" && entityPanNumber[3].toString().toUpperCase() != "G") {
      entityPANNumberError.value =
      "4th letter of the Entity PAN Number should be G when Party Legal Constition is Government";
    } else if (!RegExp(r'^[A-Z,a-z]{5}[0-9]{4}[A-Z,a-z]{1}$')
        .hasMatch(entityPANNumberController.text)) {
      entityPANNumberError.value = 'Invalid PAN Card ';
    } else {
      entityPANNumberError.value = '';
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
      String formattedDate = DateTimeFormatter.formatDateForSignatoryApi(
          formatTime: pickedDate);
      // "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
      dateOfIncorporationController.text =
          formattedDate;
      pickedFormattedDate.value = formattedDate;
      DateOfIncorporation.value =
          formattedDate;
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

        List<dynamic> fetchedData =
        await responseJson[ApiResponseKeys.responseData];
        debugPrint("$fetchedData");
        LegalConstitutionOfPartyResponse responseData =
        LegalConstitutionOfPartyResponse.fromJson(responseJson);
        legalConstitutionOfPartyList.assignAll(responseData.responseData);
        isFetchingLegalConstitutionType.value = false;
        debugPrint('${legalConstitutionOfPartyList.value}');
      }
      else if (responseJson[ApiResponseKeys.responseVal] ==
          ApiResponse.failure) {
        ///Api failure
        isFetchingLegalConstitutionType.value = false;
      }
      else {
        isFetchingLegalConstitutionType.value = false;
        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.reason].toString());
      }
    } on NoInternetException catch (e) {
      isFetchingLegalConstitutionType.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on RequestTimeOutException catch (e) {
      isFetchingLegalConstitutionType.value = false;
      WidgetUtils.showRequestTimeoutPopUp();
    } on FetchDataException catch (e) {
      isFetchingLegalConstitutionType.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      isFetchingLegalConstitutionType.value = false;
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  void setSelectedLegalConstitutionOfParty(
      LegalConstutionOfPartyModel? legalConstitutionOfParty) {
    selectedLegalConstitutionOfParty.value = legalConstitutionOfParty;
  }

  Future<void> saveDetails() async {
    try {
      final newPartyDetails = TrueCopyDDESigningModel(
        EntityName: EntityName.value.toString(),
        EntityPANNumber: EntityPANNumber.value.toString(),
        EntityLegalConstitution: EntityLegalConstitution.value.toString(),
        DateOfIncorporation: DateOfIncorporation.value.toString(),
        EntityEmailId: EntityEmailId.value.toString(),
        EntityContactNo: EntityContactNo.value.toString(),
        RegisteredOfficeAddress: RegisteredOfficeAddress.value.toString(),
        RegisteredOfficeAddressPinCode:
        RegisteredOfficeAddressPinCode.value.toString(),
        CommunicationAddress: CommunicationAddress.value.toString(),
        CommunicationAddressPinCode:
        CommunicationAddressPinCode.value.toString(),
      );

      await _dbHelper.insertTrueCopyDDESigningModel(model: newPartyDetails);
      print("Details saved successfully.");
      hasData.value = true;
      print("Data to save: ${newPartyDetails.toJson()}");
      clearAllFields();
    } catch (e) {
      print("Error saving details: $e");
    }
  }

  bool isDetailsReadyToSubmit() {
    final bool isReady = EntityName.value.isNotEmpty &&
        EntityPANNumber.value.isNotEmpty &&
        EntityLegalConstitution.value.isNotEmpty &&
        DateOfIncorporation.value.isNotEmpty &&
        pickedFormattedDate.value.isNotEmpty &&
        EntityEmailId.value.isNotEmpty &&
        EntityContactNo.value.isNotEmpty &&
        RegisteredOfficeAddress.value.isNotEmpty &&
        RegisteredOfficeAddressPinCode.value.isNotEmpty &&
        CommunicationAddress.value.isNotEmpty &&
        CommunicationAddressPinCode.value.isNotEmpty &&
        nameError.value.isEmpty &&
        entityPANNumberError.value.isEmpty &&
        entityLegalConstitutionError.value.isEmpty &&
        //dateOfIncorporationError.value.isEmpty &&
        entityEmailIdError.value.isEmpty &&
        entityContactNoError.value.isEmpty &&
        registeredOfficeAddressError.value.isEmpty &&
        registeredOfficeAddressPinCodeError.value.isEmpty;

    return isReady;
  }

  Future<void> updateEntityDetails() async {
    try {
      TrueCopyDDESigningModel existingRecords =
      await _dbHelper.queryAllDataFromTrueCopyDDESigning();

      TrueCopyDDESigningModel updatedModel = existingRecords.copyWith(
        EntityName: entityNameController.text.isNotEmpty
            ? entityNameController.text
            : '',
        EntityPANNumber: entityPANNumberController.text.isNotEmpty
            ? entityPANNumberController.text
            : '',
        EntityLegalConstitution: EntityLegalConstitution.value.isNotEmpty
            ? EntityLegalConstitution.value
            : '',
        DateOfIncorporation: dateOfIncorporationController.text.isNotEmpty
            ? dateOfIncorporationController.text
            : '',
        EntityEmailId: entityEmailIdController.text.isNotEmpty
            ? entityEmailIdController.text
            : '',
        EntityContactNo: entityContactNoController.text.isNotEmpty
            ? entityContactNoController.text
            : '',
        RegisteredOfficeAddress:
        registeredOfficeAddressController.text.isNotEmpty
            ? registeredOfficeAddressController.text
            : '',
        RegisteredOfficeAddressPinCode:
        registeredOfficeAddressPinCodeController.text.isNotEmpty
            ? registeredOfficeAddressPinCodeController.text
            : '',
        CommunicationAddress: communicationAddressController.text.isNotEmpty
            ? communicationAddressController.text
            : '',
        CommunicationAddressPinCode:
        communicationAddressPinCodeController.text.isNotEmpty
            ? communicationAddressPinCodeController.text
            : '',
      );

      print('*******************updatedModel************');
      print(updatedModel.toJson());
      print('*************************');

      await _dbHelper
          .insertOrUpdateTrueCopyDDESigningData(
          trueCopyDDESigningModel: updatedModel)
          .then((success) {
        debugPrint("Updated Document details");
        Get.toNamed(RouteName.ddeChargesPaymentScreen);
      });
    } catch (e) {
      debugPrint("Error updating entity details: $e");
      rethrow;
    }
  }

  Future<void> fetchEntityDetails() async {
    try {
      final data = await _dbHelper.queryAllDataFromTrueCopyDDESigning();
      print("Entity details tab : ${data.IndividualOrCommercial}");
      if (data.IndividualOrCommercial.isNotEmpty) {
        await fetchLegalConstitutionOfThePartyByType(
            individualOrEntity: data.IndividualOrCommercial);
      }
      // debugPrint("Fetched raw data: ${data.toJson()}");
      entityNameController.text = data.EntityName;
      entityPANNumberController.text = data.EntityPANNumber;
      EntityLegalConstitution.value = data.EntityLegalConstitution;
      dateOfIncorporationController.text = data.DateOfIncorporation;
      entityEmailIdController.text = data.EntityEmailId;
      entityContactNoController.text = data.EntityContactNo;
      registeredOfficeAddressController.text = data.RegisteredOfficeAddress;
      registeredOfficeAddressPinCodeController.text =
          data.RegisteredOfficeAddressPinCode;
      communicationAddressController.text = data.CommunicationAddress;
      communicationAddressPinCodeController.text =
          data.CommunicationAddressPinCode;

      EntityName.value = data.EntityName;
      EntityPANNumber.value = data.EntityPANNumber;
      EntityLegalConstitution.value = data.EntityLegalConstitution;
      DateOfIncorporation.value = data.DateOfIncorporation;
      EntityEmailId.value = data.EntityEmailId;
      EntityContactNo.value = data.EntityContactNo;
      RegisteredOfficeAddress.value = data.RegisteredOfficeAddress;
      RegisteredOfficeAddressPinCode.value =
          data.RegisteredOfficeAddressPinCode;
      CommunicationAddress.value = data.CommunicationAddress;
      CommunicationAddressPinCode.value = data.CommunicationAddressPinCode;
      hasData.value = data.EntityName.isNotEmpty ||
          data.EntityPANNumber.isNotEmpty ||
          data.EntityContactNo.isNotEmpty;
    } catch (e) {
      debugPrint("Error fetching entity details: $e");
      hasData.value = false;
    }
  }

  Future<void> pickDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      selectedDate.value = picked;
      DateOfIncorporation.value = picked.toIso8601String();
      dateOfIncorporationController.text =
      "${picked.day}/${picked.month}/${picked.year}";
    }
  }

  void toggleCommunicationAddress(bool? value) async {
    isCommunicationAddressSame.value = value ?? false;
    if (isCommunicationAddressSame.value) {
      CommunicationAddress.value = RegisteredOfficeAddress.value;
      CommunicationAddressPinCode.value = RegisteredOfficeAddressPinCode.value;
      communicationAddressController.text =
          registeredOfficeAddressController.text;
      communicationAddressPinCodeController.text =
          registeredOfficeAddressPinCodeController.text;
      communicationAddressError.value = '';
      communicationAddressPinCodeError.value = '';
    } else {
      CommunicationAddress.value = '';
      CommunicationAddressPinCode.value = '';
      communicationAddressController.clear();
      communicationAddressPinCodeController.clear();
      validateCommunicationAddress();
      validateCommunicationPinCode();
    }
    await _saveCheckboxState(value ?? false);
  }


  Future<void> _loadCheckboxState() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    isCommunicationAddressSame.value =
        prefs.getBool('isCommunicationAddressSame') ?? false;
  }

  Future<void> _saveCheckboxState(bool value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isCommunicationAddressSame', value);
  }

/*  void validateNameField() {
    if (EntityName.value.isEmpty) {
      nameError.value = 'Name is required';
    } else if (EntityName.value.length < 2) {
      nameError.value = 'Invalid Name';
    } else {
      nameError.value = '';
    }
  }*/

  // Modified by Shubham
  void validateNameField() {
    final name = EntityName.value;

    if (name.isEmpty) {
      nameError.value = 'Name is required';
    } else if (!RegExp(r'^[a-zA-Z0-9 ]+$').hasMatch(name)) {
      nameError.value = 'Name can only contain letters, numbers, and spaces';
      // } else if (name.length < 3  || name.length > 300) {
    } else if (name.length < 3 || name.length > 100) {
      nameError.value = 'Enter a valid name';
    } else {
      nameError.value = '';
    }
  }

  void validateAddress() {
    if (RegisteredOfficeAddress.value.isEmpty) {
      registeredOfficeAddressError.value = 'Address is required';
    } else if (RegisteredOfficeAddress.value.length < 5) {
      registeredOfficeAddressError.value = 'Invalid Address';
    } else {
      registeredOfficeAddressError.value = '';
    }
  }

  void validateMobileNumberField() {
    entityContactNoError.value = EntityContactNo.value.isEmpty
        ? 'Contact Number is required'
        : !RegExp(r'^[6789]\d{9}$').hasMatch(EntityContactNo.value)
        ? 'Enter a valid contact number'
        : '';
  }

/*  void validateEmail() {
    entityEmailIdError.value = EntityEmailId.value.isEmpty
        ? 'Email is required'
        : !RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
                .hasMatch(EntityEmailId.value)
            ? 'Enter a valid email address'
            : '';
  }*/

  // Modified by Shubham
  void validateEmail() {
    final email = EntityEmailId.value;

    if (email.isEmpty) {
      entityEmailIdError.value = 'Email is required';
    } else if (email.length > 100) {
      entityEmailIdError.value = 'Email cannot exceed 100 characters';
    } else if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
        .hasMatch(email)) {
      entityEmailIdError.value = 'Enter a valid email address';
    } else {
      entityEmailIdError.value = '';
    }
  }

  void validatePanNumber() {
    entityPANNumberError.value =
    EntityPANNumber.value.isEmpty || entityPANNumberController.text.isEmpty
        ? 'PAN Card number is required'
        : !RegExp(r'^[A-Z,a-z]{5}[0-9]{4}[A-Z,a-z]{1}$')
        .hasMatch(entityPANNumberController.text)
        ? 'Invalid PAN Card '
        : '';
  }

  void validatepinCodeField() {
    registeredOfficeAddressPinCodeError.value = RegisteredOfficeAddressPinCode
        .value.isEmpty
        ? 'Pin Code is required'
        : !RegExp(r'^[0-9]{6}$').hasMatch(RegisteredOfficeAddressPinCode.value)
        ? 'Invalid PinCode'
        : '';
  }

  void validateCommunicationAddress() {
    communicationAddressError.value = CommunicationAddress.value.isEmpty
        ? 'Communication Address is required'
        : CommunicationAddress.value.length < 5
        ? 'Invalid Communication Address'
        : '';
  }

  void validateCommunicationPinCode() {
    communicationAddressPinCodeError.value =
    CommunicationAddressPinCode.value.isEmpty
        ? 'Pin Code is required'
        : !RegExp(r'^[0-9]{6}$').hasMatch(CommunicationAddressPinCode.value)
        ? 'Invalid Pin Code'
        : '';
  }


  void setupListeners() {
    ever(RegisteredOfficeAddress, (value) {
      if (isCommunicationAddressSame.value) {
        CommunicationAddress.value = value;
        communicationAddressController.text = value;
      }
    });

    ever(RegisteredOfficeAddressPinCode, (value) {
      if (isCommunicationAddressSame.value) {
        CommunicationAddressPinCode.value = value;
        communicationAddressPinCodeController.text = value;
      }
    });
  }

  //Added by Shubham
  void clearAllFields() {
    entityNameController.clear();
    entityEmailIdController.clear();
    entityContactNoController.clear();
    entityPANNumberController.clear();
    entityLegalConstitutionController.clear();
    dateOfIncorporationController.clear();
    registeredOfficeAddressController.clear();
    registeredOfficeAddressPinCodeController.clear();
    communicationAddressController.clear();
    communicationAddressPinCodeController.clear();

    // EntityLegalConstitution.value = '';
    DateOfIncorporation.value = 'Select Date';
    pickedFormattedDate.value = '';
    selectedLegalConstitutionOfParty.value = null;
  }

}
