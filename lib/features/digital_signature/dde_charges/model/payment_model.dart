import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_model.freezed.dart';
part 'payment_model.g.dart';

@freezed
class PaymentModel with _$PaymentModel {
  const factory PaymentModel({
    required PaymentDetailModel ResponseData,
    required int ResponseVal,
    required String Reason,
  }) = _PaymentModel;

  factory PaymentModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentModelFromJson(json);
}

@freezed
class PaymentDetailModel with _$PaymentDetailModel {
  const factory PaymentDetailModel({
    required double DeptCharge,
    required double DeptChargeGST,
    required double ESTampCertificateCharge,
    required double SignatoryBaseCharge,
    required double TotalSignatoryCharge,
    required double SignatoryChargeGST,
    required double CESSPerc,
    required double CESSCharge,
    required double CESSChargeGST,
    required double StampDutyAmount,
    required double CMSCharge,
    required double TotalDepartmentCharge,
    required double TotalAmount,
    required double GSTPercentage,
  }) = _PaymentDetailModel;

  factory PaymentDetailModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentDetailModelFromJson(json);
}