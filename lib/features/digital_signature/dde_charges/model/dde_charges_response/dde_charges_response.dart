import 'package:freezed_annotation/freezed_annotation.dart';

part 'dde_charges_response.freezed.dart';
part 'dde_charges_response.g.dart';

@freezed
class PaymentModelWrapper with _$PaymentModelWrapper {
  const factory PaymentModelWrapper({
    required DdeChargesModel paymentModel,
    required String Status,
    String? StatusMessage,
  }) = _PaymentModelWrapper;

  factory PaymentModelWrapper.fromJson(Map<String, dynamic> json) =>
      _$PaymentModelWrapperFromJson(json);
}

@freezed
class DdeChargesModel with _$DdeChargesModel {
  const factory DdeChargesModel({
    required String UniquePaymentRequestId,
    required bool IsPaymentDone,
    required String AgencyCode,
    required double Amount,
    required String ApplicationNumber, // Newly added field
    String? UserFirstName,
    String? UserEmail,
    String? UserMobileNo,
    dynamic? paymentResponseModel, // Nullable complex type
  }) = _DdeChargesModel;

  factory DdeChargesModel.fromJson(Map<String, dynamic> json) =>
      _$DdeChargesModelFromJson(json);
}