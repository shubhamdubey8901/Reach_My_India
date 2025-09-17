// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dde_uploaded_docs_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DDEUploadedDocsModelImpl _$$DDEUploadedDocsModelImplFromJson(
        Map<String, dynamic> json) =>
    _$DDEUploadedDocsModelImpl(
      UniqueId: json['UniqueId'] as String?,
      ParticipantUniqueId: json['ParticipantUniqueId'] as String?,
      DocumentId: json['DocumentId'] as String,
      DocumentReferenceNo: json['DocumentReferenceNo'] as String?,
      DocumentDescription: json['DocumentDescription'] as String?,
      DocumentPath: json['DocumentPath'] as String,
      DocUploadedDate: json['DocUploadedDate'] as String,
      SupDocCode: json['SupDocCode'] as String,
      ParticipantMapping: json['ParticipantMapping'] as bool,
    );

Map<String, dynamic> _$$DDEUploadedDocsModelImplToJson(
        _$DDEUploadedDocsModelImpl instance) =>
    <String, dynamic>{
      'UniqueId': instance.UniqueId,
      'ParticipantUniqueId': instance.ParticipantUniqueId,
      'DocumentId': instance.DocumentId,
      'DocumentReferenceNo': instance.DocumentReferenceNo,
      'DocumentDescription': instance.DocumentDescription,
      'DocumentPath': instance.DocumentPath,
      'DocUploadedDate': instance.DocUploadedDate,
      'SupDocCode': instance.SupDocCode,
      'ParticipantMapping': instance.ParticipantMapping,
    };
