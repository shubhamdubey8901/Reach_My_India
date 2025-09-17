import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/features/bottom_navigation_bar/viewmodel/bottom_navigation_bar_controller.dart';
import 'package:reachmyindia_repo/features/digital_signature/dde_pending/viewmodel/dde_pending_controller.dart';
import 'package:reachmyindia_repo/features/digital_signature/transaction_details/view/transaction_details_view.dart';
import 'package:reachmyindia_repo/features/drawer/view/drawer_view.dart';
import 'package:reachmyindia_repo/helper/string_helper.dart';
import 'package:reachmyindia_repo/network/api_helper.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dateformatter.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class DDEPendingListView extends StatelessWidget {
  bool? navigatedFromDocumentDetails;
  DDEPendingListView({super.key, this.navigatedFromDocumentDetails});

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final DdePendingController ddePendingController =
      Get.put(DdePendingController());

  @override
  Widget build(BuildContext context) {
    return Obx(() => WidgetUtils.rmiScaffold(
          key: _scaffoldKey,
          showBottomNavigationBar: true,
          drawer: DrawerView(),
          appbar: WidgetUtils.rmiPreferredSizeWidget(context: context,
            onPressedMenu: () {
              _scaffoldKey.currentState?.openEndDrawer();
            },
            elevation: 0,
            leading: Padding(
                padding: const EdgeInsets.all(13),
                child: InkWell(
                  onTap: () {
                    if(navigatedFromDocumentDetails != null && navigatedFromDocumentDetails == true){
                      Get.offNamed(RouteName.documentDetails);
                    }else {
                      Get.offNamed(PathName.rmiBottomNavigationBar);
                    }
                  },
                  child: WidgetUtils.svgAssetImage(
                      imagePath: SvgImagePath.backIcon, height: 30, width: 30),
                )),
            title: Labels.ddePendingList,
            textStyle: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: RmiColors.fontDarkGrey,
                fontSize: 20),
            automaticallyImplyLeading: true,
            height: Dimensions.screenHeight(context) / 10,
          ),
          bgColor: RmiColors.backgroundWhite,
          body: WidgetUtils.rmiContainer(
            padding: const EdgeInsets.all(0),
            color: RmiColors.lightBgThemeColor,
            child: WidgetUtils.rmiColumn(
              children: [
                /*    Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: WidgetUtils.text(
                      title: 'Transaction history',
                      textStyle:
                          Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: RmiColors.fontDarkGrey,
                                fontSize: 18,
                              )),
                ),*/
                WidgetUtils.verticalSpacer(15),
                WidgetUtils.rmiContainer(
                  padding: EdgeInsets.zero,
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.zero)),
                  height: 42,
                  child: SearchBar(
                    textCapitalization: TextCapitalization.characters,
                    controller: ddePendingController.searchController,
                    hintStyle: WidgetStatePropertyAll(
                      Theme.of(context).textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: RmiColors.fontDarkGrey.withOpacity(0.5),
                          fontSize: 13),
                    ),
                    backgroundColor:
                        const WidgetStatePropertyAll(RmiColors.whiteColor),
                    hintText: Labels.searchTransactions,
                    elevation: const WidgetStatePropertyAll(0),
                    shape: WidgetStatePropertyAll(
                      RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                          side:
                              const BorderSide(color: RmiColors.toggleBorder)),
                    ),
                    textStyle: WidgetStatePropertyAll(
                      Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: RmiColors.fontDarkGrey,
                            fontFamily: AppFontFamily.plusJakartaSans,
                            fontSize: 14,
                          ),
                    ),
                    trailing: [
                      ddePendingController.searchQuery.isNotEmpty
                          ? InkWell(
                              child: Icon(Icons.clear,
                                  color:
                                      RmiColors.fontLightGrey.withOpacity(0.2)),
                              onTap: () {
                                ddePendingController.searchController.clear();
                                ddePendingController.searchQuery.value = '';
                              },
                            )
                          : const SizedBox.shrink(),
                      WidgetUtils.horizontalSpacer(10),
                      SvgPicture.asset(
                        SvgImagePath.searchIcon,
                        width: 22,
                        height: 22,
                      ),
                      WidgetUtils.horizontalSpacer(5),
                    ],
                    onChanged: (value) {
                      ddePendingController.searchQuery.value =
                          value.toString().toUpperCase();
                    },
                  ),
                ),
                WidgetUtils.verticalSpacer(10),
                DefaultTabController(
                  length: 3,
                  initialIndex: ddePendingController.selectedFilterIndex,
                  child: TabBar(
                    indicatorWeight: 5,
                    indicatorPadding:
                        const EdgeInsets.symmetric(horizontal: 10),
                    // labelPadding: const EdgeInsets.symmetric(horizontal: 20),
                    isScrollable: true,
                    indicatorSize: TabBarIndicatorSize.tab,
                    indicatorColor: RmiColors.selectedTabColor,
                    dividerHeight: 0,
                    tabAlignment: TabAlignment.start,
                    labelStyle: Theme.of(context)
                        .textTheme
                        .titleSmall
                        ?.copyWith(color: RmiColors.fontDarkGrey),
                    unselectedLabelColor: RmiColors.fontDarkGrey,
                    onTap: (index) {
                      final filter = ['All', 'Completed', 'Pending'][index];
                      ddePendingController.setFilter(filter);
                    },
                    tabs: ddePendingController.tabsData
                        .map((e) => Tab(child: Text(e)))
                        .toList(),
                  ),
                ),
                WidgetUtils.verticalSpacer(10),
                ddePendingController.isFetchingPendingTransactions.value
                    ? Expanded(
                        child: Center(
                          child: WidgetUtils.showLoadingIndicator(),
                        ),
                      )
                    : Expanded(
                        child:
                            ddePendingController.filteredTransactions.isNotEmpty
                                ? ListView.builder(
                                    shrinkWrap: true,
                                    physics: const BouncingScrollPhysics(),
                                    // padding: const EdgeInsets.all(3),
                                    itemCount: ddePendingController
                                        .filteredTransactions.length,
                                    itemBuilder: (context, index) =>
                                        _buildTransactionItem(
                                      ddePendingController
                                          .filteredTransactions[index],
                                      context,
                                      index,
                                    ),
                                  )
                                : Center(
                                    child: WidgetUtils.text(
                                      title: 'No transactions found',
                                      textStyle: Theme.of(context)
                                          .textTheme
                                          .headlineMedium
                                          ?.copyWith(
                                            color: RmiColors.darkGreyColor,
                                            fontSize: 15,
                                            fontWeight: FontWeight.w500,
                                          ),
                                    ),
                                  ),
                      ),
                WidgetUtils.rmiCMSLogoWithText(context: context),
                WidgetUtils.verticalSpacing(15)
              ],
            ),
          ),
        ));
  }
}

Widget _buildTransactionItem(
    Map<String, dynamic> transaction, BuildContext context, int index) {
  return WidgetUtils.rmiContainer(
    padding: const EdgeInsets.all(15),
    decoration: const BoxDecoration(
      color: RmiColors.whiteColor,
      border: Border(
        bottom: BorderSide(
          color: RmiColors.containerBorderColor,
        ),
      ),
    ),
    child: InkWell(
      onTap: () {
        //Todo: Will add navigation once development is completed
        final transactionId = transaction[ApiResponseKeys.tranNo];
        final status = transaction[ApiResponseKeys.tranStatus];
        Get.to(() => TransactionDetailsView(),
            arguments: {'tranId': transactionId, 'status': status});
      },
      child: WidgetUtils.rmiRow(
        mainAxisAlignMent: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 6,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Transaction no : ',
                      style:  Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontSize: (Dimensions.screenWidth(context) <= 360 &&
                            Dimensions.screenHeight(context) <= 592)
                            ? 13
                            : 14,
                        color: RmiColors.darkGreyColor,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    WidgetUtils.text(
                      title: transaction[ApiResponseKeys.tranNo],
                      textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: RmiColors.darkFontColor,
                          fontSize: (Dimensions.screenWidth(context) <= 360 &&
                              Dimensions.screenHeight(context) <= 592)
                              ? 13
                              : 14,),
                    ),
                  ],
                ),
                WidgetUtils.verticalSpacing(5),
                ///eStampOrEsign
                WidgetUtils.rmiRow(
                  children: [
                    Text(
                      'eStamp Or eSign : ',
                      style:  Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontSize: 12,
                        color: RmiColors.darkGreyColor,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      transaction['EstampOrEsign'],
                      style:  Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontSize: 13,
                        color: RmiColors.darkGreyColor,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
                WidgetUtils.verticalSpacing(5),
                WidgetUtils.rmiRow(
                  children: [
                    Text(
                      'Amount paid : ',
                      style:  Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontSize: 12,
                        color: RmiColors.darkGreyColor,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      'Rs.${StringHelper.formatToTwoDecimals(value: double.parse(transaction['TotalAmount'].toString()))}/-',
                      style:  Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontSize: 13,
                        color: RmiColors.darkGreyColor,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),

                WidgetUtils.verticalSpacing(5),
                ///State
                WidgetUtils.rmiRow(
                  children: [
                    Text(
                      'State : ',
                      style:  Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontSize: 12,
                        color: RmiColors.darkGreyColor,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      transaction['State'],
                      style:  Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontSize: 13,
                        color: RmiColors.darkGreyColor,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
                WidgetUtils.verticalSpacing(5),
                ///EsignStatus
                WidgetUtils.rmiRow(
                  children: [
                    Text(
                      'eSign Status : ',
                      style:  Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontSize: 12,
                        color: RmiColors.darkGreyColor,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      transaction[ApiResponseKeys.eSignStatus],
                      style:  Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontSize: 13,
                        color: RmiColors.darkGreyColor,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
                WidgetUtils.verticalSpacing(5),
                ///EsignStatus
                WidgetUtils.rmiRow(
                  children: [
                    Text(
                      'Status : ',
                      style:  Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontSize: 12,
                        color: RmiColors.darkGreyColor,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    WidgetUtils.text(
                      title: transaction[ApiResponseKeys.eSignStatus],
                      textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: _getStatusColor(
                              transaction[ApiResponseKeys.eSignStatus]
                                  .toString()
                                  .toLowerCase()),
                          fontSize: 12,
                          fontFamily: AppFontFamily.plusJakartaSans),
                    ),
                  ],
                ),
                WidgetUtils.verticalSpacing(10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.update,
                      color: RmiColors.greyColor,
                      size: 15,
                    ),
                    WidgetUtils.horizontalSpacing(3),
                    WidgetUtils.text(
                      title: DateTimeFormatter.formatDateForPayment(
                          formatTime: DateTime.parse(
                              DateTimeFormatter.formatToIso(
                                  dateString:
                                      transaction[ApiResponseKeys.tranDate]))),
                      textStyle: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: RmiColors.fontDarkGrey.withOpacity(0.5),
                              fontSize: 11),
                    ),
                  ],
                ),
              ],
            ),
          ),
          WidgetUtils.horizontalSpacer(15),
          WidgetUtils.rmiContainer(
            width: 40,
            height: 40,
            margin: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: RmiColors.addIconColor,
            ),
            alignment: Alignment.center,
            child: WidgetUtils.svgAssetImage(
                imagePath: SvgImagePath.arrowForwardIcon, height: 15),
          ),
        ],
      ),
    ),
  );
}

Color _getStatusColor(String status) {
  switch (status.toLowerCase()) {
    case 'pending':
      return RmiColors.lightOrangeColor;
    case 'processing':
      return RmiColors.statusProcessingColor;
    case 'success':
      return RmiColors.statusSuccessColor;
    case 'completed':
      return RmiColors.statusSuccessColor;
    default:
      return Colors.grey;
  }
}
