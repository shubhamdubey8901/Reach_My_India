import 'package:freezed_annotation/freezed_annotation.dart';

part 'article_model.freezed.dart';
part 'article_model.g.dart';

@freezed
class Article with _$Article {
  factory Article({
    required String DigitalCode,
    required String ArticleNo,
    required String ArticleDescription,
    required String StampDutyCalcType,
    required double StampDutyCalcValue,
    required double StampDutyCalcMaxValue,
    required String StampDutyCalculationRequied,
  }) = _Article;

  factory Article.fromJson(Map<String, dynamic> json) => _$ArticleFromJson(json);
}

@freezed
class ApiResponseData with _$ApiResponseData {
  factory ApiResponseData({
    @JsonKey(name: 'ResponseData') required List<Article> articles,
    required int ResponseVal,
    required String Reason,
  }) = _ApiResponseData;

  factory ApiResponseData.fromJson(Map<String, dynamic> json) =>
      _$ApiResponseDataFromJson(json);
}