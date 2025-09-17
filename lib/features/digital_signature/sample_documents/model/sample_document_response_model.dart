import 'package:freezed_annotation/freezed_annotation.dart';

part 'sample_document_response_model.freezed.dart';
part 'sample_document_response_model.g.dart';

@freezed
class SampleDocumentResponseModel with _$SampleDocumentResponseModel {
  const factory SampleDocumentResponseModel({
    required List<DocumentData> ResponseData,
    required int ResponseVal,
    required String Reason,
  }) = _SampleDocumentResponseModel;

  factory SampleDocumentResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SampleDocumentResponseModelFromJson(json);
}

@freezed
class DocumentData with _$DocumentData {
  const factory DocumentData({
    required String Id,
    required String DocumentName,
    required String DocumentPath,
  }) = _DocumentData;

  factory DocumentData.fromJson(Map<String, dynamic> json) =>
      _$DocumentDataFromJson(json);
}