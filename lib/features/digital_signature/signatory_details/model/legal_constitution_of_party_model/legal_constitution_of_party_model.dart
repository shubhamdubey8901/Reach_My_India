import 'package:freezed_annotation/freezed_annotation.dart';

part 'legal_constitution_of_party_model.freezed.dart';
part 'legal_constitution_of_party_model.g.dart';

@freezed
class LegalConstutionOfPartyModel with _$LegalConstutionOfPartyModel {
  const factory LegalConstutionOfPartyModel({
    @Default('') String Id,
    @Default('') String LegalConstName,
    @Default('') String LegalConstValue,
    @Default('') String LegalConstType,
  }) = _LegalConstutionOfPartyModel;

  factory LegalConstutionOfPartyModel.fromJson(Map<String, dynamic> json) =>
      _$LegalConstutionOfPartyModelFromJson(json);
}

@freezed
class LegalConstitutionOfPartyResponse with _$LegalConstitutionOfPartyResponse {
  const factory LegalConstitutionOfPartyResponse({
    @JsonKey(name: 'ResponseData') required List<LegalConstutionOfPartyModel> responseData,
    required int ResponseVal,
    required String Reason,
  }) = _LegalConstitutionOfPartyResponsee;

  factory LegalConstitutionOfPartyResponse.fromJson(Map<String, dynamic> json) =>
      _$LegalConstitutionOfPartyResponseFromJson(json);
}
