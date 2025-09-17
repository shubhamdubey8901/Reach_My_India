import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/features/auth_mobile/viewmodel/mobile_auth_viewmodel.dart';
import 'package:reachmyindia_repo/features/dashboard/view/dashboard_helper.dart';
import 'package:reachmyindia_repo/features/dashboard/viewmodel/dashboard_controller.dart';
import 'package:reachmyindia_repo/features/drawer/viewmodel/drawer_view_model.dart';
import 'package:reachmyindia_repo/features/profile/edit_profile/viewmodel/edit_profile_viewmodel.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class DrawerView extends StatelessWidget {
  DrawerView({super.key});

  final MobileAuthViewModel mobileAuthViewModel =
      Get.put(MobileAuthViewModel());
  final DrawerViewModel drawerViewModel = Get.put(DrawerViewModel());
  final EditProfileViewModel editProfileViewModel =
      Get.put(EditProfileViewModel());
  final DashboardController dashboardController = Get.find();


  @override
  Widget build(BuildContext context) {
    return Drawer(
      elevation: 0,
      backgroundColor: RmiColors.whiteColor,
      width: Dimensions.width(context, 0.7),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
        ),
      ),
      child: Obx(() {
        return ListView(
          padding: const EdgeInsets.only(right: 16, top: 10),
          children: [
            buildInitialsAvatar(dashboardController.userName.value, context,
                editProfileViewModel.fetchedImagePath.value),
            WidgetUtils.verticalSpacer(20),
           /* _buildDrawerItem(
              context: context,
              text: Labels.faq,
              onTap: () {
                Get.toNamed(PathName.faqView);
              },
            ),*/
           /* _buildDrawerItem(
              context: context,
              text: Labels.settings,
              onTap: () {
                Get.toNamed(PathName.settingsView);
              },
            ),*/
            _buildDrawerItem(
              context: context,
              text: Labels.help,
              onTap: () {
                Get.toNamed(PathName.instructionsPage);
              },
            ),
            _buildDrawerItem(
              context: context,
              text: Labels.support,
              onTap: () {
                Get.toNamed(PathName.supportView);
              },
            ),
            _buildDrawerItem(
                context: context,
                text: Labels.logout,
                onTap: () {
                  WidgetUtils.showBottomSheet1(
                    bottomSheetContent: logoutBodyForBottomSheet(context),
                  );
                }),
            _buildDrawerItem(
              context: context,
              text: Labels.deleteAccount,
              onTap: () {
                WidgetUtils.showBottomSheet1(
                  bottomSheetContent: deleteUserBodyForBottomSheet(context),
                );
              },
            ),
          ],
        );
      }),
    );
  }

  Widget logoutBodyForBottomSheet(BuildContext context) {
    return WidgetUtils.rmiContainer(
      height: 200,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20), topRight: Radius.circular(20)),
          color: RmiColors.whiteColor),
      child: WidgetUtils.rmiColumn(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          WidgetUtils.text(
            title: Labels.alertT,
            textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                  color: RmiColors.darkFontColor,
                  fontFamily: AppFontFamily.plusJakartaSans,
                ),
          ),
          WidgetUtils.verticalSpacer(10),
          WidgetUtils.text(
            title: 'Are you sure you want to logout?',
            textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  color: RmiColors.darkFontColor,
                  fontFamily: AppFontFamily.plusJakartaSans,
                ),
          ),
          const Spacer(),
          WidgetUtils.rmiRow(
            mainAxisAlignMent: MainAxisAlignment.spaceEvenly,
            children: [
              WidgetUtils.appButton(
                color: RmiColors.transparent,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                    side: const BorderSide(color: RmiColors.blackColor)),
                buttonLabel: Labels.no,
                buttonLabelStyle:
                    Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: RmiColors.fontDarkGrey,
                          fontFamily: AppFontFamily.plusJakartaSans,
                        ),
                context: context,
                onPressed: () => Get.back(),
              ),
              WidgetUtils.appButton(
                color: RmiColors.buttonColor,
                context: context,
                buttonLabel: Labels.logout,
                buttonLabelStyle:
                    Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: RmiColors.whiteColor,
                          fontFamily: AppFontFamily.plusJakartaSans,
                        ),
                onPressed: () {
                  Get.back(); // Close bottom sheet
                  drawerViewModel.logout();
                },
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget deleteUserBodyForBottomSheet(BuildContext context) {
    return WidgetUtils.rmiContainer(
      height: 200,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20), topRight: Radius.circular(20)),
          color: RmiColors.whiteColor),
      child: WidgetUtils.rmiColumn(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          WidgetUtils.text(
            title: Labels.alertT,
            textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                  color: RmiColors.darkFontColor,
                  fontFamily: AppFontFamily.plusJakartaSans,
                ),
          ),
          WidgetUtils.verticalSpacer(10),
          WidgetUtils.text(
            title: 'Are you sure you want to delete this user?',
            textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  color: RmiColors.darkFontColor,
                  fontFamily: AppFontFamily.plusJakartaSans,
                ),
          ),
          const Spacer(),
          WidgetUtils.rmiRow(
            mainAxisAlignMent: MainAxisAlignment.spaceEvenly,
            children: [
              WidgetUtils.appButton(
                color: RmiColors.transparent,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                    side: const BorderSide(color: RmiColors.blackColor)),
                buttonLabel: Labels.no,
                buttonLabelStyle:
                    Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: RmiColors.fontDarkGrey,
                          fontFamily: AppFontFamily.plusJakartaSans,
                        ),
                context: context,
                onPressed: () => Get.back(),
              ),
              WidgetUtils.appButton(
                color: RmiColors.buttonColor,
                context: context,
                buttonLabel: Labels.deleteAccount,
                buttonLabelStyle:
                    Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: RmiColors.whiteColor,
                          fontFamily: AppFontFamily.plusJakartaSans,
                        ),
                onPressed: () {
                  Get.back(); // Close bottom sheet
                  drawerViewModel.deleteAccount();
                },
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget buildInitialsAvatar(
      String fullName, BuildContext context, String imageUrl) {
    return WidgetUtils.rmiRow(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignMent: MainAxisAlignment.end,
      children: [
        WidgetUtils.rmiColumn(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width - 200,
                child: Obx(() => WidgetUtils.richTwoText(
                  text1: '',
                  text2: dashboardController.userName.value,
                  text1Style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: RmiColors.fontDarkGrey,
                      fontSize: 14,
                      fontWeight: FontWeight.w500),
                  text2Style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: RmiColors.fontDarkGrey,
                      fontSize: dashboardController.userName.value.length > 20 ? 12 : 14,
                      fontWeight: FontWeight.w700),
                  textAlign: TextAlign.end,
                )),
              ),
              WidgetUtils.verticalSpacer(5),
              InkWell(
                onTap: () {
                  //Added to close drawer always
                  Navigator.of(context).pop();
                  Get.toNamed(PathName.editProfileView);
                },
                child: WidgetUtils.text(
                  title: Labels.editProfile,
                  textStyle: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: RmiColors.primaryColor,
                      fontSize: 10,
                      fontWeight: FontWeight.w700),
                ),
              ),
            ]),
        WidgetUtils.horizontalSpacer(10),
        CircleAvatar(
          radius: 20,
          backgroundImage: NetworkImage(
              editProfileViewModel.fetchedImagePath.value.isNotEmpty
                  ? editProfileViewModel.fetchedImagePath.value
                  : NetworkImagePath.noImageFound),
        ),
      ],
    );
  }

  Widget _buildDrawerItem({
    required String text,
    required VoidCallback onTap,
    required BuildContext context,
  }) {
    return GestureDetector(
      onTap: () {
        //Added to close drawer always
        Navigator.of(context).pop();
        onTap();
      },
      child: SizedBox(
        height: 35,
        child: WidgetUtils.text(
          title: text,
          textAlign: TextAlign.end,
          textStyle: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: RmiColors.fontDarkGrey,
              fontWeight: FontWeight.w600,
              fontSize: 13),
        ),
      ),
    );
  }
}
