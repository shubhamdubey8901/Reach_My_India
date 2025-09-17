// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'statesModel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StatesModelImpl _$$StatesModelImplFromJson(Map<String, dynamic> json) =>
    _$StatesModelImpl(
      StateName: json['StateName'] as String,
      StateCode: json['StateCode'] as String,
      tranActive: json['tranActive'] as String,
      reportActive: json['reportActive'] as String,
    );

Map<String, dynamic> _$$StatesModelImplToJson(_$StatesModelImpl instance) =>
    <String, dynamic>{
      'StateName': instance.StateName,
      'StateCode': instance.StateCode,
      'tranActive': instance.tranActive,
      'reportActive': instance.reportActive,
    };
