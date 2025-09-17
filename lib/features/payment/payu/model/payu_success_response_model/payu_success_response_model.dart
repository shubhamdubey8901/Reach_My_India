import 'package:freezed_annotation/freezed_annotation.dart';

part 'payu_success_response_model.freezed.dart';
part 'payu_success_response_model.g.dart';

@freezed
class PayuSuccessResponseModel with _$PayuSuccessResponseModel {
  const factory PayuSuccessResponseModel({
    required String RMITranNo,
    required String PaymentType,
    required double Amount,
    required String PaymentMode,
    required String TranDateTime,
    String? BankReferenceNo,
    String? PaymentStatus,
    String? ErrorCode,
    String? ErrorMessage,
  }) = _PayuSuccessResponseModel;

  factory PayuSuccessResponseModel.fromJson(Map<String, dynamic> json) => _$PayuSuccessResponseModelFromJson(json);
}