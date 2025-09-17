import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/sharedpreference_services.dart';
import 'package:reachmyindia_repo/data/static_data.dart';
import 'package:reachmyindia_repo/features/dashboard/viewmodel/dashboard_controller.dart';
import 'package:reachmyindia_repo/features/drawer/viewmodel/drawer_view_model.dart';
import 'package:reachmyindia_repo/features/profile/viewmodel/addProfileviewmodel.dart';
import 'package:reachmyindia_repo/network/network_api_services.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/validator.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class AddProfileInfoView extends StatelessWidget {
  final addProfileViewModel = Get.put(AddProfileViewModel());

  @override
  Widget build(BuildContext context) {
    return WidgetUtils.rmiScaffold(
        bgColor: RmiColors.bgGreyColor,
        body: Obx(
          () => !addProfileViewModel.userDetailsLoading.value
              ? WidgetUtils.rmiAuthUIBody(
                  height: Dimensions.screenHeight(context),
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  context: context,
                  widgetLists: [
                      WidgetUtils.text(
                          title: Labels.letUsKnowMoreAbtYou,
                          textStyle: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(color: RmiColors.primaryColor)),
                      WidgetUtils.verticalSpacing(30),

                      ///Image
                      Center(
                        child: addProfileViewModel.imagePath.value.isNotEmpty
                            ? Stack(
                                children: [
                                  Positioned(
                                    child: InkWell(
                                      onTap: () {
                                        addProfileViewModel.pickImage(
                                            context: context);
                                      },
                                      child: Container(
                                        height: 120,
                                        width: 120,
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
                                                        addProfileViewModel
                                                            .imagePath.value)
                                                    : FileImage(File(
                                                        addProfileViewModel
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
                            : WidgetUtils.rmiColumn(crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                InkWell(
                                    onTap: () {
                                      addProfileViewModel.pickImage(
                                          context: context);
                                    },
                                    child: SvgPicture.asset(
                                      SvgImagePath.uploadProfilePic,
                                      height: kIsWeb
                                          ? addProfileViewModel.isHintVisible.value
                                              ? Dimensions.screenHeight(context) *
                                                  0.16
                                              : Dimensions.screenHeight(context) *
                                                  0.23
                                          : !kIsWeb &&
                                                  addProfileViewModel
                                                      .isHintVisible.value
                                              ? 70
                                              : 70,
                                    ),
                                  ),
                                WidgetUtils.verticalSpacing(3),
                                WidgetUtils.text(
                                    title: 'Upload Photo',
                                    textStyle: Theme.of(context)
                                        .textTheme
                                        .headlineMedium
                                        ?.copyWith(
                                        color: RmiColors.darkGreyColor,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 15)),
                                WidgetUtils.verticalSpacing(3),
                                WidgetUtils.text(
                                    title: 'Select .png or .jpeg or .jpg format',
                                        // ' - Max 1MB',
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
                      WidgetUtils.svgIconTextPlaceHolder(
                        context: context,
                        title: '+91-${addProfileViewModel.mobileNo.value}',
                        svgImagePath: SvgImagePath.phone,
                      ),

                      ///Commenting email for now as we using only mob no
                      WidgetUtils.verticalSpacing(15),
                      /*WidgetUtils.svgIconTextPlaceHolder(
                       context: context,
                       title: addProfileViewModel.email.value,
                       svgImagePath: SvgImagePath.email,
                                              ),*/
                      WidgetUtils.appTextField(
                        keyboardType: TextInputType.emailAddress,
                        context: context,
                        labelText: '${Labels.email}*'.toUpperCase(),
                        hintText: 'Enter ${Labels.email.toLowerCase()}',
                        controller: addProfileViewModel.emailController,
                        errorMessage:
                            addProfileViewModel.emailError.value.isNotEmpty
                                ? addProfileViewModel.emailError.value
                                : null,
                        // onChanged: (email) =>
                        //     addProfileViewModel.changeEmail(email),
                        onChanged: (value) {
                          addProfileViewModel.validateEmail();
                        },
                      ),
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
                                    TextCapitalization.words,
                                hintText:
                                    'Enter ${Labels.firstName.toLowerCase()}',
                                context: context,
                                controller:
                                    addProfileViewModel.firstNameController,
                                errorMessage:
                                    addProfileViewModel.firstNameError.value,
                                onChanged: (String firstName) =>
                                    addProfileViewModel
                                        .onFirstNameChange(firstName),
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
                                    addProfileViewModel.lastNameController,
                                errorMessage:
                                    addProfileViewModel.lastNameError.value,
                                onChanged: (String lastname) =>
                                    addProfileViewModel
                                        .onLastNameChange(lastname),
                              ),
                            ),
                          ]),
                      if (addProfileViewModel.firstNameError.value.isNotEmpty ||
                          addProfileViewModel.lastNameError.value.isNotEmpty)
                        WidgetUtils.verticalSpacing(10),

                      ///NOTE: Address
                      WidgetUtils.appTextField(
                        maxLines: 3,
                        keyboardType: TextInputType.text,
                        context: context,
                        labelText: '${Labels.address}*'.toUpperCase(),
                        hintText: 'Enter ${Labels.address.toLowerCase()}',
                        controller: addProfileViewModel.addressController,
                        errorMessage: addProfileViewModel.addressError.value,
                        onChanged: (String value) {
                        addProfileViewModel.address.value = value;
                            // addProfileViewModel.onAddressChange(address),
                     addProfileViewModel.validateAddress();},
                        inputFormatter:
                        RmiTextInputFormatter.addressInputFormatter(),
                      ),

                      if (addProfileViewModel.addressError.value.isNotEmpty)
                        WidgetUtils.verticalSpacing(10),

                      ///NOTE: Pin code
                      WidgetUtils.appTextField(
                        inputFormatter:
                            RmiTextInputFormatter.pincodeInputFormatter(),
                        keyboardType: TextInputType.number,
                        context: context,
                        labelText: '${Labels.pincode} *',
                        hintText: 'Enter ${Labels.pincode.toLowerCase()}',
                        controller: addProfileViewModel.pinCodeController,
                        errorMessage: addProfileViewModel.pincodeError.value,
                        onChanged: (String pincode) =>
                            addProfileViewModel.onPinCodeChange(pincode),
                      ),
                      if (addProfileViewModel.pincodeError.value.isNotEmpty)
                        WidgetUtils.verticalSpacing(10),
                      WidgetUtils.rmiRow(crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                        WidgetUtils.verticalSpacing(10),
                        Expanded(
                          flex: 5,
                          child: WidgetUtils.appTextField(
                            //focusNode: addProfileViewModel.dobFocusNode,
                            cursorHeight: 0,
                            inputFormatter:
                                RmiTextInputFormatter.pincodeInputFormatter(),
                            keyboardType: TextInputType.number,
                            context: context,
                            labelText: '${Labels.dob} *'.toUpperCase(),
                            hintStyle: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                    color: RmiColors.primaryColor,
                                    fontSize: 12),
                            hintText:
                                addProfileViewModel.selectedDate.value ==
                                        DateTime.now()
                                    ? 'Today'
                                    : addProfileViewModel
                                        .selectedFormattedDate.value,
                            onTap: () async {
                              //addProfileViewModel.unFocusDobTextFieldNode();
                           /*   DateTime? pickedDate = await showDatePicker(
                                context: context,
                                initialDate: DateTime.now()
                                    .subtract(const Duration(days: 21 * 365)),
                                firstDate: DateTime(1920),
                                lastDate: DateTime.now()
                                    .subtract(const Duration(days: 21 * 365)),
                              );*/
                              DateTime now = DateTime.now();
                              DateTime minimumAgeDate = DateTime(now.year - 21, now.month, now.day);

                              DateTime? pickedDate = await showDatePicker(
                                context: context,
                                initialDate: minimumAgeDate,
                                firstDate: DateTime(1920),
                                lastDate: minimumAgeDate,
                              );
                              if (pickedDate != null) {
                                addProfileViewModel.updateDate(pickedDate);
                              }
                            },
                            //controller: addProfileViewModel.dobController,
                            onChanged: (String dob) {},
                            errorMessage: '',
                          ),
                        ),
                        const Spacer(),
                        Expanded(
                            flex: 5,
                            child: WidgetUtils.rectangularContainer(
                              borderColor: RmiColors.primaryColor,
                              height: 47,
                              child: DropdownButton<String>(
                                isDense: true,
                                focusColor: RmiColors.greyColor,
                                value:
                                    addProfileViewModel.selectedGender.value,
                                hint: Text(StaticData.genderLists[0]),
                                underline: const SizedBox(),
                                items: StaticData.genderLists
                                    .map((gender) => DropdownMenuItem<String>(
                                          value: gender,
                                          child: WidgetUtils.text(
                                              title: gender,
                                              textStyle: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium
                                                  ?.copyWith(
                                                      color: RmiColors
                                                          .primaryColor,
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
                                    addProfileViewModel.updateCategory(value);
                                  }
                                },
                              ),
                            )),
                      ]),
                      const Spacer(),
                      WidgetUtils.verticalSpacing(10),

                      ///NOTE:Update button
                      WidgetUtils.gradientAppButton(
                          enabled:
                              addProfileViewModel.isDetailsReadyToSubmit(),
                          onPressed: () async {
                            await addProfileViewModel.initiateCreatingUser();
                          },
                          width: Dimensions.screenWidth(context),
                          buttonLabel: addProfileViewModel.profileEditing.value
                              ? Labels.update
                              : Labels.exploreServices,
                          isLoading:
                              addProfileViewModel.isProfileUploading.value,
                          context: context),
                      WidgetUtils.verticalSpacing(
                          Dimensions.keyBoardHeight(context)),
                    WidgetUtils.verticalSpacing(10),
                    WidgetUtils.rmiCMSLogoWithText(context: context),
                    ])
              : WidgetUtils.showLoadingIndicator(),
        ));
  }
}
