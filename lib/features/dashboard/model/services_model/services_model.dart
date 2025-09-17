import 'package:freezed_annotation/freezed_annotation.dart';

part 'services_model.g.dart';
part 'services_model.freezed.dart';

@freezed
class ServicesModel with _$ServicesModel {
  factory ServicesModel({
    required String title,
    required String subtitle,
    required String assetPath,
    required bool isNew,
    required bool isPending
  }) = _ServicesModel ;

  factory ServicesModel.fromJson(Map<String, dynamic> json) => _$ServicesModelFromJson(json);
}