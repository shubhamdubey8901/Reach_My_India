// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'usermodel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    _$UserModelImpl(
      email: json['email'] as String,
      name: json['name'] as String,
      pincode: json['pincode'] as String,
      imagePath: json['imagePath'] as String,
      address: json['address'] as String,
      dob: json['dob'] as String,
      gender: json['gender'] as String,
    );

Map<String, dynamic> _$$UserModelImplToJson(_$UserModelImpl instance) =>
    <String, dynamic>{
      'email': instance.email,
      'name': instance.name,
      'pincode': instance.pincode,
      'imagePath': instance.imagePath,
      'address': instance.address,
      'dob': instance.dob,
      'gender': instance.gender,
    };
