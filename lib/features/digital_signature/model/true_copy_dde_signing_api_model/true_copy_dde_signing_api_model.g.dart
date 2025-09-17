// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'true_copy_dde_signing_api_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TrueCopyDDESigningApiModelImpl _$$TrueCopyDDESigningApiModelImplFromJson(
        Map<String, dynamic> json) =>
    _$TrueCopyDDESigningApiModelImpl(
      ESignFlag: json['ESignFlag'] as String,
      EStampFlag: json['EStampFlag'] as String,
      IndividualOrCommercial: json['IndividualOrCommercial'] as String,
      State: json['State'] as String,
      FirstPartyName: json['FirstPartyName'] as String,
      SecondPartyName: json['SecondPartyName'] as String,
      StampDutyAmount: json['StampDutyAmount'],
      ConsiderationPrice: (json['ConsiderationPrice'] as num).toDouble(),
      DescriptionOfDocument: json['DescriptionOfDocument'] as String,
      StampDutyPaidBy: json['StampDutyPaidBy'] as String,
      ArticleCode: json['ArticleCode'] as String,
      FirstPartyPincode: json['FirstPartyPincode'] as String,
      SecondPartyPincode: json['SecondPartyPincode'] as String,
      FPOfficiallyValidDocumentType:
          json['FPOfficiallyValidDocumentType'] as String,
      FPOfficiallyValidDocumentIDValue:
          json['FPOfficiallyValidDocumentIDValue'] as String,
      SPOfficiallyValidDocumentType:
          json['SPOfficiallyValidDocumentType'] as String,
      SPOfficiallyValidDocumentIDValue:
          json['SPOfficiallyValidDocumentIDValue'] as String,
      EntityName: json['EntityName'] as String,
      EntityPANNumber: json['EntityPANNumber'] as String,
      EntityLegalConstitution: json['EntityLegalConstitution'] as String,
      DateOfIncorporation: json['DateOfIncorporation'] as String,
      EntityEmailId: json['EntityEmailId'] as String,
      EntityContactNo: json['EntityContactNo'] as String,
      RegisteredOfficeAddress: json['RegisteredOfficeAddress'] as String,
      RegisteredOfficeAddressPinCode:
          json['RegisteredOfficeAddressPinCode'] as String,
      CommunicationAddress: json['CommunicationAddress'] as String,
      CommunicationAddressPinCode:
          json['CommunicationAddressPinCode'] as String,
      DDESupportingDocuments: json['DDESupportingDocuments'] as String,
      ServiceCode: json['ServiceCode'] as String,
      UserCode: json['UserCode'] as String,
      TPUser: json['TPUser'] as String,
      Amount: json['Amount'],
      PurposeOfAffidavit: json['PurposeOfAffidavit'] as String,
      trueCopyTranNo: json['trueCopyTranNo'] as String,
    );

Map<String, dynamic> _$$TrueCopyDDESigningApiModelImplToJson(
        _$TrueCopyDDESigningApiModelImpl instance) =>
    <String, dynamic>{
      'ESignFlag': instance.ESignFlag,
      'EStampFlag': instance.EStampFlag,
      'IndividualOrCommercial': instance.IndividualOrCommercial,
      'State': instance.State,
      'FirstPartyName': instance.FirstPartyName,
      'SecondPartyName': instance.SecondPartyName,
      'StampDutyAmount': instance.StampDutyAmount,
      'ConsiderationPrice': instance.ConsiderationPrice,
      'DescriptionOfDocument': instance.DescriptionOfDocument,
      'StampDutyPaidBy': instance.StampDutyPaidBy,
      'ArticleCode': instance.ArticleCode,
      'FirstPartyPincode': instance.FirstPartyPincode,
      'SecondPartyPincode': instance.SecondPartyPincode,
      'FPOfficiallyValidDocumentType': instance.FPOfficiallyValidDocumentType,
      'FPOfficiallyValidDocumentIDValue':
          instance.FPOfficiallyValidDocumentIDValue,
      'SPOfficiallyValidDocumentType': instance.SPOfficiallyValidDocumentType,
      'SPOfficiallyValidDocumentIDValue':
          instance.SPOfficiallyValidDocumentIDValue,
      'EntityName': instance.EntityName,
      'EntityPANNumber': instance.EntityPANNumber,
      'EntityLegalConstitution': instance.EntityLegalConstitution,
      'DateOfIncorporation': instance.DateOfIncorporation,
      'EntityEmailId': instance.EntityEmailId,
      'EntityContactNo': instance.EntityContactNo,
      'RegisteredOfficeAddress': instance.RegisteredOfficeAddress,
      'RegisteredOfficeAddressPinCode': instance.RegisteredOfficeAddressPinCode,
      'CommunicationAddress': instance.CommunicationAddress,
      'CommunicationAddressPinCode': instance.CommunicationAddressPinCode,
      'DDESupportingDocuments': instance.DDESupportingDocuments,
      'ServiceCode': instance.ServiceCode,
      'UserCode': instance.UserCode,
      'TPUser': instance.TPUser,
      'Amount': instance.Amount,
      'PurposeOfAffidavit': instance.PurposeOfAffidavit,
      'trueCopyTranNo': instance.trueCopyTranNo,
    };
