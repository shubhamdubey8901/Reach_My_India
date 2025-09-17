import 'package:freezed_annotation/freezed_annotation.dart';

part 'pg_charges_response_model.freezed.dart';
part 'pg_charges_response_model.g.dart';

@freezed
class PgResponseModel with _$PgResponseModel {
  const factory PgResponseModel({
    required PgResponseData ResponseData,
    required int ResponseVal,
    required String Reason,
  }) = _PgResponseModel;

  factory PgResponseModel.fromJson(Map<String, dynamic> json) => _$PgResponseModelFromJson(json);
}

@freezed
class PgResponseData with _$PgResponseData {
  const factory PgResponseData({
    String? PaymentUrl,
    required String RequestType,
    required String ClientCode,
    required String ClientUserId,
    required String ClientPassword,
    required String Version,
    required String StateCode,
    required String UserCode,
    required int UserId,
    required String UniquePaymentRequestId,
    required String TransactionDateTime,
    required String TransactionDate,
    required String CustomerName,
    required String CustomerMobile,
    required String CustomerEmail,
    required List<UniPaymentApplication> UniPaymentApplications,
    required String ReturnURL,
    required String RequestTypeDescription,
    required PaymentCharges PayamentCharges,
    required String AgencySecretKey,
  }) = _PgResponseData;

  factory PgResponseData.fromJson(Map<String, dynamic> json) => _$PgResponseDataFromJson(json);
}

@freezed
class UniPaymentApplication with _$UniPaymentApplication {
  const factory UniPaymentApplication({
    required String ApplicationNumber,
    required String DeptCode,
    required String DeptName,
    required String ServiceCode,
    required String ServiceName,
    required String CustomerName,
    required String CustomerMobile,
    required String SubDeptCode,
    required String SubDeptName,
    required String SubServiceCode,
    required String SubServiceName,
    required double Amount,
    required double UserCharge,
    required double DepartmentCharge,
    required PaymentSettingModelRequest PaymentSettingsModelRequest,
  }) = _UniPaymentApplication;

  factory UniPaymentApplication.fromJson(Map<String, dynamic> json) => _$UniPaymentApplicationFromJson(json);
}

@freezed
class PaymentSettingModelRequest with _$PaymentSettingModelRequest {
  const factory PaymentSettingModelRequest({
    required String GSTInclusiveExclusive,
    required double TransactionAmount,
    required double UserCharge,
    required double DepartmentCharge,
    required double FacilitationCharge,
    required double DeptShareCalculated,
    required double CMSShareCalculated,
    required double EDCSShareCalculated,
    required double FranchiseeShareCalculated,
    required double FDeptShareCalculated,
    required double FCMSShareCalculated,
    required double FEDCSShareCalculated,
    required double FFranchiseeShareCalculated,
    required double TotalDeptShareCalculated,
    required double TotalCMSShareCalculated,
    required double TotalEDCSShareCalculated,
    required double TotalFranchiseeShareCalculated,
    required double TotalGSTCalculated,
    required double GSTCalculated,
    required double FGSTCalculated,
    required double AmountToBePaid,
    required double WalletToBeDeducted,
    required double FranchiseeShareToBeAdded,
    required double TDSCalculated,
    required double PGCharge,
    required double PGCMSCost,
    required double PGPGCost,
    required String ShareOnFly,

  }) = _PaymentSettingModelRequest;

  factory PaymentSettingModelRequest.fromJson(Map<String, dynamic> json) => _$PaymentSettingModelRequestFromJson(json);
}

@freezed
class PaymentCharges with _$PaymentCharges {
  const factory PaymentCharges({
    required double TotalTransactionAmount,
    required double TotalFacilitationCharge,
    required double TotalPGCharge,
    required double TotalAmountToPay,
    required double TotalAmountToPayAfterRoundOff,
    required double RoundOffAmount,
    required String SelectedPaymode,
    required String SelectedPaymodeDesc,
    required String PGChargeInclusiveExclusive,
  }) = _PaymentCharges;

  factory PaymentCharges.fromJson(Map<String, dynamic> json) => _$PaymentChargesFromJson(json);
}