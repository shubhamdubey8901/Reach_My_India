import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:reachmyindia_repo/features/digital_signature/document_details/model/fetch_states/statesModel.dart';

part 'fetchStateApiResponse.g.dart';
part 'fetchStateApiResponse.freezed.dart';

@Freezed()
class FetchStateApiResponseModel with _$FetchStateApiResponseModel {
  const factory FetchStateApiResponseModel({
    required List<StatesModel> ResponseData,
    required int ResponseVal,
    required String Reason,
  }) = _FetchStateApiResponseModel;

  factory FetchStateApiResponseModel.fromJson(Map<String, dynamic> json) =>
      _$FetchStateApiResponseModelFromJson(json);
}
