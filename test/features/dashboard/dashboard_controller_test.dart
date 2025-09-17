// import 'package:flutter/material.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:get/get.dart';
// import 'package:mockito/mockito.dart';
// import 'package:mockito/annotations.dart';
// import 'package:reachmyindia_repo/data/sharedpreferences/keys.dart';
// import 'package:reachmyindia_repo/data/sharedpreferences/sharedpreference_services.dart';
// import 'package:reachmyindia_repo/features/dashboard/viewmodel/dashboard_controller.dart';
// import 'package:reachmyindia_repo/network/api_helper.dart';
// import 'package:reachmyindia_repo/network/network_api_services.dart';
//
// import '../auth_mobile/mobile_auth_viewmodel_test.mocks.dart';
// import '../splash/home_viewmodel_test.dart';
//
// @GenerateNiceMocks(
//     [MockSpec<NetworkApiServices>(), MockSpec<SharedPreferencesService>()])
// void main() {
//   late DashboardController dashboardController;
//   late MockSharedPreferencesService mockSharedPreferencesService;
//   late MockNetworkApiServices mockNetworkApiServices;
//
//   setUp(() {
//     WidgetsFlutterBinding.ensureInitialized(); // Initialize Flutter bindings
//
//     mockSharedPreferencesService = MockSharedPreferencesService();
//     mockNetworkApiServices = MockNetworkApiServices();
//     dashboardController = DashboardController()
//       ..sharedPreferencesService = mockSharedPreferencesService
//       ..networkApiServices = mockNetworkApiServices;
//   });
//
//   testWidgets('retrieveUserName should fetch and update username',
//       (WidgetTester tester) async {
//     when(mockSharedPreferencesService.retrieveStrValueFromSharedPreferences(
//       key: SharedPreferenceKeys.userName,
//     )).thenAnswer((_) async => 'TestUser');
//
//     await tester.pumpWidget(
//         GetMaterialApp(home: Scaffold(body: Container()))); // Initialize UI
//     await dashboardController.retrieveUserName();
//     await tester.pumpAndSettle(); // Ensure state updates
//
//     expect(dashboardController.userName.value, 'TestUser');
//   });
//
//   testWidgets(
//       'retrieveTrueCopyTransNo should fetch trueCopyTransNo and generate userCode if empty',
//       (WidgetTester tester) async {
//     when(mockSharedPreferencesService.retrieveStrValueFromSharedPreferences(
//       key: SharedPreferenceKeys.trueCopyTranNo,
//     )).thenAnswer((_) async => '');
//
//     when(mockNetworkApiServices.postApi(
//       url: anyNamed('url'),
//       body: anyNamed('body'),
//     )).thenAnswer((_) async => {
//           ApiResponseKeys.responseVal: ApiResponse.success,
//           ApiResponseKeys.responseData: {"UniqueId": "UNIQUE-ID-123"},
//         });
//
//     await tester.pumpWidget(GetMaterialApp(home: Scaffold(body: Container())));
//     await dashboardController.retrieveTrueCopyTransNo();
//     await tester.pumpAndSettle();
//
//     expect(dashboardController.fetchedTrueCopyTransNo.value.isEmpty, true);
//   });
//
//   testWidgets(
//       'generateDDEUniqueId should update fetchedTrueCopyTransNo on API success',
//       (WidgetTester tester) async {
//     when(mockNetworkApiServices.postApi(
//       url: anyNamed('url'),
//       body: anyNamed('body'),
//     )).thenAnswer((_) async => {
//           ApiResponseKeys.responseVal: ApiResponse.success,
//           ApiResponseKeys.responseData: {"UniqueId": "UNIQUE-ID-123"},
//         });
//
//     await tester.pumpWidget(GetMaterialApp(home: Scaffold(body: Container())));
//     await dashboardController.generateDDEUniqueId(userCode: "INMOB123456");
//     await tester.pumpAndSettle();
//
//     expect(dashboardController.fetchedTrueCopyTransNo.value, "UNIQUE-ID-123");
//   });
//
//   testWidgets('generateDDEUniqueId should handle API failure gracefully',
//       (WidgetTester tester) async {
//     when(mockNetworkApiServices.postApi(
//       url: anyNamed('url'),
//       body: anyNamed('body'),
//     )).thenAnswer((_) async => {
//           ApiResponseKeys.responseVal: "error",
//           ApiResponseKeys.reason: "Invalid request",
//         });
//
//     await tester.pumpWidget(GetMaterialApp(home: Scaffold(body: Container())));
//     await dashboardController.generateDDEUniqueId(userCode: "INMOB123456");
//     await tester.pumpAndSettle();
//
//     expect(dashboardController.isGeneratingDDEUniqueId.value, false);
//   });
// }
