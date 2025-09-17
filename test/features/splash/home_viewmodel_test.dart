import 'package:flutter_test/flutter_test.dart';
import 'package:fake_async/fake_async.dart';
import 'package:get/get.dart';
import 'package:mockito/mockito.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/sharedpreference_services.dart';
import 'package:reachmyindia_repo/data/sharedpreferences/keys.dart';
import 'package:reachmyindia_repo/features/splash/viewmodel/splash_viewmodel.dart';
import 'package:reachmyindia_repo/routing/route_constants.dart';

// Mock SharedPreferencesService
class MockSharedPreferencesService extends Mock implements SharedPreferencesService {}

void main() {
  late MockSharedPreferencesService mockService;
  late String? navigatedRoute;

  setUp(() {
    mockService = MockSharedPreferencesService();
    Get.testMode = true;
    navigatedRoute = null;
  });

  void stubValues({
    required bool isOnboarded,
    required bool tncAccepted,
    required String mobile,
    required bool mobileVerified,
    required bool profileUpdated,
    required String email,
    required bool emailVerified,
    required String uniqueID,
  }) {
    when(mockService.retrieveBoolValueFromSharedPreferences(key: SharedPreferenceKeys.isUserOnboarded))
        .thenAnswer((_) async => isOnboarded);
    when(mockService.retrieveBoolValueFromSharedPreferences(key: SharedPreferenceKeys.isUserAcceptedTnC))
        .thenAnswer((_) async => tncAccepted);
    when(mockService.retrieveStrValueFromSharedPreferences(key: SharedPreferenceKeys.mobileNo))
        .thenAnswer((_) async => mobile);
    when(mockService.retrieveBoolValueFromSharedPreferences(key: SharedPreferenceKeys.isMobileVerified))
        .thenAnswer((_) async => mobileVerified);
    when(mockService.retrieveBoolValueFromSharedPreferences(key: SharedPreferenceKeys.isProfileUpdated))
        .thenAnswer((_) async => profileUpdated);
    when(mockService.retrieveStrValueFromSharedPreferences(key: SharedPreferenceKeys.email))
        .thenAnswer((_) async => email);
    when(mockService.retrieveBoolValueFromSharedPreferences(key: SharedPreferenceKeys.isEmailVerified))
        .thenAnswer((_) async => emailVerified);
    when(mockService.retrieveStrValueFromSharedPreferences(key: SharedPreferenceKeys.uniqueId))
        .thenAnswer((_) async => uniqueID);
  }

  test('Navigates to /dashboard if user completed all steps', () {
    stubValues(
      isOnboarded: true,
      tncAccepted: true,
      mobile: '9999999999',
      mobileVerified: true,
      profileUpdated: true,
      email: 'test@example.com',
      emailVerified: true,
      uniqueID: 'uuid',
    );

    fakeAsync((async) {
      final controller = SplashController(service: mockService);
      async.elapse(const Duration(seconds: 3));
      expect(navigatedRoute, PathName.dashboard);
    });
  });

  test('Navigates to /addProfile if profile not updated', () {
    stubValues(
      isOnboarded: true,
      tncAccepted: true,
      mobile: '9999999999',
      mobileVerified: true,
      profileUpdated: false,
      email: 'test@example.com',
      emailVerified: true,
      uniqueID: 'uuid',
    );

    fakeAsync((async) {
      final controller = SplashController(service: mockService);
      async.elapse(const Duration(seconds: 3));
      expect(navigatedRoute, PathName.addProfile);
    });
  });

  test('Navigates to /mobileAuthenticationView if mobile not verified', () {
    stubValues(
      isOnboarded: true,
      tncAccepted: true,
      mobile: '',
      mobileVerified: false,
      profileUpdated: false,
      email: 'test@example.com',
      emailVerified: true,
      uniqueID: 'uuid',
    );

    fakeAsync((async) {
      final controller = SplashController(service: mockService);
      async.elapse(const Duration(seconds: 3));
      expect(navigatedRoute, PathName.mobileAuthenticationView);
    });
  });

  test('Navigates to /tnc if terms not accepted', () {
    stubValues(
      isOnboarded: true,
      tncAccepted: false,
      mobile: '',
      mobileVerified: false,
      profileUpdated: false,
      email: '',
      emailVerified: false,
      uniqueID: '',
    );

    fakeAsync((async) {
      final controller = SplashController(service: mockService);
      async.elapse(const Duration(seconds: 3));
      expect(navigatedRoute, PathName.tnc);
    });
  });

  test('Navigates to /onBoarding if not onboarded', () {
    stubValues(
      isOnboarded: false,
      tncAccepted: false,
      mobile: '',
      mobileVerified: false,
      profileUpdated: false,
      email: '',
      emailVerified: false,
      uniqueID: '',
    );

    fakeAsync((async) {
      final controller = SplashController(service: mockService);
      async.elapse(const Duration(seconds: 3));
      expect(navigatedRoute, PathName.onBoarding);
    });
  });

}
