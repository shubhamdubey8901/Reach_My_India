import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/keys.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/sharedpreference_services.dart';
import 'package:reachmyindia_repo/data/static_data.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/dimensions.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class OnBoardingPage extends StatefulWidget {
  const OnBoardingPage({super.key});

  @override
  OnBoardingPageState createState() => OnBoardingPageState();
}

class OnBoardingPageState extends State<OnBoardingPage> {
  SharedPreferencesService sharedPreferencesService =
      SharedPreferencesService();

  final introKey = GlobalKey<IntroductionScreenState>();

  void _onIntroEnd(BuildContext context) async {
    await markUserAsOnBoarded();
    Get.offNamed(PathName.tnc);
  }

  markUserAsOnBoarded() async {
    await sharedPreferencesService.saveBoolValueInSharedPreferences(
        key: SharedPreferenceKeys.isUserOnboarded, value: true);
  }

  markUserAcceptedTnC() async {
    await sharedPreferencesService.saveBoolValueInSharedPreferences(
        key: SharedPreferenceKeys.isUserAcceptedTnC, value: true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: WidgetUtils.rmiAppbar(
          titleWidget: WidgetUtils.assetImage(
              imagePath: WebpImagePath.logoWhite, height: 50,width: 130),
          enableBackButton: false),
      body: SizedBox(
        height: Dimensions.screenHeight(context),
        width: Dimensions.screenWidth(context),
        child: IntroductionScreen(
          key: introKey,
          bodyPadding: const EdgeInsets.all(12),
          globalBackgroundColor: RmiColors.whiteColor.withOpacity(0.2),
          allowImplicitScrolling: false,
          autoScrollDuration: 100000,
          infiniteAutoScroll: false,
          pages: [
            ///Onboarding screen - 1
            PageViewModel(
                useScrollView: true,
                titleWidget: WidgetUtils.richTwoText(
                    text1: Labels.awesomeITServices,
                    text1Style: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(color: RmiColors.primaryColor),
                    text2: Labels.forYourBusiness,
                    text2Style: Theme.of(context).textTheme.headlineLarge),
                bodyWidget: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: WidgetUtils.text(
                      title: Labels.rmiIntro,
                      textStyle: Theme.of(context)
                          .textTheme
                          .bodyLarge
                          ?.copyWith(fontSize: 13)),
                ),
                image: WidgetUtils.assetImage(
                    imagePath: WebpImagePath.onboarding1,
                    //height: 250,
                    width: 200)),

            ///Onboarding screen - 2
            PageViewModel(
                useScrollView: false,
                titleWidget: Column(
                  children: [
                    WidgetUtils.text(
                        title: Labels.onboardedServices,
                        textStyle: Theme.of(context).textTheme.headlineMedium),
                    WidgetUtils.verticalSpacing(10),
                    Container(
                      height: 6,
                      width: Dimensions.screenWidth(context) * 0.6,
                      decoration: BoxDecoration(
                        color: RmiColors.bgColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    )
                  ],
                ),
                bodyWidget: Flexible(
                  child: GridView.builder(
                    shrinkWrap: true,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: MediaQuery.of(context).size.width /
                          (MediaQuery.of(context).size.height / 1.75),
                      mainAxisSpacing: 10.0,
                      crossAxisSpacing: 10.0,
                    ),
                    padding: const EdgeInsets.all(8.0),
                    itemCount: StaticData.serviceOfferedList.length,
                    itemBuilder: (context, index) {
                      return Container(
                        margin: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                            color: RmiColors.whiteColor,
                            boxShadow: WidgetUtils.containerShadow(),
                            borderRadius: BorderRadius.circular(10)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            WidgetUtils.assetImage(
                                imagePath: StaticData
                                    .serviceOfferedList[index].image
                                    .toString(),
                                height: 40),
                            WidgetUtils.verticalSpacing(10),
                            Padding(
                              padding: const EdgeInsets.all(2.0),
                              child: WidgetUtils.text(
                                title: StaticData
                                    .serviceOfferedList[index].title
                                    .toString(),
                                textAlign: TextAlign.center,
                                textStyle:
                                    Theme.of(context).textTheme.titleSmall,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                )
                // decoration: pageDecoration,
                ),

            ///Onboarding screen - 3
            PageViewModel(
                useScrollView: false,
                titleWidget: Column(
                  children: [
                    WidgetUtils.text(
                        title: Labels.b2cOpportunities,
                        textAlign: TextAlign.center,
                        textStyle: Theme.of(context).textTheme.headlineMedium),
                    WidgetUtils.verticalSpacing(10),
                    Container(
                      height: 6,
                      width: Dimensions.screenWidth(context) * 0.6,
                      decoration: BoxDecoration(
                        color: RmiColors.bgColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    )
                  ],
                ),
                bodyWidget: Flexible(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 15.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          WidgetUtils.text(
                              title: Labels.b2cOpportunitiesDescription,
                              textStyle:
                                  Theme.of(context).textTheme.bodyMedium),
                          WidgetUtils.verticalSpacing(10),
                          WidgetUtils.expansionTile(
                              title: Labels.karnataka,
                              body: Labels.karnatakaDescription,
                              context: context),
                          WidgetUtils.verticalSpacing(10),
                          WidgetUtils.expansionTile(
                              title: Labels.andhraPradesh,
                              body: Labels.andhraPradeshDescription,
                              context: context),
                          WidgetUtils.verticalSpacing(10),
                          WidgetUtils.expansionTile(
                              title: Labels.telangana,
                              body: Labels.telanganaDescription,
                              context: context),
                          WidgetUtils.verticalSpacing(10),
                          WidgetUtils.expansionTile(
                              title: Labels.uttarPradesh,
                              body: Labels.uttarPradeshDesc,
                              context: context),
                          WidgetUtils.verticalSpacing(10),
                          WidgetUtils.expansionTile(
                              title: Labels.rajasthan,
                              body: Labels.rajasthanDesc,
                              context: context),
                          WidgetUtils.verticalSpacing(10),
                          WidgetUtils.expansionTile(
                              title: Labels.mumbai,
                              body: Labels.mumbaiDesc,
                              context: context),
                          WidgetUtils.verticalSpacing(15),
                          SizedBox(
                            child: ListView.builder(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemCount: StaticData.urbanServices.length,
                                itemBuilder: (context, index) {
                                  return Padding(
                                    padding: const EdgeInsets.all(2.0),
                                    child: Row(
                                      children: [
                                        const Icon(
                                          Icons.arrow_forward_ios,
                                          color: RmiColors.indigoColor,
                                          size: 15,
                                        ),
                                        WidgetUtils.horizontalSpacing(6.0),
                                        Expanded(
                                          child: WidgetUtils.text(
                                              title: StaticData
                                                  .urbanServices[index].title,
                                              maxLines: 2,
                                              textStyle: Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium),
                                        )
                                      ],
                                    ),
                                  );
                                }),
                          ),
                          WidgetUtils.verticalSpacing(10),
                          Align(
                              alignment: Alignment.topRight,
                              child: WidgetUtils.text(
                                  title: Labels.urban,
                                  textStyle: Theme.of(context)
                                      .textTheme
                                      .displayLarge)),
                          WidgetUtils.verticalSpacing(10),
                          WidgetUtils.assetImage(
                              imagePath: WebpImagePath.urbanRural,
                              height: 180,
                              width: Dimensions.screenWidth(context)),
                          WidgetUtils.verticalSpacing(10),
                          Align(
                              alignment: Alignment.topLeft,
                              child: WidgetUtils.text(
                                  title: Labels.rural,
                                  textStyle: Theme.of(context)
                                      .textTheme
                                      .displayLarge
                                      ?.copyWith(
                                          color: RmiColors.lightOrangeColor))),
                          WidgetUtils.verticalSpacing(10),
                          SizedBox(
                            child: ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: StaticData.ruralServices.length,
                                itemBuilder: (context, index) {
                                  return Padding(
                                    padding: const EdgeInsets.all(2.0),
                                    child: Row(
                                      children: [
                                        const Icon(
                                          Icons.arrow_forward_ios,
                                          color: RmiColors.indigoColor,
                                          size: 15,
                                        ),
                                        WidgetUtils.horizontalSpacing(6.0),
                                        Expanded(
                                          child: WidgetUtils.text(
                                              title: StaticData
                                                  .ruralServices[index].title,
                                              maxLines: 2,
                                              textStyle: Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium),
                                        )
                                      ],
                                    ),
                                  );
                                }),
                          ),
                          WidgetUtils.verticalSpacing(15),
                          WidgetUtils.text(
                              title: Labels.ruralDesc,
                              textStyle: Theme.of(context).textTheme.bodyLarge,
                              maxLines: 15)
                        ],
                      ),
                    ),
                  ),
                )
                // decoration: pageDecoration,
                ),

            ///Onboarding screen - 4
            PageViewModel(
              useScrollView: false,
              titleWidget: Column(
                children: [
                  WidgetUtils.text(
                      title: Labels.servicesComingSoon,
                      textStyle: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(color: RmiColors.bgColor)),
                  WidgetUtils.verticalSpacing(10),
                  Container(
                    height: 6,
                    width: Dimensions.screenWidth(context) * 0.6,
                    decoration: BoxDecoration(
                      color: RmiColors.bgColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  )
                ],
              ),
              bodyWidget: Flexible(
                child: Column(
                  children: [
                    Expanded(
                      child: Container(
                        child: GridView.builder(
                          shrinkWrap: true,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            childAspectRatio:
                                MediaQuery.of(context).size.width /
                                    (MediaQuery.of(context).size.height / 1.8),
                            crossAxisCount: 2,
                            mainAxisSpacing: 10.0,
                            crossAxisSpacing: 10.0,
                          ),
                          padding: const EdgeInsets.all(8.0),
                          itemCount: StaticData.comingSoonServicesList.length,
                          itemBuilder: (context, index) {
                            return Container(
                              margin: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                  color: RmiColors.whiteColor,
                                  boxShadow: WidgetUtils.containerShadow(),
                                  borderRadius: BorderRadius.circular(10)),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  WidgetUtils.assetImage(
                                      imagePath: StaticData
                                          .comingSoonServicesList[index].image
                                          .toString(),
                                      height: 40),
                                  WidgetUtils.verticalSpacing(10),
                                  Padding(
                                    padding: const EdgeInsets.all(2.0),
                                    child: WidgetUtils.text(
                                      title: StaticData
                                          .comingSoonServicesList[index].title
                                          .toString(),
                                      textAlign: TextAlign.center,
                                      textStyle: Theme.of(context)
                                          .textTheme
                                          .titleSmall,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // decoration: pageDecoration,
            ),
          ],
          onDone: () => _onIntroEnd(context),
          onSkip: () => _onIntroEnd(context),
          // You can override onSkip callback
          showSkipButton: true,
          skipOrBackFlex: 0,
          nextFlex: 0,
          showBackButton: false,
          //rtl: true, // Display as right-to-left
          back: const Icon(Icons.arrow_back),
          skip:
              const Text('Skip', style: TextStyle(fontWeight: FontWeight.w600)),
          next: const Icon(Icons.arrow_forward),
          done:
              const Text('Done', style: TextStyle(fontWeight: FontWeight.w600)),
          curve: Curves.fastLinearToSlowEaseIn,
          controlsMargin: const EdgeInsets.all(20),
          controlsPadding: const EdgeInsets.all(5),
          dotsDecorator: const DotsDecorator(
            size: Size(10.0, 10.0),
            color: Color(0xFFBDBDBD),
            activeSize: Size(22.0, 10.0),
            activeShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(25.0)),
            ),
          ),
          dotsContainerDecorator: const ShapeDecoration(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(8.0)),
            ),
          ),
        ),
      ),
    );
  }
}
