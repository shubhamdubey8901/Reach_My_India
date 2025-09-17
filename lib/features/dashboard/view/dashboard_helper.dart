import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/data/static_data.dart';
import 'package:reachmyindia_repo/features/dashboard/model/bottom_sheet_model/bottom_sheet_model.dart';
import 'package:reachmyindia_repo/features/dashboard/model/services_model/services_model.dart';
import 'package:reachmyindia_repo/features/dashboard/viewmodel/dashboard_controller.dart';
import 'package:reachmyindia_repo/features/drawer/viewmodel/drawer_view_model.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

final DashboardController dashboardController = Get.put(DashboardController());
final DrawerViewModel drawerViewModel = Get.put(DrawerViewModel());

/*Widget buildQuickActions(BuildContext context) {
  final List<QuickActionsModel> quickActions = StaticData.jsonDataQuickActions;

  return WidgetUtils.rmiContainer(
    width: Dimensions.screenWidth(context),
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    decoration: BoxDecoration(
      color: RmiColors.whiteColor,
      borderRadius: BorderRadius.circular(12),
    ),
    child: WidgetUtils.rmiColumn(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        WidgetUtils.text(
          title: Labels.quickActions,
          textStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: RmiColors.fontDarkGrey,
              fontSize: 16),
        ),
        WidgetUtils.verticalSpacer(7),
        SizedBox(
          height: 70,
          child: GridView.builder(
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1,
              mainAxisSpacing: 10,
              childAspectRatio: 1.2,
            ),
            itemCount: quickActions.length,
            itemBuilder: (context, index) {
              final action = quickActions[index];
              return _buildQuickActionItem(context, action, index);
            },
          ),
        ),
      ],
    ),
  );
}

Widget _buildQuickActionItem(
    BuildContext context, QuickActionsModel action, int index) {
  final color = StaticData.avatarColors[index % StaticData.avatarColors.length];

  return GestureDetector(
    onTap: () {
      if (action.assetPath == PngImagePath.dishtv) {
      } else if (action.assetPath == PngImagePath.tvs) {
      } else if (action.assetPath == SvgImagePath.mobile) {}
    },
    child: Opacity(
      opacity: 0.5,
      child: WidgetUtils.rmiContainer(
        alignment: Alignment.center,
        decoration: BoxDecoration(shape: BoxShape.circle, color: color),
        child: WidgetUtils.rmiColumn(
          mainAxisAlignMent: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            action.assetPath.endsWith('.svg')
                ? SvgPicture.asset(
                    action.assetPath,
                    width: Dimensions.width(context, 0.05),
                    height: Dimensions.width(context, 0.05),
                  )
                : Image.asset(
                    action.assetPath,
                    width: Dimensions.width(context, 0.5),
                    height: Dimensions.width(context, 0.05),
                  ),
            Visibility(
              visible: action.title != "",
              child: Padding(
                padding: const EdgeInsets.only(top: 3),
                child: WidgetUtils.text(
                  title: action.title,
                  textStyle: Theme.of(context)
                      .textTheme
                      .headlineMedium
                      ?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: RmiColors.fontDarkGrey,
                          fontSize: 6),
                ),
              ),
            ),
            Visibility(
              visible: action.subtitle != "",
              child: WidgetUtils.text(
                title: action.subtitle,
                textStyle: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: RmiColors.fontDarkGrey,
                    fontSize: 6),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}*/

Widget buildServiceTilesSection(BuildContext context) {
  return Obx(() {
    List<ServicesModel> mainServices =
        StaticData.jsonDataServices.take(4).toList();
    List<ServicesModel> extraServices = StaticData.jsonDataServices.length > 4
        ? StaticData.jsonDataServices.sublist(4)
        : [];
    List<Widget> services = mainServices
        .map((item) => buildServiceTile(
              onPressed: () {
                if (item.title == Labels.financial) {
                  ///commenting for now
                  /*  showModalBottomSheet(
            context: context,
            shape: const RoundedRectangleBorder(
              borderRadius:
              BorderRadius.vertical(top: Radius.circular(16)),
            ),
            builder: (context) => buildBottomSheet(context),
          );*/
                } else if (item.title == Labels.digital) {
                  //Get.toNamed(RouteName.activitiesView);
                  Get.toNamed(RouteName.documentDetails);

                  ///Note: Commenting navigation, because now we are showing banner for pending
                  /* final DdePendingController ddePendingController =
          Get.put(DdePendingController());
          ddePendingController.onInit();
          Get.toNamed(PathName.ddePendingListView);*/
                }
              },
              subtitle: item.subtitle,
              assetPath: item.assetPath,
              title: item.title,
              context: context,
              isNew: item.isNew,
              isPending: item.isPending,
            ))
        .toList();

    if (dashboardController.isExpanded.value && extraServices.isNotEmpty) {
      services.addAll(extraServices.map((item) => buildServiceTile(
            onPressed: () {},
            subtitle: item.subtitle,
            assetPath: item.assetPath,
            title: item.title,
            context: context,
            isNew: item.isNew,
            isPending: item.isPending,
          )));
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: RmiColors.whiteColor,
      ),
      child: WidgetUtils.rmiColumn(
        children: [
          Text(
            Labels.services,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: RmiColors.fontDarkGrey,
                fontSize: 16),
          ),
          WidgetUtils.verticalSpacer(10),
          GridView.count(
            mainAxisSpacing: 5,
            crossAxisSpacing: Dimensions.height(context, 0.01),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 0.8,
            crossAxisCount: 4,
            children: [
              ...services,
              /*if (extraServices.isNotEmpty &&
                  !dashboardController.isExpanded.value)
                InkWell(
                  onTap: () {
                    dashboardController.toggleExpansion();
                  },
                  child: Center(child: Image.asset(PngImagePath.more)),
                ),*/
            ],
          ),
        ],
      ),
    );
  });
}

Widget buildServiceTile({
  required String assetPath,
  required String title,
  required VoidCallback onPressed,
  required String subtitle,
  required BuildContext context,
  required bool isNew,
  required bool isPending,
}) {
  return GestureDetector(
    onTap: onPressed,
    child: Container(
      padding: EdgeInsets.zero,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 5,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Opacity(
                  opacity: title == Labels.digital ? 1 : 0.2,
                  child: Container(
                    height: 50,
                    width: 55,
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: RmiColors.serviceTileBorderColor,
                      ),
                      color: RmiColors.lightBgThemeColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: buildServiceIcon(assetPath),
                  ),
                ),
                WidgetUtils.verticalSpacer(7),
                Text(
                  title.toUpperCase(),
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: title == Labels.digital
                            ? RmiColors.highlighter
                            : RmiColors.highlighter.withOpacity(0.3),
                        fontSize:
                            Dimensions.screenHeight(context) > 600 ? 9 : 8,
                      ),
                ),
                Text(
                  subtitle.toUpperCase(),
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: title == Labels.digital
                            ? RmiColors.highlighter
                            : RmiColors.highlighter.withOpacity(0.3),
                        fontSize: 9,
                      ),
                ),
              ],
            ),
          ),
          if (isNew || isPending)
            Positioned(
              top: 0,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: Dimensions.width(context, 0.01),
                  vertical: Dimensions.height(context, 0.003),
                ),
                decoration: BoxDecoration(
                  color: isNew ? Colors.blue : Colors.orange,
                  borderRadius: BorderRadius.circular(2),
                ),
                child: Text(
                  isNew ? Labels.newTag : Labels.pendingTag,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: RmiColors.whiteColor,
                        fontSize: 7,
                      ),
                ),
              ),
            ),
        ],
      ),
    ),
  );
}

Widget buildNotification(BuildContext context) {
  return Container(
    height: Dimensions.screenHeight(context) / 15,
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      color: RmiColors.backgroundWhite,
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          backgroundColor: RmiColors.avatarColor1,
          child: Image.asset(PngImagePath.dishtv),
        ),
        WidgetUtils.horizontalSpacer(8),
        Center(
          child: WidgetUtils.rmiRichfourText(
            prefixText: 'Your ',
            highlightedText: 'Dishtv Bill Of ₹1,200 Is Due',
            highlightedColor: RmiColors.fontDarkGrey,
            suffixText: ' Tomorrow.',
            actionText: 'PAY NOW',
            actionColor: RmiColors.fontDarkGrey,
          ),
        ),
      ],
    ),
  );
}

Widget buildBottomSheet(BuildContext context) {
  final List<BottomSheetModel> financialServices =
      StaticData.jsonDataBottomSheetServices;

  return Container(
    height: Dimensions.screenHeight(context) / 2,
    padding: const EdgeInsets.all(20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            WidgetUtils.text(
              title: Labels.financial,
              textStyle: TextStyle(
                fontSize: RmiFontSize.fontSizeMM,
                fontWeight: FontWeight.w700,
                color: RmiColors.fontDarkGrey,
              ),
            ),
            IconButton(
              onPressed: () {
                Get.close(1);
              },
              icon: SvgPicture.asset(
                SvgImagePath.close,
                height: 30,
                width: 30,
              ),
            ),
          ],
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: financialServices.map((service) {
            return Expanded(
              child: Column(
                children: [
                  IconButton(
                    icon: Image.asset(service.assetPath),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                  WidgetUtils.text(
                    title: service.title,
                    textStyle: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  WidgetUtils.text(
                    title: service.subTitle,
                    textStyle: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    ),
  );
}

Widget buildHelpSection(BuildContext context) {
  return Stack(
    clipBehavior: Clip.none,
    children: [
      Container(
        height: 60,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(7),
          color: RmiColors.backgroundWhite,
          border: Border.all(color: RmiColors.borderColor),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 30),
              child: Image.asset(PngImagePath.shrug, height: 40),
            ),
            WidgetUtils.horizontalSpacer(100),
            MaterialButton(
              height: Dimensions.screenHeight(context) / 26,
              minWidth: 60,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
              color: Colors.black,
              onPressed: () {},
              child: WidgetUtils.text(
                title: 'HELP',
                textStyle: const TextStyle(color: RmiColors.backgroundWhite),
              ),
            ),
          ],
        ),
      ),
      Positioned(
        left: Dimensions.screenWidth(context) / 5,
        top: -10,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Image.asset(
            PngImagePath.questionMark,
          ),
        ),
      ),
    ],
  );
}

Widget buildInviteFriendsBanner(BuildContext context) {
  return WidgetUtils.rmiContainer(
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: const Color(0xFF026937),
      borderRadius: BorderRadius.circular(10),
    ),
    child: WidgetUtils.rmiColumn(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        WidgetUtils.rmiRow(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(flex: 1, child: SvgPicture.asset(SvgImagePath.waveHand)),
            Expanded(
              flex: 4,
              child: WidgetUtils.rmiColumn(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignMent: MainAxisAlignment.center,
                children: [
                  WidgetUtils.text(
                      title: 'INVITE FRIENDS TO RMI',
                      textStyle: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: RmiColors.bannerTextYellowColor,
                              fontSize: 13,
                              fontFamily: AppFontFamily.plusJakartaSans)),
                  WidgetUtils.text(
                      title:
                          'Help others discover secure and\nconvenient digital agreements with RMI',
                      textStyle: Theme.of(context)
                          .textTheme
                          .displaySmall
                          ?.copyWith(
                              fontWeight: FontWeight.w300,
                              color: RmiColors.whiteColor,
                              fontSize: 12,
                              fontFamily: AppFontFamily.plusJakartaSans)),
                ],
              ),
            )
          ],
        ),
        WidgetUtils.verticalSpacing(10),
        WidgetUtils.rmiRow(
          mainAxisAlignMent: MainAxisAlignment.center,
          children: [
            InkWell(
              onTap: () {
                Clipboard.setData(
                    const ClipboardData(text: 'https://rmi.app/invite'));
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Link copied!')),
                );
              },
              child: WidgetUtils.rmiRow(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(SvgImagePath.copyLink),
                  const SizedBox(width: 4),
                  WidgetUtils.text(
                      title: 'Copy link',
                      textStyle: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: RmiColors.whiteColor,
                              fontSize: 10,
                              fontFamily: AppFontFamily.plusJakartaSans)),
                ],
              ),
            ),
            WidgetUtils.horizontalSpacer(30),
            InkWell(
              onTap: () {},
              child: WidgetUtils.rmiRow(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(SvgImagePath.shareIcon),
                  const SizedBox(width: 4),
                  WidgetUtils.text(
                      title: 'Share',
                      textStyle: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: RmiColors.whiteColor,
                              fontSize: 10,
                              fontFamily: AppFontFamily.plusJakartaSans)),
                ],
              ),
            ),
          ],
        )
      ],
    ),
  );
}

/*Widget buildComingSoonCard(BuildContext context) {
  return SizedBox(
    height: 110,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: StaticData.comingSoonData.length,
      itemBuilder: (context, index) {
        final item = StaticData.comingSoonData[index];
        return WidgetUtils.rmiContainer(
          width: 200,
          margin: const EdgeInsets.only(right: 10),
          padding: const EdgeInsets.only(left: 10, right: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            image: DecorationImage(
              image: AssetImage(item['background']),
              fit: BoxFit.cover,
            ),
          ),
          child: WidgetUtils.rmiColumn(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignMent: MainAxisAlignment.start,
            children: [
              Align(
                  alignment: Alignment.topRight,
                  child: Card(color: RmiColors.whiteColor,margin: const EdgeInsets.only(top: 10),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(46),
                        side: const BorderSide(
                            width: 0.3, color: RmiColors.buttonBorderColor)),
                    elevation: 0,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6,vertical: 3),
                      child: WidgetUtils.text(
                        title: item['text'],
                        textStyle: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(
                                fontWeight: FontWeight.w500,
                                color: RmiColors.blackColor,
                                fontSize: 10,
                                fontFamily: AppFontFamily.plusJakartaSans),
                      ),
                    ),
                  )
                  ),
              SizedBox(
                height: 40,
                child: WidgetUtils.text(
                    title: item['title'],
                    textStyle: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                            fontFamily: AppFontFamily.plusJakartaSans)),
              ),
            ],
          ),
        );
      },
    ),
  );
}*/

Widget buildComingSoonCard(BuildContext context) {
  return SizedBox(
    height: 120,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: StaticData.comingSoonData.length,
      itemBuilder: (context, index) {
        final item = StaticData.comingSoonData[index];
        return WidgetUtils.rmiContainer(
          width: 200,
          padding: const EdgeInsets.only(left: 10, right: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            image: DecorationImage(
              image: AssetImage(item['background']),
              fit: BoxFit.contain,
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                top: 20,
                right: 2,
                child: Card(
                  color: RmiColors.whiteColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(40),
                    side: const BorderSide(
                      width: 0.6,
                      color: RmiColors.buttonBorderColor,
                    ),
                  ),
                  elevation: 0,
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    child: WidgetUtils.text(
                      title: item['text'],
                      textStyle:
                          Theme.of(context).textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                                color: RmiColors.darkGreyColor,
                                fontSize: 10,
                              ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 12,
                bottom: 30,
                child: Text(
                  item['title'],
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: RmiColors.blackColor,
                      ),
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}

Widget buildSupportUI(BuildContext context) {
  return WidgetUtils.rmiContainer(
    padding: const EdgeInsets.all(25),
    color: RmiColors.greenBGColor,
    child: WidgetUtils.rmiColumn(
      children: [
        WidgetUtils.rmiRow(children: [
          SvgPicture.asset(SvgImagePath.supportIconUserImage),
          WidgetUtils.horizontalSpacing(20),
          WidgetUtils.text(
              title: Labels.youCanReachOutToRMI,
              textStyle: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: RmiColors.bannerTextYellowColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 12)),
        ]),
        WidgetUtils.verticalSpacing(15),
        WidgetUtils.rmiRow(children: [
          SvgPicture.asset(
            SvgImagePath.messageIcon,
            color: RmiColors.whiteColor,
          ),
          WidgetUtils.horizontalSpacing(8),
          WidgetUtils.text(
              title: Labels.email,
              textStyle: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: RmiColors.whiteColor,
                  fontWeight: FontWeight.w400,
                  fontSize: 12)),
          WidgetUtils.horizontalSpacing(15),
          WidgetUtils.text(
              title: Labels.rmiEmail,
              textStyle:
                  RmiTextStyles.semiBoldTextStyleWithWhiteColor(context)),
        ]),
        WidgetUtils.verticalSpacing(10),
        WidgetUtils.rmiRow(children: [
          SvgPicture.asset(
            SvgImagePath.phoneIcon,
            color: RmiColors.whiteColor,
          ),
          WidgetUtils.horizontalSpacing(8),
          WidgetUtils.text(
              title: Labels.phone,
              textStyle: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: RmiColors.whiteColor,
                  fontWeight: FontWeight.w400,
                  fontSize: 12)),
          WidgetUtils.horizontalSpacing(8),
          WidgetUtils.text(
              title: Labels.rmiContactNumber,
              textStyle:
                  RmiTextStyles.semiBoldTextStyleWithWhiteColor(context)),
        ]),
        WidgetUtils.verticalSpacing(
            Dimensions.screenHeight(context) < 600 ? 10 : 15),
        WidgetUtils.horizontalDivider(),
        WidgetUtils.verticalSpacing(
            Dimensions.screenHeight(context) < 600 ? 10 : 15),
        WidgetUtils.rmiRow(children: [
          SvgPicture.asset(
            SvgImagePath.addressIcon,
            color: RmiColors.whiteColor,
          ),
          WidgetUtils.horizontalSpacing(8),
          WidgetUtils.text(
              title: Labels.address,
              textStyle: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: RmiColors.whiteColor,
                  fontWeight: FontWeight.w400,
                  fontSize: Dimensions.screenHeight(context) < 600 ? 10 : 12))
        ]),
        WidgetUtils.verticalSpacing(
            Dimensions.screenHeight(context) < 600 ? 5 : 15),
        WidgetUtils.text(
            title: Labels.rmiMumbaiAddress,
            textStyle: RmiTextStyles.semiBoldTextStyleWithWhiteColor(context)),
        WidgetUtils.verticalSpacing(
            Dimensions.screenHeight(context) < 600 ? 5 : 15),
        WidgetUtils.text(
            title: Labels.rmiBangaloreAddress,
            textStyle: RmiTextStyles.semiBoldTextStyleWithWhiteColor(context)),
      ],
    ),
  );
}

Widget buildHeaderBanner(BuildContext context) {
  return WidgetUtils.rmiContainer(
      padding: const EdgeInsets.all(0),
      child: WidgetUtils.rmiRow(children: [
        SvgPicture.asset(SvgImagePath.secureBannerImage),
        WidgetUtils.horizontalSpacer(10),
        WidgetUtils.rmiColumn(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WidgetUtils.text(
                title: Labels.digitallySignYour,
                textStyle: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: RmiColors.blackColor,
                    fontSize: 15,
                    fontFamily: AppFontFamily.plusJakartaSans),
              ),
              WidgetUtils.text(
                title: Labels.agreementInMinutes,
                textStyle: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: RmiColors.blackColor,
                    fontSize: 15,
                    fontFamily: AppFontFamily.plusJakartaSans),
              ),
              WidgetUtils.verticalSpacer(10),
              WidgetUtils.rmiRow(
                children: [
                  WidgetUtils.text(
                      title: Labels.secureNPaperless,
                      textStyle:
                          Theme.of(context).textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                                color: RmiColors.blackColor,
                                fontSize: 12,
                                fontFamily: AppFontFamily.plusJakartaSans,
                              ),
                      textAlign: TextAlign.right),
                  WidgetUtils.horizontalSpacer(10),
                  SvgPicture.asset(SvgImagePath.circleArrow),
                ],
              ),
            ]),
      ]));
}

Widget buildServiceIcon(String assetPath) {
  if (assetPath.endsWith(".svg")) {
    return SvgPicture.asset(assetPath);
  } else {
    return Image.asset(assetPath);
  }
}
