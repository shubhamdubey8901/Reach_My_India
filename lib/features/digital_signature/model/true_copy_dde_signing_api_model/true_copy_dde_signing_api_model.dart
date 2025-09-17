import 'package:freezed_annotation/freezed_annotation.dart';

part 'true_copy_dde_signing_api_model.g.dart';
part 'true_copy_dde_signing_api_model.freezed.dart';

@freezed
class TrueCopyDDESigningApiModel with _$TrueCopyDDESigningApiModel {
  const factory TrueCopyDDESigningApiModel({
    required String ESignFlag,
    required String EStampFlag,
    required String IndividualOrCommercial,
    required String State,
    required String FirstPartyName,
    required String SecondPartyName,
    required dynamic StampDutyAmount,
    required double ConsiderationPrice,
    required String DescriptionOfDocument,
    required String StampDutyPaidBy,
    required String ArticleCode,
    required String FirstPartyPincode,
    required String SecondPartyPincode,
    required String FPOfficiallyValidDocumentType,
    required String FPOfficiallyValidDocumentIDValue,
    required String SPOfficiallyValidDocumentType,
    required String SPOfficiallyValidDocumentIDValue,
    required String EntityName,
    required String EntityPANNumber,
    required String EntityLegalConstitution,
    required String DateOfIncorporation,
    required String EntityEmailId,
    required String EntityContactNo,
    required String RegisteredOfficeAddress,
    required String RegisteredOfficeAddressPinCode,
    required String CommunicationAddress,
    required String CommunicationAddressPinCode,
    required String DDESupportingDocuments,
    required String ServiceCode,
    required String UserCode,
    required String TPUser,
    required dynamic Amount,
    required String PurposeOfAffidavit,
    required String trueCopyTranNo,
  }) = _TrueCopyDDESigningApiModel;

  factory TrueCopyDDESigningApiModel.fromJson(Map<String, dynamic> json) => _$TrueCopyDDESigningApiModelFromJson(json);
}

