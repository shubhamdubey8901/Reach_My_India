import 'package:freezed_annotation/freezed_annotation.dart';

part 'pdfmodel.freezed.dart';
part 'pdfmodel.g.dart';

@freezed
class PdfModel with _$PdfModel {
  const factory PdfModel({
    required String url,
    required String fileName,
  }) = _PdfModel;

  factory PdfModel.fromJson(Map<String, dynamic> json) => _$PdfModelFromJson(json);
}
