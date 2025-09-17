// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pg_charges_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PgResponseModelImpl _$$PgResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$PgResponseModelImpl(
      ResponseData:
          PgResponseData.fromJson(json['ResponseData'] as Map<String, dynamic>),
      ResponseVal: (json['ResponseVal'] as num).toInt(),
      Reason: json['Reason'] as String,
    );

Map<String, dynamic> _$$PgResponseModelImplToJson(
        _$PgResponseModelImpl instance) =>
    <String, dynamic>{
      'ResponseData': instance.ResponseData,
      'ResponseVal': instance.ResponseVal,
      'Reason': instance.Reason,
    };

_$PgResponseDataImpl _$$PgResponseDataImplFromJson(Map<String, dynamic> json) =>
    _$PgResponseDataImpl(
      PaymentUrl: json['PaymentUrl'] as String?,
      RequestType: json['RequestType'] as String,
      ClientCode: json['ClientCode'] as String,
      ClientUserId: json['ClientUserId'] as String,
      ClientPassword: json['ClientPassword'] as String,
      Version: json['Version'] as String,
      StateCode: json['StateCode'] as String,
      UserCode: json['UserCode'] as String,
      UserId: (json['UserId'] as num).toInt(),
      UniquePaymentRequestId: json['UniquePaymentRequestId'] as String,
      TransactionDateTime: json['TransactionDateTime'] as String,
      TransactionDate: json['TransactionDate'] as String,
      CustomerName: json['CustomerName'] as String,
      CustomerMobile: json['CustomerMobile'] as String,
      CustomerEmail: json['CustomerEmail'] as String,
      UniPaymentApplications: (json['UniPaymentApplications'] as List<dynamic>)
          .map((e) => UniPaymentApplication.fromJson(e as Map<String, dynamic>))
          .toList(),
      ReturnURL: json['ReturnURL'] as String,
      RequestTypeDescription: json['RequestTypeDescription'] as String,
      PayamentCharges: PaymentCharges.fromJson(
          json['PayamentCharges'] as Map<String, dynamic>),
      AgencySecretKey: json['AgencySecretKey'] as String,
    );

Map<String, dynamic> _$$PgResponseDataImplToJson(
        _$PgResponseDataImpl instance) =>
    <String, dynamic>{
      'PaymentUrl': instance.PaymentUrl,
      'RequestType': instance.RequestType,
      'ClientCode': instance.ClientCode,
      'ClientUserId': instance.ClientUserId,
      'ClientPassword': instance.ClientPassword,
      'Version': instance.Version,
      'StateCode': instance.StateCode,
      'UserCode': instance.UserCode,
      'UserId': instance.UserId,
      'UniquePaymentRequestId': instance.UniquePaymentRequestId,
      'TransactionDateTime': instance.TransactionDateTime,
      'TransactionDate': instance.TransactionDate,
      'CustomerName': instance.CustomerName,
      'CustomerMobile': instance.CustomerMobile,
      'CustomerEmail': instance.CustomerEmail,
      'UniPaymentApplications': instance.UniPaymentApplications,
      'ReturnURL': instance.ReturnURL,
      'RequestTypeDescription': instance.RequestTypeDescription,
      'PayamentCharges': instance.PayamentCharges,
      'AgencySecretKey': instance.AgencySecretKey,
    };

_$UniPaymentApplicationImpl _$$UniPaymentApplicationImplFromJson(
        Map<String, dynamic> json) =>
    _$UniPaymentApplicationImpl(
      ApplicationNumber: json['ApplicationNumber'] as String,
      DeptCode: json['DeptCode'] as String,
      DeptName: json['DeptName'] as String,
      ServiceCode: json['ServiceCode'] as String,
      ServiceName: json['ServiceName'] as String,
      CustomerName: json['CustomerName'] as String,
      CustomerMobile: json['CustomerMobile'] as String,
      SubDeptCode: json['SubDeptCode'] as String,
      SubDeptName: json['SubDeptName'] as String,
      SubServiceCode: json['SubServiceCode'] as String,
      SubServiceName: json['SubServiceName'] as String,
      Amount: (json['Amount'] as num).toDouble(),
      UserCharge: (json['UserCharge'] as num).toDouble(),
      DepartmentCharge: (json['DepartmentCharge'] as num).toDouble(),
      PaymentSettingsModelRequest: PaymentSettingModelRequest.fromJson(
          json['PaymentSettingsModelRequest'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$UniPaymentApplicationImplToJson(
        _$UniPaymentApplicationImpl instance) =>
    <String, dynamic>{
      'ApplicationNumber': instance.ApplicationNumber,
      'DeptCode': instance.DeptCode,
      'DeptName': instance.DeptName,
      'ServiceCode': instance.ServiceCode,
      'ServiceName': instance.ServiceName,
      'CustomerName': instance.CustomerName,
      'CustomerMobile': instance.CustomerMobile,
      'SubDeptCode': instance.SubDeptCode,
      'SubDeptName': instance.SubDeptName,
      'SubServiceCode': instance.SubServiceCode,
      'SubServiceName': instance.SubServiceName,
      'Amount': instance.Amount,
      'UserCharge': instance.UserCharge,
      'DepartmentCharge': instance.DepartmentCharge,
      'PaymentSettingsModelRequest': instance.PaymentSettingsModelRequest,
    };

_$PaymentSettingModelRequestImpl _$$PaymentSettingModelRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$PaymentSettingModelRequestImpl(
      GSTInclusiveExclusive: json['GSTInclusiveExclusive'] as String,
      TransactionAmount: (json['TransactionAmount'] as num).toDouble(),
      UserCharge: (json['UserCharge'] as num).toDouble(),
      DepartmentCharge: (json['DepartmentCharge'] as num).toDouble(),
      FacilitationCharge: (json['FacilitationCharge'] as num).toDouble(),
      DeptShareCalculated: (json['DeptShareCalculated'] as num).toDouble(),
      CMSShareCalculated: (json['CMSShareCalculated'] as num).toDouble(),
      EDCSShareCalculated: (json['EDCSShareCalculated'] as num).toDouble(),
      FranchiseeShareCalculated:
          (json['FranchiseeShareCalculated'] as num).toDouble(),
      FDeptShareCalculated: (json['FDeptShareCalculated'] as num).toDouble(),
      FCMSShareCalculated: (json['FCMSShareCalculated'] as num).toDouble(),
      FEDCSShareCalculated: (json['FEDCSShareCalculated'] as num).toDouble(),
      FFranchiseeShareCalculated:
          (json['FFranchiseeShareCalculated'] as num).toDouble(),
      TotalDeptShareCalculated:
          (json['TotalDeptShareCalculated'] as num).toDouble(),
      TotalCMSShareCalculated:
          (json['TotalCMSShareCalculated'] as num).toDouble(),
      TotalEDCSShareCalculated:
          (json['TotalEDCSShareCalculated'] as num).toDouble(),
      TotalFranchiseeShareCalculated:
          (json['TotalFranchiseeShareCalculated'] as num).toDouble(),
      TotalGSTCalculated: (json['TotalGSTCalculated'] as num).toDouble(),
      GSTCalculated: (json['GSTCalculated'] as num).toDouble(),
      FGSTCalculated: (json['FGSTCalculated'] as num).toDouble(),
      AmountToBePaid: (json['AmountToBePaid'] as num).toDouble(),
      WalletToBeDeducted: (json['WalletToBeDeducted'] as num).toDouble(),
      FranchiseeShareToBeAdded:
          (json['FranchiseeShareToBeAdded'] as num).toDouble(),
      TDSCalculated: (json['TDSCalculated'] as num).toDouble(),
      PGCharge: (json['PGCharge'] as num).toDouble(),
      PGCMSCost: (json['PGCMSCost'] as num).toDouble(),
      PGPGCost: (json['PGPGCost'] as num).toDouble(),
      ShareOnFly: json['ShareOnFly'] as String,
    );

Map<String, dynamic> _$$PaymentSettingModelRequestImplToJson(
        _$PaymentSettingModelRequestImpl instance) =>
    <String, dynamic>{
      'GSTInclusiveExclusive': instance.GSTInclusiveExclusive,
      'TransactionAmount': instance.TransactionAmount,
      'UserCharge': instance.UserCharge,
      'DepartmentCharge': instance.DepartmentCharge,
      'FacilitationCharge': instance.FacilitationCharge,
      'DeptShareCalculated': instance.DeptShareCalculated,
      'CMSShareCalculated': instance.CMSShareCalculated,
      'EDCSShareCalculated': instance.EDCSShareCalculated,
      'FranchiseeShareCalculated': instance.FranchiseeShareCalculated,
      'FDeptShareCalculated': instance.FDeptShareCalculated,
      'FCMSShareCalculated': instance.FCMSShareCalculated,
      'FEDCSShareCalculated': instance.FEDCSShareCalculated,
      'FFranchiseeShareCalculated': instance.FFranchiseeShareCalculated,
      'TotalDeptShareCalculated': instance.TotalDeptShareCalculated,
      'TotalCMSShareCalculated': instance.TotalCMSShareCalculated,
      'TotalEDCSShareCalculated': instance.TotalEDCSShareCalculated,
      'TotalFranchiseeShareCalculated': instance.TotalFranchiseeShareCalculated,
      'TotalGSTCalculated': instance.TotalGSTCalculated,
      'GSTCalculated': instance.GSTCalculated,
      'FGSTCalculated': instance.FGSTCalculated,
      'AmountToBePaid': instance.AmountToBePaid,
      'WalletToBeDeducted': instance.WalletToBeDeducted,
      'FranchiseeShareToBeAdded': instance.FranchiseeShareToBeAdded,
      'TDSCalculated': instance.TDSCalculated,
      'PGCharge': instance.PGCharge,
      'PGCMSCost': instance.PGCMSCost,
      'PGPGCost': instance.PGPGCost,
      'ShareOnFly': instance.ShareOnFly,
    };

_$PaymentChargesImpl _$$PaymentChargesImplFromJson(Map<String, dynamic> json) =>
    _$PaymentChargesImpl(
      TotalTransactionAmount:
          (json['TotalTransactionAmount'] as num).toDouble(),
      TotalFacilitationCharge:
          (json['TotalFacilitationCharge'] as num).toDouble(),
      TotalPGCharge: (json['TotalPGCharge'] as num).toDouble(),
      TotalAmountToPay: (json['TotalAmountToPay'] as num).toDouble(),
      TotalAmountToPayAfterRoundOff:
          (json['TotalAmountToPayAfterRoundOff'] as num).toDouble(),
      RoundOffAmount: (json['RoundOffAmount'] as num).toDouble(),
      SelectedPaymode: json['SelectedPaymode'] as String,
      SelectedPaymodeDesc: json['SelectedPaymodeDesc'] as String,
      PGChargeInclusiveExclusive: json['PGChargeInclusiveExclusive'] as String,
    );

Map<String, dynamic> _$$PaymentChargesImplToJson(
        _$PaymentChargesImpl instance) =>
    <String, dynamic>{
      'TotalTransactionAmount': instance.TotalTransactionAmount,
      'TotalFacilitationCharge': instance.TotalFacilitationCharge,
      'TotalPGCharge': instance.TotalPGCharge,
      'TotalAmountToPay': instance.TotalAmountToPay,
      'TotalAmountToPayAfterRoundOff': instance.TotalAmountToPayAfterRoundOff,
      'RoundOffAmount': instance.RoundOffAmount,
      'SelectedPaymode': instance.SelectedPaymode,
      'SelectedPaymodeDesc': instance.SelectedPaymodeDesc,
      'PGChargeInclusiveExclusive': instance.PGChargeInclusiveExclusive,
    };
