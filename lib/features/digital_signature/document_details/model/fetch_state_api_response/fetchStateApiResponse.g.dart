// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fetchStateApiResponse.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FetchStateApiResponseModelImpl _$$FetchStateApiResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$FetchStateApiResponseModelImpl(
      ResponseData: (json['ResponseData'] as List<dynamic>)
          .map((e) => StatesModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      ResponseVal: (json['ResponseVal'] as num).toInt(),
      Reason: json['Reason'] as String,
    );

Map<String, dynamic> _$$FetchStateApiResponseModelImplToJson(
        _$FetchStateApiResponseModelImpl instance) =>
    <String, dynamic>{
      'ResponseData': instance.ResponseData,
      'ResponseVal': instance.ResponseVal,
      'Reason': instance.Reason,
    };
