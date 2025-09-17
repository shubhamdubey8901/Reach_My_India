import 'package:freezed_annotation/freezed_annotation.dart';

part 'quick_actions_model.freezed.dart';
part 'quick_actions_model.g.dart';

@freezed
class QuickActionsModel with _$QuickActionsModel{
  factory QuickActionsModel({
    required String title,
    required String subtitle,
    required String assetPath,
}) = _QuickActionsModel ;

  factory QuickActionsModel.fromJson(Map<String, dynamic> json) => _$QuickActionsModelFromJson(json);
}