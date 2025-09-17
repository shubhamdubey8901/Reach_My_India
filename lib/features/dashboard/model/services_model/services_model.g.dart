// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'services_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ServicesModelImpl _$$ServicesModelImplFromJson(Map<String, dynamic> json) =>
    _$ServicesModelImpl(
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
      assetPath: json['assetPath'] as String,
      isNew: json['isNew'] as bool,
      isPending: json['isPending'] as bool,
    );

Map<String, dynamic> _$$ServicesModelImplToJson(_$ServicesModelImpl instance) =>
    <String, dynamic>{
      'title': instance.title,
      'subtitle': instance.subtitle,
      'assetPath': instance.assetPath,
      'isNew': instance.isNew,
      'isPending': instance.isPending,
    };
