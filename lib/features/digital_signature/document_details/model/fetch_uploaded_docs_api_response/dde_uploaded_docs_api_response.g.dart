// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dde_uploaded_docs_api_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DDEUploadedDocsApiResponseModelImpl
    _$$DDEUploadedDocsApiResponseModelImplFromJson(Map<String, dynamic> json) =>
        _$DDEUploadedDocsApiResponseModelImpl(
          ResponseData: (json['ResponseData'] as List<dynamic>)
              .map((e) =>
                  DDEUploadedDocsModel.fromJson(e as Map<String, dynamic>))
              .toList(),
          ResponseVal: (json['ResponseVal'] as num).toInt(),
          Reason: json['Reason'] as String,
        );

Map<String, dynamic> _$$DDEUploadedDocsApiResponseModelImplToJson(
        _$DDEUploadedDocsApiResponseModelImpl instance) =>
    <String, dynamic>{
      'ResponseData': instance.ResponseData,
      'ResponseVal': instance.ResponseVal,
      'Reason': instance.Reason,
    };
