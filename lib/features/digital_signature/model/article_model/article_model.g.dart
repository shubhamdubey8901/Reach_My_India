// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'article_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ArticleImpl _$$ArticleImplFromJson(Map<String, dynamic> json) =>
    _$ArticleImpl(
      DigitalCode: json['DigitalCode'] as String,
      ArticleNo: json['ArticleNo'] as String,
      ArticleDescription: json['ArticleDescription'] as String,
      StampDutyCalcType: json['StampDutyCalcType'] as String,
      StampDutyCalcValue: (json['StampDutyCalcValue'] as num).toDouble(),
      StampDutyCalcMaxValue: (json['StampDutyCalcMaxValue'] as num).toDouble(),
      StampDutyCalculationRequied:
          json['StampDutyCalculationRequied'] as String,
    );

Map<String, dynamic> _$$ArticleImplToJson(_$ArticleImpl instance) =>
    <String, dynamic>{
      'DigitalCode': instance.DigitalCode,
      'ArticleNo': instance.ArticleNo,
      'ArticleDescription': instance.ArticleDescription,
      'StampDutyCalcType': instance.StampDutyCalcType,
      'StampDutyCalcValue': instance.StampDutyCalcValue,
      'StampDutyCalcMaxValue': instance.StampDutyCalcMaxValue,
      'StampDutyCalculationRequied': instance.StampDutyCalculationRequied,
    };

_$ApiResponseDataImpl _$$ApiResponseDataImplFromJson(
        Map<String, dynamic> json) =>
    _$ApiResponseDataImpl(
      articles: (json['ResponseData'] as List<dynamic>)
          .map((e) => Article.fromJson(e as Map<String, dynamic>))
          .toList(),
      ResponseVal: (json['ResponseVal'] as num).toInt(),
      Reason: json['Reason'] as String,
    );

Map<String, dynamic> _$$ApiResponseDataImplToJson(
        _$ApiResponseDataImpl instance) =>
    <String, dynamic>{
      'ResponseData': instance.articles,
      'ResponseVal': instance.ResponseVal,
      'Reason': instance.Reason,
    };
