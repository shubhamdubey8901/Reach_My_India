import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/features/digital_signature/transaction_details/view/transaction_details_view.dart';
import 'package:reachmyindia_repo/features/drawer/view/drawer_view.dart';
import 'package:reachmyindia_repo/features/transaction_history/view/transaction_history_details_view.dart';
import 'package:reachmyindia_repo/features/transaction_history/viewmodel/transaction_history_viewmodel.dart';
import 'package:reachmyindia_repo/network/api_helper.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dateformatter.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class TransactionsHistoryListView extends StatelessWidget {
  TransactionsHistoryListView({super.key});

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final TransactionHistoryViewModel transactionViewModel =
      Get.put(TransactionHistoryViewModel());

  @override
  Widget build(BuildContext context) {
    return Obx(() => SafeArea(
      child: WidgetUtils.rmiScaffold(
            key: _scaffoldKey,
            showBottomNavigationBar: true,
            drawer: DrawerView(),
            appbar: WidgetUtils.rmiPreferredSizeWidget(context: context,
              leading: null,
              onPressedMenu: () {
                _scaffoldKey.currentState?.openEndDrawer();
              },
              elevation: 0,
              title: 'Transaction history',
              textStyle: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: RmiColors.fontDarkGrey,
                  fontSize: 20),
              automaticallyImplyLeading: false,
              height: 70,
            ),
            bgColor: RmiColors.backgroundWhite,
            body: WidgetUtils.rmiContainer(
              padding: const EdgeInsets.all(10),
              color: RmiColors.lightBgThemeColor,
              child: transactionViewModel.isFetchingAllTransactions.value
                  ? WidgetUtils.showLoadingIndicator()
                  : WidgetUtils.rmiColumn(
                      children: [
                        ///Search bar
                        WidgetUtils.rmiContainer(
                          padding: EdgeInsets.zero,
                          margin: const EdgeInsets.symmetric(horizontal: 8),
                          decoration: const BoxDecoration(
                              borderRadius: BorderRadius.all(Radius.zero)),
                          height: 42,
                          child: SearchBar(
                            textCapitalization: TextCapitalization.characters,
                            controller: transactionViewModel.searchController,
                            hintStyle: WidgetStatePropertyAll(
                              Theme.of(context)
                                  .textTheme
                                  .headlineMedium
                                  ?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      color:
                                          RmiColors.fontDarkGrey.withOpacity(0.5),
                                      fontSize: 13),
                            ),
                            backgroundColor: const WidgetStatePropertyAll(
                                RmiColors.whiteColor),
                            hintText: Labels.searchTransactions,
                            elevation: const WidgetStatePropertyAll(0),
                            shape: WidgetStatePropertyAll(
                              RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  side: const BorderSide(
                                      color: RmiColors.toggleBorder)),
                            ),
                            textStyle: WidgetStatePropertyAll(
                              Theme.of(context)
                                  .textTheme
                                  .headlineMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: RmiColors.fontDarkGrey,
                                    fontFamily: AppFontFamily.plusJakartaSans,
                                    fontSize: 14,
                                  ),
                            ),
                            trailing: [
                              transactionViewModel.searchQuery.isNotEmpty
                                  ? InkWell(
                                      child: Icon(Icons.clear,
                                          color: RmiColors.fontLightGrey
                                              .withOpacity(0.2)),
                                      onTap: () {
                                        transactionViewModel.searchController
                                            .clear();
                                        transactionViewModel.searchQuery.value =
                                            '';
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
                              transactionViewModel.searchQuery.value =
                                  value.toString().toUpperCase();
                            },
                          ),
                        ),
                        WidgetUtils.verticalSpacer(15),
                        Expanded(
                          child: transactionViewModel.filteredTransactions.isEmpty
                              ? Center(
                                  child: WidgetUtils.text(
                                      title: 'No transactions found',
                                      textStyle: Theme.of(context)
                                          .textTheme
                                          .headlineMedium
                                          ?.copyWith(
                                              color: RmiColors.darkGreyColor,
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500)),
                                )
                              : ListView.builder(
                                  shrinkWrap: true,
                                  physics: const BouncingScrollPhysics(),
                                  padding: const EdgeInsets.all(3),
                                  itemCount: transactionViewModel
                                      .filteredTransactions.length,
                                  itemBuilder: (context, index) =>
                                      _buildTransactionItem(
                                    transactionViewModel
                                        .filteredTransactions[index],
                                    context,
                                    index,
                                  ),
                                ),
                        ),
                        WidgetUtils.rmiCMSLogoWithText(context: context),
                        WidgetUtils.verticalSpacing(5),
                      ],
                    ),
            ),
          ),
    ));
  }
}

Widget _buildTransactionItem(
    Map<String, dynamic> transaction, BuildContext context, int index) {
  return WidgetUtils.rmiContainer(
    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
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
        print({'tranId': transactionId, 'status': status});
        Get.to(() => TransactionHistoryDetailsView(),
            arguments: {'tranId': transactionId, 'status': status});
      },
      child: WidgetUtils.rmiRow(
        mainAxisAlignMent: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 6,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WidgetUtils.text(
                  title: transaction[ApiResponseKeys.tranNo],
                  textStyle: Theme.of(context)
                      .textTheme
                      .headlineMedium
                      ?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: RmiColors.darkFontColor,
                          fontSize: 12),
                ),
                WidgetUtils.verticalSpacing(10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.update,
                      color: RmiColors.greyColor,
                      size: 15,
                    ),
                    WidgetUtils.horizontalSpacing(3),
                    WidgetUtils.text(
                      title: DateTimeFormatter.newFormatDateForUpdatedTime(
                          formatTime: DateTime.parse(
                              transaction[ApiResponseKeys.tranDateTime])),
                      textStyle: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(
                              fontWeight: FontWeight.w500,
                              color: RmiColors.fontDarkGrey.withOpacity(0.5),
                              fontSize: 10),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            flex: 3,
            child: WidgetUtils.rmiColumn(
              children: [
                WidgetUtils.text(
                  title: transaction[ApiResponseKeys.tranStatus],
                  textStyle: Theme.of(context)
                      .textTheme
                      .headlineMedium
                      ?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: _getStatusColor(
                              transaction[ApiResponseKeys.tranStatus]
                                  .toString()
                                  .toLowerCase()),
                          fontSize: 12,
                          fontFamily: AppFontFamily.plusJakartaSans),
                ),
                WidgetUtils.verticalSpacing(5),
                WidgetUtils.text(
                  title: transaction[ApiResponseKeys.serviceName],
                  textStyle: Theme.of(context)
                      .textTheme
                      .headlineMedium
                      ?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: RmiColors.fontDarkGrey,
                          fontSize: 10,
                          fontFamily: AppFontFamily.plusJakartaSans),
                ),
              ],
            ),
          ),
          WidgetUtils.horizontalSpacer(10),

          ///Need to discuss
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
      return RmiColors.statusPendingColor;
    case 'processing':
      return RmiColors.statusProcessingColor;
    case 'success':
      return RmiColors.statusSuccessColor;
    case 'failed':
      return RmiColors.redColor;
    default:
      return Colors.grey;
  }
}
