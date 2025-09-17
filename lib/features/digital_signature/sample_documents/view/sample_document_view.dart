import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/features/digital_signature/sample_documents/viewmodel/sample_document_viewmodel.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class SampleDocumentView extends StatelessWidget {
  SampleDocumentView({super.key});

  final SampleDocumentViewmodel sampleDocumentViewmodel =
      Get.put(SampleDocumentViewmodel());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return WidgetUtils.rmiScaffold(
          bgColor: RmiColors.whiteColor,
          showBottomNavigationBar: true,
          appbar: WidgetUtils.rmiPreferredSizeWidget(
              context: context,
              height: 70,
              backgroundColor: RmiColors.lightBgThemeColor,
              actions: [],
              elevation: 0,
              title: 'Sample Documents',
              leading: IconButton(
                  onPressed: () {
                    Get.back();
                  },
                  icon: WidgetUtils.svgAssetImage(
                      imagePath: SvgImagePath.backIcon, height: 20)),
              automaticallyImplyLeading: true),
          body: WidgetUtils.rmiColumn(children: [
            WidgetUtils.verticalSpacer(20),
            WidgetUtils.rmiContainer(
              padding: EdgeInsets.zero,
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.zero)),
              height: 42,
              child: SearchBar(
                textCapitalization: TextCapitalization.characters,
                controller: sampleDocumentViewmodel.searchController,
                hintStyle: WidgetStatePropertyAll(
                  Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: RmiColors.fontDarkGrey.withOpacity(0.5),
                      fontSize: 13),
                ),
                backgroundColor:
                    const WidgetStatePropertyAll(RmiColors.whiteColor),
                hintText: Labels.searchDocuments,
                elevation: const WidgetStatePropertyAll(0),
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                      side: const BorderSide(color: RmiColors.toggleBorder)),
                ),
                textStyle: WidgetStatePropertyAll(
                  Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: RmiColors.fontDarkGrey,
                        fontSize: 14,
                      ),
                ),
                trailing: [
                  sampleDocumentViewmodel.searchQuery.isNotEmpty
                      ? InkWell(
                          child: Icon(Icons.clear,
                              color: RmiColors.fontLightGrey.withOpacity(0.2)),
                          onTap: () {
                            sampleDocumentViewmodel.searchController.clear();
                            sampleDocumentViewmodel.searchQuery.value = '';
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
                  sampleDocumentViewmodel.searchQuery.value =
                      value.toString().toUpperCase();
                },
              ),
            ),
            Expanded(
              child: Obx(() {
                final docs = sampleDocumentViewmodel.filteredDocuments;
                return sampleDocumentViewmodel.isFetchingSampleDocuments.value
                    ? WidgetUtils.showLoadingIndicator()
                    : ListView.builder(
                        padding: const EdgeInsets.all(20),
                        itemCount: docs.length,
                        // separatorBuilder: (_, __) => const Divider(),
                        itemBuilder: (context, index) {
                          final doc = docs[index];
                          return Column(
                            children: [
                              Row(
                                children: [
                                  SvgPicture.asset(
                                    SvgImagePath.documentSvgIcon,
                                    height: 18,
                                  ),
                                  WidgetUtils.horizontalSpacing(10),
                                  Expanded(
                                    child: WidgetUtils.text(
                                      title: doc.DocumentName,
                                      textStyle: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            fontWeight: FontWeight.w600,
                                            color:
                                                RmiColors.newFontLightGreyColor,
                                            fontFamily:
                                                AppFontFamily.plusJakartaSans,
                                            fontSize: 12,
                                          ),
                                    ),
                                  ),
                                  IconButton(
                                    icon: SvgPicture.asset(
                                      SvgImagePath.viewIcon,
                                      height: 15,
                                    ),
                                    onPressed: () =>
                                        sampleDocumentViewmodel.viewDocument(
                                            url: doc.DocumentPath,
                                            context: context),
                                  ),
                                  IconButton(
                                    icon: SvgPicture.asset(
                                      SvgImagePath.downloadSvgIcon,
                                      height: 15,
                                    ),
                                    onPressed: () => sampleDocumentViewmodel
                                        .downloadDocument(
                                            url: doc.DocumentPath,
                                            context: context),
                                  ),
                                ],
                              ),
                              WidgetUtils.horizontalDivider()
                            ],
                          );
                        },
                      );
              }),
            ),
            WidgetUtils.rmiContainer(
              color: RmiColors.backgroundYellow,
              alignment: Alignment.center,
              margin: const EdgeInsets.all(10),
              padding: const EdgeInsets.symmetric(
                  vertical: 15, horizontal: 15),
              child: WidgetUtils.rmiColumn(
                children: [
                  WidgetUtils.text(
                      title: Labels.worToPdfNote,
                      textStyle: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(
                          color: RmiColors.fontDarkGrey,
                          fontWeight: FontWeight.w600,
                          fontSize: 12)),
                  WidgetUtils.text(
                      title: Labels.worToPdfNote2,
                      textStyle: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(
                          color: RmiColors.fontDarkGrey,
                          fontWeight: FontWeight.w500,
                          fontSize: 12)),
                ],
              ),
            ),
            WidgetUtils.rmiCMSLogoWithText(context: context),
            WidgetUtils.verticalSpacing(10),
          ]));
    });
  }
}
