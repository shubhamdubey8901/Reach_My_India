import 'package:freezed_annotation/freezed_annotation.dart';

part 'party_types_model.freezed.dart';
part 'party_types_model.g.dart';

@freezed
class PartyTypesModel with _$PartyTypesModel {
  const factory PartyTypesModel({
    @Default('') String Id,
    @Default('') String PartyName,
    @Default('') String PartyValue,
    @Default('') String PartyType,
  }) = _PartyTypesModel;

  factory PartyTypesModel.fromJson(Map<String, dynamic> json) =>
      _$PartyTypesModelFromJson(json);
}



@freezed
class PartyDetailsResponseData with _$PartyDetailsResponseData {
  factory PartyDetailsResponseData({
    @JsonKey(name: 'ResponseData') required List<PartyTypesModel> partyTypes,
    required int ResponseVal,
    required String Reason,
  }) = _PartyDetailsResponseData;

  factory PartyDetailsResponseData.fromJson(Map<String, dynamic> json) =>
      _$PartyDetailsResponseDataFromJson(json);
}
