import 'package:get/get.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/sharedpreference_services.dart';
import 'package:reachmyindia_repo/features/dashboard/view/dashboard_helper.dart';
import 'package:reachmyindia_repo/features/dashboard/viewmodel/dashboard_controller.dart';
import 'package:reachmyindia_repo/helper/string_helper.dart';
import 'package:reachmyindia_repo/network/network_api_services.dart';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/keys.dart';
import 'package:reachmyindia_repo/data/static_data.dart';
import 'package:reachmyindia_repo/exceptions/exceptions.dart';
import 'package:reachmyindia_repo/network/api_helper.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/utils/api_params.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dateformatter.dart';
import 'package:reachmyindia_repo/utils/image_picker.dart';
import 'package:reachmyindia_repo/utils/remote_urls.dart';
import 'package:reachmyindia_repo/utils/validator.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';
import 'package:intl/intl.dart';

class EditProfileViewModel extends GetxController {
  final SharedPreferencesService sharedPreferencesService =
      SharedPreferencesService();

  final NetworkApiServices networkApiServices = NetworkApiServices();
  var emailError = ''.obs;
  var firstNameError = ''.obs;
  var lastNameError = ''.obs;
  var pincodeError = ''.obs;
  var addressError = ''.obs;
  var isValidFirstName = false.obs;

  var isValidLastName = false.obs;

  var isProfileUploading = false.obs;

  var isValidPincode = false.obs;
  var isValidAddress = false.obs;

  var firstName = ''.obs;
  var lastName = ''.obs;
  var imagePath = ''.obs;
  var fetchedImagePath = ''.obs;
  var fetchedImageDirectoryWebPath = ''.obs;
  var imagePathBase64 = ''.obs;
  var isProfileValidated = false.obs;

  final dobFocusNode = FocusNode();
  TextEditingController pinCodeController = TextEditingController();
  var selectedDate =
      DateTime.now().subtract(const Duration(days: 18 * 365)).obs;
  var selectedFormattedDateForApi = ''.obs;
  var selectedFormattedDate =
      '${DateTimeFormatter.formattedDate(formatTime: DateTime.now().subtract(const Duration(days: 18 * 365)))}'
          .obs;

  RxMap<String, dynamic> fetchedUserData = <String, dynamic>{}.obs;
  var isProfileLoading = false.obs;
  var fetchedUserCode = ''.obs;
  var isFetchingAllData = true.obs;

  void updateDate(DateTime date) {
    selectedDate.value = date;
    selectedFormattedDate.value =
        DateTimeFormatter.formattedDate(formatTime: selectedDate.value);
    selectedFormattedDateForApi.value =
        DateTimeFormatter.formatDateForEditProfileApi(
            formatTime: selectedDate.value);
    dobController.text = DateTimeFormatter.formattedDateForDateOfBirth(
        formatTime: selectedDate.value);
    if (kDebugMode) {
      print("date");
      print(date);
      print(selectedDate.value);
      print(selectedFormattedDateForApi.value);
    }
  }

  unFocusDobTextFieldNode() {
    dobFocusNode.unfocus();
  }

  @override
  void onClose() {
    // TODO: implement onClose
    dobFocusNode.dispose();
    super.onClose();
  }

  TextEditingController emailController = TextEditingController();
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController dobController = TextEditingController();

  var mobileNo = ''.obs;
  var userDetailsLoading = true.obs;
  var profileEditing = false.obs;

  var selectedGender = StaticData.genderLists[0].obs;
  var dobError = ''.obs;
  final DashboardController dashboardController = Get.put(DashboardController());

  void updateGender(String gender) {
    selectedGender.value = gender;
  }

  @override
  void onInit() {
    fetchUserCode();
    retrieveMobile();
    super.onInit();
  }

  void pickImage({required BuildContext context}) async {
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

                  imagePath.value = pickedFile.path.toString();
                  imagePathBase64.value = base64Encode(bytes);
                  ///Image size restrictions : Will implement later
                  /*   if ((bytes.lengthInBytes / 1000) > 1024) {
                      WidgetUtils.showSnackbar(
                          description: 'Please select an image less than 1MB');
                    } else {
                      imagePath.value = pickedFile.path.toString();
                      imagePathBase64.value = base64Encode(bytes);
                    }*/
                  if (kDebugMode) {
                    print('picked img from Gallery: ${imagePath.value}');
                    print(
                        'picked img from imagePathBase64: ${imagePathBase64.value}');
                  }
                }
                ///Note: with permission
             /*   if (await _requestPermission(Permission.camera)) {
                  final pickedFile =
                      await ImagePickerUtils().pickImageFromCamera();
                  if (pickedFile != null) {
                    popScreen();
                    final bytes = await pickedFile.readAsBytes();
                    print(bytes.lengthInBytes);

                    imagePath.value = pickedFile.path.toString();
                    imagePathBase64.value = base64Encode(bytes);
                    ///Image size restrictions : Will implement later
                 *//*   if ((bytes.lengthInBytes / 1000) > 1024) {
                      WidgetUtils.showSnackbar(
                          description: 'Please select an image less than 1MB');
                    } else {
                      imagePath.value = pickedFile.path.toString();
                      imagePathBase64.value = base64Encode(bytes);
                    }*//*
                    if (kDebugMode) {
                      print('picked img from Gallery: ${imagePath.value}');
                      print(
                          'picked img from imagePathBase64: ${imagePathBase64.value}');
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
                  ///Note: Will restrict later
                  /*if ((bytes.lengthInBytes / 1000) > 1024) {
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
                ///Note: With permission
           /*     if (await _requestPermission(Permission.storage)) {
                  final pickedFile =
                      await ImagePickerUtils().pickImageFromGallery();
                  if (pickedFile != null) {
                    popScreen();
                    final bytes = await pickedFile.readAsBytes();
                    print(bytes.lengthInBytes);
                    imagePathBase64.value = base64Encode(bytes);
                    imagePath.value = pickedFile.path.toString();
                    ///Note: Will restrict later
                    *//*if ((bytes.lengthInBytes / 1000) > 1024) {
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

  popScreen() {
    Get.back();
  }

  Future<bool> _requestPermission(Permission permission) async {
    if (await permission.isGranted) {
      return true;
    } else {
      final result = await permission.request();
      if(result.isDenied){
        WidgetUtils.showToast(message: 'Please allow gallery permission to upload profile image');
        openAppSettings();
      }
      return result == PermissionStatus.granted;
    }
  }

  void onFirstNameChange(String firstName) {
    firstNameError.value = Validator.validateFirstName(firstName) ?? '';

    if (firstNameError.value.isEmpty) {
      isValidFirstName.value = true;
    } else {
      isValidFirstName.value = false;
      isProfileValidated.value = false;
    }
  }

  void onLastNameChange(String lastName) {
    lastNameError.value = Validator.validateLastName(lastName) ?? '';

    if (lastNameError.value.isEmpty) {
      isValidLastName.value = true;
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
      isValidAddress.value = true;
      isProfileValidated.value = false;
    } else {
      isValidPincode.value = false;
      isProfileValidated.value = false;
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

  Future<void> initiateUpdatingUser() async {
    try {
      isProfileUploading.value = true;
      Map<String, dynamic> responseJson = await networkApiServices.postApi(
          url: ApiUrls.updateUserDetailsApiUrl,
          body: imagePathBase64.value.isNotEmpty
              ? {
            ApiBodyKey.userCode: fetchedUserCode.value,
            ApiBodyKey.fullName:
            '${firstNameController.text.trim()} ${lastNameController.text.trim()}'.trim(),
            ApiBodyKey.email: emailController.text,
            ApiBodyKey.mobileNo: mobileNo.value,
            ApiBodyKey.dob: selectedFormattedDateForApi.value,
            ApiBodyKey.address: addressController.text.capitalizeFirst,
            ApiBodyKey.pincode: pinCodeController.text,
            ApiBodyKey.gender: selectedGender.value == 'Male' ? 'M' : 'F',
            ApiBodyKey.userPhotoBase64: imagePathBase64.value,
          }
              : {
            ApiBodyKey.userCode: fetchedUserCode.value,
            ApiBodyKey.fullName:
            '${firstNameController.text} ${lastNameController.text}',
            ApiBodyKey.email: emailController.text,
            ApiBodyKey.mobileNo: mobileNo.value,
            ApiBodyKey.dob: selectedFormattedDateForApi.value,
            ApiBodyKey.address: addressController.text.capitalizeFirst,
            ApiBodyKey.pincode: pinCodeController.text,
            ApiBodyKey.gender: selectedGender.value == 'Male' ? 'M' : 'F',
            ApiBodyKey.userPhotoFilePath:
            fetchedImageDirectoryWebPath.value,
          });
      print('imagePathBase64.value : ${imagePathBase64.value} - AB');
      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
        sharedPreferencesService.saveBoolValueInSharedPreferences(
            key: SharedPreferenceKeys.isProfileUpdated, value: true);
        final fullName =
            '${firstNameController.text.trim()} ${lastNameController.text.trim()}';
        await sharedPreferencesService.saveStrValueInSharedPreferences(
          key: SharedPreferenceKeys.fullName,
          value: fullName,
        );
        dashboardController.retrieveUserName();
        WidgetUtils.showSnackbar(
            description: responseJson[ApiResponseKeys.reason] != ''
                ? responseJson[ApiResponseKeys.reason]
                : "Profile updated successfully");
        await fetchUser(userCode: fetchedUserCode.value);
        imagePath.value = '';
        dashboardController.onInit();
        Get.offNamed(RouteName.rmiBottomNavigationBar);
        isProfileUploading.value = false;
        imagePathBase64.value = '';
        if (kDebugMode) {
          print("User updated successfully");
        }

        print('Full name: $fullName');
        print('Length: ${fullName.length}');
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
  }

  Future<void> fetchUser({required String userCode}) async {
    isProfileLoading.value = true;

    try {
      final responseJson = await networkApiServices.postApi(
        url: ApiUrls.fetchUserDetailsApiUrl,
        body: {
          "Usercode": fetchedUserCode.value,
        },
      );

      if (responseJson[ApiResponseKeys.responseVal] == ApiResponse.success) {
        final data = responseJson[ApiResponseKeys.responseData];
        if (data != null) {
          fetchedUserData.assignAll(data);
        }
        final genderCode = fetchedUserData[ApiResponseKeys.gender] ?? '';
        final genderLabel = getGenderDisplayValue(genderCode);
        final fullName = fetchedUserData[ApiResponseKeys.fullName] ?? '';
        // final nameParts = fullName.trim().split(' ');
        final dobFromApi = fetchedUserData[ApiResponseKeys.dob] ?? '';
        final nameParts = fullName.trim().split(' ');

        if (nameParts.length == 1) {
          firstNameController.text = nameParts[0];
          lastNameController.text = '';
        } else {
          lastNameController.text = nameParts.last;
          firstNameController.text = nameParts.sublist(0, nameParts.length - 1).join(' ');
        }

        await sharedPreferencesService.saveStrValueInSharedPreferences(
            key: SharedPreferenceKeys.fullName, value: fullName);

        // mobileNo.value = fetchedUserData[ApiResponseKeys.mobileNo] ?? '';

        dobController.text = (fetchedUserData[ApiResponseKeys.dob] != null &&
            fetchedUserData[ApiResponseKeys.dob].toString().isNotEmpty)
            ? DateTimeFormatter.formatDobFromApi(
            dateString: fetchedUserData[ApiResponseKeys.dob].toString())
            : '';
        selectedFormattedDateForApi.value =
        (fetchedUserData[ApiResponseKeys.dob] != null &&
            fetchedUserData[ApiResponseKeys.dob].toString().isNotEmpty)
            ? DateTimeFormatter.formatDobFromApiToPostEditProfile(
            dateString: fetchedUserData[ApiResponseKeys.dob].toString())
            : '';
        // firstNameController.text = nameParts.isNotEmpty ? nameParts.first : '';
        // lastNameController.text =
        //     nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '';
        addressController.text = fetchedUserData[ApiResponseKeys.address] ?? '';
        if (addressController.text.isNotEmpty) {
          addressError.value = '';
        }
        pinCodeController.text = fetchedUserData[ApiResponseKeys.pinCode] ?? '';
        // fetchedEmail.value = fetchedUserData[ApiResponseKeys.email] ?? '';
        emailController.text = fetchedUserData[ApiResponseKeys.email] ?? '';
        selectedGender.value = genderLabel;
        fetchedImageDirectoryWebPath.value =
            fetchedUserData['PhotoFilePath'].toString();
        fetchedImagePath.value =
        fetchedUserData['PhotoFilePath'].toString().isNotEmpty
            ? ApiUrls.uatImageUrl +
            StringHelper.normalizePath(fetchedUserData['PhotoFilePath'])
            : NetworkImagePath.noImageFound;

        await sharedPreferencesService.saveStrValueInSharedPreferences(
            key: SharedPreferenceKeys.profileImageUrl,
            value: fetchedImagePath.value);

        print('fetchedImagePath.value :${fetchedImagePath.value}');
        userDetailsLoading.value = false;
      } else if (responseJson[ApiResponseKeys.responseVal] ==
          ApiResponse.failure) {
        userDetailsLoading.value = false;
      } else {
        userDetailsLoading.value = false;
        WidgetUtils.showSnackbar(
          description: responseJson[ApiResponseKeys.reason].toString(),
        );
      }
    } on NoInternetException {
      WidgetUtils.showNoInternetPopUp();
    } on RequestTimeOutException catch (e) {
      WidgetUtils.showSnackbar(description: e.toString());
    } on FetchDataException catch (e) {
      WidgetUtils.showSnackbar(description: e.toString());
    } on UnAuthorisedException catch (e) {
      WidgetUtils.showSnackbar(description: e.toString());
    }
  }

  String getGenderDisplayValue(String genderCode) {
    switch (genderCode.toUpperCase()) {
      case 'M':
        return 'Male';
      case 'F':
        return 'Female';
      default:
        return 'Select gender';
    }
  }

  fetchUserCode() async {
    isFetchingAllData.value = true;
    fetchedUserCode.value =
        await sharedPreferencesService.retrieveStrValueFromSharedPreferences(
                key: SharedPreferenceKeys.userCode) ??
            '';

    if (fetchedUserCode.value.isNotEmpty) {
      print('fetchedUserCode.value : ${fetchedUserCode.value}');
      await fetchUser(userCode: fetchedUserCode.value);
    }
  }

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

  bool isDetailsReadyToSubmit() {
    return (firstName.value.isNotEmpty ||
            firstNameController.text.isNotEmpty) &&
        (lastName.value.isNotEmpty || lastNameController.text.isNotEmpty) &&
        emailController.text.isNotEmpty &&
        addressController.text.isNotEmpty &&
        pinCodeController.text.isNotEmpty &&
        dobController.text.isNotEmpty &&
        (selectedGender.value != 'Select gender *') &&
        firstNameError.isEmpty &&
        lastNameError.isEmpty &&
        emailError.isEmpty &&
        addressError.isEmpty &&
        pincodeError.isEmpty &&
        fetchedImagePath.value.isNotEmpty;
  }
}
