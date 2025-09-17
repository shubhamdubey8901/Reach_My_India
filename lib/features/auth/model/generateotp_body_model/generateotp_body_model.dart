import 'package:freezed_annotation/freezed_annotation.dart';

part 'generateotp_body_model.g.dart';
part 'generateotp_body_model.freezed.dart';

@Freezed()
class GenerateOtpApiBodyModel with _$GenerateOtpApiBodyModel {
  const factory GenerateOtpApiBodyModel({
    required String Type,
    required String SendTo,
  }) = _GenerateOtpApiBodyModel;

  factory GenerateOtpApiBodyModel.fromJson(Map<String, dynamic> json) =>
      _$GenerateOtpApiBodyModelFromJson(json);
}



