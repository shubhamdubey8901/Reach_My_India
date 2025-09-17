// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signatory_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SignatoryModelImpl _$$SignatoryModelImplFromJson(Map<String, dynamic> json) =>
    _$SignatoryModelImpl(
      ParticipantID: json['ParticipantID'] as String? ?? '',
      PartyName: json['PartyName'] as String? ?? '',
      RelationshipWithParty: json['RelationshipWithParty'] as String? ?? '',
      PartyPrimaryEmailId: json['PartyPrimaryEmailId'] as String? ?? '',
      PartyPrimaryMobileNo: json['PartyPrimaryMobileNo'] as String? ?? '',
      OfficialValidDocType: json['OfficialValidDocType'] as String? ?? '',
      OfficialValidDocTypeName:
          json['OfficialValidDocTypeName'] as String? ?? '',
      OfficialValidDocIDValue: json['OfficialValidDocIDValue'] as String? ?? '',
      PartyPermAddress: json['PartyPermAddress'] as String? ?? '',
      PartyPermPincode: json['PartyPermPincode'] as String? ?? '',
      SignatoryDOB: json['SignatoryDOB'] as String? ?? '',
      PartyLegalConstitution: json['PartyLegalConstitution'] as String? ?? '',
      PartyType: json['PartyType'] as String? ?? '',
      PartyCIN: json['PartyCIN'] as String? ?? '',
      SignatoryGender: json['SignatoryGender'] as String? ?? '',
      CKYC: json['CKYC'] as String? ?? '',
      DDEUniqueId: json['DDEUniqueId'] as String? ?? '',
      ParticipantUniqueID: json['ParticipantUniqueID'] as String? ?? '',
      SignatoryType: json['SignatoryType'] as String? ?? '',
    );

Map<String, dynamic> _$$SignatoryModelImplToJson(
        _$SignatoryModelImpl instance) =>
    <String, dynamic>{
      'ParticipantID': instance.ParticipantID,
      'PartyName': instance.PartyName,
      'RelationshipWithParty': instance.RelationshipWithParty,
      'PartyPrimaryEmailId': instance.PartyPrimaryEmailId,
      'PartyPrimaryMobileNo': instance.PartyPrimaryMobileNo,
      'OfficialValidDocType': instance.OfficialValidDocType,
      'OfficialValidDocTypeName': instance.OfficialValidDocTypeName,
      'OfficialValidDocIDValue': instance.OfficialValidDocIDValue,
      'PartyPermAddress': instance.PartyPermAddress,
      'PartyPermPincode': instance.PartyPermPincode,
      'SignatoryDOB': instance.SignatoryDOB,
      'PartyLegalConstitution': instance.PartyLegalConstitution,
      'PartyType': instance.PartyType,
      'PartyCIN': instance.PartyCIN,
      'SignatoryGender': instance.SignatoryGender,
      'CKYC': instance.CKYC,
      'DDEUniqueId': instance.DDEUniqueId,
      'ParticipantUniqueID': instance.ParticipantUniqueID,
      'SignatoryType': instance.SignatoryType,
    };

_$SignatoryApiResponseDataImpl _$$SignatoryApiResponseDataImplFromJson(
        Map<String, dynamic> json) =>
    _$SignatoryApiResponseDataImpl(
      signatories: (json['ResponseData'] as List<dynamic>)
          .map((e) => SignatoryModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      ResponseVal: (json['ResponseVal'] as num).toInt(),
      Reason: json['Reason'] as String,
    );

Map<String, dynamic> _$$SignatoryApiResponseDataImplToJson(
        _$SignatoryApiResponseDataImpl instance) =>
    <String, dynamic>{
      'ResponseData': instance.signatories,
      'ResponseVal': instance.ResponseVal,
      'Reason': instance.Reason,
    };
