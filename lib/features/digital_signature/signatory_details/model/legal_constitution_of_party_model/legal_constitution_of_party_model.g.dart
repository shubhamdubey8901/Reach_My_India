// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'legal_constitution_of_party_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LegalConstutionOfPartyModelImpl _$$LegalConstutionOfPartyModelImplFromJson(
        Map<String, dynamic> json) =>
    _$LegalConstutionOfPartyModelImpl(
      Id: json['Id'] as String? ?? '',
      LegalConstName: json['LegalConstName'] as String? ?? '',
      LegalConstValue: json['LegalConstValue'] as String? ?? '',
      LegalConstType: json['LegalConstType'] as String? ?? '',
    );

Map<String, dynamic> _$$LegalConstutionOfPartyModelImplToJson(
        _$LegalConstutionOfPartyModelImpl instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'LegalConstName': instance.LegalConstName,
      'LegalConstValue': instance.LegalConstValue,
      'LegalConstType': instance.LegalConstType,
    };

_$LegalConstitutionOfPartyResponseeImpl
    _$$LegalConstitutionOfPartyResponseeImplFromJson(
            Map<String, dynamic> json) =>
        _$LegalConstitutionOfPartyResponseeImpl(
          responseData: (json['ResponseData'] as List<dynamic>)
              .map((e) => LegalConstutionOfPartyModel.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
          ResponseVal: (json['ResponseVal'] as num).toInt(),
          Reason: json['Reason'] as String,
        );

Map<String, dynamic> _$$LegalConstitutionOfPartyResponseeImplToJson(
        _$LegalConstitutionOfPartyResponseeImpl instance) =>
    <String, dynamic>{
      'ResponseData': instance.responseData,
      'ResponseVal': instance.ResponseVal,
      'Reason': instance.Reason,
    };
