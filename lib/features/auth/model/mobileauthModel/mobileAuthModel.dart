import 'package:freezed_annotation/freezed_annotation.dart';

part 'mobileAuthModel.g.dart';
part 'mobileAuthModel.freezed.dart';

@Freezed()
class MobileAuthModel with _$MobileAuthModel {
  const factory MobileAuthModel({
    required String mobileNumber,
    required String otp,
  }) = _MobileAuthModel;

  factory MobileAuthModel.fromJson(Map<String, dynamic> json) =>
      _$MobileAuthModelFromJson(json);
}
