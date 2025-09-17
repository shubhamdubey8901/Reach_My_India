import 'package:freezed_annotation/freezed_annotation.dart';

part 'dde_uploaded_docs_model.freezed.dart';
part 'dde_uploaded_docs_model.g.dart';

@Freezed()
class DDEUploadedDocsModel with _$DDEUploadedDocsModel {
  const factory DDEUploadedDocsModel({
    String? UniqueId,
    String? ParticipantUniqueId,
    required String DocumentId,
    String? DocumentReferenceNo,
    String? DocumentDescription,
    required String DocumentPath,
    required String DocUploadedDate,
    required String SupDocCode,
    required bool ParticipantMapping,
  }) = _DDEUploadedDocsModel;

  factory DDEUploadedDocsModel.fromJson(Map<String, dynamic> json) =>
      _$DDEUploadedDocsModelFromJson(json);

}
