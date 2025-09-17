import 'package:freezed_annotation/freezed_annotation.dart';

part 'payu_failure_response_model.g.dart';
part 'payu_failure_response_model.freezed.dart';


@freezed
class PayuFailureResponseModel with _$PayuFailureResponseModel {
  const factory PayuFailureResponseModel({
    required String RMITranNo,
    required String PaymentType,
    required double Amount,
    required String PaymentMode,
    required String TranDateTime,
    String? BankReferenceNo,
    String? PaymentStatus,
    String? ErrorCode,
    String? ErrorMessage,
  }) = _PayuFailureResponseModel;

  factory PayuFailureResponseModel.fromJson(Map<String, dynamic> json) => _$PayuFailureResponseModelFromJson(json);
}