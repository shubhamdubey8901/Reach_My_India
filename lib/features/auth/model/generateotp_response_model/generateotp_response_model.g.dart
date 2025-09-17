// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'generateotp_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GenerateOtpResponseModelImpl _$$GenerateOtpResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$GenerateOtpResponseModelImpl(
      responseData: json['responseData'] as String,
      responseVal: (json['responseVal'] as num).toInt(),
      reason: json['reason'] as String,
    );

Map<String, dynamic> _$$GenerateOtpResponseModelImplToJson(
        _$GenerateOtpResponseModelImpl instance) =>
    <String, dynamic>{
      'responseData': instance.responseData,
      'responseVal': instance.responseVal,
      'reason': instance.reason,
    };
