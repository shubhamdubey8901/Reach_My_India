import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reachmyindia_repo/features/dashboard/model/bottom_sheet_model/bottom_sheet_model.dart';
import 'package:reachmyindia_repo/features/dashboard/model/quick_actions_model/quick_actions_model.dart';
import 'package:reachmyindia_repo/features/dashboard/model/services_model/services_model.dart';
import 'package:reachmyindia_repo/features/dashboard/view/dashboard_helper.dart';
import 'package:reachmyindia_repo/features/onboarding/model/services_model.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/constants.dart';

import '../features/onboarding/model/ruralservices_model.dart';
import '../features/onboarding/model/urbanservices_model.dart';

class StaticData {
  static List<Service> serviceOfferedList = [
    Service(
        title: Labels.generalServices,
        image: WebpImagePath.generalInsurance,
        subtitle: Labels.generalServicesSubtitle),
    Service(
        title: Labels.lifeInsurance,
        image: WebpImagePath.lifeInsurance,
        subtitle: ''),
    Service(
        title: Labels.healthInsurance,
        image: WebpImagePath.helathInsurance,
        subtitle: ''),
    Service(
        title: Labels.agriLoans,
        image: WebpImagePath.agiriculturalLoan,
        subtitle: Labels.agriLoanSubtitle),
    Service(
        title: Labels.olympiad, image: WebpImagePath.olympiad, subtitle: ''),
    Service(
        title: Labels.governmentCompetitiveExam,
        image: WebpImagePath.examination,
        subtitle: ''),
    Service(
        title: Labels.whiteLabel,
        image: WebpImagePath.whiteLabel,
        subtitle: ''),
    Service(
        title: Labels.panCardServices,
        image: WebpImagePath.panCardServices,
        subtitle: ''),
    Service(
        title: Labels.soilTestingthroughSatellite,
        image: WebpImagePath.soilTesting,
        subtitle: ''),
    Service(
        title: Labels.neslAgreement,
        image: WebpImagePath.neslService,
        subtitle: ''),
    Service(
        title: Labels.kvbServices,
        image: WebpImagePath.kvbServices,
        subtitle: ''),
  ];

  static List<Service> comingSoonServicesList = [
    Service(
        title: Labels.cashWithDrawlDesc,
        image: WebpImagePath.cashWithDrawl,
        subtitle: Labels.cashWithDrawlSub),
    Service(
        title: Labels.directMoneyTransfer,
        image: WebpImagePath.directMoneyTransfer,
        subtitle: ''),
    Service(
        title: Labels.recharges, image: WebpImagePath.recharges, subtitle: ''),
    Service(
        title: Labels.cattleInsurance,
        image: WebpImagePath.cattleInsurance,
        subtitle: '')
  ];

  static List<UrbanServices> urbanServices = [
    UrbanServices(title: 'e-Seva (Andhra Pradesh)'),
    UrbanServices(title: 'BangaloreOne'),
    UrbanServices(title: 'KarnatakaOne'),
    UrbanServices(title: 'e-Mitra (Rajasthan)'),
    UrbanServices(title: 'e-Subidha (Lucknow)'),
    UrbanServices(title: 'e-District (Tamil nadu, Pondicherry & Andaman)'),
  ];

  static List<RuralServices> ruralServices = [
    RuralServices(title: 'CSC- Maharashtra '),
    RuralServices(title: 'CSC- Madhya Pradesh '),
    RuralServices(title: 'CSC- Uttar Pradesh '),
    RuralServices(title: 'CSC- Andhra Pradesh '),
    RuralServices(title: 'CSC- Telangana'),
  ];

  static List<String> genderLists = ['SELECT GENDER *', 'Male', 'Female'];

  static List<String> stampDutyPaidByLists = [
    'Select',
    'First Party',
    'Second Party'
  ];

  static List<String> purposeOfAffidavitLists = [
    'Select',
    'Government Department',
    'Banking and Financial institutions'
  ];

  static List<String> proofs = [
    'Aadhaar Card',
    'Voter ID Card',
    'PAN Card',
    'Passport'
  ];

  static List<String> party = [
    'First Party',
    'Second Party',
    'Third Party',
  ];

  static List<Map<String, String>> tabsData = [
    {'title': 'DOCUMENT', 'subtitle': 'DETAILS'},
    {'title': 'PARTY', 'subtitle': 'DETAILS'},
    {'title': 'STAMP', 'subtitle': 'PAPER DETAILS'},
    {
      'title': 'PARTICIPANT',
      //'SIGNATORY',
      'subtitle': 'DETAILS'
    },
  ];

  static List<ServicesModel> jsonDataServices = [
    ServicesModel(
        title: "DIGITAL",
        subtitle: "AGREEMENT",
        assetPath: SvgImagePath.handShake,
        isNew: true,
        isPending: true),
    ServicesModel(
        title: "SOLAR",
        subtitle: "ROOFTOP",
        assetPath: SvgImagePath.solarPowerIcon,
        isNew: false,
        isPending: false),
    ServicesModel(
        title: "BUS TICKET",
        subtitle: "BOOKING",
        assetPath: SvgImagePath.busGreyIcon,
        isNew: false,
        isPending: false),
    ServicesModel(
        title: "APPLY FOR",
        subtitle: "LOANS",
        assetPath: SvgImagePath.realEstate,
        isNew: false,
        isPending: false),
    /*ServicesModel(
        title: "MOBILE",
        subtitle: "RECHARGE",
        assetPath: SvgImagePath.aod,
        isNew: false,
        isPending: false),
    ServicesModel(
        title: "EDUCATION",
        subtitle: "",
        assetPath: SvgImagePath.school,
        isNew: false,
        isPending: false),
    ServicesModel(
        title: "EASY",
        subtitle: "PAY",
        assetPath: SvgImagePath.wallet,
        isNew: false,
        isPending: false),
    ServicesModel(
        title: "CHOICE",
        subtitle: "CONNECT",
        assetPath: SvgImagePath.groupWork,
        isNew: false,
        isPending: false),
    ServicesModel(
        title: "TVS",
        subtitle: "LOAN",
        assetPath: SvgImagePath.realEstate,
        isNew: false,
        isPending: false),
    ServicesModel(
        title: "FINANCIAL",
        subtitle: "",
        assetPath: SvgImagePath.inr,
        isNew: true,
        isPending: false),

    //Extra Services
    ServicesModel(
        title: "Extra Service 1 ",
        subtitle: "",
        assetPath: SvgImagePath.inr,
        isNew: false,
        isPending: false),
    ServicesModel(
        title: "Extra Service 2 ",
        subtitle: "",
        assetPath: SvgImagePath.inr,
        isNew: false,
        isPending: false),
    ServicesModel(
        title: "Extra Service 2 ",
        subtitle: "",
        assetPath: SvgImagePath.inr,
        isNew: false,
        isPending: false),*/
  ];

  static List<QuickActionsModel> jsonDataQuickActions = [
    QuickActionsModel(title: "", subtitle: "", assetPath: PngImagePath.dishtv),
    QuickActionsModel(title: "", subtitle: "", assetPath: PngImagePath.tvs),
    QuickActionsModel(
        title: "Mobile", subtitle: "Recharge", assetPath: SvgImagePath.mobile),
  ];

  static List<BottomSheetModel> jsonDataBottomSheetServices = [
    BottomSheetModel(
        assetPath: PngImagePath.groupInr, title: "PAY BILLS", subTitle: ""),
    BottomSheetModel(
        assetPath: PngImagePath.groupInr, title: "DMT", subTitle: "SERVICES"),
    BottomSheetModel(
        assetPath: PngImagePath.groupInr, title: "EAPS", subTitle: "SERVICES"),
  ];

  static List<Color> avatarColors = [
    RmiColors.avatarColor1,
    RmiColors.avatarColor2,
    RmiColors.avatarColor3,
  ];

  static List<String> bottomBarSvgAssets = [
    SvgImagePath.help,
    SvgImagePath.home,
    SvgImagePath.history
  ];

  static List<String> bottomBarActiveSvgAssets = [
    SvgImagePath.help,
    SvgImagePath.home,
    SvgImagePath.history
  ];

  static List<String> bottomBarLabels = ['Help', 'Home', 'History'];

  static List<Map<String, dynamic>> comingSoonData = [
    {
      "title": "Solar\nRooftop",
      "background": "assets/images/solar-rooftop-bg.png",
      "text": "Coming Soon"
    },
    {
      "title": "Bus Ticket\nBooking",
      "background": "assets/images/bus-ticket-bg.png",
      "text": "Coming Soon"
    },
    {
      "title": "Apply For\nLoans",
      "background": "assets/images/loan-bg.png",
      "text": "Coming Soon"
    },
  ];


  static List<Map<String, dynamic>> instructionQuestions = [
    {
      "question": "Which service is for Digital Sign Agreement?",
      "answer":
      "In Dashboard look for Digital Agreement under Services Panel.",
    },
    {
      "question": "How to upload document for Digital E-Signing?",
      "answer":
      "Go to the upload section, select a document, and press 'Tap to upload Pdf'",
    },
    {
      "question": "How to add Party Details?",
      "answer": "Navigate to Party section and fill out the required details.",
    },
    {
      "question": "How to add Stamp Paper Details",
      "answer": "In the Stamp section, add all required stamp-related data.",
    },

    {
      "question": "How to check/view previous Transactions?",
      "answer":
      "Go to History in the bottom right corner where you can find all your previous transactions.\nDashboard > History",
    },
    {
      "question":
      "What if I don’t have the document which is required for a digital agreement?",
      "answer":
      "If you don’t have the required document or want to check the format, you can find it on\nDashboard > Digital Agreement > Document Details page > Download format.\n "
          "There you can check/view the format and download it for further help.",
    },
    {
      "question": "If Stamp Paper is selected then what is the required procedure?",
      "answer":
      "If you select Stamp Paper, you are required to fill First Party and Second Party details first. Only after that can you proceed to fill the stamp paper details.",
    },
    {
      "question": "Unable to add Party details?",
      "answer":
      "If you are from Tamil Nadu, you must fill Name and ID Proof to add Party details.",
    },
    {
      "question": "How to calculate Stamp Duty price?",
      "answer":
      "The Stamp Duty price is calculated and set automatically based on your selected Article and entered consideration price. You do not need to calculate it manually.",
    },
    {
      "question": "How many Signatories can be added?",
      "answer":
      "You must enter at least two Signatories to proceed, and you can add up to eight Signatories.",
    },
    {
      "question": "What are the mandatory fields for Signatory details?",
      "answer":
      "All fields marked with (*) are mandatory throughout the process of Digital Agreement signing.",
    },
    {
      "question": "How to sign the Digital Agreement?",
      "answer":
      "After successful payment, you will be redirected to the NeSL website where the document signing will take place.",
    },
    {
      "question": "How to download the receipt after successful payment?",
      "answer":
      "After successful payment, you will be redirected to the payment status page — from there you can download the receipt. You can also download it from the History page:\nDashboard > History > Transaction history > download receipt\n (bottom right corner): select your transaction and you will find an option to download the receipt.",
    }
  ];

  static List<Map<String, dynamic>> documentFormats = [
    {
      "title": "Customer Purchases",
      "url": "https://example.com/doc1",
      "fileType": "doc"
    },
    {
      "title": "Land Sales Contract",
      "url": "https://example.com/doc2",
      "fileType": "doc"
    },
  ];
}
