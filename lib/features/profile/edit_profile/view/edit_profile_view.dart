import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/data/static_data.dart';
import 'package:reachmyindia_repo/features/drawer/viewmodel/drawer_view_model.dart';
import 'package:reachmyindia_repo/features/profile/edit_profile/viewmodel/edit_profile_viewmodel.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/validator.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class EditProfileView extends StatelessWidget {
  final editProfileViewModel = Get.put(EditProfileViewModel());
  final drawerViewModel = Get.put(DrawerViewModel());

  EditProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return WidgetUtils.rmiScaffold(
        appbar: WidgetUtils.rmiPreferredSizeWidget(
          context: context,
          title: Labels.editNProfile,
          actions: [],
          elevation: 0,
          leading: GestureDetector(
              onTap: () {
                Get.offNamed(PathName.rmiBottomNavigationBar);
              },
              child: Center(
                child: WidgetUtils.svgAssetImage(
                    imagePath: SvgImagePath.backIcon, height: 20, width: 30),
              )),
          backgroundColor: RmiColors.lightBgThemeColor,
          automaticallyImplyLeading: true,
          height: 70,
          textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: RmiColors.darkGreyColor,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
        ),
        bgColor: RmiColors.lightBgThemeColor,
        body: Obx(
          () => editProfileViewModel.userDetailsLoading.value
              ? WidgetUtils.showLoadingIndicator()
              : Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  child: WidgetUtils.rmiAuthUIBody(
                      context: context,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      widgetLists: [
                        ///Image
                        Center(
                          child: editProfileViewModel.imagePath.value.isNotEmpty
                              ?

                              ///Picked image from camera/gallery
                              Stack(
                                  children: [
                                    Positioned(
                                      child: InkWell(
                                        onTap: () {
                                          editProfileViewModel.pickImage(
                                              context: context);
                                        },
                                        child: Container(
                                          height: 100,
                                          width: 100,
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                  color: RmiColors.primaryColor,
                                                  width: 2),
                                              image: DecorationImage(
                                                  fit: BoxFit.cover,
                                                  filterQuality:
                                                      FilterQuality.high,
                                                  image: kIsWeb
                                                      ? NetworkImage(
                                                          editProfileViewModel
                                                              .imagePath.value)
                                                      : FileImage(File(
                                                          editProfileViewModel
                                                              .imagePath
                                                              .value)))),
                                        ),
                                      ),
                                    ),
                                    const Positioned(
                                        right: 0,
                                        bottom: 10,
                                        child: CircleAvatar(
                                          radius: 12,
                                          backgroundColor: RmiColors.blackColor,
                                          child: Icon(
                                            Icons.camera_alt_rounded,
                                            color: RmiColors.whiteColor,
                                            size: 15,
                                          ),
                                        )),
                                  ],
                                )

                              ///Fetched Image from API
                              : editProfileViewModel
                                      .fetchedImagePath.value.isNotEmpty
                                  ? Stack(
                                      children: [
                                        Positioned(
                                          child: InkWell(
                                            onTap: () {
                                              editProfileViewModel.pickImage(
                                                  context: context);
                                            },
                                            child: Container(
                                              height: 100,
                                              width: 100,
                                              decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  border: Border.all(
                                                      color: RmiColors
                                                          .primaryColor,
                                                      width: 2),
                                                  image: DecorationImage(
                                                      fit: BoxFit.cover,
                                                      filterQuality:
                                                          FilterQuality.high,
                                                      image: NetworkImage(
                                                          editProfileViewModel
                                                              .fetchedImagePath
                                                              .value))),
                                            ),
                                          ),
                                        ),
                                        const Positioned(
                                            right: 0,
                                            bottom: 10,
                                            child: CircleAvatar(
                                              radius: 12,
                                              backgroundColor:
                                                  RmiColors.blackColor,
                                              child: Icon(
                                                Icons.camera_alt_rounded,
                                                color: RmiColors.whiteColor,
                                                size: 15,
                                              ),
                                            )),
                                      ],
                                    )
                                  : GestureDetector(
                                      onTap: () {
                                        editProfileViewModel.pickImage(
                                            context: context);
                                      },
                                      child: WidgetUtils.rmiColumn(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            // SvgPicture.asset(
                                            //     'assets/images/svg/no-image.svg'),
                                            Image.asset(
                                              'assets/images/no-image.png',
                                              fit: BoxFit.fill,
                                            ),
                                            WidgetUtils.verticalSpacing(5),
                                            //Visibility imagePath value is empty or not
                                            WidgetUtils.text(
                                                title: Labels.changePhoto,
                                                textStyle: Theme.of(context)
                                                    .textTheme
                                                    .titleSmall
                                                    ?.copyWith(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w500)),
                                            WidgetUtils.text(
                                                title: Labels.pngOrJPEG,
                                                textStyle: Theme.of(context)
                                                    .textTheme
                                                    .titleSmall
                                                    ?.copyWith(
                                                        fontSize: 10,
                                                        fontWeight:
                                                            FontWeight.w500)),
                                          ]),
                                    ),
                        ),
                        WidgetUtils.verticalSpacing(10),
                        Center(
                          child: WidgetUtils.rmiColumn(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              InkWell(
                                onTap: (){
                                  editProfileViewModel.pickImage(
                                      context: context);
                                },
                                child: WidgetUtils.text(
                                    title: 'Change Photo',
                                    textStyle: Theme.of(context)
                                        .textTheme
                                        .headlineMedium
                                        ?.copyWith(
                                            color: RmiColors.darkGreyColor,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 11)),
                              ),
                              WidgetUtils.verticalSpacing(3),
                              WidgetUtils.text(
                                  title: 'Select .png or .jpeg or .jpg format',
                                      // 'Max 1MB'
                                  textStyle: Theme.of(context)
                                      .textTheme
                                      .headlineMedium
                                      ?.copyWith(
                                          color: RmiColors.darkGreyColor,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 11)),
                            ],
                          ),
                        ),
                        WidgetUtils.verticalSpacing(15),
                        WidgetUtils.rmiRow(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignMent: MainAxisAlignment.spaceBetween,
                            children: [
                              WidgetUtils.svgIconTextPlaceHolder(
                                  context: context,
                                  title:
                                      '+91-${editProfileViewModel.mobileNo.value}',
                                  svgImagePath: SvgImagePath.phone,
                                  height: 20,
                                  width: 10),
                            ]),
                        WidgetUtils.verticalSpacing(20),
                        WidgetUtils.rmiRow(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              ///NOTE: First name
                              Flexible(
                                child: WidgetUtils.appTextField(
                                  labelText: '${Labels.firstName} *',
                                  onSubmitted: (String value) {},
                                  keyboardType: TextInputType.text,
                                  textCapitalization:
                                      // TextCapitalization.sentences,
                                  TextCapitalization.words,
                                  hintText:
                                      'Enter ${Labels.firstName.toLowerCase()}',
                                  context: context,
                                  controller:
                                      editProfileViewModel.firstNameController,
                                  errorMessage:
                                      editProfileViewModel.firstNameError.value,
                                  onChanged: (String firstName) =>
                                      editProfileViewModel
                                          .onFirstNameChange(firstName),
                                  errorTextStyle: Theme.of(context)
                                      .textTheme
                                      .headlineMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.w500,
                                        color: RmiColors.fontDarkGrey,
                                        fontSize:
                                            RmiSpecification.errorTextSizeS,
                                      ),
                                ),
                              ),
                              WidgetUtils.horizontalSpacing(10),

                              ///NOTE: Last name
                              Flexible(
                                child: WidgetUtils.appTextField(
                                  labelText: '${Labels.lastName} *',
                                  keyboardType: TextInputType.text,
                                  context: context,
                                  hintText:
                                      'Enter ${Labels.lastName.toLowerCase()}',
                                  controller:
                                      editProfileViewModel.lastNameController,
                                  errorMessage:
                                      editProfileViewModel.lastNameError.value,
                                  onChanged: (String lastname) =>
                                      editProfileViewModel
                                          .onLastNameChange(lastname),
                                  errorTextStyle: Theme.of(context)
                                      .textTheme
                                      .headlineMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.w500,
                                        color: RmiColors.fontDarkGrey,
                                        fontSize:
                                            RmiSpecification.errorTextSizeS,
                                      ),
                                  textCapitalization:
                                  TextCapitalization.words,
                                ),
                              ),
                            ]),
                        if (editProfileViewModel
                                .firstNameError.value.isNotEmpty ||
                            editProfileViewModel.lastNameError.value.isNotEmpty)
                          WidgetUtils.verticalSpacing(10),
                        WidgetUtils.appTextField(
                          context: context,
                          keyboardType: TextInputType.text,
                          labelText: '${Labels.email}*'.toUpperCase(),
                          hintText: 'Enter ${Labels.email.toLowerCase()}',
                          controller: editProfileViewModel.emailController,
                          errorMessage: editProfileViewModel.emailError.value,
                          onChanged: (value) {
                            editProfileViewModel.validateEmail();
                          },
                          errorTextStyle: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(
                                fontWeight: FontWeight.w500,
                                color: RmiColors.fontDarkGrey,
                                fontSize: RmiSpecification.errorTextSizeS,
                              ),
                        ),
                        WidgetUtils.verticalSpacer(10),

                        ///NOTE: Address
                        WidgetUtils.appTextField(
                          maxLines: 3,
                          keyboardType: TextInputType.text,
                          context: context,
                          labelText: '${Labels.address}*'.toUpperCase(),
                          hintText: 'Enter ${Labels.address.toLowerCase()}',
                          controller: editProfileViewModel.addressController,
                          errorMessage: editProfileViewModel.addressError.value,
                          onChanged: (String address) =>
                              editProfileViewModel.onAddressChange(
                                  editProfileViewModel.addressController.text),
                          inputFormatter:
                              RmiTextInputFormatter.addressInputFormatter(),
                          errorTextStyle: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(
                                fontWeight: FontWeight.w500,
                                color: RmiColors.fontDarkGrey,
                                fontSize: RmiSpecification.errorTextSizeS,
                              ),
                        ),

                        if (editProfileViewModel.addressError.value.isNotEmpty)
                          WidgetUtils.verticalSpacing(10),

                        ///NOTE: Pin code
                        WidgetUtils.appTextField(
                          inputFormatter:
                              RmiTextInputFormatter.pincodeInputFormatter(),
                          keyboardType: TextInputType.number,
                          context: context,
                          labelText: '${Labels.pincode} *',
                          hintText: 'Enter ${Labels.pincode.toLowerCase()}',
                          controller: editProfileViewModel.pinCodeController,
                          errorMessage: editProfileViewModel.pincodeError.value,
                          onChanged: (String pincode) =>
                              editProfileViewModel.onPinCodeChange(pincode),
                          errorTextStyle: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(
                                fontWeight: FontWeight.w500,
                                color: RmiColors.fontDarkGrey,
                                fontSize: RmiSpecification.errorTextSizeS,
                              ),
                        ),
                        if (editProfileViewModel.pincodeError.value.isNotEmpty)
                          WidgetUtils.verticalSpacing(10),
                        WidgetUtils.rmiRow(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 5,
                                child: WidgetUtils.appTextField(
                                  // focusNode: editProfileViewModel.dobFocusNode,
                                  // cursorHeight: 0,
                                  keyboardType: TextInputType.number,
                                  context: context,
                                  labelText: '${Labels.dob} *'.toUpperCase(),
                                  hintStyle: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(color: RmiColors.primaryColor),
                                  hintText:
                                      editProfileViewModel.selectedDate.value ==
                                              DateTime.now()
                                          ? Labels.today
                                          : editProfileViewModel
                                              .selectedFormattedDate.value,
                                  onTap: () async {
                                    editProfileViewModel
                                        .unFocusDobTextFieldNode();
                                    /*DateTime? pickedDate = await showDatePicker(
                                  context: context,
                                  initialDate: DateTime.now()
                                      .subtract(const Duration(days: 21 * 365)),
                                  firstDate: DateTime(1920),
                                  lastDate: DateTime.now()
                                      .subtract(const Duration(days: 21 * 365)),
                                );*/
                                    DateTime now = DateTime.now();
                                    DateTime minimumAgeDate = DateTime(
                                        now.year - 21, now.month, now.day);

                                    DateTime? pickedDate = await showDatePicker(
                                      context: context,
                                      initialDate: minimumAgeDate,
                                      firstDate: DateTime(1920),
                                      lastDate: minimumAgeDate,
                                    );
                                    if (pickedDate != null) {
                                      editProfileViewModel
                                          .updateDate(pickedDate);
                                    }
                                  },
                                  controller:
                                      editProfileViewModel.dobController,
                                  enabled: true,
                                  onChanged: (String dob) {},
                                  errorMessage: '',
                                ),
                              ),
                              WidgetUtils.horizontalSpacing(10),
                              Expanded(
                                  flex: 5,
                                  child: WidgetUtils.rectangularContainer(
                                    borderColor: RmiColors.primaryColor,
                                    alignment: Alignment.topCenter,
                                    height: 47,
                                    child: DropdownButton<String>(
                                      isDense: true,
                                      focusColor: RmiColors.greyColor,
                                      value: editProfileViewModel
                                          .selectedGender.value,
                                      hint: Text(StaticData.genderLists[0]),
                                      underline: const SizedBox(),
                                      items: StaticData.genderLists
                                          .map((gender) =>
                                              DropdownMenuItem<String>(
                                                value: gender,
                                                child: WidgetUtils.text(
                                                    title: gender,
                                                    textStyle: Theme.of(context)
                                                        .textTheme
                                                        .titleMedium
                                                        ?.copyWith(
                                                            color: RmiColors
                                                                .fontDarkGrey,
                                                            fontSize: RmiFontSize
                                                                .titleSmall)),
                                              ))
                                          .toList(),
                                      isExpanded: true,
                                      icon: Icon(Icons.arrow_drop_down,
                                          color: RmiColors.primaryColor),
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall
                                          ?.copyWith(
                                              overflow: TextOverflow.ellipsis),
                                      onChanged: (value) {
                                        if (kDebugMode) {
                                          print(value);
                                        }
                                        if (value != null) {
                                          editProfileViewModel
                                              .updateGender(value);
                                        }
                                      },
                                    ),
                                  )),
                            ]),

                        ///NOTE:Update button
                        WidgetUtils.gradientAppButton(
                            enabled:
                                editProfileViewModel.isDetailsReadyToSubmit(),
                            onPressed: () async {
                              await editProfileViewModel.initiateUpdatingUser();
                            },
                            width: Dimensions.screenWidth(context),
                            buttonLabel: Labels.update,
                            isLoading:
                                editProfileViewModel.isProfileUploading.value,
                            context: context),
                        WidgetUtils.verticalSpacing(2),
                        WidgetUtils.rmiCMSLogoWithText(context: context),
                      ]),
                ),
        ));
  }
}
