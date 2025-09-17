// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dde_charges_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PaymentModelWrapperImpl _$$PaymentModelWrapperImplFromJson(
        Map<String, dynamic> json) =>
    _$PaymentModelWrapperImpl(
      paymentModel: DdeChargesModel.fromJson(
          json['paymentModel'] as Map<String, dynamic>),
      Status: json['Status'] as String,
      StatusMessage: json['StatusMessage'] as String?,
    );

Map<String, dynamic> _$$PaymentModelWrapperImplToJson(
        _$PaymentModelWrapperImpl instance) =>
    <String, dynamic>{
      'paymentModel': instance.paymentModel,
      'Status': instance.Status,
      'StatusMessage': instance.StatusMessage,
    };

_$DdeChargesModelImpl _$$DdeChargesModelImplFromJson(
        Map<String, dynamic> json) =>
    _$DdeChargesModelImpl(
      UniquePaymentRequestId: json['UniquePaymentRequestId'] as String,
      IsPaymentDone: json['IsPaymentDone'] as bool,
      AgencyCode: json['AgencyCode'] as String,
      Amount: (json['Amount'] as num).toDouble(),
      ApplicationNumber: json['ApplicationNumber'] as String,
      UserFirstName: json['UserFirstName'] as String?,
      UserEmail: json['UserEmail'] as String?,
      UserMobileNo: json['UserMobileNo'] as String?,
      paymentResponseModel: json['paymentResponseModel'],
    );

Map<String, dynamic> _$$DdeChargesModelImplToJson(
        _$DdeChargesModelImpl instance) =>
    <String, dynamic>{
      'UniquePaymentRequestId': instance.UniquePaymentRequestId,
      'IsPaymentDone': instance.IsPaymentDone,
      'AgencyCode': instance.AgencyCode,
      'Amount': instance.Amount,
      'ApplicationNumber': instance.ApplicationNumber,
      'UserFirstName': instance.UserFirstName,
      'UserEmail': instance.UserEmail,
      'UserMobileNo': instance.UserMobileNo,
      'paymentResponseModel': instance.paymentResponseModel,
    };
