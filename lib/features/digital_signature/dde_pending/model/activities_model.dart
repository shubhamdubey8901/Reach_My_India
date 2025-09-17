import 'package:freezed_annotation/freezed_annotation.dart';

part 'activities_model.freezed.dart';
part 'activities_model.g.dart';

@freezed
class ActivitiesModel with _$ActivitiesModel {
  const factory ActivitiesModel({
    required String state,
    @JsonKey(name: 'e_stamp_flag') required String eStampFlag,
    @JsonKey(name: 'stamp_duty_amount') required int stampDutyAmount,
    @JsonKey(name: 'consideration_price') required int considerationPrice,
    @JsonKey(name: 'individual_or_commercial') required String individualOrCommercial,
  }) = _ActivitiesModel;

  factory ActivitiesModel.fromJson(Map<String, dynamic> json) => _$ActivitiesModelFromJson(json);
}
