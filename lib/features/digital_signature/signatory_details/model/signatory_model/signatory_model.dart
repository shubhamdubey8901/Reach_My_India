import 'package:freezed_annotation/freezed_annotation.dart';

part 'signatory_model.freezed.dart';
part 'signatory_model.g.dart';

@freezed
class SignatoryModel with _$SignatoryModel {
  const factory SignatoryModel({
    @Default('') String ParticipantID,
    @Default('') String PartyName,
    @Default('') String RelationshipWithParty,
    @Default('') String PartyPrimaryEmailId,
    @Default('') String PartyPrimaryMobileNo,
    @Default('') String OfficialValidDocType,
    @Default('') String OfficialValidDocTypeName,
    @Default('') String OfficialValidDocIDValue,
    @Default('') String PartyPermAddress,
    @Default('') String PartyPermPincode,
    @Default('') String SignatoryDOB,
    @Default('') String PartyLegalConstitution,
    @Default('') String PartyType,
    @Default('') String PartyCIN,
    @Default('') String SignatoryGender,
    @Default('') String CKYC,
    @Default('') String DDEUniqueId,
    @Default('') String ParticipantUniqueID,
    @Default('') String SignatoryType,

  }) = _SignatoryModel;

  factory SignatoryModel.fromJson(Map<String, dynamic> json) => _$SignatoryModelFromJson(json);
}

@freezed
class SignatoryApiResponseData with _$SignatoryApiResponseData {
  factory SignatoryApiResponseData({
    @JsonKey(name: 'ResponseData') required List<SignatoryModel> signatories,
    required int ResponseVal,
    required String Reason,
  }) = _SignatoryApiResponseData;

  factory SignatoryApiResponseData.fromJson(Map<String, dynamic> json) =>
      _$SignatoryApiResponseDataFromJson(json);
}
