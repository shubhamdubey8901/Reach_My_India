// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'edit_profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EditProfileModelImpl _$$EditProfileModelImplFromJson(
        Map<String, dynamic> json) =>
    _$EditProfileModelImpl(
      email: json['email'] as String,
      name: json['name'] as String,
      pincode: json['pincode'] as String,
      imagePath: json['imagePath'] as String,
      address: json['address'] as String,
      dob: json['dob'] as String,
      gender: json['gender'] as String,
    );

Map<String, dynamic> _$$EditProfileModelImplToJson(
        _$EditProfileModelImpl instance) =>
    <String, dynamic>{
      'email': instance.email,
      'name': instance.name,
      'pincode': instance.pincode,
      'imagePath': instance.imagePath,
      'address': instance.address,
      'dob': instance.dob,
      'gender': instance.gender,
    };
