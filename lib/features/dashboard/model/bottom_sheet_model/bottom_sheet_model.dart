import 'package:freezed_annotation/freezed_annotation.dart';

part 'bottom_sheet_model.freezed.dart';
part 'bottom_sheet_model.g.dart';

@freezed
class BottomSheetModel with _$BottomSheetModel{
  factory BottomSheetModel({
    required String assetPath,
    required String title,
    required String subTitle,
}) = _BottomSheetModel;
  factory BottomSheetModel.fromJson(Map<String, dynamic> json) => _$BottomSheetModelFromJson(json);
}