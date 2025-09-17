import 'package:freezed_annotation/freezed_annotation.dart';

part 'generateotp_response_model.g.dart';
part 'generateotp_response_model.freezed.dart';

@Freezed()
class GenerateOtpResponseModel with _$GenerateOtpResponseModel {
  const factory GenerateOtpResponseModel({
    required String responseData,
    required int responseVal,
    required String reason,
  }) = _GenerateOtpResponseModel;

  factory GenerateOtpResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GenerateOtpResponseModelFromJson(json);
}



