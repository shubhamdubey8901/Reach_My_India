import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/data/static_data.dart';
import 'package:reachmyindia_repo/features/digital_signature/model/article_model/article_model.dart';
import 'package:reachmyindia_repo/features/digital_signature/stamppaper_details/viewmodel/stamp_paper_viewmodel.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/validator.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class StampPaperDetailsView extends StatelessWidget {
  StampPaperDetailsView({super.key});

  StampPaperDetailsViewModel stampPaperDetailsViewModel =
      Get.put(StampPaperDetailsViewModel());

  // StampPaperDetailsViewModel stampPaperDetailsViewModel = Get.find<StampPaperDetailsViewModel>();

  //Validating each field to enable Continue button & change tab

  @override
  Widget build(BuildContext context) {
    return Obx(() => WidgetUtils.digitalSignBodyUI(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            context: context,
            widgetLists: [
              Expanded(
                  child: WidgetUtils.rectangularContainer(
                color: RmiColors.whiteColor,
                alignment: Alignment.topLeft,
                width: Dimensions.screenWidth(context),
                child: SingleChildScrollView(
                  child: WidgetUtils.rmiColumn(
                      mainAxisAlignMent: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        WidgetUtils.titleBoldText(
                            context: context,
                            title: Labels.stampPaperDetails,
                            fontSize: 16),
                        WidgetUtils.verticalSpacing(8),
                        WidgetUtils.titleBoldText(
                            context: context, title: 'Select an Article *'),
                        WidgetUtils.verticalSpacing(8),
                        ///Select Article
                        WidgetUtils.rmiDynamicDropdown<Article>(
                          context: context,
                          items: stampPaperDetailsViewModel.articles,
                          itemBuilder: (article) => WidgetUtils.text(
                              maxLines: 4,
                              title:
                                  '${article.ArticleDescription} - ${article.ArticleNo.toString().replaceFirst(RegExp(r'^0+'), '')}',
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: RmiColors.lightBlackColor)),
                          hint: 'Select',
                          onChanged: (Article? selected) {
                            stampPaperDetailsViewModel
                                .setSelectedArticle(selected);
                            debugPrint(stampPaperDetailsViewModel
                                .selectedArticle.value?.DigitalCode
                                .toString());
                            stampPaperDetailsViewModel
                                .selectedPurposeOfAffidavit.value = 'Select';
                            stampPaperDetailsViewModel
                                .considerationPriceController.text = '';
                            stampPaperDetailsViewModel
                                .stampDutyAmountController.text = '';
                            stampPaperDetailsViewModel
                                .considerationPrice.value = '';
                            if (stampPaperDetailsViewModel
                                        .selectedArticle.value?.DigitalCode !=
                                    '0004'

                                ///Note: commenting RJ state purpose of affidavit
                                /* && stampPaperDetailsViewModel
                                .selectedArticle.value?.DigitalCode != '1104'*/
                                ) {
                              stampPaperDetailsViewModel
                                      .descOfAgreementController.text =
                                  '${stampPaperDetailsViewModel.selectedArticle.value?.ArticleDescription.trim()}-${stampPaperDetailsViewModel.selectedArticle.value?.ArticleNo.toString().replaceFirst(RegExp(r'^0+'), '')}';
                            } else {
                              stampPaperDetailsViewModel
                                      .selectedPurposeOfAffidavit.value = StaticData.purposeOfAffidavitLists[1];
                              stampPaperDetailsViewModel
                                  .descOfAgreementController
                                  .text = 'Purpose - ${StaticData.purposeOfAffidavitLists[1]}';
                            }
                            if (stampPaperDetailsViewModel.selectedArticle.value
                                    ?.StampDutyCalculationRequied ==
                                'Y') {
                              stampPaperDetailsViewModel
                                  .enableStampDutyKeyboard.value = false;
                              if (stampPaperDetailsViewModel
                                  .considerationPrice.value.isNotEmpty) {
                                stampPaperDetailsViewModel
                                    .calculateStampDutyAmount(
                                        considerationPrice:
                                            stampPaperDetailsViewModel
                                                .considerationPrice.value);
                              } else {
                                stampPaperDetailsViewModel
                                    .considerationPriceController.text = '';
                                stampPaperDetailsViewModel
                                    .stampDutyAmountController.text = '';
                                stampPaperDetailsViewModel
                                    .considerationPrice.value = '';
                              }
                            }
                            stampPaperDetailsViewModel.validateForm();
                          },
                          selectedValue:
                              stampPaperDetailsViewModel.selectedArticle.value,
                        ),
                        ///Purpose of Affidavit
                        Visibility(
                          visible:

                              ///Note: Commented for RJ state hiding purpose of visit for now
                              stampPaperDetailsViewModel.selectedArticle.value
                                          ?.ArticleDescription
                                          .toString() ==
                                      'Affidavit ' ||
                                  stampPaperDetailsViewModel.selectedArticle
                                          .value?.ArticleDescription
                                          .toString() ==
                                      'Affidavit',
                          child: WidgetUtils.rmiColumn(
                            children: [
                              WidgetUtils.verticalSpacing(8),
                              WidgetUtils.titleBoldText(
                                  context: context,
                                  title: Labels.purposeOfAffidavit,
                                  fontSize: 13),
                              WidgetUtils.verticalSpacing(8),
                              WidgetUtils.rmiDropdown(
                                dataList: StaticData.purposeOfAffidavitLists,
                                context: context,
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(
                                        color: RmiColors.lightBlackColor,
                                        fontSize: 12),
                                onChanged: (value) {
                                  if (value != null) {
                                    stampPaperDetailsViewModel
                                        .selectedPurposeOfAffidavit
                                        .value = value;
                                    debugPrint(stampPaperDetailsViewModel
                                        .selectedPurposeOfAffidavit.value);
                                    if (stampPaperDetailsViewModel
                                            .selectedPurposeOfAffidavit.value !=
                                        'Select') {
                                      stampPaperDetailsViewModel
                                              .descOfAgreementController.text =
                                          'Purpose - ${stampPaperDetailsViewModel.selectedPurposeOfAffidavit.value}';
                                    } else {
                                    if (stampPaperDetailsViewModel
                                          .selectedArticle.value?.DigitalCode ==
                                      '0004'){
                                        stampPaperDetailsViewModel
                                            .descOfAgreementController.text = 'Please select purpose  of Affidavit';
                                      }else {
                                        stampPaperDetailsViewModel
                                            .descOfAgreementController.text =
                                        '';
                                      }
                                    }
                                  }
                                  stampPaperDetailsViewModel.validateForm();
                                },
                                selectedValue: stampPaperDetailsViewModel
                                    .selectedPurposeOfAffidavit.value,
                              ),
                              WidgetUtils.verticalSpacing(8),
                            ],
                          ),
                        ),
                        WidgetUtils.verticalSpacing(8),
                        WidgetUtils.rmiRow(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            WidgetUtils.titleBoldText(
                                context: context,
                                title: 'Value of the agreement *'),
                            WidgetUtils.horizontalSpacing(10),
                            Tooltip(
                              message: '',
                              decoration: BoxDecoration(
                                color: Colors.blueAccent,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              key: stampPaperDetailsViewModel.tooltipKey,
                              triggerMode: TooltipTriggerMode.manual,
                              child: const Icon(Icons.info, size: 18),
                            )
                          ],
                        ),
                        WidgetUtils.verticalSpacing(8),
                        WidgetUtils.appTextField(
                            hintText: 'Enter value of the agreement',
                            enabled: stampPaperDetailsViewModel
                                    .selectedArticle.value?.DigitalCode
                                    .toString() !=
                                '',
                            //!stampPaperDetailsViewModel.isFetchingStampDutyAmount.value,
                            onEditingComplete: () async {},
                            context: context,
                            controller: stampPaperDetailsViewModel
                                .considerationPriceController,
                            onSubmitted: (String considerationPrice) async {
                              FocusScope.of(context).unfocus();
                            },
                            inputFormatter: [
                              (stampPaperDetailsViewModel.fetchedState.value ==
                                          "MP" ||
                                      stampPaperDetailsViewModel
                                              .fetchedState.value ==
                                          "MH" ||
                                      stampPaperDetailsViewModel
                                              .fetchedState.value ==
                                          "WB")
                                  ? FilteringTextInputFormatter.allow(
                                      RegExp(r'^\d+(\.\d{0,2})?$'))
                                  : FilteringTextInputFormatter.digitsOnly
                            ],
                            // RmiTextInputFormatter.decimalInputFormatter(),
                            onChanged: (String considerationPrice) async {
                              if (stampPaperDetailsViewModel.selectedArticle
                                      .value?.StampDutyCalculationRequied ==
                                  'Y') {
                                if (stampPaperDetailsViewModel
                                            .considerationPriceController
                                            .text
                                            .length >
                                        1 &&
                                    ((stampPaperDetailsViewModel
                                                    .fetchedState.value ==
                                                "MP" ||
                                            stampPaperDetailsViewModel
                                                    .fetchedState.value ==
                                                "MH" ||
                                            stampPaperDetailsViewModel
                                                    .fetchedState.value ==
                                                "WB")
                                        ? double.parse(considerationPrice) >=
                                            10.0
                                        : int.parse(considerationPrice) >=
                                            10)) {
                                  stampPaperDetailsViewModel.considerationPrice
                                      .value = considerationPrice.toString();
                                  await stampPaperDetailsViewModel
                                      .calculateStampDutyAmount(
                                          considerationPrice:
                                              considerationPrice);
                                } else if (considerationPrice.trim().isEmpty) {
                                  stampPaperDetailsViewModel
                                      .stampDutyAmountController.text = '';
                                  stampPaperDetailsViewModel
                                      .stampDutyAmountController
                                      .clear();
                                }
                              }
                              if (considerationPrice.isEmpty ||
                                  stampPaperDetailsViewModel
                                          .considerationPriceController
                                          .text
                                          .length <
                                      2) {
                                stampPaperDetailsViewModel
                                    .stampDutyAmountController.text = '';
                              }
                              stampPaperDetailsViewModel.validateForm();
                            },
                            hintStyle: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(
                                    color: RmiColors.lightBlackColor
                                        .withOpacity(0.31),
                                    fontSize: RmiFontSize.fontSizeS),
                            keyboardType: const TextInputType.numberWithOptions(
                                decimal: true)),
                        WidgetUtils.verticalSpacing(8),
                        WidgetUtils.titleBoldText(
                            context: context, title: 'Stamp Duty Price *'),
                        WidgetUtils.verticalSpacing(8),
                        WidgetUtils.appTextField(
                            enabled: stampPaperDetailsViewModel
                                    .enableStampDutyKeyboard.value &&
                                stampPaperDetailsViewModel
                                        .selectedArticle.value?.DigitalCode !=
                                    null,
                            hintText: stampPaperDetailsViewModel
                                    .enableStampDutyKeyboard.value
                                ? 'Enter stamp duty price'
                                : 'Stamp duty price',
                            context: context,
                            controller: stampPaperDetailsViewModel
                                .stampDutyAmountController,
                            suffixIcon: stampPaperDetailsViewModel
                                    .isFetchingStampDutyAmount.value
                                ? Padding(
                                    padding: const EdgeInsets.all(12.0),
                                    child: CircularProgressIndicator(
                                      color: RmiColors.primaryColor,
                                    ),
                                  )
                                : null,
                            onChanged: (String stampDutyPrice) {
                              print(
                                  'stampPaperDetailsViewModel.selectedArticle.value?.DigitalCode');
                              print(stampPaperDetailsViewModel
                                  .selectedArticle.value?.DigitalCode);
                              stampPaperDetailsViewModel.validateForm();
                            },
                            hintStyle: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(
                                    color: RmiColors.lightBlackColor
                                        .withOpacity(0.3),
                                    fontWeight: FontWeight.w500,
                                    fontSize: RmiFontSize.fontSizeS),
                            keyboardType: const TextInputType.numberWithOptions(
                                decimal: true)),
                        WidgetUtils.verticalSpacing(8),
                        WidgetUtils.titleBoldText(
                            context: context, title: 'Stamp duty Paid by*'),
                        WidgetUtils.verticalSpacing(8),

                        ///Replace it as switch
                        WidgetUtils.verticalSpacing(7),
                        WidgetUtils.toggleWidget(
                            width: 220,
                            onToggleTitle1: () {
                              stampPaperDetailsViewModel.selectedStampDutyPaidBy
                                  .value = StaticData.stampDutyPaidByLists[1];
                            },
                            onToggleTitle2: () {
                              stampPaperDetailsViewModel.selectedStampDutyPaidBy
                                  .value = StaticData.stampDutyPaidByLists[2];
                            },
                            toggleTitle1: StaticData.stampDutyPaidByLists[1],
                            toggledSecond: stampPaperDetailsViewModel
                                        .selectedStampDutyPaidBy.value !=
                                    StaticData.stampDutyPaidByLists[1] &&
                                stampPaperDetailsViewModel
                                        .selectedStampDutyPaidBy.value !=
                                    StaticData.stampDutyPaidByLists[0],
                            toggleTitle2: StaticData.stampDutyPaidByLists[2],
                            context: context),
                        WidgetUtils.verticalSpacing(7),

                        ///Dropdown code
                        /* WidgetUtils.rmiDropdown(
                          dataList: StaticData.stampDutyPaidByLists,
                          context: context,
                          textStyle: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(
                                  color: RmiColors.lightBlackColor,
                                  fontSize: 12),
                          onChanged: (value) {
                            if (value != null) {
                              stampPaperDetailsViewModel
                                  .selectedStampDutyPaidBy.value = value;
                              debugPrint(
                                  "StampDutyPaidBy : ${stampPaperDetailsViewModel.selectedStampDutyPaidBy.value}");
                            }
                            stampPaperDetailsViewModel.validateForm();
                          },
                          selectedValue: stampPaperDetailsViewModel
                              .selectedStampDutyPaidBy.value,
                        ),*/
                        WidgetUtils.verticalSpacing(8),
                        WidgetUtils.titleBoldText(
                            context: context,
                            title: 'Description Of the Agreement *'),
                        WidgetUtils.verticalSpacing(8),
                        WidgetUtils.appTextField(
                            hintText: 'Enter description of agreement',
                            controller: stampPaperDetailsViewModel
                                .descOfAgreementController,
                            enabled: stampPaperDetailsViewModel
                                .selectedArticle.value?.DigitalCode !=
                                '0004',
                            context: context,
                            maxLines: 4,
                            maxLength: 100,
                            onChanged: (String descAgreement) {
                              stampPaperDetailsViewModel.descOfAgreement.value =
                                  descAgreement.toString();
                              stampPaperDetailsViewModel
                                  .descOfAgreementController
                                  .text = descAgreement.toString();
                              stampPaperDetailsViewModel.validateForm();
                            },
                            hintStyle: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(
                                    color: RmiColors.lightBlackColor
                                        .withOpacity(0.3),
                                    fontSize: RmiFontSize.fontSizeS),
                            keyboardType: TextInputType.multiline,
                            inputFormatter: RmiTextInputFormatter
                                .descriptionInputFormatter()),
                        WidgetUtils.verticalSpacing(15),
                        WidgetUtils.gradientAppButton(
                          isLoading: false,
                          enabled: true,
                          /*stampPaperDetailsViewModel
                                      .isStampPaperRequired.value
                                  ? (stampPaperDetailsViewModel
                                          .isValidArticle() &&
                                      stampPaperDetailsViewModel
                                          .isValidConsiderationPrice() &&
                                      stampPaperDetailsViewModel
                                          .isValidStampDutyAmount() &&
                                      stampPaperDetailsViewModel
                                          .isValidStampDutyPaidBy() &&
                                      stampPaperDetailsViewModel
                                          .isValidDescOfAgreement())
                                  : (stampPaperDetailsViewModel
                                          .isValidArticle() &&
                                      stampPaperDetailsViewModel
                                          .isValidConsiderationPrice() &&
                                      stampPaperDetailsViewModel
                                          .isValidDescOfAgreement()),*/

                          width: Dimensions.screenWidth(context),
                          onPressed: () async {
                            final vm = stampPaperDetailsViewModel;

                            // Check if Article is selected
                            if (vm.selectedArticle.value == null ||
                                vm.selectedArticle.value!.ArticleDescription
                                    .trim()
                                    .isEmpty) {
                              WidgetUtils.showToast(
                                  message: "Please select a valid Article");
                              return;
                            }

                            // If article is "Affidavit", check for purpose
                            if (vm.selectedArticle.value!.ArticleDescription ==
                                    'Affidavit ' &&
                                (vm.selectedPurposeOfAffidavit.value == null ||
                                    vm.selectedPurposeOfAffidavit.value
                                        .trim()
                                        .isEmpty ||
                                    vm.selectedPurposeOfAffidavit.value ==
                                        'Select')) {
                              WidgetUtils.showToast(
                                  message:
                                      "Please select a Purpose of Affidavit");
                              return;
                            }

                            // Now let isValidArticle() do its check too if needed
                            if (!vm.isValidArticle()) {
                              WidgetUtils.showToast(
                                  message: "Please select a valid Article");
                              return;
                            }

                            // Continue with other validations
                            if (!vm.isValidConsiderationPrice()) {
                              WidgetUtils.showToast(
                                  message: "Enter value of the agreement");
                              return;
                            }

                            if (vm.isStampPaperRequired.value) {
                              if (!vm.isValidStampDutyAmount()) {
                                WidgetUtils.showToast(
                                    message:
                                        "Please enter a valid Stamp Duty Amount");
                                return;
                              } else if (!vm.isPriceGreaterThanTen(
                                  amount: vm.stampDutyAmountController.text)) {
                                WidgetUtils.showToast(
                                    message:
                                        "Minimum Stamp duty amount is Rs.10/-");
                                return;
                              }
                              if (!vm.isValidStampDutyPaidBy()) {
                                WidgetUtils.showToast(
                                    message:
                                        "Please select Stamp duty Paid by");
                                return;
                              }
                            }

                            if (!vm.isValidDescOfAgreement()) {
                              if (stampPaperDetailsViewModel
                                          .selectedArticle.value?.DigitalCode ==
                                      '0004' &&
                                  stampPaperDetailsViewModel
                                          .selectedPurposeOfAffidavit.value ==
                                      'Select') {
                                WidgetUtils.showToast(
                                    message:
                                        "Please select Purpose of affidavit to continue");
                              } else {
                                WidgetUtils.showToast(
                                    message:
                                        "Please enter a valid Description of Agreement");
                              }
                              return;
                            }

                            // All validations passed
                            vm.handleStampPaperContinue();
                            WidgetUtils.closeKeyboard(context: context);
                          },
                          context: context,
                          buttonLabel: Labels.continueLbl,
                        ),
                      ]),
                ),
              ))
            ]));
  }

  Future<bool> showExitConfirmationDialog(BuildContext context) async {
    return await showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text("Exit?"),
            content: Text("Are you sure you want to leave?"),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false), // Stay
                child: Text("No"),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true), // Exit
                child: Text("Yes"),
              ),
            ],
          ),
        ) ??
        false; // Default to false if dialog is dismissed
  }

  clearStampDutyController() async {}
}
