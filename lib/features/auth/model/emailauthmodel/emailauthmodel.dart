import 'package:freezed_annotation/freezed_annotation.dart';

part 'emailauthmodel.g.dart';
part 'emailauthmodel.freezed.dart';

@Freezed()
class EmailAuthModel with _$EmailAuthModel {
  const factory EmailAuthModel({
    required String email,
    required String otp,
  }) = _EmailAuthModel;

  factory EmailAuthModel.fromJson(Map<String, dynamic> json) =>
      _$EmailAuthModelFromJson(json);
}
