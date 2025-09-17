import 'package:freezed_annotation/freezed_annotation.dart';

part 'edit_profile_model.freezed.dart';
part 'edit_profile_model.g.dart';

@freezed
class EditProfileModel with _$EditProfileModel {
  factory EditProfileModel({
    required String email,
    required String name,
    required String pincode,
    required String imagePath,
    required String address,
    required String dob,
    required String gender,
  }) = _EditProfileModel;

  factory EditProfileModel.fromJson(Map<String, dynamic> json) => _$EditProfileModelFromJson(json);
}