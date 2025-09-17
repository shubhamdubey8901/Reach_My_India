// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sample_document_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SampleDocumentResponseModelImpl _$$SampleDocumentResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SampleDocumentResponseModelImpl(
      ResponseData: (json['ResponseData'] as List<dynamic>)
          .map((e) => DocumentData.fromJson(e as Map<String, dynamic>))
          .toList(),
      ResponseVal: (json['ResponseVal'] as num).toInt(),
      Reason: json['Reason'] as String,
    );

Map<String, dynamic> _$$SampleDocumentResponseModelImplToJson(
        _$SampleDocumentResponseModelImpl instance) =>
    <String, dynamic>{
      'ResponseData': instance.ResponseData,
      'ResponseVal': instance.ResponseVal,
      'Reason': instance.Reason,
    };

_$DocumentDataImpl _$$DocumentDataImplFromJson(Map<String, dynamic> json) =>
    _$DocumentDataImpl(
      Id: json['Id'] as String,
      DocumentName: json['DocumentName'] as String,
      DocumentPath: json['DocumentPath'] as String,
    );

Map<String, dynamic> _$$DocumentDataImplToJson(_$DocumentDataImpl instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'DocumentName': instance.DocumentName,
      'DocumentPath': instance.DocumentPath,
    };
