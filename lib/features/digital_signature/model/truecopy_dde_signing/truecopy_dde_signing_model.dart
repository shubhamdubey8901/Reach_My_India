import 'package:freezed_annotation/freezed_annotation.dart';

part 'truecopy_dde_signing_model.freezed.dart';
part 'truecopy_dde_signing_model.g.dart';

@freezed
class TrueCopyDDESigningModel with _$TrueCopyDDESigningModel {
  const factory TrueCopyDDESigningModel({
    @Default('') String ESignFlag,
    @Default('') String EStampFlag,
    @Default('') String IndividualOrCommercial,
    @Default('') String State,
    @Default('') String FirstPartyName ,
    @Default('') String SecondPartyName,
    @Default('') String StampDutyAmount,
    @Default('') String ConsiderationPrice,
    @Default('') String DescriptionOfDocument,
    @Default('') String StampDutyPaidBy,
    @Default('') String ArticleCode,
    @Default('') String FirstPartyPincode,
    @Default('') String SecondPartyPincode,
    @Default('') String FPOfficiallyValidDocumentType,
    @Default('') String FPOfficiallyValidDocumentIDValue,
    @Default('') String SPOfficiallyValidDocumentType,
    @Default('') String SPOfficiallyValidDocumentIDValue,
    @Default('') String EntityName,
    @Default('') String EntityPANNumber,
    @Default('') String EntityLegalConstitution,
    @Default('') String DateOfIncorporation,
    @Default('') String EntityEmailId,
    @Default('') String EntityContactNo,
    @Default('') String RegisteredOfficeAddress,
    @Default('') String RegisteredOfficeAddressPinCode,
    @Default('') String CommunicationAddress,
    @Default('') String CommunicationAddressPinCode,
    @Default('') String ServiceCode,
    @Default('') String UserCode,
    @Default('') String TPUser,
    @Default('') String PartyName,
    @Default('') String RelationshipWithParty,
    @Default('') String PartyPrimaryEmailId,
    @Default('') String PartyPrimaryMobileNo,
    @Default('') String OfficialValidDocType,
    @Default('') String OfficialValidDocIDValue,
    @Default('') String PartyPermAddress,
    @Default('') String PartyPermPincode,
    @Default('') String SignatoryDOB,
    @Default('') String PartyLegalConstitution,
    @Default('') String PartyType,
    @Default('') String PartyCIN,
    @Default('') String SignatoryGender,
    @Default('') String CKYC,
    @Default('') String SignatoryType,
    @Default('') String Amount,
    @Default('') String PurposeOfAffidavit,
    @Default('') String trueCopyTranNo,
  }) = _TrueCopyDDESigningModel;

  factory TrueCopyDDESigningModel.fromJson(Map<String, dynamic> json) => _$TrueCopyDDESigningModelFromJson(json);
}
