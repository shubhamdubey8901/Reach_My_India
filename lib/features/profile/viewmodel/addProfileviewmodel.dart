import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/keys.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/sharedpreference_services.dart';
import 'package:reachmyindia_repo/data/static_data.dart';
import 'package:reachmyindia_repo/exceptions/exceptions.dart';
import 'package:reachmyindia_repo/features/dashboard/viewmodel/dashboard_controller.dart';
import 'package:reachmyindia_repo/network/api_helper.dart';
import 'package:reachmyindia_repo/network/network_api_services.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/utils/api_params.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/dateformatter.dart';
import 'package:reachmyindia_repo/utils/image_picker.dart';
import 'package:reachmyindia_repo/utils/remote_urls.dart';
import 'package:reachmyindia_repo/utils/validator.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

import '../model/usermodel/usermodel.dart';

class AddProfileViewModel extends GetxController {

  final NetworkApiServices networkApiServices = NetworkApiServices();
  final SharedPreferencesService sharedPreferencesService = SharedPreferencesService();


  var createUserModel = UserModel(
          email: '',
          name: '',
          pincode: '',
          imagePath: '',
          address: '',
          dob: '',
          gender: '')
      .obs;
  var emailError = ''.obs;
  var firstNameError = ''.obs;
  var lastNameError = ''.obs;
  var pincodeError = ''.obs;
  var addressError = ''.obs;
  var isValidFirstName = false.obs;

  var isValidLastName = false.obs;

  var isValidEmail = false.obs;

  var isProfileUploading = false.obs;

  var isValidPincode = false.obs;
  var isValidAddress = false.obs;

  var firstName = ''.obs;
  var lastName = ''.obs;
  var imagePath = ''.obs;
  var imagePathBase64 = ''.obs;

  var isHintVisible = true.obs;
  var isProfileValidated = false.obs;

  var isEmailChanged = false.obs;

  final dobFocusNode = FocusNode();
  TextEditingController pinCodeController = TextEditingController();
  var selectedDate =
      DateTime.now().subtract(const Duration(days: 18 * 365)).obs;
  var selectedFormattedDateForApi = ''.obs;
  var selectedFormattedDate = 'DD/MM/YYYY'.obs;

  void updateDate(DateTime date) {
    selectedDate.value = date;
    selectedFormattedDate.value = DateTimeFormatter.formattedDateForDateOfBirth(
        formatTime: selectedDate.value);
    selectedFormattedDateForApi.value =
        DateTimeFormatter.formattedDateForApi(formatTime: selectedDate.value);
    if (kDebugMode) {
      print("date");
      print(date);
      print(selectedDate.value);
      print(selectedFormattedDateForApi.value);
    }

    isProfileValidated.value = true;
    selectedGender.value = StaticData.genderLists[0].toString();
    //filterItems();
  }

/*
  unFocusDobTextFieldNode() {
    dobFocusNode.unfocus();
  }
*/

  TextEditingController emailController = TextEditingController();
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController dobController = TextEditingController();

  var userName = ''.obs;
  var mobileNo = ''.obs;
  var email = ''.obs;
  var pincode = ''.obs;
  var address = ''.obs;
  var gender = ''.obs;
  var userDetailsLoading = true.obs;
  var profileEditing = false.obs;

  var selectedGender = StaticData.genderLists[0].obs;
  TextEditingController dateController = TextEditingController();
  var genders = <String>[].obs;

  void updateCategory(String category) {
    selectedGender.value = category;
  }
  final DashboardController dashboardController =
  Get.put(DashboardController());

  @override
  void onInit() {
    hideHintWidget();
    fetchUserDetails();
    super.onInit();
  }

  void hideHintWidget() {
    Future.delayed(const Duration(seconds: 5), () {
      isHintVisible.value = false;
    });
    print('Executed hint feature');
  }

  void pickImage({required BuildContext context}) async {
    if (kIsWeb) {
      final pickedFile = await ImagePickerUtils().pickImageFromGallery();
      if (pickedFile != null) {
        imagePath.value = pickedFile.path.toString();
        if (kDebugMode) {
          print('picked img from Gallery: ${imagePath.value}');
        }
        createUserModel.value =
            createUserModel.value.copyWith(imagePath: imagePath.value);
      }
    } else {
      WidgetUtils.bodyBottomSheetWithTitle(
          context: context,
          title: 'Select source',
          bottomSheetHeight: 130,
          body: WidgetUtils.rmiRow(children: [
            WidgetUtils.gradientAppButton(
                buttonColor: RmiColors.whiteColor,
                prefixButtonIcon: Icons.camera_alt_rounded,
                onPressed: () async {
                  final pickedFile =
                  await ImagePickerUtils().pickImageFromCamera();
                  if (pickedFile != null) {
                    popScreen();
                    final bytes = await pickedFile.readAsBytes();
                    print(bytes.lengthInBytes);
                    imagePathBase64.value = base64Encode(bytes);
                    imagePath.value = pickedFile.path.toString();
                    if (kDebugMode) {
                      print(imagePathBase64.value);
                      print('picked img from camera: ${imagePath.value}');
                    }
                  }
                  ///With permission
/*                  if (await _requestPermission(Permission.camera)) {
                    final pickedFile =
                        await ImagePickerUtils().pickImageFromCamera();
                    if (pickedFile != null) {
                      popScreen();
                      final bytes = await pickedFile.readAsBytes();
                      print(bytes.lengthInBytes);
                      if ((bytes.lengthInBytes / 1000) > 1024) {
                        WidgetUtils.showSnackbar(
                            description: 'Please select an image less than 1MB');
                      } else {
                        imagePathBase64.value = base64Encode(bytes);
                        imagePath.value = pickedFile.path.toString();
                      }
                      if (kDebugMode) {
                        print(imagePathBase64.value);
                        print('picked img from camera: ${imagePath.value}');
                      }
                    }
                  }*/
                },
                buttonLabelStyle: Theme.of(context).textTheme.titleMedium,
                context: context,
                buttonLabel: 'Camera',
                enabled: true,
                isLoading: false),
            WidgetUtils.horizontalSpacing(10),
            WidgetUtils.gradientAppButton(
                prefixButtonIcon: Icons.photo,
                width: 130,
                buttonColor: RmiColors.whiteColor,
                onPressed: () async {
                  final pickedFile =
                  await ImagePickerUtils().pickImageFromGallery();
                  if (pickedFile != null) {
                    popScreen();
                    final bytes = await pickedFile.readAsBytes();
                    print(bytes.lengthInBytes);
                    imagePathBase64.value = base64Encode(bytes);
                    imagePath.value = pickedFile.path.toString();
                    ///Image size restrictions : Will implement later
                    /* if ((bytes.lengthInBytes / 1000) > 1024) {
                        WidgetUtils.showSnackbar(
                            description: 'Please select an image less than 1MB');
                      } else {
                        imagePathBase64.value = base64Encode(bytes);
                        imagePath.value = pickedFile.path.toString();
                      }*/
                    if (kDebugMode) {
                      print(imagePathBase64.value);
                      print('picked img from camera: ${imagePath.value}');
                    }
                  }
                  ///Note: with permission
                  /*if (await _requestPermission(Permission.storage)) {
                    final pickedFile =
                        await ImagePickerUtils().pickImageFromGallery();
                    if (pickedFile != null) {
                      popScreen();
                      final bytes = await pickedFile.readAsBytes();
                      print(bytes.lengthInBytes);
                      imagePathBase64.value = base64Encode(bytes);
                      imagePath.value = pickedFile.path.toString();
                      ///Image size restrictions : Will implement later
                     *//* if ((bytes.lengthInBytes / 1000) > 1024) {
                        WidgetUtils.showSnackbar(
                            description: 'Please select an image less than 1MB');
                      } else {
                        imagePathBase64.value = base64Encode(bytes);
                        imagePath.value = pickedFile.path.toString();
                      }*//*
                      if (kDebugMode) {
                        print(imagePathBase64.value);
                        print('picked img from camera: ${imagePath.value}');
                      }
                    }
                  }*/
                },
                context: context,
                buttonLabel: 'Gallery',
                buttonLabelStyle: Theme.of(context).textTheme.titleMedium,
                enabled: true,
                isLoading: false),
          ]));
    }
  }

  popScreen() {
    Get.back();
  }

  Future<bool> _requestPermission(Permission permission) async {
    if (await permission.isGranted) {
      return true;
    } else {
      final result = await permission.request();
      return result == PermissionStatus.granted;
    }
  }

  void onFirstNameChange(String firstName) {
    firstNameError.value = Validator.validateFirstName(firstName) ?? '';

    if (firstNameError.value.isEmpty) {
      isValidFirstName.value = true;
      createUserModel.value =
          createUserModel.value.copyWith(name: firstNameController.text);
    } else {
      isValidFirstName.value = false;
      isProfileValidated.value = false;
    }
  }

  void onLastNameChange(String lastName) {
    lastNameError.value = Validator.validateLastName(lastName) ?? '';

    if (lastNameError.value.isEmpty) {
      isValidLastName.value = true;
      createUserModel.value = createUserModel.value
          .copyWith(name: firstNameController.text + lastNameController.text);
      if (isValidFirstName.value &&
          isValidLastName.value &&
          isValidPincode.value) {
        isProfileValidated.value = true;
        print('User validated');
      } else {
        isProfileValidated.value = false;
      }
    } else {
      isValidLastName.value = false;
      isProfileValidated.value = false;
    }
  }

  void onPinCodeChange(String pincode) {
    pincodeError.value = Validator.validatePincode(pincode) ?? '';

    if (pincodeError.value.isEmpty) {
      createUserModel.value =
          createUserModel.value.copyWith(pincode: pinCodeController.text);
      isValidPincode.value = true;
      if (isValidFirstName.value &&
          isValidLastName.value &&
          isValidPincode.value) {
        isProfileValidated.value = true;
        if (kDebugMode) {
          print('User validated');
          print(pincode);
        }
      } else {
        isProfileValidated.value = false;
      }
    } else {
      isValidPincode.value = false;
      isProfileValidated.value = false;
    }
  }

  void onAddressChange(String address) {
    addressError.value = Validator.validateAddress(address) ?? '';

    if (addressError.value.isEmpty) {
      createUserModel.value =
          createUserModel.value.copyWith(address: addressController.text);
      isValidAddress.value = true;
      isProfileValidated.value = false;
    } else {
      isValidPincode.value = false;
      isProfileValidated.value = false;
    }
  }

  Future<void> saveUserName(
      {required String firstName, required String lastName}) async {
    await sharedPreferencesService.saveStrValueInSharedPreferences(
        key: SharedPreferenceKeys.userName, value: "$firstName $lastName");
    await sharedPreferencesService.saveStrValueInSharedPreferences(
        key: SharedPreferenceKeys.firstName, value: firstName);
    await sharedPreferencesService.saveStrValueInSharedPreferences(
        key: SharedPreferenceKeys.lastName, value: lastName);

    if (kDebugMode) {
      print("saved username");
    }
  }

  Future<void> saveUserPinCode({required String pincode}) async {
    await sharedPreferencesService.saveStrValueInSharedPreferences(
        key: SharedPreferenceKeys.pincode, value: pincode);
    if (kDebugMode) {
      print("saved pincode");
    }
  }

  Future<void> saveUserImage({required String imagePath}) async {
    if (kIsWeb) {
      await sharedPreferencesService.saveStrValueInSharedPreferences(
          key: SharedPreferenceKeys.webImgUrl, value: imagePath);
      print("saved web image to LDB");
    } else {
      await sharedPreferencesService.saveStrValueInSharedPreferences(
          key: SharedPreferenceKeys.imagePath, value: imagePath);
    }
    print("saved image to LDB");
  }

  markProfileAsUpdated() async {
    await sharedPreferencesService.saveBoolValueInSharedPreferences(
        key: SharedPreferenceKeys.isProfileUpdated, value: true);
  }

  ///TODO: EDIT PROFILE
  fetchUserDetails() async {
    await retrieveUserName();
    await retrieveUserImage();
    await retrieveMobile();
    await retrievePincode();
    await retrieveUserEmail();
  }

  Future<void> retrieveUserName() async {
    var getUserName =
        (await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
                key: SharedPreferenceKeys.userName)) ??
            '';
    firstName.value =
        (await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
                key: SharedPreferenceKeys.firstName)) ??
            '';

    lastName.value =
        (await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
                key: SharedPreferenceKeys.lastName)) ??
            '';
    userName.value = getUserName;
    print(userName.value);
    if (userName.value.isNotEmpty) {
      profileEditing.value = true;
    }

    if (firstName.value.isNotEmpty) {
      firstNameController.text = firstName.toString();
    }

    if (lastName.value.isNotEmpty) {
      lastNameController.text = lastName.toString();
    }
    if (kDebugMode) {
      print('userName ${userName.value}');
      print('userName Editing');
    }
  }

  Future<void> retrieveUserEmail() async {
    var getUseEmail =
        (await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
                key: SharedPreferenceKeys.email)) ??
            '';
    email.value = getUseEmail;
    if (email.value.isNotEmpty) {
      emailController.text = email.value;
    }
    if (kDebugMode) {
      print('email ${email.value}');
    }

    userDetailsLoading.value = false;
  }

  Future<void> retrieveUserImage() async {
    var getImagePath =
        (await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
                key: SharedPreferenceKeys.imagePath)) ??
            '';
    imagePath.value = getImagePath;
    print("Retrieved image path: ${imagePath.value}");
    if (kDebugMode) {
      print('imagePath ${imagePath.value}');
    }
  }

  Future<void> retrievePincode() async {
    var getPincode =
        (await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
                key: SharedPreferenceKeys.pincode)) ??
            '';
    pincode.value = getPincode;
    if (pincode.value.isNotEmpty) {
      pinCodeController.text = pincode.value;
    }
    if (kDebugMode) {
      print('pincode ${pincode.value}');
    }
  }

  Future<void> retrieveMobile() async {
    var getMobile =
        (await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
                key: SharedPreferenceKeys.mobileNo)) ??
            '';
    mobileNo.value = getMobile;
    if (kDebugMode) {
      print('pincode ${mobileNo.value}');
    }
  }

  Future<void> initiateCreatingUser() async {
    if (selectedFormattedDate.value == 'DD/MM/YYYY') {
      WidgetUtils.showToast(message: 'Please select Date of Birth.');
      return;
    }
    if (imagePathBase64.isEmpty) {
      WidgetUtils.showToast(message: 'Please upload profile photo to continue');
    } else if (DateTime.now().difference(selectedDate.value).inDays < 1

        ///Note: For 18+ will implement if in requirement
        //|| DateTime.now().difference(selectedDate.value).inDays < (18*365)
        ) {
      WidgetUtils.showToast(message: 'Please select Date Of Birth');
    } else if (selectedGender.value == StaticData.genderLists[0]) {
      WidgetUtils.showToast(message: 'Please select gender');
    } else if (imagePathBase64.isNotEmpty &&
        DateTime.now().difference(selectedDate.value).inDays > 1 &&
        selectedGender.value != StaticData.genderLists[0]) {
      isProfileUploading.value = true;
      String getGenderCode(String genderLabel) {
        if (genderLabel.toLowerCase() == 'male') return 'M';
        if (genderLabel.toLowerCase() == 'female') return 'F';
        return '';
      }

      try {
        Map<String, dynamic> responseJson = await networkApiServices
            .postApi(url: ApiUrls.createUserApiUrl, body: {
          ApiBodyKey.fullName:
              '${firstNameController.text.capitalizeFirst!} ${lastNameController.text.capitalizeFirst}',
          ApiBodyKey.email: emailController.text,
          ApiBodyKey.mobileNo: mobileNo.value,
          ApiBodyKey.dob: selectedFormattedDateForApi.value,
          ApiBodyKey.address: addressController.text.capitalizeFirst,
          ApiBodyKey.pincode: pinCodeController.text,
          ApiBodyKey.gender: getGenderCode(selectedGender.value),
          ApiBodyKey.userPhotoBase64: imagePathBase64.value,
        });
        if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
          ///Api success
          sharedPreferencesService.saveStrValueInSharedPreferences(
              key: SharedPreferenceKeys.fullName,
              value:
                  '${firstNameController.text.capitalizeFirst!} ${lastNameController.text.capitalizeFirst}');
          sharedPreferencesService.saveBoolValueInSharedPreferences(
              key: SharedPreferenceKeys.isProfileUpdated, value: true);
          sharedPreferencesService.saveBoolValueInSharedPreferences(
              key: SharedPreferenceKeys.isUserOnboarded, value: true);
          WidgetUtils.showSnackbar(
              description: responseJson[ApiResponseKeys.reason] != ''
                  ? responseJson[ApiResponseKeys.reason]
                  : "Congratulations,We're happy to have you onboard");
          isProfileUploading.value = false;

          ///Saving user code
          await sharedPreferencesService.saveStrValueInSharedPreferences(
              key: SharedPreferenceKeys.userCode,
              value: responseJson[ApiResponseKeys.responseData]['UserCode']);
          await sharedPreferencesService.saveStrValueInSharedPreferences(
              key: SharedPreferenceKeys.tpCode,
              value: responseJson[ApiResponseKeys.responseData]['UserCode']);
          // Get.offNamed(PathName.documentDetails);
          Get.offNamed(PathName.rmiBottomNavigationBar);
          if (kDebugMode) {
            print("User created");
          }
          await Future.wait([
            sharedPreferencesService.saveStrValueInSharedPreferences(
              key: SharedPreferenceKeys.firstName,
              value: firstNameController.text,
            ),
            sharedPreferencesService.saveStrValueInSharedPreferences(
              key: SharedPreferenceKeys.lastName,
              value: lastNameController.text,
            ),
            sharedPreferencesService.saveStrValueInSharedPreferences(
              key: SharedPreferenceKeys.fullName,
              value: '${firstNameController.text} ${lastNameController.text}',
            ),
          ]);

          await dashboardController.retrieveUserName();
        } else {
          isProfileUploading.value = false;
          WidgetUtils.showSnackbar(
              description: responseJson[ApiResponseKeys.reason].toString());
        }
      } on NoInternetException catch (e) {
        isProfileUploading.value = false;
        WidgetUtils.showSnackbar(description: e.toString());
      } on RequestTimeOutException catch (e) {
        isProfileUploading.value = false;
        WidgetUtils.showSnackbar(description: e.toString());
      } on FetchDataException catch (e) {
        isProfileUploading.value = false;
        WidgetUtils.showSnackbar(description: e.toString());
      } on UnAuthorisedException catch (e) {
        isProfileUploading.value = false;
        WidgetUtils.showSnackbar(description: e.toString());
      }
    } else {}
  }

/*  void changeEmail(String email) {
    emailError.value = Validator.validateEmail(email) ?? '';
    if (emailError.value.isEmpty) {
      isEmailChanged.value = true;
      createUserModel.value =
          createUserModel.value.copyWith(email: emailController.text);
    } else {
      isEmailChanged.value = false;
    }
  }*/
  void validateEmail() {
    final email = emailController.text;

    if (email.isEmpty) {
      emailError.value = 'Email is required';
    } else if (email.length > 100) {
      emailError.value = 'Email cannot exceed 100 characters';
    } else if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
        .hasMatch(email)) {
      emailError.value = 'Enter a valid email address';
    } else {
      emailError.value = '';
    }
  }

  @override
  void onClose() {
    // TODO: implement onClose
    // dobFocusNode.dispose();
    super.onClose();
  }

  bool isDetailsReadyToSubmit() {
    final bool isReady = firstNameController.value.text.isNotEmpty &&
        lastNameController.value.text.isNotEmpty &&
        emailController.value.text.isNotEmpty &&
        addressController.value.text.isNotEmpty &&
        pinCodeController.value.text.isNotEmpty &&
        emailError.value.isEmpty &&
        firstNameError.value.isEmpty &&
        lastNameError.value.isEmpty &&
        addressError.value.isEmpty &&
        pincodeError.value.isEmpty;

    return isReady;
  }

  void validateAddress() {
    if (address.value.isEmpty) {
      addressError.value = 'Address is required';
    } else if (address.value.length < 6 || address.value.length > 250) {
      addressError.value = 'Invalid Address';
    } else {
      addressError.value = '';
    }
  }
}
