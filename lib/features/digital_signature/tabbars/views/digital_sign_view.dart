import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/features/digital_signature/dde_pending/view/dde_pending_view.dart';
import 'package:reachmyindia_repo/features/digital_signature/dde_pending/viewmodel/dde_pending_controller.dart';
import 'package:reachmyindia_repo/features/digital_signature/document_details/views/document_details_view.dart';
import 'package:reachmyindia_repo/features/digital_signature/entity_details/views/entity_details_view.dart';
import 'package:reachmyindia_repo/features/digital_signature/instructions/views/instructions_view.dart';
import 'package:reachmyindia_repo/features/digital_signature/party_details/view/party_details_view.dart';
import 'package:reachmyindia_repo/features/digital_signature/party_details/viewmodel/party_details_controller.dart';
import 'package:reachmyindia_repo/features/digital_signature/signatory_details/view/signatory_details_view.dart';
import 'package:reachmyindia_repo/features/digital_signature/signatory_details/viewmodel/signatory_controller.dart';
import 'package:reachmyindia_repo/features/digital_signature/stamppaper_details/view/stamp_paper_details_view.dart';
import 'package:reachmyindia_repo/features/digital_signature/tabbars/viewmodels/tabbar_viewmodel.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class DocumentDetailsPage extends StatefulWidget {
  DocumentDetailsPage({super.key});

  @override
  State<DocumentDetailsPage> createState() => _DocumentDetailsPageState();
}

class _DocumentDetailsPageState extends State<DocumentDetailsPage> {
  final TabbarViewmodel tabbarViewModel = Get.put(TabbarViewmodel());
  final PartyDetailsController partyDetailsController =
      Get.put(PartyDetailsController());

  final DdePendingController ddePendingController =
      Get.put(DdePendingController());

  final SignatoryDetailsViewModel signatoryDetailsViewModel =
      Get.put(SignatoryDetailsViewModel());

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () => WidgetUtils.onWillPopNavigateToDashboard(context),
      child: Obx(() => DefaultTabController(
            length: tabbarViewModel.tabsData.length,
            child: Scaffold(
              drawerEnableOpenDragGesture: false,
              backgroundColor: RmiColors.lightBgThemeColor,
              appBar: WidgetUtils.rmiAppbarWithBottomBar(
                leading: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: GestureDetector(
                      onTap: () {
                        if (ddePendingController
                            .allPendingTransactions.value.isEmpty) {
                          Get.offNamed(PathName.rmiBottomNavigationBar);
                        } else {
                          Get.back();
                          Get.back();
                        }
                      },
                      child: WidgetUtils.svgAssetImage(
                          imagePath: SvgImagePath.backIcon)),
                ),
                titleWidget: WidgetUtils.text(
                    title: 'Digital \nAgreement Signing',
                    textStyle: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(fontSize: 20)),
                bottom: PreferredSize(
                  preferredSize: const Size.fromHeight(110),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () {
                          // Get.to(() => InstructionScreen());
                          Get.to(() => DDEPendingListView(
                                navigatedFromDocumentDetails: true,
                              ));
                        },
                        child: Center(
                          child: WidgetUtils.rectangularContainer(
                              color: RmiColors.whiteColor,
                              borderWidth: 0.5,
                              height: 45,
                              width: Dimensions.screenWidth(context) - 40,
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  WidgetUtils.text(
                                      title: 'Transaction History',
                                      textStyle: Theme.of(context)
                                          .textTheme
                                          .headlineMedium
                                          ?.copyWith(
                                              fontWeight: FontWeight.w700,
                                              fontSize: 13)),
                                  const Spacer(),
                                  WidgetUtils.svgAssetImage(
                                      imagePath: SvgImagePath.arrowCircle,
                                      height: 20,
                                      width: 30),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(10),
                              borderColor: RmiColors.primaryColor),
                        ),
                      ),
                      WidgetUtils.verticalSpacing(10),
                      TabBar(
                        controller: tabbarViewModel.tabController,
                        indicatorWeight: 5,
                        indicatorPadding:
                            const EdgeInsets.only(left: 17, right: 17),
                        labelPadding: const EdgeInsets.all(0),
                        indicatorSize: TabBarIndicatorSize.tab,
                        padding: const EdgeInsets.only(left: 10, right: 10),
                        indicatorColor: RmiColors.selectedTabColor,
                        labelColor: Colors.white,
                        dividerHeight: 0,
                        labelStyle: Theme.of(context)
                            .textTheme
                            .titleSmall
                            ?.copyWith(color: Colors.white),
                        unselectedLabelColor: Colors.white,
                        onTap: tabbarViewModel.isTabsRestricted.value
                            ? null // Disable tap if restricted
                            : (index) => debugPrint('index : $index'),
                        tabs: List.generate(
                          tabbarViewModel.tabsData.value.length,
                          (index) => Tab(
                            icon: tabbarViewModel.completedTabs[index]
                                ? const Icon(
                                    Icons.check_circle,
                                    color: Colors.green,
                                    size: 20,
                                  )
                                : null,
                            child: WidgetUtils.text(
                                title:
                                    '${tabbarViewModel.tabsData[index]['title']}'
                                    '\n '
                                    '${tabbarViewModel.tabsData[index]['subtitle']}',
                                textAlign: TextAlign.center,
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(
                                        color: RmiColors.lightBlackColor,
                                        fontSize: RmiFontSize.fontSizeXS)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              body: Obx(() => tabbarViewModel.tabsData.isNotEmpty
                  ? TabBarView(
                      physics: const NeverScrollableScrollPhysics(),
                      controller: tabbarViewModel.tabController,
                      children: tabbarViewModel.tabsData
                          .map((tab) => _buildTabContent(tab['title']!))
                          .toList())
                  : const SizedBox.shrink()),
            ),
          )),
    );
  }

  Widget _buildTabContent(String title) {
    switch (title) {
      case 'DOCUMENT':
        // final DocumentDetailsViewModel documentDetailsViewModel = Get.put(DocumentDetailsViewModel());
        // documentDetailsViewModel.onInit();
        return DocumentDetailsView();
      case 'ENTITY':
        // final EntityViewModel entityViewModel = Get.put(EntityViewModel());
        // entityViewModel.onInit();
        return EntityDetailsView();
      //Todo: Replace later
      case 'PARTY':
        // final PartyDetailsController partyDetailsController = Get.put(PartyDetailsController());
        // partyDetailsController.onInit();
        return PartyDetailsView();
      case 'STAMP':
        // final StampPaperDetailsViewModel stampPaperDetailsViewModel = Get.put(StampPaperDetailsViewModel());
        // stampPaperDetailsViewModel.onInit();
        return StampPaperDetailsView();
      // case 'PARTICIPANT':
      case 'SIGNATORY':
/*        final SignatoryDetailsViewModel signatoryController =
            Get.put(SignatoryDetailsViewModel());
        signatoryController.onInit();*/
        return SignatoryDetails();

      default:
        return Center(
            child: WidgetUtils.text(
                title: 'Other Details Page',
                textStyle: const TextStyle(
                    color: Colors.black,
                    fontSize: 10,
                    fontWeight: FontWeight.w700)));
    }
  }
}
