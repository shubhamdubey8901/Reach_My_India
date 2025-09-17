// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_method_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PaymentMethodsResponseImpl _$$PaymentMethodsResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$PaymentMethodsResponseImpl(
      ResponseData: PaymentMethodResponseData.fromJson(
          json['ResponseData'] as Map<String, dynamic>),
      ResponseVal: (json['ResponseVal'] as num).toInt(),
      Reason: json['Reason'] as String,
    );

Map<String, dynamic> _$$PaymentMethodsResponseImplToJson(
        _$PaymentMethodsResponseImpl instance) =>
    <String, dynamic>{
      'ResponseData': instance.ResponseData,
      'ResponseVal': instance.ResponseVal,
      'Reason': instance.Reason,
    };

_$PaymentMethodResponseDataImpl _$$PaymentMethodResponseDataImplFromJson(
        Map<String, dynamic> json) =>
    _$PaymentMethodResponseDataImpl(
      PaymodeCode: json['PaymodeCode'] as String,
      PaymodeDesc: json['PaymodeDesc'] as String,
      SubPaymodes: (json['SubPaymodes'] as List<dynamic>)
          .map((e) => SubPaymode.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$PaymentMethodResponseDataImplToJson(
        _$PaymentMethodResponseDataImpl instance) =>
    <String, dynamic>{
      'PaymodeCode': instance.PaymodeCode,
      'PaymodeDesc': instance.PaymodeDesc,
      'SubPaymodes': instance.SubPaymodes,
    };

_$SubPaymodeImpl _$$SubPaymodeImplFromJson(Map<String, dynamic> json) =>
    _$SubPaymodeImpl(
      SubPaymodeCode: json['SubPaymodeCode'] as String,
      SubPaymodeDesc: json['SubPaymodeDesc'] as String,
    );

Map<String, dynamic> _$$SubPaymodeImplToJson(_$SubPaymodeImpl instance) =>
    <String, dynamic>{
      'SubPaymodeCode': instance.SubPaymodeCode,
      'SubPaymodeDesc': instance.SubPaymodeDesc,
    };
