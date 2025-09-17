import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/features/digital_signature/instructions/viewmodel/instructions_viewmodel.dart';
import 'package:reachmyindia_repo/features/drawer/view/drawer_view.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class InstructionScreen extends StatelessWidget {
  final InstructionController instructionController =
      Get.put(InstructionController());

  InstructionScreen({super.key});

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return WidgetUtils.rmiScaffold(
      key: _scaffoldKey,
      showBottomNavigationBar: true,
      drawer: DrawerView(),
      appbar: WidgetUtils.rmiPreferredSizeWidget(
        context: context,
        automaticallyImplyLeading: false,
        title: 'Simple Instructions',
        textStyle: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: RmiColors.fontDarkGrey,
              fontSize: 16,
            ),
        backgroundColor: RmiColors.whiteColor,
        elevation: 0,
        onPressedMenu: () {
          _scaffoldKey.currentState!.openEndDrawer();
        },
      ),
      bgColor: RmiColors.whiteColor,
      body: Obx(() {
        final instructions = instructionController.filteredInstructions;
        return Padding(
          padding: const EdgeInsets.all(20),
          child: instructionController.isFetchingSampleInstructions.value
              ? Center(child: WidgetUtils.showLoadingIndicator())
              : WidgetUtils.rmiColumn(
                  children: [
                    WidgetUtils.appTextField(
                      context: context,
                      hintText: ' Search',
                      hintStyle:
                          Theme.of(context).textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: RmiColors.fontDarkGrey.withOpacity(0.7),
                                fontSize: 14,
                              ),
                      suffixIcon: Padding(
                        padding: const EdgeInsets.all(15),
                        child: WidgetUtils.svgAssetImage(
                          imagePath: SvgImagePath.searchIcon,
                          height: 15,
                          width: 15,
                        ),
                      ),
                      onChanged: (value) =>
                          instructionController.searchQuery.value = value,
                    ),
                    WidgetUtils.verticalSpacer(20),
                    Expanded(
                        child: ListView.builder(
                      itemCount: instructions.length,
                      itemBuilder: (context, index) {
                        final map = instructions[index];
                        final item = map["data"];
                        final originalIndex = map["index"];
                        return GestureDetector(
                          onTap: () =>
                              instructionController.toggleExpand(originalIndex),
                          child: WidgetUtils.rmiColumn(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              WidgetUtils.verticalSpacer(8),
                              WidgetUtils.rmiRow(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  WidgetUtils.text(
                                    title: Labels.bullets,
                                    textStyle: Theme.of(context)
                                        .textTheme
                                        .headlineMedium
                                        ?.copyWith(
                                          fontWeight: FontWeight.w500,
                                          color: RmiColors.blackColor,
                                          fontSize: 17,
                                        ),
                                  ),
                                  WidgetUtils.horizontalSpacing(5),
                                  Expanded(
                                    child: WidgetUtils.text(
                                      title: item[Labels.question],
                                      textStyle: Theme.of(context)
                                          .textTheme
                                          .headlineMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.w600,
                                            color: RmiColors.darkFontColor,
                                            fontSize: 14,
                                            fontFamily:
                                                AppFontFamily.plusJakartaSans,
                                          ),
                                    ),
                                  ),
                                  Icon(
                                    item[Labels.isExpanded] == true
                                        ? Icons.keyboard_arrow_down
                                        : Icons.keyboard_arrow_right,
                                    size: 22,
                                  )
                                ],
                              ),
                              WidgetUtils.verticalSpacer(5),
                              if (item[Labels.isExpanded] == true)
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20),
                                  child: SizedBox(
                                    width:
                                        Dimensions.screenWidth(context) - 100,
                                    child: RichText(
                                      text: TextSpan(
                                        style: Theme.of(context)
                                            .textTheme
                                            .headlineMedium
                                            ?.copyWith(
                                              fontWeight: FontWeight.w500,
                                              color: RmiColors.darkFontColor,
                                              fontSize: 13,
                                            ),
                                        children: _buildAnswerTextSpans(
                                          item[Labels.answer],
                                          _getBoldPartsForQuestion(
                                              item[Labels.question]),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              WidgetUtils.verticalSpacer(8),
                              WidgetUtils.horizontalDivider()
                            ],
                          ),
                        );
                      },
                    )),
                    WidgetUtils.verticalSpacing(10),
                    WidgetUtils.rmiCMSLogoWithText(context: context),
                    WidgetUtils.verticalSpacing(10),
                  ],
                ),
        );
      }),
    );
  }

  List<String> _getBoldPartsForQuestion(String question) {
    if (question.contains(
        "What if I don’t have the document which is required for a digital agreement")) {
      return [
        "Dashboard > Digital Agreement > Document Details page > Download format"
      ];
    } else if (question
        .contains("How to download the receipt after successful payment")) {
      return ["Dashboard > History > Transaction history > download receipt"];
    } else if (question.contains("How to check/view previous Transactions?")) {
      return ["Dashboard > History"];
    }
    return [];
  }

  List<TextSpan> _buildAnswerTextSpans(String answer, List<String> boldParts) {
    if (boldParts.isEmpty) {
      return [TextSpan(text: answer)];
    }

    final spans = <TextSpan>[];
    int currentIndex = 0;

    for (final boldText in boldParts) {
      final index = answer.indexOf(boldText, currentIndex);
      if (index == -1) continue;

      if (index > currentIndex) {
        spans.add(TextSpan(text: answer.substring(currentIndex, index)));
      }

      spans.add(
        TextSpan(
          text: boldText,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      );

      currentIndex = index + boldText.length;
    }

    if (currentIndex < answer.length) {
      spans.add(TextSpan(text: answer.substring(currentIndex)));
    }

    return spans;
  }
}
