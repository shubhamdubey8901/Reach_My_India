import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:reachmyindia_repo/features/digital_signature/document_details/model/DDEUploadDocsModel/dde_uploaded_docs_model.dart';

part 'dde_uploaded_docs_api_response.g.dart';
part 'dde_uploaded_docs_api_response.freezed.dart';

@Freezed()
class DDEUploadedDocsApiResponseModel with _$DDEUploadedDocsApiResponseModel {
  const factory DDEUploadedDocsApiResponseModel({
    required List<DDEUploadedDocsModel> ResponseData,
    required int ResponseVal,
    required String Reason,
  }) = _DDEUploadedDocsApiResponseModel;


  factory DDEUploadedDocsApiResponseModel.fromJson(Map<String, dynamic> json) =>
      _$DDEUploadedDocsApiResponseModelFromJson(json);

}
