import 'package:freezed_annotation/freezed_annotation.dart';

part 'statesModel.g.dart';
part 'statesModel.freezed.dart';

@Freezed()
class StatesModel with _$StatesModel {
  const factory StatesModel({
    required String StateName,
    required String StateCode,
    required String tranActive,
    required String reportActive,
  }) = _StatesModel;

  factory StatesModel.fromJson(Map<String, dynamic> json) =>
      _$StatesModelFromJson(json);
}
