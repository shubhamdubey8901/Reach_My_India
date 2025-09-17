import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_method_response.freezed.dart';
part 'payment_method_response.g.dart';

@freezed
class PaymentMethodsResponse with _$PaymentMethodsResponse {
  factory PaymentMethodsResponse({
    required PaymentMethodResponseData ResponseData,
    required int ResponseVal,
    required String Reason,
  }) = _PaymentMethodsResponse;

  factory PaymentMethodsResponse.fromJson(Map<String, dynamic> json) =>
      _$PaymentMethodsResponseFromJson(json);
}

@freezed
class PaymentMethodResponseData with _$PaymentMethodResponseData {
  factory PaymentMethodResponseData({
    required String PaymodeCode,
    required String PaymodeDesc,
    required List<SubPaymode> SubPaymodes,
  }) = _PaymentMethodResponseData;

  factory PaymentMethodResponseData.fromJson(Map<String, dynamic> json) =>
      _$PaymentMethodResponseDataFromJson(json);
}

@freezed
class SubPaymode with _$SubPaymode {
  factory SubPaymode({
    required String SubPaymodeCode,
    required String SubPaymodeDesc,
  }) = _SubPaymode;

  factory SubPaymode.fromJson(Map<String, dynamic> json) =>
      _$SubPaymodeFromJson(json);
}