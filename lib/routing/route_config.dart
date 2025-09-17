import 'package:get/get.dart';
import 'package:reachmyindia_repo/features/auth/view/registration/signup/signup.dart';
import 'package:reachmyindia_repo/features/auth/view/verify_otp.dart';
import 'package:reachmyindia_repo/features/auth_mobile/view/mobile_auth_view.dart';
import 'package:reachmyindia_repo/features/bottom_navigation_bar/view/bottom_navigation_bar_view.dart';
import 'package:reachmyindia_repo/features/dashboard/view/dashboard_view.dart';
import 'package:reachmyindia_repo/features/digital_signature/dde_charges/view/dde_charges_view.dart';
import 'package:reachmyindia_repo/features/digital_signature/dde_pending/view/dde_pending_view.dart';
import 'package:reachmyindia_repo/features/digital_signature/instructions/views/instructions_view.dart';
import 'package:reachmyindia_repo/features/digital_signature/pg_fee_details/view/pg_fee_details_view.dart';
import 'package:reachmyindia_repo/features/digital_signature/sample_documents/view/sample_document_view.dart';
import 'package:reachmyindia_repo/features/digital_signature/transaction_status/view/transaction_status_view.dart';
import 'package:reachmyindia_repo/features/digital_signature/nesl_webview/view/webview_page.dart';
import 'package:reachmyindia_repo/features/digital_signature/entity_details/views/entity_details_view.dart';
import 'package:reachmyindia_repo/features/digital_signature/party_details/view/party_details_view.dart';
import 'package:reachmyindia_repo/features/digital_signature/signatory_details/view/signatory_details_view.dart';
import 'package:reachmyindia_repo/features/digital_signature/stamppaper_details/view/stamp_paper_details_view.dart';
import 'package:reachmyindia_repo/features/digital_signature/tabbars/views/digital_sign_view.dart';
import 'package:reachmyindia_repo/features/faq/view/faq_view.dart';
import 'package:reachmyindia_repo/features/help_us_to_improve/view/help_us_to_improve_view.dart';
import 'package:reachmyindia_repo/features/profile/view/addprofileinfo_view.dart';
import 'package:reachmyindia_repo/features/profile/edit_profile/view/change_email_view.dart';
import 'package:reachmyindia_repo/features/profile/edit_profile/view/edit_profile_view.dart';
import 'package:reachmyindia_repo/features/settings/view/settings_view.dart';
import 'package:reachmyindia_repo/features/support/view/support_view.dart';
import 'package:reachmyindia_repo/features/transaction_history/view/transaction_history_details_view.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';
import 'package:reachmyindia_repo/features/consent/view/termsandconditions.dart';
import 'package:reachmyindia_repo/features/onboarding/views/onboarding_page.dart';
import 'package:reachmyindia_repo/features/splash/view/splash_screen.dart';

class AppRoutes {
  static appRoutes() => [
        GetPage(
            name: PathName.splash,
            page: () => SplashScreen(),
            //page: () => AddProfileInfoView(),
            //page: () => SignUpScreen(),
            // page: () => VerifyOtpScreen(),
            //page: () => HomeView(),
            //page: () => PdfDownloadPage(),
            transition: Transition.leftToRightWithFade,
            transitionDuration: const Duration(microseconds: 250)),
        GetPage(
            name: PathName.onBoarding,
            page: () => const OnBoardingPage(),
            transition: Transition.leftToRightWithFade,
            transitionDuration: const Duration(microseconds: 250)),
        GetPage(
            name: PathName.signUp,
            page: () => SignUpScreen(),
            transition: Transition.leftToRightWithFade,
            transitionDuration: const Duration(microseconds: 250)),
        GetPage(
            name: PathName.tnc,
            page: () => TermsAndConditionsPage(),
            transition: Transition.leftToRightWithFade,
            transitionDuration: const Duration(microseconds: 250)),
        GetPage(
            name: PathName.verifyOtp,
            page: () => VerifyOtpScreen(),
            transition: Transition.leftToRightWithFade,
            transitionDuration: const Duration(microseconds: 250)),
        GetPage(
            name: PathName.addProfile,
            page: () => AddProfileInfoView(),
            transition: Transition.leftToRightWithFade,
            transitionDuration: const Duration(microseconds: 250)),
        GetPage(
            name: PathName.documentDetails,
            page: () => DocumentDetailsPage(),),
            //binding: DocumentDetailBinding(),),
        GetPage(
            name: PathName.dashboard,
            page: () => DashboardView(),
            transition: Transition.leftToRightWithFade,
            transitionDuration: const Duration(microseconds: 250)),
        GetPage(
            name: PathName.signatoryDetails,
            page: () => SignatoryDetails(),
            // binding: SignatoryDetailsBinding(),
            transition: Transition.leftToRightWithFade,
            transitionDuration: const Duration(microseconds: 250)),
        GetPage(
            name: PathName.partyDetails,
            page: () => PartyDetailsView(),
            //binding: PartyDetailBinding(),
            transition: Transition.leftToRightWithFade,
            transitionDuration: const Duration(microseconds: 250)),
        GetPage(
            name: PathName.stampPaperDetails,
            page: () => StampPaperDetailsView(),
            //binding: StampPaperDetailBinding(),
            transition: Transition.leftToRightWithFade,
            transitionDuration: const Duration(microseconds: 250)),
        GetPage(
            name: PathName.ddeChargesPaymentPage,
            page: () => DDEChargesView(),
            transition: Transition.leftToRightWithFade,
            transitionDuration: const Duration(microseconds: 250)),
        GetPage(
            name: PathName.transactionStatusView,
            page: () => TransactionStatusView(),
            transition: Transition.leftToRightWithFade,
            transitionDuration: const Duration(microseconds: 250)),
        GetPage(
            name: PathName.webviewPage,
            page: () => NeslWebViewPage(),
            transition: Transition.leftToRightWithFade,
            transitionDuration: const Duration(microseconds: 250)),
        GetPage(
            name: PathName.entityDetails,
            page: () => EntityDetailsView(),
            //binding: EntityDetailBinding(),
            transition: Transition.leftToRightWithFade,
            transitionDuration: const Duration(microseconds: 250)),
        GetPage(
            name: PathName.instructionsPage,
            page: () => InstructionScreen(),
            transition: Transition.leftToRightWithFade,
            transitionDuration: const Duration(microseconds: 250)),
        GetPage(
            name: PathName.mobileAuthenticationView,
            page: () => MobileAuthenticationView(),
            transition: Transition.leftToRightWithFade,
            transitionDuration: const Duration(microseconds: 250)),
        GetPage(
            name: PathName.editProfileView,
            page: () => EditProfileView(),
            transition: Transition.leftToRightWithFade,
            transitionDuration: const Duration(microseconds: 250)),
        GetPage(
            name: PathName.changeEmailView,
            page: () => ChangeEmailView(),
            transition: Transition.leftToRightWithFade,
            transitionDuration: const Duration(microseconds: 250)),
        GetPage(
            name: PathName.settingsView,
            page: () => const SettingsView(),
            transition: Transition.leftToRightWithFade,
            transitionDuration: const Duration(microseconds: 250)),
        GetPage(
            name: PathName.faqView,
            page: () => const FaqView(),
            transition: Transition.leftToRightWithFade,
            transitionDuration: const Duration(microseconds: 250)),
        GetPage(
            name: PathName.helpUsToImproveView,
            page: () => const HelpUsToImproveView(),
            transition: Transition.leftToRightWithFade,
            transitionDuration: const Duration(microseconds: 250)),
        GetPage(
            name: PathName.ddePendingListView,
            page: () => DDEPendingListView(),
            transitionDuration: const Duration(microseconds: 250)),
        GetPage(
            name: PathName.transactionDetailsView,
            page: () => TransactionStatusView(),
            transition: Transition.leftToRightWithFade,
            transitionDuration: const Duration(microseconds: 250)),
        GetPage(
          name: PathName.rmiBottomNavigationBar,
          page: () => RMIBottomNavigationBarView(),
        ),
        GetPage(
          name: PathName.paymentGatewayChargesView,
          page: () => PaymentGatewayChargesView(),
        ),
        GetPage(
          name: PathName.transactionHistoryDetailsView,
          page: () => TransactionHistoryDetailsView(),
        ),
        GetPage(
          name: PathName.sampleDocumentView,
          page: () => SampleDocumentView(),
        ),
    GetPage(
          name: PathName.supportView,
          page: () => SupportView(),
        ),
  ];

//TODO: Go Router implementation,if not useful will remove later
/*  GoRouter router = GoRouter(
      routes: [
        GoRoute(
            path: '/',
            pageBuilder: (context, state) {
              // return const MaterialPage(child: SplashScreen());
              // return const MaterialPage(child: SliderPage());
              // return const MaterialPage(child: ImagePickerScreen());
              return const MaterialPage(child: SplashScreen());
            }),
        GoRoute(
            path: PathName.onBoarding,
            pageBuilder: (context, state) {
              return const MaterialPage(child: OnBoardingPage());
            }),
        GoRoute(
            path: PathName.login,
            pageBuilder: (context, state) {
              return const MaterialPage(child: LoginScreen());
            }),
      ],
      errorPageBuilder: (context, state) {
        return const MaterialPage(child: ErrorPage());
      });*/
}
