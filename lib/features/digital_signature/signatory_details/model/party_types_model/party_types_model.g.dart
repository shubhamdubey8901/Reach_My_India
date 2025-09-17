// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'party_types_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PartyTypesModelImpl _$$PartyTypesModelImplFromJson(
        Map<String, dynamic> json) =>
    _$PartyTypesModelImpl(
      Id: json['Id'] as String? ?? '',
      PartyName: json['PartyName'] as String? ?? '',
      PartyValue: json['PartyValue'] as String? ?? '',
      PartyType: json['PartyType'] as String? ?? '',
    );

Map<String, dynamic> _$$PartyTypesModelImplToJson(
        _$PartyTypesModelImpl instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'PartyName': instance.PartyName,
      'PartyValue': instance.PartyValue,
      'PartyType': instance.PartyType,
    };

_$PartyDetailsResponseDataImpl _$$PartyDetailsResponseDataImplFromJson(
        Map<String, dynamic> json) =>
    _$PartyDetailsResponseDataImpl(
      partyTypes: (json['ResponseData'] as List<dynamic>)
          .map((e) => PartyTypesModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      ResponseVal: (json['ResponseVal'] as num).toInt(),
      Reason: json['Reason'] as String,
    );

Map<String, dynamic> _$$PartyDetailsResponseDataImplToJson(
        _$PartyDetailsResponseDataImpl instance) =>
    <String, dynamic>{
      'ResponseData': instance.partyTypes,
      'ResponseVal': instance.ResponseVal,
      'Reason': instance.Reason,
    };
