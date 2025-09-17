import 'package:reachmyindia_repo/env/env.dart';

class
ApiUrls {
  
  static var baseUrl = AppEnvironment.baseUrl;
  static var baseUrl1 = AppEnvironment.baseUrl1;
  static var ddeBaseUrl = AppEnvironment.ddeBaseUrl;
  static var uatImageUrl = AppEnvironment.uatImageUrl;
  // static const generateOTPUrl = '${baseUrl}SendRegistrationOTP';
  static var generateOTPUrl = '${baseUrl}SendOTP';
  static var verifyOTPUrl = '${baseUrl1}Registration/VerifyOtpRequest';
  static var createUserApiUrl = '${baseUrl1}Registration/MobileUserRegistration';
  static var generateDDEUniqueIdUrl = '${ddeBaseUrl}GenerateDDEUniqueId';
  static var fetchAvailableStatesApiUrl = '${ddeBaseUrl}FetchDDEStates';
  static var fetchArticleCodesApiUrl = '${ddeBaseUrl}FetchArticleCodes';
  static var calculateStampDutyAmountApiUrl = '${ddeBaseUrl}CalcStampDutyAmount';
  static var uploadESignDocumentApiUrl = '${baseUrl1}SupportDocument/UploadESignDocument';
  static var fetchESignDocumentApiUrl = '${ddeBaseUrl}GetDDEUploadedSupportdocs';
  static var deleteESignDocumentByDocIdApiUrl = '${ddeBaseUrl}DeleteDDESupportDoc';
  static var fetchDDEPartyTypeApiUrl = '${ddeBaseUrl}FetchDDEPartyType';
  static var fetchDDELegalConstitutionsApiUrl = '${ddeBaseUrl}FetchDDELegalConstitutions';
  static var fetchAddedSignatoryDetailsApiUrl = '${ddeBaseUrl}GetDDEParticipantDetailsTemp';
  static var saveSignatoryDetailsApiUrl = '${ddeBaseUrl}SaveParticipantDtls';
  static var fetchDDEDocumentTypes = '${ddeBaseUrl}FetchDDEDocumentTypes';
  static var deleteParticipantDtls = '${ddeBaseUrl}DeleteParticipantDtls';
  static var ddeESignSubmit = '${ddeBaseUrl}DDEEsignSubmit';
  static var calculateDdeChargesApiUrl = '${ddeBaseUrl}GetDDECharges';
  static var updatePaymentResponseApiUrl = '${ddeBaseUrl}MobilePayUResponse';
  static var retrieveESignLinkApiUrl = '${ddeBaseUrl}RetrieveEsignLink';
  static var fetchActivitiesApiUrl = '${baseUrl1}MobileUserActivities/GetMobileTransHistory';
  static var transactionDetailsByTranNo = '${ddeBaseUrl}EsignTransactionStatus';
  static var retriggerEsignLinkApi = '${ddeBaseUrl}RetriggerEsignLink';
  static var getDDETransESignStatusApi = '${ddeBaseUrl}GetDDETransEsignStatus';
  static var deleteSignatoriesByUniqueIdApi = '${ddeBaseUrl}DeleteSignatoriesByUniqueId';
  static var availablePayModeApi = '${baseUrl1}Payment/GetAvailablePaymodesMobile';
  static var getPaymentGatewayChargesApi = '${baseUrl1}Payment/GetPaymentGatewayCharges';
  static var updatePayModeChargesApi = '${baseUrl1}Payment/UpdatePaymodeCharges';
  static var fetchUserDetailsApiUrl = '${baseUrl1}Registration/FetchMobileUserDetailsByUserCode';
  static var updateUserDetailsApiUrl = '${baseUrl1}Registration/UpdateMobileRegistrationData';
  static var mobileUserTransDetails = '${baseUrl1}MobileUserActivities/MobileUserTransDetails';
  static var fetchDDESampleDocuments = '${ddeBaseUrl}FetchDDESampleDocuments';
  static var deleteMobileUserAccount = '${baseUrl1}Registration/DeleteMobileUserAccount';
  static var getAppContents = '${baseUrl1}MobileApp/GetAppContents';
  static var getAppFAQs = '${baseUrl1}MobileApp/GetAppFAQs';

}