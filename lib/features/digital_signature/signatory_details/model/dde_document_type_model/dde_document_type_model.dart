import 'package:freezed_annotation/freezed_annotation.dart';

part 'dde_document_type_model.freezed.dart';
part 'dde_document_type_model.g.dart';

@freezed
class DocumentResponse with _$DocumentResponse {
  const factory DocumentResponse({
    required List<DdeDocumentTypeModel> ResponseData,
    required int ResponseVal,
    String? Reason,
  }) = _DocumentResponse;

  factory DocumentResponse.fromJson(Map<String, dynamic> json) =>
      _$DocumentResponseFromJson(json);
}

@freezed
class DdeDocumentTypeModel with _$DdeDocumentTypeModel {
  const factory DdeDocumentTypeModel({
    required String Id,
    required String DocumentName,
    required String DocumentValue,
  }) = _DdeDocumentTypeModel;

  factory DdeDocumentTypeModel.fromJson(Map<String, dynamic> json) =>
      _$DdeDocumentTypeModelFromJson(json);
}