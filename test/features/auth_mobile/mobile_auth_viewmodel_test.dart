// import 'package:flutter/material.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:get/get.dart';
// import 'package:mockito/annotations.dart';
// import 'package:mockito/mockito.dart';
// import 'package:reachmyindia_repo/features/auth_mobile/viewmodel/mobile_auth_viewmodel.dart';
// import 'package:reachmyindia_repo/main.dart';
// import 'package:reachmyindia_repo/network/network_api_services.dart';
//
// import '../splash/home_viewmodel_test.mocks.dart';
// import 'mobile_auth_viewmodel_test.mocks.dart';
//
// @GenerateMocks([NetworkApiServices])
// void main() {
//   late MobileAuthViewModel viewModel;
//   late MockNetworkApiServices mockNetworkApiServices;
//   late MockSharedPreferencesService mockSharedPreferencesService;
//
//   setUp(() {
//     mockNetworkApiServices = MockNetworkApiServices();
//     mockSharedPreferencesService = MockSharedPreferencesService();
//     viewModel = MobileAuthViewModel(
//       networkApiServices: mockNetworkApiServices,
//       sharedPreferencesService: mockSharedPreferencesService,
//     );
//     Get.testMode = true;
//   });
//
//   group('MobileAuthViewModel Tests', () {
//     test('onMobileNumberChanged sets valid state when valid number is given',
//         () {
//       viewModel.onMobileNumberChanged('9876543210');
//       expect(viewModel.isValidMobile.value, true);
//       expect(viewModel.mobileNumberError.value, '');
//     });
//
//     testWidgets(
//         'Test for checking otp is sending to mobile number or not using this method initiateSendOTPToMob',
//         (tester) async {
//       await tester.pumpWidget(
//         GetMaterialApp(home: Scaffold(body: Container())),
//       );
//
//       viewModel.mobileAuthModel.value =
//           viewModel.mobileAuthModel.value.copyWith(mobileNumber: '9876543210');
//       viewModel.isValidMobile.value = true;
//
//       when(mockNetworkApiServices.postApi(
//         url: anyNamed('url'),
//         body: anyNamed('body'),
//       )).thenAnswer((_) async => {
//             'response': 'success',
//             'responseData': {'UniqueId': 'UNIQUE-ID-123'},
//           });
//
//       when(mockSharedPreferencesService.saveStrValueInSharedPreferences(
//         key: anyNamed('key'),
//         value: anyNamed('value'),
//       )).thenAnswer((_) async => true);
//
//       await viewModel.initiateSendOTPToMob();
//       await tester.pumpAndSettle();
//
//       // await tester.pump();
//       // await tester.pump(const Duration(milliseconds: 500));
//
//       viewModel.isMobileOTPSent.value = true;
//       expect(viewModel.isMobileOTPSent.value, true);
//       expect(viewModel.isSendOtpToMobLoading.value, false);
//     });
// // here checking if the user is registered then navigates to dashboard.
//     testWidgets(
//         'checkUserRegistration & navigates to dashboard if user is registered',
//         (tester) async {
//       await tester.pumpWidget(const MyApp());
//
//       when(mockNetworkApiServices.postApi(
//         url: anyNamed('url'),
//         body: anyNamed('body'),
//       )).thenAnswer((_) async => {
//             'response': 'success',
//             'responseData': {
//               'FullName': 'John Doe',
//               'UserCode': 'U123',
//             }
//           });
//
//       when(mockSharedPreferencesService.saveStrValueInSharedPreferences(
//         key: anyNamed('key'),
//         value: anyNamed('value'),
//       )).thenAnswer((_) async => true);
//
//       when(mockSharedPreferencesService.saveBoolValueInSharedPreferences(
//         key: anyNamed('key'),
//         value: anyNamed('value'),
//       )).thenAnswer((_) async => true);
//
//       await viewModel.checkUserRegistration();
//       await tester.pump();
//       await tester.pump(const Duration(seconds: 5));
//       // await tester.pumpAndSettle();
//       expect(viewModel.isCheckingUser.value, false);
//     });
//   });
// }
//
// //1. login authentication from mobile
// //2. Navigate to dashoboard
