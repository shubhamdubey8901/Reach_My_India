// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payu_success_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PayuSuccessResponseModelImpl _$$PayuSuccessResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$PayuSuccessResponseModelImpl(
      RMITranNo: json['RMITranNo'] as String,
      PaymentType: json['PaymentType'] as String,
      Amount: (json['Amount'] as num).toDouble(),
      PaymentMode: json['PaymentMode'] as String,
      TranDateTime: json['TranDateTime'] as String,
      BankReferenceNo: json['BankReferenceNo'] as String?,
      PaymentStatus: json['PaymentStatus'] as String?,
      ErrorCode: json['ErrorCode'] as String?,
      ErrorMessage: json['ErrorMessage'] as String?,
    );

Map<String, dynamic> _$$PayuSuccessResponseModelImplToJson(
        _$PayuSuccessResponseModelImpl instance) =>
    <String, dynamic>{
      'RMITranNo': instance.RMITranNo,
      'PaymentType': instance.PaymentType,
      'Amount': instance.Amount,
      'PaymentMode': instance.PaymentMode,
      'TranDateTime': instance.TranDateTime,
      'BankReferenceNo': instance.BankReferenceNo,
      'PaymentStatus': instance.PaymentStatus,
      'ErrorCode': instance.ErrorCode,
      'ErrorMessage': instance.ErrorMessage,
    };
