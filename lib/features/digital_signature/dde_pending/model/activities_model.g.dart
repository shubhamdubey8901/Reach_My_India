// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activities_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ActivitiesModelImpl _$$ActivitiesModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ActivitiesModelImpl(
      state: json['state'] as String,
      eStampFlag: json['e_stamp_flag'] as String,
      stampDutyAmount: (json['stamp_duty_amount'] as num).toInt(),
      considerationPrice: (json['consideration_price'] as num).toInt(),
      individualOrCommercial: json['individual_or_commercial'] as String,
    );

Map<String, dynamic> _$$ActivitiesModelImplToJson(
        _$ActivitiesModelImpl instance) =>
    <String, dynamic>{
      'state': instance.state,
      'e_stamp_flag': instance.eStampFlag,
      'stamp_duty_amount': instance.stampDutyAmount,
      'consideration_price': instance.considerationPrice,
      'individual_or_commercial': instance.individualOrCommercial,
    };
