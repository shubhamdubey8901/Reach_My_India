// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dde_document_type_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DocumentResponseImpl _$$DocumentResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$DocumentResponseImpl(
      ResponseData: (json['ResponseData'] as List<dynamic>)
          .map((e) => DdeDocumentTypeModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      ResponseVal: (json['ResponseVal'] as num).toInt(),
      Reason: json['Reason'] as String?,
    );

Map<String, dynamic> _$$DocumentResponseImplToJson(
        _$DocumentResponseImpl instance) =>
    <String, dynamic>{
      'ResponseData': instance.ResponseData,
      'ResponseVal': instance.ResponseVal,
      'Reason': instance.Reason,
    };

_$DdeDocumentTypeModelImpl _$$DdeDocumentTypeModelImplFromJson(
        Map<String, dynamic> json) =>
    _$DdeDocumentTypeModelImpl(
      Id: json['Id'] as String,
      DocumentName: json['DocumentName'] as String,
      DocumentValue: json['DocumentValue'] as String,
    );

Map<String, dynamic> _$$DdeDocumentTypeModelImplToJson(
        _$DdeDocumentTypeModelImpl instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'DocumentName': instance.DocumentName,
      'DocumentValue': instance.DocumentValue,
    };
