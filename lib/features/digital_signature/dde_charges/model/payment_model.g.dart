// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PaymentModelImpl _$$PaymentModelImplFromJson(Map<String, dynamic> json) =>
    _$PaymentModelImpl(
      ResponseData: PaymentDetailModel.fromJson(
          json['ResponseData'] as Map<String, dynamic>),
      ResponseVal: (json['ResponseVal'] as num).toInt(),
      Reason: json['Reason'] as String,
    );

Map<String, dynamic> _$$PaymentModelImplToJson(_$PaymentModelImpl instance) =>
    <String, dynamic>{
      'ResponseData': instance.ResponseData,
      'ResponseVal': instance.ResponseVal,
      'Reason': instance.Reason,
    };

_$PaymentDetailModelImpl _$$PaymentDetailModelImplFromJson(
        Map<String, dynamic> json) =>
    _$PaymentDetailModelImpl(
      DeptCharge: (json['DeptCharge'] as num).toDouble(),
      DeptChargeGST: (json['DeptChargeGST'] as num).toDouble(),
      ESTampCertificateCharge:
          (json['ESTampCertificateCharge'] as num).toDouble(),
      SignatoryBaseCharge: (json['SignatoryBaseCharge'] as num).toDouble(),
      TotalSignatoryCharge: (json['TotalSignatoryCharge'] as num).toDouble(),
      SignatoryChargeGST: (json['SignatoryChargeGST'] as num).toDouble(),
      CESSPerc: (json['CESSPerc'] as num).toDouble(),
      CESSCharge: (json['CESSCharge'] as num).toDouble(),
      CESSChargeGST: (json['CESSChargeGST'] as num).toDouble(),
      StampDutyAmount: (json['StampDutyAmount'] as num).toDouble(),
      CMSCharge: (json['CMSCharge'] as num).toDouble(),
      TotalDepartmentCharge: (json['TotalDepartmentCharge'] as num).toDouble(),
      TotalAmount: (json['TotalAmount'] as num).toDouble(),
      GSTPercentage: (json['GSTPercentage'] as num).toDouble(),
    );

Map<String, dynamic> _$$PaymentDetailModelImplToJson(
        _$PaymentDetailModelImpl instance) =>
    <String, dynamic>{
      'DeptCharge': instance.DeptCharge,
      'DeptChargeGST': instance.DeptChargeGST,
      'ESTampCertificateCharge': instance.ESTampCertificateCharge,
      'SignatoryBaseCharge': instance.SignatoryBaseCharge,
      'TotalSignatoryCharge': instance.TotalSignatoryCharge,
      'SignatoryChargeGST': instance.SignatoryChargeGST,
      'CESSPerc': instance.CESSPerc,
      'CESSCharge': instance.CESSCharge,
      'CESSChargeGST': instance.CESSChargeGST,
      'StampDutyAmount': instance.StampDutyAmount,
      'CMSCharge': instance.CMSCharge,
      'TotalDepartmentCharge': instance.TotalDepartmentCharge,
      'TotalAmount': instance.TotalAmount,
      'GSTPercentage': instance.GSTPercentage,
    };
