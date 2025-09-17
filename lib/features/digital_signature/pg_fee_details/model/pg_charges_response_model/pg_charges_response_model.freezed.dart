// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pg_charges_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PgResponseModel _$PgResponseModelFromJson(Map<String, dynamic> json) {
  return _PgResponseModel.fromJson(json);
}

/// @nodoc
mixin _$PgResponseModel {
  PgResponseData get ResponseData => throw _privateConstructorUsedError;
  int get ResponseVal => throw _privateConstructorUsedError;
  String get Reason => throw _privateConstructorUsedError;

  /// Serializes this PgResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PgResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PgResponseModelCopyWith<PgResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PgResponseModelCopyWith<$Res> {
  factory $PgResponseModelCopyWith(
          PgResponseModel value, $Res Function(PgResponseModel) then) =
      _$PgResponseModelCopyWithImpl<$Res, PgResponseModel>;
  @useResult
  $Res call({PgResponseData ResponseData, int ResponseVal, String Reason});

  $PgResponseDataCopyWith<$Res> get ResponseData;
}

/// @nodoc
class _$PgResponseModelCopyWithImpl<$Res, $Val extends PgResponseModel>
    implements $PgResponseModelCopyWith<$Res> {
  _$PgResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PgResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ResponseData = null,
    Object? ResponseVal = null,
    Object? Reason = null,
  }) {
    return _then(_value.copyWith(
      ResponseData: null == ResponseData
          ? _value.ResponseData
          : ResponseData // ignore: cast_nullable_to_non_nullable
              as PgResponseData,
      ResponseVal: null == ResponseVal
          ? _value.ResponseVal
          : ResponseVal // ignore: cast_nullable_to_non_nullable
              as int,
      Reason: null == Reason
          ? _value.Reason
          : Reason // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }

  /// Create a copy of PgResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PgResponseDataCopyWith<$Res> get ResponseData {
    return $PgResponseDataCopyWith<$Res>(_value.ResponseData, (value) {
      return _then(_value.copyWith(ResponseData: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PgResponseModelImplCopyWith<$Res>
    implements $PgResponseModelCopyWith<$Res> {
  factory _$$PgResponseModelImplCopyWith(_$PgResponseModelImpl value,
          $Res Function(_$PgResponseModelImpl) then) =
      __$$PgResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({PgResponseData ResponseData, int ResponseVal, String Reason});

  @override
  $PgResponseDataCopyWith<$Res> get ResponseData;
}

/// @nodoc
class __$$PgResponseModelImplCopyWithImpl<$Res>
    extends _$PgResponseModelCopyWithImpl<$Res, _$PgResponseModelImpl>
    implements _$$PgResponseModelImplCopyWith<$Res> {
  __$$PgResponseModelImplCopyWithImpl(
      _$PgResponseModelImpl _value, $Res Function(_$PgResponseModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of PgResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ResponseData = null,
    Object? ResponseVal = null,
    Object? Reason = null,
  }) {
    return _then(_$PgResponseModelImpl(
      ResponseData: null == ResponseData
          ? _value.ResponseData
          : ResponseData // ignore: cast_nullable_to_non_nullable
              as PgResponseData,
      ResponseVal: null == ResponseVal
          ? _value.ResponseVal
          : ResponseVal // ignore: cast_nullable_to_non_nullable
              as int,
      Reason: null == Reason
          ? _value.Reason
          : Reason // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PgResponseModelImpl implements _PgResponseModel {
  const _$PgResponseModelImpl(
      {required this.ResponseData,
      required this.ResponseVal,
      required this.Reason});

  factory _$PgResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PgResponseModelImplFromJson(json);

  @override
  final PgResponseData ResponseData;
  @override
  final int ResponseVal;
  @override
  final String Reason;

  @override
  String toString() {
    return 'PgResponseModel(ResponseData: $ResponseData, ResponseVal: $ResponseVal, Reason: $Reason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PgResponseModelImpl &&
            (identical(other.ResponseData, ResponseData) ||
                other.ResponseData == ResponseData) &&
            (identical(other.ResponseVal, ResponseVal) ||
                other.ResponseVal == ResponseVal) &&
            (identical(other.Reason, Reason) || other.Reason == Reason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, ResponseData, ResponseVal, Reason);

  /// Create a copy of PgResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PgResponseModelImplCopyWith<_$PgResponseModelImpl> get copyWith =>
      __$$PgResponseModelImplCopyWithImpl<_$PgResponseModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PgResponseModelImplToJson(
      this,
    );
  }
}

abstract class _PgResponseModel implements PgResponseModel {
  const factory _PgResponseModel(
      {required final PgResponseData ResponseData,
      required final int ResponseVal,
      required final String Reason}) = _$PgResponseModelImpl;

  factory _PgResponseModel.fromJson(Map<String, dynamic> json) =
      _$PgResponseModelImpl.fromJson;

  @override
  PgResponseData get ResponseData;
  @override
  int get ResponseVal;
  @override
  String get Reason;

  /// Create a copy of PgResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PgResponseModelImplCopyWith<_$PgResponseModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PgResponseData _$PgResponseDataFromJson(Map<String, dynamic> json) {
  return _PgResponseData.fromJson(json);
}

/// @nodoc
mixin _$PgResponseData {
  String? get PaymentUrl => throw _privateConstructorUsedError;
  String get RequestType => throw _privateConstructorUsedError;
  String get ClientCode => throw _privateConstructorUsedError;
  String get ClientUserId => throw _privateConstructorUsedError;
  String get ClientPassword => throw _privateConstructorUsedError;
  String get Version => throw _privateConstructorUsedError;
  String get StateCode => throw _privateConstructorUsedError;
  String get UserCode => throw _privateConstructorUsedError;
  int get UserId => throw _privateConstructorUsedError;
  String get UniquePaymentRequestId => throw _privateConstructorUsedError;
  String get TransactionDateTime => throw _privateConstructorUsedError;
  String get TransactionDate => throw _privateConstructorUsedError;
  String get CustomerName => throw _privateConstructorUsedError;
  String get CustomerMobile => throw _privateConstructorUsedError;
  String get CustomerEmail => throw _privateConstructorUsedError;
  List<UniPaymentApplication> get UniPaymentApplications =>
      throw _privateConstructorUsedError;
  String get ReturnURL => throw _privateConstructorUsedError;
  String get RequestTypeDescription => throw _privateConstructorUsedError;
  PaymentCharges get PayamentCharges => throw _privateConstructorUsedError;
  String get AgencySecretKey => throw _privateConstructorUsedError;

  /// Serializes this PgResponseData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PgResponseData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PgResponseDataCopyWith<PgResponseData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PgResponseDataCopyWith<$Res> {
  factory $PgResponseDataCopyWith(
          PgResponseData value, $Res Function(PgResponseData) then) =
      _$PgResponseDataCopyWithImpl<$Res, PgResponseData>;
  @useResult
  $Res call(
      {String? PaymentUrl,
      String RequestType,
      String ClientCode,
      String ClientUserId,
      String ClientPassword,
      String Version,
      String StateCode,
      String UserCode,
      int UserId,
      String UniquePaymentRequestId,
      String TransactionDateTime,
      String TransactionDate,
      String CustomerName,
      String CustomerMobile,
      String CustomerEmail,
      List<UniPaymentApplication> UniPaymentApplications,
      String ReturnURL,
      String RequestTypeDescription,
      PaymentCharges PayamentCharges,
      String AgencySecretKey});

  $PaymentChargesCopyWith<$Res> get PayamentCharges;
}

/// @nodoc
class _$PgResponseDataCopyWithImpl<$Res, $Val extends PgResponseData>
    implements $PgResponseDataCopyWith<$Res> {
  _$PgResponseDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PgResponseData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? PaymentUrl = freezed,
    Object? RequestType = null,
    Object? ClientCode = null,
    Object? ClientUserId = null,
    Object? ClientPassword = null,
    Object? Version = null,
    Object? StateCode = null,
    Object? UserCode = null,
    Object? UserId = null,
    Object? UniquePaymentRequestId = null,
    Object? TransactionDateTime = null,
    Object? TransactionDate = null,
    Object? CustomerName = null,
    Object? CustomerMobile = null,
    Object? CustomerEmail = null,
    Object? UniPaymentApplications = null,
    Object? ReturnURL = null,
    Object? RequestTypeDescription = null,
    Object? PayamentCharges = null,
    Object? AgencySecretKey = null,
  }) {
    return _then(_value.copyWith(
      PaymentUrl: freezed == PaymentUrl
          ? _value.PaymentUrl
          : PaymentUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      RequestType: null == RequestType
          ? _value.RequestType
          : RequestType // ignore: cast_nullable_to_non_nullable
              as String,
      ClientCode: null == ClientCode
          ? _value.ClientCode
          : ClientCode // ignore: cast_nullable_to_non_nullable
              as String,
      ClientUserId: null == ClientUserId
          ? _value.ClientUserId
          : ClientUserId // ignore: cast_nullable_to_non_nullable
              as String,
      ClientPassword: null == ClientPassword
          ? _value.ClientPassword
          : ClientPassword // ignore: cast_nullable_to_non_nullable
              as String,
      Version: null == Version
          ? _value.Version
          : Version // ignore: cast_nullable_to_non_nullable
              as String,
      StateCode: null == StateCode
          ? _value.StateCode
          : StateCode // ignore: cast_nullable_to_non_nullable
              as String,
      UserCode: null == UserCode
          ? _value.UserCode
          : UserCode // ignore: cast_nullable_to_non_nullable
              as String,
      UserId: null == UserId
          ? _value.UserId
          : UserId // ignore: cast_nullable_to_non_nullable
              as int,
      UniquePaymentRequestId: null == UniquePaymentRequestId
          ? _value.UniquePaymentRequestId
          : UniquePaymentRequestId // ignore: cast_nullable_to_non_nullable
              as String,
      TransactionDateTime: null == TransactionDateTime
          ? _value.TransactionDateTime
          : TransactionDateTime // ignore: cast_nullable_to_non_nullable
              as String,
      TransactionDate: null == TransactionDate
          ? _value.TransactionDate
          : TransactionDate // ignore: cast_nullable_to_non_nullable
              as String,
      CustomerName: null == CustomerName
          ? _value.CustomerName
          : CustomerName // ignore: cast_nullable_to_non_nullable
              as String,
      CustomerMobile: null == CustomerMobile
          ? _value.CustomerMobile
          : CustomerMobile // ignore: cast_nullable_to_non_nullable
              as String,
      CustomerEmail: null == CustomerEmail
          ? _value.CustomerEmail
          : CustomerEmail // ignore: cast_nullable_to_non_nullable
              as String,
      UniPaymentApplications: null == UniPaymentApplications
          ? _value.UniPaymentApplications
          : UniPaymentApplications // ignore: cast_nullable_to_non_nullable
              as List<UniPaymentApplication>,
      ReturnURL: null == ReturnURL
          ? _value.ReturnURL
          : ReturnURL // ignore: cast_nullable_to_non_nullable
              as String,
      RequestTypeDescription: null == RequestTypeDescription
          ? _value.RequestTypeDescription
          : RequestTypeDescription // ignore: cast_nullable_to_non_nullable
              as String,
      PayamentCharges: null == PayamentCharges
          ? _value.PayamentCharges
          : PayamentCharges // ignore: cast_nullable_to_non_nullable
              as PaymentCharges,
      AgencySecretKey: null == AgencySecretKey
          ? _value.AgencySecretKey
          : AgencySecretKey // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }

  /// Create a copy of PgResponseData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PaymentChargesCopyWith<$Res> get PayamentCharges {
    return $PaymentChargesCopyWith<$Res>(_value.PayamentCharges, (value) {
      return _then(_value.copyWith(PayamentCharges: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PgResponseDataImplCopyWith<$Res>
    implements $PgResponseDataCopyWith<$Res> {
  factory _$$PgResponseDataImplCopyWith(_$PgResponseDataImpl value,
          $Res Function(_$PgResponseDataImpl) then) =
      __$$PgResponseDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? PaymentUrl,
      String RequestType,
      String ClientCode,
      String ClientUserId,
      String ClientPassword,
      String Version,
      String StateCode,
      String UserCode,
      int UserId,
      String UniquePaymentRequestId,
      String TransactionDateTime,
      String TransactionDate,
      String CustomerName,
      String CustomerMobile,
      String CustomerEmail,
      List<UniPaymentApplication> UniPaymentApplications,
      String ReturnURL,
      String RequestTypeDescription,
      PaymentCharges PayamentCharges,
      String AgencySecretKey});

  @override
  $PaymentChargesCopyWith<$Res> get PayamentCharges;
}

/// @nodoc
class __$$PgResponseDataImplCopyWithImpl<$Res>
    extends _$PgResponseDataCopyWithImpl<$Res, _$PgResponseDataImpl>
    implements _$$PgResponseDataImplCopyWith<$Res> {
  __$$PgResponseDataImplCopyWithImpl(
      _$PgResponseDataImpl _value, $Res Function(_$PgResponseDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of PgResponseData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? PaymentUrl = freezed,
    Object? RequestType = null,
    Object? ClientCode = null,
    Object? ClientUserId = null,
    Object? ClientPassword = null,
    Object? Version = null,
    Object? StateCode = null,
    Object? UserCode = null,
    Object? UserId = null,
    Object? UniquePaymentRequestId = null,
    Object? TransactionDateTime = null,
    Object? TransactionDate = null,
    Object? CustomerName = null,
    Object? CustomerMobile = null,
    Object? CustomerEmail = null,
    Object? UniPaymentApplications = null,
    Object? ReturnURL = null,
    Object? RequestTypeDescription = null,
    Object? PayamentCharges = null,
    Object? AgencySecretKey = null,
  }) {
    return _then(_$PgResponseDataImpl(
      PaymentUrl: freezed == PaymentUrl
          ? _value.PaymentUrl
          : PaymentUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      RequestType: null == RequestType
          ? _value.RequestType
          : RequestType // ignore: cast_nullable_to_non_nullable
              as String,
      ClientCode: null == ClientCode
          ? _value.ClientCode
          : ClientCode // ignore: cast_nullable_to_non_nullable
              as String,
      ClientUserId: null == ClientUserId
          ? _value.ClientUserId
          : ClientUserId // ignore: cast_nullable_to_non_nullable
              as String,
      ClientPassword: null == ClientPassword
          ? _value.ClientPassword
          : ClientPassword // ignore: cast_nullable_to_non_nullable
              as String,
      Version: null == Version
          ? _value.Version
          : Version // ignore: cast_nullable_to_non_nullable
              as String,
      StateCode: null == StateCode
          ? _value.StateCode
          : StateCode // ignore: cast_nullable_to_non_nullable
              as String,
      UserCode: null == UserCode
          ? _value.UserCode
          : UserCode // ignore: cast_nullable_to_non_nullable
              as String,
      UserId: null == UserId
          ? _value.UserId
          : UserId // ignore: cast_nullable_to_non_nullable
              as int,
      UniquePaymentRequestId: null == UniquePaymentRequestId
          ? _value.UniquePaymentRequestId
          : UniquePaymentRequestId // ignore: cast_nullable_to_non_nullable
              as String,
      TransactionDateTime: null == TransactionDateTime
          ? _value.TransactionDateTime
          : TransactionDateTime // ignore: cast_nullable_to_non_nullable
              as String,
      TransactionDate: null == TransactionDate
          ? _value.TransactionDate
          : TransactionDate // ignore: cast_nullable_to_non_nullable
              as String,
      CustomerName: null == CustomerName
          ? _value.CustomerName
          : CustomerName // ignore: cast_nullable_to_non_nullable
              as String,
      CustomerMobile: null == CustomerMobile
          ? _value.CustomerMobile
          : CustomerMobile // ignore: cast_nullable_to_non_nullable
              as String,
      CustomerEmail: null == CustomerEmail
          ? _value.CustomerEmail
          : CustomerEmail // ignore: cast_nullable_to_non_nullable
              as String,
      UniPaymentApplications: null == UniPaymentApplications
          ? _value._UniPaymentApplications
          : UniPaymentApplications // ignore: cast_nullable_to_non_nullable
              as List<UniPaymentApplication>,
      ReturnURL: null == ReturnURL
          ? _value.ReturnURL
          : ReturnURL // ignore: cast_nullable_to_non_nullable
              as String,
      RequestTypeDescription: null == RequestTypeDescription
          ? _value.RequestTypeDescription
          : RequestTypeDescription // ignore: cast_nullable_to_non_nullable
              as String,
      PayamentCharges: null == PayamentCharges
          ? _value.PayamentCharges
          : PayamentCharges // ignore: cast_nullable_to_non_nullable
              as PaymentCharges,
      AgencySecretKey: null == AgencySecretKey
          ? _value.AgencySecretKey
          : AgencySecretKey // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PgResponseDataImpl implements _PgResponseData {
  const _$PgResponseDataImpl(
      {this.PaymentUrl,
      required this.RequestType,
      required this.ClientCode,
      required this.ClientUserId,
      required this.ClientPassword,
      required this.Version,
      required this.StateCode,
      required this.UserCode,
      required this.UserId,
      required this.UniquePaymentRequestId,
      required this.TransactionDateTime,
      required this.TransactionDate,
      required this.CustomerName,
      required this.CustomerMobile,
      required this.CustomerEmail,
      required final List<UniPaymentApplication> UniPaymentApplications,
      required this.ReturnURL,
      required this.RequestTypeDescription,
      required this.PayamentCharges,
      required this.AgencySecretKey})
      : _UniPaymentApplications = UniPaymentApplications;

  factory _$PgResponseDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$PgResponseDataImplFromJson(json);

  @override
  final String? PaymentUrl;
  @override
  final String RequestType;
  @override
  final String ClientCode;
  @override
  final String ClientUserId;
  @override
  final String ClientPassword;
  @override
  final String Version;
  @override
  final String StateCode;
  @override
  final String UserCode;
  @override
  final int UserId;
  @override
  final String UniquePaymentRequestId;
  @override
  final String TransactionDateTime;
  @override
  final String TransactionDate;
  @override
  final String CustomerName;
  @override
  final String CustomerMobile;
  @override
  final String CustomerEmail;
  final List<UniPaymentApplication> _UniPaymentApplications;
  @override
  List<UniPaymentApplication> get UniPaymentApplications {
    if (_UniPaymentApplications is EqualUnmodifiableListView)
      return _UniPaymentApplications;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_UniPaymentApplications);
  }

  @override
  final String ReturnURL;
  @override
  final String RequestTypeDescription;
  @override
  final PaymentCharges PayamentCharges;
  @override
  final String AgencySecretKey;

  @override
  String toString() {
    return 'PgResponseData(PaymentUrl: $PaymentUrl, RequestType: $RequestType, ClientCode: $ClientCode, ClientUserId: $ClientUserId, ClientPassword: $ClientPassword, Version: $Version, StateCode: $StateCode, UserCode: $UserCode, UserId: $UserId, UniquePaymentRequestId: $UniquePaymentRequestId, TransactionDateTime: $TransactionDateTime, TransactionDate: $TransactionDate, CustomerName: $CustomerName, CustomerMobile: $CustomerMobile, CustomerEmail: $CustomerEmail, UniPaymentApplications: $UniPaymentApplications, ReturnURL: $ReturnURL, RequestTypeDescription: $RequestTypeDescription, PayamentCharges: $PayamentCharges, AgencySecretKey: $AgencySecretKey)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PgResponseDataImpl &&
            (identical(other.PaymentUrl, PaymentUrl) ||
                other.PaymentUrl == PaymentUrl) &&
            (identical(other.RequestType, RequestType) ||
                other.RequestType == RequestType) &&
            (identical(other.ClientCode, ClientCode) ||
                other.ClientCode == ClientCode) &&
            (identical(other.ClientUserId, ClientUserId) ||
                other.ClientUserId == ClientUserId) &&
            (identical(other.ClientPassword, ClientPassword) ||
                other.ClientPassword == ClientPassword) &&
            (identical(other.Version, Version) || other.Version == Version) &&
            (identical(other.StateCode, StateCode) ||
                other.StateCode == StateCode) &&
            (identical(other.UserCode, UserCode) ||
                other.UserCode == UserCode) &&
            (identical(other.UserId, UserId) || other.UserId == UserId) &&
            (identical(other.UniquePaymentRequestId, UniquePaymentRequestId) ||
                other.UniquePaymentRequestId == UniquePaymentRequestId) &&
            (identical(other.TransactionDateTime, TransactionDateTime) ||
                other.TransactionDateTime == TransactionDateTime) &&
            (identical(other.TransactionDate, TransactionDate) ||
                other.TransactionDate == TransactionDate) &&
            (identical(other.CustomerName, CustomerName) ||
                other.CustomerName == CustomerName) &&
            (identical(other.CustomerMobile, CustomerMobile) ||
                other.CustomerMobile == CustomerMobile) &&
            (identical(other.CustomerEmail, CustomerEmail) ||
                other.CustomerEmail == CustomerEmail) &&
            const DeepCollectionEquality().equals(
                other._UniPaymentApplications, _UniPaymentApplications) &&
            (identical(other.ReturnURL, ReturnURL) ||
                other.ReturnURL == ReturnURL) &&
            (identical(other.RequestTypeDescription, RequestTypeDescription) ||
                other.RequestTypeDescription == RequestTypeDescription) &&
            (identical(other.PayamentCharges, PayamentCharges) ||
                other.PayamentCharges == PayamentCharges) &&
            (identical(other.AgencySecretKey, AgencySecretKey) ||
                other.AgencySecretKey == AgencySecretKey));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        PaymentUrl,
        RequestType,
        ClientCode,
        ClientUserId,
        ClientPassword,
        Version,
        StateCode,
        UserCode,
        UserId,
        UniquePaymentRequestId,
        TransactionDateTime,
        TransactionDate,
        CustomerName,
        CustomerMobile,
        CustomerEmail,
        const DeepCollectionEquality().hash(_UniPaymentApplications),
        ReturnURL,
        RequestTypeDescription,
        PayamentCharges,
        AgencySecretKey
      ]);

  /// Create a copy of PgResponseData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PgResponseDataImplCopyWith<_$PgResponseDataImpl> get copyWith =>
      __$$PgResponseDataImplCopyWithImpl<_$PgResponseDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PgResponseDataImplToJson(
      this,
    );
  }
}

abstract class _PgResponseData implements PgResponseData {
  const factory _PgResponseData(
      {final String? PaymentUrl,
      required final String RequestType,
      required final String ClientCode,
      required final String ClientUserId,
      required final String ClientPassword,
      required final String Version,
      required final String StateCode,
      required final String UserCode,
      required final int UserId,
      required final String UniquePaymentRequestId,
      required final String TransactionDateTime,
      required final String TransactionDate,
      required final String CustomerName,
      required final String CustomerMobile,
      required final String CustomerEmail,
      required final List<UniPaymentApplication> UniPaymentApplications,
      required final String ReturnURL,
      required final String RequestTypeDescription,
      required final PaymentCharges PayamentCharges,
      required final String AgencySecretKey}) = _$PgResponseDataImpl;

  factory _PgResponseData.fromJson(Map<String, dynamic> json) =
      _$PgResponseDataImpl.fromJson;

  @override
  String? get PaymentUrl;
  @override
  String get RequestType;
  @override
  String get ClientCode;
  @override
  String get ClientUserId;
  @override
  String get ClientPassword;
  @override
  String get Version;
  @override
  String get StateCode;
  @override
  String get UserCode;
  @override
  int get UserId;
  @override
  String get UniquePaymentRequestId;
  @override
  String get TransactionDateTime;
  @override
  String get TransactionDate;
  @override
  String get CustomerName;
  @override
  String get CustomerMobile;
  @override
  String get CustomerEmail;
  @override
  List<UniPaymentApplication> get UniPaymentApplications;
  @override
  String get ReturnURL;
  @override
  String get RequestTypeDescription;
  @override
  PaymentCharges get PayamentCharges;
  @override
  String get AgencySecretKey;

  /// Create a copy of PgResponseData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PgResponseDataImplCopyWith<_$PgResponseDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UniPaymentApplication _$UniPaymentApplicationFromJson(
    Map<String, dynamic> json) {
  return _UniPaymentApplication.fromJson(json);
}

/// @nodoc
mixin _$UniPaymentApplication {
  String get ApplicationNumber => throw _privateConstructorUsedError;
  String get DeptCode => throw _privateConstructorUsedError;
  String get DeptName => throw _privateConstructorUsedError;
  String get ServiceCode => throw _privateConstructorUsedError;
  String get ServiceName => throw _privateConstructorUsedError;
  String get CustomerName => throw _privateConstructorUsedError;
  String get CustomerMobile => throw _privateConstructorUsedError;
  String get SubDeptCode => throw _privateConstructorUsedError;
  String get SubDeptName => throw _privateConstructorUsedError;
  String get SubServiceCode => throw _privateConstructorUsedError;
  String get SubServiceName => throw _privateConstructorUsedError;
  double get Amount => throw _privateConstructorUsedError;
  double get UserCharge => throw _privateConstructorUsedError;
  double get DepartmentCharge => throw _privateConstructorUsedError;
  PaymentSettingModelRequest get PaymentSettingsModelRequest =>
      throw _privateConstructorUsedError;

  /// Serializes this UniPaymentApplication to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UniPaymentApplication
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UniPaymentApplicationCopyWith<UniPaymentApplication> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UniPaymentApplicationCopyWith<$Res> {
  factory $UniPaymentApplicationCopyWith(UniPaymentApplication value,
          $Res Function(UniPaymentApplication) then) =
      _$UniPaymentApplicationCopyWithImpl<$Res, UniPaymentApplication>;
  @useResult
  $Res call(
      {String ApplicationNumber,
      String DeptCode,
      String DeptName,
      String ServiceCode,
      String ServiceName,
      String CustomerName,
      String CustomerMobile,
      String SubDeptCode,
      String SubDeptName,
      String SubServiceCode,
      String SubServiceName,
      double Amount,
      double UserCharge,
      double DepartmentCharge,
      PaymentSettingModelRequest PaymentSettingsModelRequest});

  $PaymentSettingModelRequestCopyWith<$Res> get PaymentSettingsModelRequest;
}

/// @nodoc
class _$UniPaymentApplicationCopyWithImpl<$Res,
        $Val extends UniPaymentApplication>
    implements $UniPaymentApplicationCopyWith<$Res> {
  _$UniPaymentApplicationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UniPaymentApplication
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ApplicationNumber = null,
    Object? DeptCode = null,
    Object? DeptName = null,
    Object? ServiceCode = null,
    Object? ServiceName = null,
    Object? CustomerName = null,
    Object? CustomerMobile = null,
    Object? SubDeptCode = null,
    Object? SubDeptName = null,
    Object? SubServiceCode = null,
    Object? SubServiceName = null,
    Object? Amount = null,
    Object? UserCharge = null,
    Object? DepartmentCharge = null,
    Object? PaymentSettingsModelRequest = null,
  }) {
    return _then(_value.copyWith(
      ApplicationNumber: null == ApplicationNumber
          ? _value.ApplicationNumber
          : ApplicationNumber // ignore: cast_nullable_to_non_nullable
              as String,
      DeptCode: null == DeptCode
          ? _value.DeptCode
          : DeptCode // ignore: cast_nullable_to_non_nullable
              as String,
      DeptName: null == DeptName
          ? _value.DeptName
          : DeptName // ignore: cast_nullable_to_non_nullable
              as String,
      ServiceCode: null == ServiceCode
          ? _value.ServiceCode
          : ServiceCode // ignore: cast_nullable_to_non_nullable
              as String,
      ServiceName: null == ServiceName
          ? _value.ServiceName
          : ServiceName // ignore: cast_nullable_to_non_nullable
              as String,
      CustomerName: null == CustomerName
          ? _value.CustomerName
          : CustomerName // ignore: cast_nullable_to_non_nullable
              as String,
      CustomerMobile: null == CustomerMobile
          ? _value.CustomerMobile
          : CustomerMobile // ignore: cast_nullable_to_non_nullable
              as String,
      SubDeptCode: null == SubDeptCode
          ? _value.SubDeptCode
          : SubDeptCode // ignore: cast_nullable_to_non_nullable
              as String,
      SubDeptName: null == SubDeptName
          ? _value.SubDeptName
          : SubDeptName // ignore: cast_nullable_to_non_nullable
              as String,
      SubServiceCode: null == SubServiceCode
          ? _value.SubServiceCode
          : SubServiceCode // ignore: cast_nullable_to_non_nullable
              as String,
      SubServiceName: null == SubServiceName
          ? _value.SubServiceName
          : SubServiceName // ignore: cast_nullable_to_non_nullable
              as String,
      Amount: null == Amount
          ? _value.Amount
          : Amount // ignore: cast_nullable_to_non_nullable
              as double,
      UserCharge: null == UserCharge
          ? _value.UserCharge
          : UserCharge // ignore: cast_nullable_to_non_nullable
              as double,
      DepartmentCharge: null == DepartmentCharge
          ? _value.DepartmentCharge
          : DepartmentCharge // ignore: cast_nullable_to_non_nullable
              as double,
      PaymentSettingsModelRequest: null == PaymentSettingsModelRequest
          ? _value.PaymentSettingsModelRequest
          : PaymentSettingsModelRequest // ignore: cast_nullable_to_non_nullable
              as PaymentSettingModelRequest,
    ) as $Val);
  }

  /// Create a copy of UniPaymentApplication
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PaymentSettingModelRequestCopyWith<$Res> get PaymentSettingsModelRequest {
    return $PaymentSettingModelRequestCopyWith<$Res>(
        _value.PaymentSettingsModelRequest, (value) {
      return _then(_value.copyWith(PaymentSettingsModelRequest: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UniPaymentApplicationImplCopyWith<$Res>
    implements $UniPaymentApplicationCopyWith<$Res> {
  factory _$$UniPaymentApplicationImplCopyWith(
          _$UniPaymentApplicationImpl value,
          $Res Function(_$UniPaymentApplicationImpl) then) =
      __$$UniPaymentApplicationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String ApplicationNumber,
      String DeptCode,
      String DeptName,
      String ServiceCode,
      String ServiceName,
      String CustomerName,
      String CustomerMobile,
      String SubDeptCode,
      String SubDeptName,
      String SubServiceCode,
      String SubServiceName,
      double Amount,
      double UserCharge,
      double DepartmentCharge,
      PaymentSettingModelRequest PaymentSettingsModelRequest});

  @override
  $PaymentSettingModelRequestCopyWith<$Res> get PaymentSettingsModelRequest;
}

/// @nodoc
class __$$UniPaymentApplicationImplCopyWithImpl<$Res>
    extends _$UniPaymentApplicationCopyWithImpl<$Res,
        _$UniPaymentApplicationImpl>
    implements _$$UniPaymentApplicationImplCopyWith<$Res> {
  __$$UniPaymentApplicationImplCopyWithImpl(_$UniPaymentApplicationImpl _value,
      $Res Function(_$UniPaymentApplicationImpl) _then)
      : super(_value, _then);

  /// Create a copy of UniPaymentApplication
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ApplicationNumber = null,
    Object? DeptCode = null,
    Object? DeptName = null,
    Object? ServiceCode = null,
    Object? ServiceName = null,
    Object? CustomerName = null,
    Object? CustomerMobile = null,
    Object? SubDeptCode = null,
    Object? SubDeptName = null,
    Object? SubServiceCode = null,
    Object? SubServiceName = null,
    Object? Amount = null,
    Object? UserCharge = null,
    Object? DepartmentCharge = null,
    Object? PaymentSettingsModelRequest = null,
  }) {
    return _then(_$UniPaymentApplicationImpl(
      ApplicationNumber: null == ApplicationNumber
          ? _value.ApplicationNumber
          : ApplicationNumber // ignore: cast_nullable_to_non_nullable
              as String,
      DeptCode: null == DeptCode
          ? _value.DeptCode
          : DeptCode // ignore: cast_nullable_to_non_nullable
              as String,
      DeptName: null == DeptName
          ? _value.DeptName
          : DeptName // ignore: cast_nullable_to_non_nullable
              as String,
      ServiceCode: null == ServiceCode
          ? _value.ServiceCode
          : ServiceCode // ignore: cast_nullable_to_non_nullable
              as String,
      ServiceName: null == ServiceName
          ? _value.ServiceName
          : ServiceName // ignore: cast_nullable_to_non_nullable
              as String,
      CustomerName: null == CustomerName
          ? _value.CustomerName
          : CustomerName // ignore: cast_nullable_to_non_nullable
              as String,
      CustomerMobile: null == CustomerMobile
          ? _value.CustomerMobile
          : CustomerMobile // ignore: cast_nullable_to_non_nullable
              as String,
      SubDeptCode: null == SubDeptCode
          ? _value.SubDeptCode
          : SubDeptCode // ignore: cast_nullable_to_non_nullable
              as String,
      SubDeptName: null == SubDeptName
          ? _value.SubDeptName
          : SubDeptName // ignore: cast_nullable_to_non_nullable
              as String,
      SubServiceCode: null == SubServiceCode
          ? _value.SubServiceCode
          : SubServiceCode // ignore: cast_nullable_to_non_nullable
              as String,
      SubServiceName: null == SubServiceName
          ? _value.SubServiceName
          : SubServiceName // ignore: cast_nullable_to_non_nullable
              as String,
      Amount: null == Amount
          ? _value.Amount
          : Amount // ignore: cast_nullable_to_non_nullable
              as double,
      UserCharge: null == UserCharge
          ? _value.UserCharge
          : UserCharge // ignore: cast_nullable_to_non_nullable
              as double,
      DepartmentCharge: null == DepartmentCharge
          ? _value.DepartmentCharge
          : DepartmentCharge // ignore: cast_nullable_to_non_nullable
              as double,
      PaymentSettingsModelRequest: null == PaymentSettingsModelRequest
          ? _value.PaymentSettingsModelRequest
          : PaymentSettingsModelRequest // ignore: cast_nullable_to_non_nullable
              as PaymentSettingModelRequest,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UniPaymentApplicationImpl implements _UniPaymentApplication {
  const _$UniPaymentApplicationImpl(
      {required this.ApplicationNumber,
      required this.DeptCode,
      required this.DeptName,
      required this.ServiceCode,
      required this.ServiceName,
      required this.CustomerName,
      required this.CustomerMobile,
      required this.SubDeptCode,
      required this.SubDeptName,
      required this.SubServiceCode,
      required this.SubServiceName,
      required this.Amount,
      required this.UserCharge,
      required this.DepartmentCharge,
      required this.PaymentSettingsModelRequest});

  factory _$UniPaymentApplicationImpl.fromJson(Map<String, dynamic> json) =>
      _$$UniPaymentApplicationImplFromJson(json);

  @override
  final String ApplicationNumber;
  @override
  final String DeptCode;
  @override
  final String DeptName;
  @override
  final String ServiceCode;
  @override
  final String ServiceName;
  @override
  final String CustomerName;
  @override
  final String CustomerMobile;
  @override
  final String SubDeptCode;
  @override
  final String SubDeptName;
  @override
  final String SubServiceCode;
  @override
  final String SubServiceName;
  @override
  final double Amount;
  @override
  final double UserCharge;
  @override
  final double DepartmentCharge;
  @override
  final PaymentSettingModelRequest PaymentSettingsModelRequest;

  @override
  String toString() {
    return 'UniPaymentApplication(ApplicationNumber: $ApplicationNumber, DeptCode: $DeptCode, DeptName: $DeptName, ServiceCode: $ServiceCode, ServiceName: $ServiceName, CustomerName: $CustomerName, CustomerMobile: $CustomerMobile, SubDeptCode: $SubDeptCode, SubDeptName: $SubDeptName, SubServiceCode: $SubServiceCode, SubServiceName: $SubServiceName, Amount: $Amount, UserCharge: $UserCharge, DepartmentCharge: $DepartmentCharge, PaymentSettingsModelRequest: $PaymentSettingsModelRequest)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UniPaymentApplicationImpl &&
            (identical(other.ApplicationNumber, ApplicationNumber) ||
                other.ApplicationNumber == ApplicationNumber) &&
            (identical(other.DeptCode, DeptCode) ||
                other.DeptCode == DeptCode) &&
            (identical(other.DeptName, DeptName) ||
                other.DeptName == DeptName) &&
            (identical(other.ServiceCode, ServiceCode) ||
                other.ServiceCode == ServiceCode) &&
            (identical(other.ServiceName, ServiceName) ||
                other.ServiceName == ServiceName) &&
            (identical(other.CustomerName, CustomerName) ||
                other.CustomerName == CustomerName) &&
            (identical(other.CustomerMobile, CustomerMobile) ||
                other.CustomerMobile == CustomerMobile) &&
            (identical(other.SubDeptCode, SubDeptCode) ||
                other.SubDeptCode == SubDeptCode) &&
            (identical(other.SubDeptName, SubDeptName) ||
                other.SubDeptName == SubDeptName) &&
            (identical(other.SubServiceCode, SubServiceCode) ||
                other.SubServiceCode == SubServiceCode) &&
            (identical(other.SubServiceName, SubServiceName) ||
                other.SubServiceName == SubServiceName) &&
            (identical(other.Amount, Amount) || other.Amount == Amount) &&
            (identical(other.UserCharge, UserCharge) ||
                other.UserCharge == UserCharge) &&
            (identical(other.DepartmentCharge, DepartmentCharge) ||
                other.DepartmentCharge == DepartmentCharge) &&
            (identical(other.PaymentSettingsModelRequest,
                    PaymentSettingsModelRequest) ||
                other.PaymentSettingsModelRequest ==
                    PaymentSettingsModelRequest));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      ApplicationNumber,
      DeptCode,
      DeptName,
      ServiceCode,
      ServiceName,
      CustomerName,
      CustomerMobile,
      SubDeptCode,
      SubDeptName,
      SubServiceCode,
      SubServiceName,
      Amount,
      UserCharge,
      DepartmentCharge,
      PaymentSettingsModelRequest);

  /// Create a copy of UniPaymentApplication
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UniPaymentApplicationImplCopyWith<_$UniPaymentApplicationImpl>
      get copyWith => __$$UniPaymentApplicationImplCopyWithImpl<
          _$UniPaymentApplicationImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UniPaymentApplicationImplToJson(
      this,
    );
  }
}

abstract class _UniPaymentApplication implements UniPaymentApplication {
  const factory _UniPaymentApplication(
      {required final String ApplicationNumber,
      required final String DeptCode,
      required final String DeptName,
      required final String ServiceCode,
      required final String ServiceName,
      required final String CustomerName,
      required final String CustomerMobile,
      required final String SubDeptCode,
      required final String SubDeptName,
      required final String SubServiceCode,
      required final String SubServiceName,
      required final double Amount,
      required final double UserCharge,
      required final double DepartmentCharge,
      required final PaymentSettingModelRequest
          PaymentSettingsModelRequest}) = _$UniPaymentApplicationImpl;

  factory _UniPaymentApplication.fromJson(Map<String, dynamic> json) =
      _$UniPaymentApplicationImpl.fromJson;

  @override
  String get ApplicationNumber;
  @override
  String get DeptCode;
  @override
  String get DeptName;
  @override
  String get ServiceCode;
  @override
  String get ServiceName;
  @override
  String get CustomerName;
  @override
  String get CustomerMobile;
  @override
  String get SubDeptCode;
  @override
  String get SubDeptName;
  @override
  String get SubServiceCode;
  @override
  String get SubServiceName;
  @override
  double get Amount;
  @override
  double get UserCharge;
  @override
  double get DepartmentCharge;
  @override
  PaymentSettingModelRequest get PaymentSettingsModelRequest;

  /// Create a copy of UniPaymentApplication
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UniPaymentApplicationImplCopyWith<_$UniPaymentApplicationImpl>
      get copyWith => throw _privateConstructorUsedError;
}

PaymentSettingModelRequest _$PaymentSettingModelRequestFromJson(
    Map<String, dynamic> json) {
  return _PaymentSettingModelRequest.fromJson(json);
}

/// @nodoc
mixin _$PaymentSettingModelRequest {
  String get GSTInclusiveExclusive => throw _privateConstructorUsedError;
  double get TransactionAmount => throw _privateConstructorUsedError;
  double get UserCharge => throw _privateConstructorUsedError;
  double get DepartmentCharge => throw _privateConstructorUsedError;
  double get FacilitationCharge => throw _privateConstructorUsedError;
  double get DeptShareCalculated => throw _privateConstructorUsedError;
  double get CMSShareCalculated => throw _privateConstructorUsedError;
  double get EDCSShareCalculated => throw _privateConstructorUsedError;
  double get FranchiseeShareCalculated => throw _privateConstructorUsedError;
  double get FDeptShareCalculated => throw _privateConstructorUsedError;
  double get FCMSShareCalculated => throw _privateConstructorUsedError;
  double get FEDCSShareCalculated => throw _privateConstructorUsedError;
  double get FFranchiseeShareCalculated => throw _privateConstructorUsedError;
  double get TotalDeptShareCalculated => throw _privateConstructorUsedError;
  double get TotalCMSShareCalculated => throw _privateConstructorUsedError;
  double get TotalEDCSShareCalculated => throw _privateConstructorUsedError;
  double get TotalFranchiseeShareCalculated =>
      throw _privateConstructorUsedError;
  double get TotalGSTCalculated => throw _privateConstructorUsedError;
  double get GSTCalculated => throw _privateConstructorUsedError;
  double get FGSTCalculated => throw _privateConstructorUsedError;
  double get AmountToBePaid => throw _privateConstructorUsedError;
  double get WalletToBeDeducted => throw _privateConstructorUsedError;
  double get FranchiseeShareToBeAdded => throw _privateConstructorUsedError;
  double get TDSCalculated => throw _privateConstructorUsedError;
  double get PGCharge => throw _privateConstructorUsedError;
  double get PGCMSCost => throw _privateConstructorUsedError;
  double get PGPGCost => throw _privateConstructorUsedError;
  String get ShareOnFly => throw _privateConstructorUsedError;

  /// Serializes this PaymentSettingModelRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PaymentSettingModelRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaymentSettingModelRequestCopyWith<PaymentSettingModelRequest>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentSettingModelRequestCopyWith<$Res> {
  factory $PaymentSettingModelRequestCopyWith(PaymentSettingModelRequest value,
          $Res Function(PaymentSettingModelRequest) then) =
      _$PaymentSettingModelRequestCopyWithImpl<$Res,
          PaymentSettingModelRequest>;
  @useResult
  $Res call(
      {String GSTInclusiveExclusive,
      double TransactionAmount,
      double UserCharge,
      double DepartmentCharge,
      double FacilitationCharge,
      double DeptShareCalculated,
      double CMSShareCalculated,
      double EDCSShareCalculated,
      double FranchiseeShareCalculated,
      double FDeptShareCalculated,
      double FCMSShareCalculated,
      double FEDCSShareCalculated,
      double FFranchiseeShareCalculated,
      double TotalDeptShareCalculated,
      double TotalCMSShareCalculated,
      double TotalEDCSShareCalculated,
      double TotalFranchiseeShareCalculated,
      double TotalGSTCalculated,
      double GSTCalculated,
      double FGSTCalculated,
      double AmountToBePaid,
      double WalletToBeDeducted,
      double FranchiseeShareToBeAdded,
      double TDSCalculated,
      double PGCharge,
      double PGCMSCost,
      double PGPGCost,
      String ShareOnFly});
}

/// @nodoc
class _$PaymentSettingModelRequestCopyWithImpl<$Res,
        $Val extends PaymentSettingModelRequest>
    implements $PaymentSettingModelRequestCopyWith<$Res> {
  _$PaymentSettingModelRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaymentSettingModelRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? GSTInclusiveExclusive = null,
    Object? TransactionAmount = null,
    Object? UserCharge = null,
    Object? DepartmentCharge = null,
    Object? FacilitationCharge = null,
    Object? DeptShareCalculated = null,
    Object? CMSShareCalculated = null,
    Object? EDCSShareCalculated = null,
    Object? FranchiseeShareCalculated = null,
    Object? FDeptShareCalculated = null,
    Object? FCMSShareCalculated = null,
    Object? FEDCSShareCalculated = null,
    Object? FFranchiseeShareCalculated = null,
    Object? TotalDeptShareCalculated = null,
    Object? TotalCMSShareCalculated = null,
    Object? TotalEDCSShareCalculated = null,
    Object? TotalFranchiseeShareCalculated = null,
    Object? TotalGSTCalculated = null,
    Object? GSTCalculated = null,
    Object? FGSTCalculated = null,
    Object? AmountToBePaid = null,
    Object? WalletToBeDeducted = null,
    Object? FranchiseeShareToBeAdded = null,
    Object? TDSCalculated = null,
    Object? PGCharge = null,
    Object? PGCMSCost = null,
    Object? PGPGCost = null,
    Object? ShareOnFly = null,
  }) {
    return _then(_value.copyWith(
      GSTInclusiveExclusive: null == GSTInclusiveExclusive
          ? _value.GSTInclusiveExclusive
          : GSTInclusiveExclusive // ignore: cast_nullable_to_non_nullable
              as String,
      TransactionAmount: null == TransactionAmount
          ? _value.TransactionAmount
          : TransactionAmount // ignore: cast_nullable_to_non_nullable
              as double,
      UserCharge: null == UserCharge
          ? _value.UserCharge
          : UserCharge // ignore: cast_nullable_to_non_nullable
              as double,
      DepartmentCharge: null == DepartmentCharge
          ? _value.DepartmentCharge
          : DepartmentCharge // ignore: cast_nullable_to_non_nullable
              as double,
      FacilitationCharge: null == FacilitationCharge
          ? _value.FacilitationCharge
          : FacilitationCharge // ignore: cast_nullable_to_non_nullable
              as double,
      DeptShareCalculated: null == DeptShareCalculated
          ? _value.DeptShareCalculated
          : DeptShareCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      CMSShareCalculated: null == CMSShareCalculated
          ? _value.CMSShareCalculated
          : CMSShareCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      EDCSShareCalculated: null == EDCSShareCalculated
          ? _value.EDCSShareCalculated
          : EDCSShareCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      FranchiseeShareCalculated: null == FranchiseeShareCalculated
          ? _value.FranchiseeShareCalculated
          : FranchiseeShareCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      FDeptShareCalculated: null == FDeptShareCalculated
          ? _value.FDeptShareCalculated
          : FDeptShareCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      FCMSShareCalculated: null == FCMSShareCalculated
          ? _value.FCMSShareCalculated
          : FCMSShareCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      FEDCSShareCalculated: null == FEDCSShareCalculated
          ? _value.FEDCSShareCalculated
          : FEDCSShareCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      FFranchiseeShareCalculated: null == FFranchiseeShareCalculated
          ? _value.FFranchiseeShareCalculated
          : FFranchiseeShareCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      TotalDeptShareCalculated: null == TotalDeptShareCalculated
          ? _value.TotalDeptShareCalculated
          : TotalDeptShareCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      TotalCMSShareCalculated: null == TotalCMSShareCalculated
          ? _value.TotalCMSShareCalculated
          : TotalCMSShareCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      TotalEDCSShareCalculated: null == TotalEDCSShareCalculated
          ? _value.TotalEDCSShareCalculated
          : TotalEDCSShareCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      TotalFranchiseeShareCalculated: null == TotalFranchiseeShareCalculated
          ? _value.TotalFranchiseeShareCalculated
          : TotalFranchiseeShareCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      TotalGSTCalculated: null == TotalGSTCalculated
          ? _value.TotalGSTCalculated
          : TotalGSTCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      GSTCalculated: null == GSTCalculated
          ? _value.GSTCalculated
          : GSTCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      FGSTCalculated: null == FGSTCalculated
          ? _value.FGSTCalculated
          : FGSTCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      AmountToBePaid: null == AmountToBePaid
          ? _value.AmountToBePaid
          : AmountToBePaid // ignore: cast_nullable_to_non_nullable
              as double,
      WalletToBeDeducted: null == WalletToBeDeducted
          ? _value.WalletToBeDeducted
          : WalletToBeDeducted // ignore: cast_nullable_to_non_nullable
              as double,
      FranchiseeShareToBeAdded: null == FranchiseeShareToBeAdded
          ? _value.FranchiseeShareToBeAdded
          : FranchiseeShareToBeAdded // ignore: cast_nullable_to_non_nullable
              as double,
      TDSCalculated: null == TDSCalculated
          ? _value.TDSCalculated
          : TDSCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      PGCharge: null == PGCharge
          ? _value.PGCharge
          : PGCharge // ignore: cast_nullable_to_non_nullable
              as double,
      PGCMSCost: null == PGCMSCost
          ? _value.PGCMSCost
          : PGCMSCost // ignore: cast_nullable_to_non_nullable
              as double,
      PGPGCost: null == PGPGCost
          ? _value.PGPGCost
          : PGPGCost // ignore: cast_nullable_to_non_nullable
              as double,
      ShareOnFly: null == ShareOnFly
          ? _value.ShareOnFly
          : ShareOnFly // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PaymentSettingModelRequestImplCopyWith<$Res>
    implements $PaymentSettingModelRequestCopyWith<$Res> {
  factory _$$PaymentSettingModelRequestImplCopyWith(
          _$PaymentSettingModelRequestImpl value,
          $Res Function(_$PaymentSettingModelRequestImpl) then) =
      __$$PaymentSettingModelRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String GSTInclusiveExclusive,
      double TransactionAmount,
      double UserCharge,
      double DepartmentCharge,
      double FacilitationCharge,
      double DeptShareCalculated,
      double CMSShareCalculated,
      double EDCSShareCalculated,
      double FranchiseeShareCalculated,
      double FDeptShareCalculated,
      double FCMSShareCalculated,
      double FEDCSShareCalculated,
      double FFranchiseeShareCalculated,
      double TotalDeptShareCalculated,
      double TotalCMSShareCalculated,
      double TotalEDCSShareCalculated,
      double TotalFranchiseeShareCalculated,
      double TotalGSTCalculated,
      double GSTCalculated,
      double FGSTCalculated,
      double AmountToBePaid,
      double WalletToBeDeducted,
      double FranchiseeShareToBeAdded,
      double TDSCalculated,
      double PGCharge,
      double PGCMSCost,
      double PGPGCost,
      String ShareOnFly});
}

/// @nodoc
class __$$PaymentSettingModelRequestImplCopyWithImpl<$Res>
    extends _$PaymentSettingModelRequestCopyWithImpl<$Res,
        _$PaymentSettingModelRequestImpl>
    implements _$$PaymentSettingModelRequestImplCopyWith<$Res> {
  __$$PaymentSettingModelRequestImplCopyWithImpl(
      _$PaymentSettingModelRequestImpl _value,
      $Res Function(_$PaymentSettingModelRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of PaymentSettingModelRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? GSTInclusiveExclusive = null,
    Object? TransactionAmount = null,
    Object? UserCharge = null,
    Object? DepartmentCharge = null,
    Object? FacilitationCharge = null,
    Object? DeptShareCalculated = null,
    Object? CMSShareCalculated = null,
    Object? EDCSShareCalculated = null,
    Object? FranchiseeShareCalculated = null,
    Object? FDeptShareCalculated = null,
    Object? FCMSShareCalculated = null,
    Object? FEDCSShareCalculated = null,
    Object? FFranchiseeShareCalculated = null,
    Object? TotalDeptShareCalculated = null,
    Object? TotalCMSShareCalculated = null,
    Object? TotalEDCSShareCalculated = null,
    Object? TotalFranchiseeShareCalculated = null,
    Object? TotalGSTCalculated = null,
    Object? GSTCalculated = null,
    Object? FGSTCalculated = null,
    Object? AmountToBePaid = null,
    Object? WalletToBeDeducted = null,
    Object? FranchiseeShareToBeAdded = null,
    Object? TDSCalculated = null,
    Object? PGCharge = null,
    Object? PGCMSCost = null,
    Object? PGPGCost = null,
    Object? ShareOnFly = null,
  }) {
    return _then(_$PaymentSettingModelRequestImpl(
      GSTInclusiveExclusive: null == GSTInclusiveExclusive
          ? _value.GSTInclusiveExclusive
          : GSTInclusiveExclusive // ignore: cast_nullable_to_non_nullable
              as String,
      TransactionAmount: null == TransactionAmount
          ? _value.TransactionAmount
          : TransactionAmount // ignore: cast_nullable_to_non_nullable
              as double,
      UserCharge: null == UserCharge
          ? _value.UserCharge
          : UserCharge // ignore: cast_nullable_to_non_nullable
              as double,
      DepartmentCharge: null == DepartmentCharge
          ? _value.DepartmentCharge
          : DepartmentCharge // ignore: cast_nullable_to_non_nullable
              as double,
      FacilitationCharge: null == FacilitationCharge
          ? _value.FacilitationCharge
          : FacilitationCharge // ignore: cast_nullable_to_non_nullable
              as double,
      DeptShareCalculated: null == DeptShareCalculated
          ? _value.DeptShareCalculated
          : DeptShareCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      CMSShareCalculated: null == CMSShareCalculated
          ? _value.CMSShareCalculated
          : CMSShareCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      EDCSShareCalculated: null == EDCSShareCalculated
          ? _value.EDCSShareCalculated
          : EDCSShareCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      FranchiseeShareCalculated: null == FranchiseeShareCalculated
          ? _value.FranchiseeShareCalculated
          : FranchiseeShareCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      FDeptShareCalculated: null == FDeptShareCalculated
          ? _value.FDeptShareCalculated
          : FDeptShareCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      FCMSShareCalculated: null == FCMSShareCalculated
          ? _value.FCMSShareCalculated
          : FCMSShareCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      FEDCSShareCalculated: null == FEDCSShareCalculated
          ? _value.FEDCSShareCalculated
          : FEDCSShareCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      FFranchiseeShareCalculated: null == FFranchiseeShareCalculated
          ? _value.FFranchiseeShareCalculated
          : FFranchiseeShareCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      TotalDeptShareCalculated: null == TotalDeptShareCalculated
          ? _value.TotalDeptShareCalculated
          : TotalDeptShareCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      TotalCMSShareCalculated: null == TotalCMSShareCalculated
          ? _value.TotalCMSShareCalculated
          : TotalCMSShareCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      TotalEDCSShareCalculated: null == TotalEDCSShareCalculated
          ? _value.TotalEDCSShareCalculated
          : TotalEDCSShareCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      TotalFranchiseeShareCalculated: null == TotalFranchiseeShareCalculated
          ? _value.TotalFranchiseeShareCalculated
          : TotalFranchiseeShareCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      TotalGSTCalculated: null == TotalGSTCalculated
          ? _value.TotalGSTCalculated
          : TotalGSTCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      GSTCalculated: null == GSTCalculated
          ? _value.GSTCalculated
          : GSTCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      FGSTCalculated: null == FGSTCalculated
          ? _value.FGSTCalculated
          : FGSTCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      AmountToBePaid: null == AmountToBePaid
          ? _value.AmountToBePaid
          : AmountToBePaid // ignore: cast_nullable_to_non_nullable
              as double,
      WalletToBeDeducted: null == WalletToBeDeducted
          ? _value.WalletToBeDeducted
          : WalletToBeDeducted // ignore: cast_nullable_to_non_nullable
              as double,
      FranchiseeShareToBeAdded: null == FranchiseeShareToBeAdded
          ? _value.FranchiseeShareToBeAdded
          : FranchiseeShareToBeAdded // ignore: cast_nullable_to_non_nullable
              as double,
      TDSCalculated: null == TDSCalculated
          ? _value.TDSCalculated
          : TDSCalculated // ignore: cast_nullable_to_non_nullable
              as double,
      PGCharge: null == PGCharge
          ? _value.PGCharge
          : PGCharge // ignore: cast_nullable_to_non_nullable
              as double,
      PGCMSCost: null == PGCMSCost
          ? _value.PGCMSCost
          : PGCMSCost // ignore: cast_nullable_to_non_nullable
              as double,
      PGPGCost: null == PGPGCost
          ? _value.PGPGCost
          : PGPGCost // ignore: cast_nullable_to_non_nullable
              as double,
      ShareOnFly: null == ShareOnFly
          ? _value.ShareOnFly
          : ShareOnFly // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PaymentSettingModelRequestImpl implements _PaymentSettingModelRequest {
  const _$PaymentSettingModelRequestImpl(
      {required this.GSTInclusiveExclusive,
      required this.TransactionAmount,
      required this.UserCharge,
      required this.DepartmentCharge,
      required this.FacilitationCharge,
      required this.DeptShareCalculated,
      required this.CMSShareCalculated,
      required this.EDCSShareCalculated,
      required this.FranchiseeShareCalculated,
      required this.FDeptShareCalculated,
      required this.FCMSShareCalculated,
      required this.FEDCSShareCalculated,
      required this.FFranchiseeShareCalculated,
      required this.TotalDeptShareCalculated,
      required this.TotalCMSShareCalculated,
      required this.TotalEDCSShareCalculated,
      required this.TotalFranchiseeShareCalculated,
      required this.TotalGSTCalculated,
      required this.GSTCalculated,
      required this.FGSTCalculated,
      required this.AmountToBePaid,
      required this.WalletToBeDeducted,
      required this.FranchiseeShareToBeAdded,
      required this.TDSCalculated,
      required this.PGCharge,
      required this.PGCMSCost,
      required this.PGPGCost,
      required this.ShareOnFly});

  factory _$PaymentSettingModelRequestImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$PaymentSettingModelRequestImplFromJson(json);

  @override
  final String GSTInclusiveExclusive;
  @override
  final double TransactionAmount;
  @override
  final double UserCharge;
  @override
  final double DepartmentCharge;
  @override
  final double FacilitationCharge;
  @override
  final double DeptShareCalculated;
  @override
  final double CMSShareCalculated;
  @override
  final double EDCSShareCalculated;
  @override
  final double FranchiseeShareCalculated;
  @override
  final double FDeptShareCalculated;
  @override
  final double FCMSShareCalculated;
  @override
  final double FEDCSShareCalculated;
  @override
  final double FFranchiseeShareCalculated;
  @override
  final double TotalDeptShareCalculated;
  @override
  final double TotalCMSShareCalculated;
  @override
  final double TotalEDCSShareCalculated;
  @override
  final double TotalFranchiseeShareCalculated;
  @override
  final double TotalGSTCalculated;
  @override
  final double GSTCalculated;
  @override
  final double FGSTCalculated;
  @override
  final double AmountToBePaid;
  @override
  final double WalletToBeDeducted;
  @override
  final double FranchiseeShareToBeAdded;
  @override
  final double TDSCalculated;
  @override
  final double PGCharge;
  @override
  final double PGCMSCost;
  @override
  final double PGPGCost;
  @override
  final String ShareOnFly;

  @override
  String toString() {
    return 'PaymentSettingModelRequest(GSTInclusiveExclusive: $GSTInclusiveExclusive, TransactionAmount: $TransactionAmount, UserCharge: $UserCharge, DepartmentCharge: $DepartmentCharge, FacilitationCharge: $FacilitationCharge, DeptShareCalculated: $DeptShareCalculated, CMSShareCalculated: $CMSShareCalculated, EDCSShareCalculated: $EDCSShareCalculated, FranchiseeShareCalculated: $FranchiseeShareCalculated, FDeptShareCalculated: $FDeptShareCalculated, FCMSShareCalculated: $FCMSShareCalculated, FEDCSShareCalculated: $FEDCSShareCalculated, FFranchiseeShareCalculated: $FFranchiseeShareCalculated, TotalDeptShareCalculated: $TotalDeptShareCalculated, TotalCMSShareCalculated: $TotalCMSShareCalculated, TotalEDCSShareCalculated: $TotalEDCSShareCalculated, TotalFranchiseeShareCalculated: $TotalFranchiseeShareCalculated, TotalGSTCalculated: $TotalGSTCalculated, GSTCalculated: $GSTCalculated, FGSTCalculated: $FGSTCalculated, AmountToBePaid: $AmountToBePaid, WalletToBeDeducted: $WalletToBeDeducted, FranchiseeShareToBeAdded: $FranchiseeShareToBeAdded, TDSCalculated: $TDSCalculated, PGCharge: $PGCharge, PGCMSCost: $PGCMSCost, PGPGCost: $PGPGCost, ShareOnFly: $ShareOnFly)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentSettingModelRequestImpl &&
            (identical(other.GSTInclusiveExclusive, GSTInclusiveExclusive) ||
                other.GSTInclusiveExclusive == GSTInclusiveExclusive) &&
            (identical(other.TransactionAmount, TransactionAmount) ||
                other.TransactionAmount == TransactionAmount) &&
            (identical(other.UserCharge, UserCharge) ||
                other.UserCharge == UserCharge) &&
            (identical(other.DepartmentCharge, DepartmentCharge) ||
                other.DepartmentCharge == DepartmentCharge) &&
            (identical(other.FacilitationCharge, FacilitationCharge) ||
                other.FacilitationCharge == FacilitationCharge) &&
            (identical(other.DeptShareCalculated, DeptShareCalculated) ||
                other.DeptShareCalculated == DeptShareCalculated) &&
            (identical(other.CMSShareCalculated, CMSShareCalculated) ||
                other.CMSShareCalculated == CMSShareCalculated) &&
            (identical(other.EDCSShareCalculated, EDCSShareCalculated) ||
                other.EDCSShareCalculated == EDCSShareCalculated) &&
            (identical(other.FranchiseeShareCalculated, FranchiseeShareCalculated) ||
                other.FranchiseeShareCalculated == FranchiseeShareCalculated) &&
            (identical(other.FDeptShareCalculated, FDeptShareCalculated) ||
                other.FDeptShareCalculated == FDeptShareCalculated) &&
            (identical(other.FCMSShareCalculated, FCMSShareCalculated) ||
                other.FCMSShareCalculated == FCMSShareCalculated) &&
            (identical(other.FEDCSShareCalculated, FEDCSShareCalculated) ||
                other.FEDCSShareCalculated == FEDCSShareCalculated) &&
            (identical(other.FFranchiseeShareCalculated, FFranchiseeShareCalculated) ||
                other.FFranchiseeShareCalculated ==
                    FFranchiseeShareCalculated) &&
            (identical(other.TotalDeptShareCalculated, TotalDeptShareCalculated) ||
                other.TotalDeptShareCalculated == TotalDeptShareCalculated) &&
            (identical(other.TotalCMSShareCalculated, TotalCMSShareCalculated) ||
                other.TotalCMSShareCalculated == TotalCMSShareCalculated) &&
            (identical(other.TotalEDCSShareCalculated, TotalEDCSShareCalculated) ||
                other.TotalEDCSShareCalculated == TotalEDCSShareCalculated) &&
            (identical(other.TotalFranchiseeShareCalculated, TotalFranchiseeShareCalculated) ||
                other.TotalFranchiseeShareCalculated ==
                    TotalFranchiseeShareCalculated) &&
            (identical(other.TotalGSTCalculated, TotalGSTCalculated) ||
                other.TotalGSTCalculated == TotalGSTCalculated) &&
            (identical(other.GSTCalculated, GSTCalculated) ||
                other.GSTCalculated == GSTCalculated) &&
            (identical(other.FGSTCalculated, FGSTCalculated) ||
                other.FGSTCalculated == FGSTCalculated) &&
            (identical(other.AmountToBePaid, AmountToBePaid) ||
                other.AmountToBePaid == AmountToBePaid) &&
            (identical(other.WalletToBeDeducted, WalletToBeDeducted) ||
                other.WalletToBeDeducted == WalletToBeDeducted) &&
            (identical(other.FranchiseeShareToBeAdded, FranchiseeShareToBeAdded) ||
                other.FranchiseeShareToBeAdded == FranchiseeShareToBeAdded) &&
            (identical(other.TDSCalculated, TDSCalculated) ||
                other.TDSCalculated == TDSCalculated) &&
            (identical(other.PGCharge, PGCharge) ||
                other.PGCharge == PGCharge) &&
            (identical(other.PGCMSCost, PGCMSCost) ||
                other.PGCMSCost == PGCMSCost) &&
            (identical(other.PGPGCost, PGPGCost) || other.PGPGCost == PGPGCost) &&
            (identical(other.ShareOnFly, ShareOnFly) || other.ShareOnFly == ShareOnFly));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        GSTInclusiveExclusive,
        TransactionAmount,
        UserCharge,
        DepartmentCharge,
        FacilitationCharge,
        DeptShareCalculated,
        CMSShareCalculated,
        EDCSShareCalculated,
        FranchiseeShareCalculated,
        FDeptShareCalculated,
        FCMSShareCalculated,
        FEDCSShareCalculated,
        FFranchiseeShareCalculated,
        TotalDeptShareCalculated,
        TotalCMSShareCalculated,
        TotalEDCSShareCalculated,
        TotalFranchiseeShareCalculated,
        TotalGSTCalculated,
        GSTCalculated,
        FGSTCalculated,
        AmountToBePaid,
        WalletToBeDeducted,
        FranchiseeShareToBeAdded,
        TDSCalculated,
        PGCharge,
        PGCMSCost,
        PGPGCost,
        ShareOnFly
      ]);

  /// Create a copy of PaymentSettingModelRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentSettingModelRequestImplCopyWith<_$PaymentSettingModelRequestImpl>
      get copyWith => __$$PaymentSettingModelRequestImplCopyWithImpl<
          _$PaymentSettingModelRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentSettingModelRequestImplToJson(
      this,
    );
  }
}

abstract class _PaymentSettingModelRequest
    implements PaymentSettingModelRequest {
  const factory _PaymentSettingModelRequest(
      {required final String GSTInclusiveExclusive,
      required final double TransactionAmount,
      required final double UserCharge,
      required final double DepartmentCharge,
      required final double FacilitationCharge,
      required final double DeptShareCalculated,
      required final double CMSShareCalculated,
      required final double EDCSShareCalculated,
      required final double FranchiseeShareCalculated,
      required final double FDeptShareCalculated,
      required final double FCMSShareCalculated,
      required final double FEDCSShareCalculated,
      required final double FFranchiseeShareCalculated,
      required final double TotalDeptShareCalculated,
      required final double TotalCMSShareCalculated,
      required final double TotalEDCSShareCalculated,
      required final double TotalFranchiseeShareCalculated,
      required final double TotalGSTCalculated,
      required final double GSTCalculated,
      required final double FGSTCalculated,
      required final double AmountToBePaid,
      required final double WalletToBeDeducted,
      required final double FranchiseeShareToBeAdded,
      required final double TDSCalculated,
      required final double PGCharge,
      required final double PGCMSCost,
      required final double PGPGCost,
      required final String ShareOnFly}) = _$PaymentSettingModelRequestImpl;

  factory _PaymentSettingModelRequest.fromJson(Map<String, dynamic> json) =
      _$PaymentSettingModelRequestImpl.fromJson;

  @override
  String get GSTInclusiveExclusive;
  @override
  double get TransactionAmount;
  @override
  double get UserCharge;
  @override
  double get DepartmentCharge;
  @override
  double get FacilitationCharge;
  @override
  double get DeptShareCalculated;
  @override
  double get CMSShareCalculated;
  @override
  double get EDCSShareCalculated;
  @override
  double get FranchiseeShareCalculated;
  @override
  double get FDeptShareCalculated;
  @override
  double get FCMSShareCalculated;
  @override
  double get FEDCSShareCalculated;
  @override
  double get FFranchiseeShareCalculated;
  @override
  double get TotalDeptShareCalculated;
  @override
  double get TotalCMSShareCalculated;
  @override
  double get TotalEDCSShareCalculated;
  @override
  double get TotalFranchiseeShareCalculated;
  @override
  double get TotalGSTCalculated;
  @override
  double get GSTCalculated;
  @override
  double get FGSTCalculated;
  @override
  double get AmountToBePaid;
  @override
  double get WalletToBeDeducted;
  @override
  double get FranchiseeShareToBeAdded;
  @override
  double get TDSCalculated;
  @override
  double get PGCharge;
  @override
  double get PGCMSCost;
  @override
  double get PGPGCost;
  @override
  String get ShareOnFly;

  /// Create a copy of PaymentSettingModelRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaymentSettingModelRequestImplCopyWith<_$PaymentSettingModelRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

PaymentCharges _$PaymentChargesFromJson(Map<String, dynamic> json) {
  return _PaymentCharges.fromJson(json);
}

/// @nodoc
mixin _$PaymentCharges {
  double get TotalTransactionAmount => throw _privateConstructorUsedError;
  double get TotalFacilitationCharge => throw _privateConstructorUsedError;
  double get TotalPGCharge => throw _privateConstructorUsedError;
  double get TotalAmountToPay => throw _privateConstructorUsedError;
  double get TotalAmountToPayAfterRoundOff =>
      throw _privateConstructorUsedError;
  double get RoundOffAmount => throw _privateConstructorUsedError;
  String get SelectedPaymode => throw _privateConstructorUsedError;
  String get SelectedPaymodeDesc => throw _privateConstructorUsedError;
  String get PGChargeInclusiveExclusive => throw _privateConstructorUsedError;

  /// Serializes this PaymentCharges to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PaymentCharges
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaymentChargesCopyWith<PaymentCharges> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentChargesCopyWith<$Res> {
  factory $PaymentChargesCopyWith(
          PaymentCharges value, $Res Function(PaymentCharges) then) =
      _$PaymentChargesCopyWithImpl<$Res, PaymentCharges>;
  @useResult
  $Res call(
      {double TotalTransactionAmount,
      double TotalFacilitationCharge,
      double TotalPGCharge,
      double TotalAmountToPay,
      double TotalAmountToPayAfterRoundOff,
      double RoundOffAmount,
      String SelectedPaymode,
      String SelectedPaymodeDesc,
      String PGChargeInclusiveExclusive});
}

/// @nodoc
class _$PaymentChargesCopyWithImpl<$Res, $Val extends PaymentCharges>
    implements $PaymentChargesCopyWith<$Res> {
  _$PaymentChargesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaymentCharges
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? TotalTransactionAmount = null,
    Object? TotalFacilitationCharge = null,
    Object? TotalPGCharge = null,
    Object? TotalAmountToPay = null,
    Object? TotalAmountToPayAfterRoundOff = null,
    Object? RoundOffAmount = null,
    Object? SelectedPaymode = null,
    Object? SelectedPaymodeDesc = null,
    Object? PGChargeInclusiveExclusive = null,
  }) {
    return _then(_value.copyWith(
      TotalTransactionAmount: null == TotalTransactionAmount
          ? _value.TotalTransactionAmount
          : TotalTransactionAmount // ignore: cast_nullable_to_non_nullable
              as double,
      TotalFacilitationCharge: null == TotalFacilitationCharge
          ? _value.TotalFacilitationCharge
          : TotalFacilitationCharge // ignore: cast_nullable_to_non_nullable
              as double,
      TotalPGCharge: null == TotalPGCharge
          ? _value.TotalPGCharge
          : TotalPGCharge // ignore: cast_nullable_to_non_nullable
              as double,
      TotalAmountToPay: null == TotalAmountToPay
          ? _value.TotalAmountToPay
          : TotalAmountToPay // ignore: cast_nullable_to_non_nullable
              as double,
      TotalAmountToPayAfterRoundOff: null == TotalAmountToPayAfterRoundOff
          ? _value.TotalAmountToPayAfterRoundOff
          : TotalAmountToPayAfterRoundOff // ignore: cast_nullable_to_non_nullable
              as double,
      RoundOffAmount: null == RoundOffAmount
          ? _value.RoundOffAmount
          : RoundOffAmount // ignore: cast_nullable_to_non_nullable
              as double,
      SelectedPaymode: null == SelectedPaymode
          ? _value.SelectedPaymode
          : SelectedPaymode // ignore: cast_nullable_to_non_nullable
              as String,
      SelectedPaymodeDesc: null == SelectedPaymodeDesc
          ? _value.SelectedPaymodeDesc
          : SelectedPaymodeDesc // ignore: cast_nullable_to_non_nullable
              as String,
      PGChargeInclusiveExclusive: null == PGChargeInclusiveExclusive
          ? _value.PGChargeInclusiveExclusive
          : PGChargeInclusiveExclusive // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PaymentChargesImplCopyWith<$Res>
    implements $PaymentChargesCopyWith<$Res> {
  factory _$$PaymentChargesImplCopyWith(_$PaymentChargesImpl value,
          $Res Function(_$PaymentChargesImpl) then) =
      __$$PaymentChargesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double TotalTransactionAmount,
      double TotalFacilitationCharge,
      double TotalPGCharge,
      double TotalAmountToPay,
      double TotalAmountToPayAfterRoundOff,
      double RoundOffAmount,
      String SelectedPaymode,
      String SelectedPaymodeDesc,
      String PGChargeInclusiveExclusive});
}

/// @nodoc
class __$$PaymentChargesImplCopyWithImpl<$Res>
    extends _$PaymentChargesCopyWithImpl<$Res, _$PaymentChargesImpl>
    implements _$$PaymentChargesImplCopyWith<$Res> {
  __$$PaymentChargesImplCopyWithImpl(
      _$PaymentChargesImpl _value, $Res Function(_$PaymentChargesImpl) _then)
      : super(_value, _then);

  /// Create a copy of PaymentCharges
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? TotalTransactionAmount = null,
    Object? TotalFacilitationCharge = null,
    Object? TotalPGCharge = null,
    Object? TotalAmountToPay = null,
    Object? TotalAmountToPayAfterRoundOff = null,
    Object? RoundOffAmount = null,
    Object? SelectedPaymode = null,
    Object? SelectedPaymodeDesc = null,
    Object? PGChargeInclusiveExclusive = null,
  }) {
    return _then(_$PaymentChargesImpl(
      TotalTransactionAmount: null == TotalTransactionAmount
          ? _value.TotalTransactionAmount
          : TotalTransactionAmount // ignore: cast_nullable_to_non_nullable
              as double,
      TotalFacilitationCharge: null == TotalFacilitationCharge
          ? _value.TotalFacilitationCharge
          : TotalFacilitationCharge // ignore: cast_nullable_to_non_nullable
              as double,
      TotalPGCharge: null == TotalPGCharge
          ? _value.TotalPGCharge
          : TotalPGCharge // ignore: cast_nullable_to_non_nullable
              as double,
      TotalAmountToPay: null == TotalAmountToPay
          ? _value.TotalAmountToPay
          : TotalAmountToPay // ignore: cast_nullable_to_non_nullable
              as double,
      TotalAmountToPayAfterRoundOff: null == TotalAmountToPayAfterRoundOff
          ? _value.TotalAmountToPayAfterRoundOff
          : TotalAmountToPayAfterRoundOff // ignore: cast_nullable_to_non_nullable
              as double,
      RoundOffAmount: null == RoundOffAmount
          ? _value.RoundOffAmount
          : RoundOffAmount // ignore: cast_nullable_to_non_nullable
              as double,
      SelectedPaymode: null == SelectedPaymode
          ? _value.SelectedPaymode
          : SelectedPaymode // ignore: cast_nullable_to_non_nullable
              as String,
      SelectedPaymodeDesc: null == SelectedPaymodeDesc
          ? _value.SelectedPaymodeDesc
          : SelectedPaymodeDesc // ignore: cast_nullable_to_non_nullable
              as String,
      PGChargeInclusiveExclusive: null == PGChargeInclusiveExclusive
          ? _value.PGChargeInclusiveExclusive
          : PGChargeInclusiveExclusive // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PaymentChargesImpl implements _PaymentCharges {
  const _$PaymentChargesImpl(
      {required this.TotalTransactionAmount,
      required this.TotalFacilitationCharge,
      required this.TotalPGCharge,
      required this.TotalAmountToPay,
      required this.TotalAmountToPayAfterRoundOff,
      required this.RoundOffAmount,
      required this.SelectedPaymode,
      required this.SelectedPaymodeDesc,
      required this.PGChargeInclusiveExclusive});

  factory _$PaymentChargesImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaymentChargesImplFromJson(json);

  @override
  final double TotalTransactionAmount;
  @override
  final double TotalFacilitationCharge;
  @override
  final double TotalPGCharge;
  @override
  final double TotalAmountToPay;
  @override
  final double TotalAmountToPayAfterRoundOff;
  @override
  final double RoundOffAmount;
  @override
  final String SelectedPaymode;
  @override
  final String SelectedPaymodeDesc;
  @override
  final String PGChargeInclusiveExclusive;

  @override
  String toString() {
    return 'PaymentCharges(TotalTransactionAmount: $TotalTransactionAmount, TotalFacilitationCharge: $TotalFacilitationCharge, TotalPGCharge: $TotalPGCharge, TotalAmountToPay: $TotalAmountToPay, TotalAmountToPayAfterRoundOff: $TotalAmountToPayAfterRoundOff, RoundOffAmount: $RoundOffAmount, SelectedPaymode: $SelectedPaymode, SelectedPaymodeDesc: $SelectedPaymodeDesc, PGChargeInclusiveExclusive: $PGChargeInclusiveExclusive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentChargesImpl &&
            (identical(other.TotalTransactionAmount, TotalTransactionAmount) ||
                other.TotalTransactionAmount == TotalTransactionAmount) &&
            (identical(
                    other.TotalFacilitationCharge, TotalFacilitationCharge) ||
                other.TotalFacilitationCharge == TotalFacilitationCharge) &&
            (identical(other.TotalPGCharge, TotalPGCharge) ||
                other.TotalPGCharge == TotalPGCharge) &&
            (identical(other.TotalAmountToPay, TotalAmountToPay) ||
                other.TotalAmountToPay == TotalAmountToPay) &&
            (identical(other.TotalAmountToPayAfterRoundOff,
                    TotalAmountToPayAfterRoundOff) ||
                other.TotalAmountToPayAfterRoundOff ==
                    TotalAmountToPayAfterRoundOff) &&
            (identical(other.RoundOffAmount, RoundOffAmount) ||
                other.RoundOffAmount == RoundOffAmount) &&
            (identical(other.SelectedPaymode, SelectedPaymode) ||
                other.SelectedPaymode == SelectedPaymode) &&
            (identical(other.SelectedPaymodeDesc, SelectedPaymodeDesc) ||
                other.SelectedPaymodeDesc == SelectedPaymodeDesc) &&
            (identical(other.PGChargeInclusiveExclusive,
                    PGChargeInclusiveExclusive) ||
                other.PGChargeInclusiveExclusive ==
                    PGChargeInclusiveExclusive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      TotalTransactionAmount,
      TotalFacilitationCharge,
      TotalPGCharge,
      TotalAmountToPay,
      TotalAmountToPayAfterRoundOff,
      RoundOffAmount,
      SelectedPaymode,
      SelectedPaymodeDesc,
      PGChargeInclusiveExclusive);

  /// Create a copy of PaymentCharges
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentChargesImplCopyWith<_$PaymentChargesImpl> get copyWith =>
      __$$PaymentChargesImplCopyWithImpl<_$PaymentChargesImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentChargesImplToJson(
      this,
    );
  }
}

abstract class _PaymentCharges implements PaymentCharges {
  const factory _PaymentCharges(
      {required final double TotalTransactionAmount,
      required final double TotalFacilitationCharge,
      required final double TotalPGCharge,
      required final double TotalAmountToPay,
      required final double TotalAmountToPayAfterRoundOff,
      required final double RoundOffAmount,
      required final String SelectedPaymode,
      required final String SelectedPaymodeDesc,
      required final String PGChargeInclusiveExclusive}) = _$PaymentChargesImpl;

  factory _PaymentCharges.fromJson(Map<String, dynamic> json) =
      _$PaymentChargesImpl.fromJson;

  @override
  double get TotalTransactionAmount;
  @override
  double get TotalFacilitationCharge;
  @override
  double get TotalPGCharge;
  @override
  double get TotalAmountToPay;
  @override
  double get TotalAmountToPayAfterRoundOff;
  @override
  double get RoundOffAmount;
  @override
  String get SelectedPaymode;
  @override
  String get SelectedPaymodeDesc;
  @override
  String get PGChargeInclusiveExclusive;

  /// Create a copy of PaymentCharges
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaymentChargesImplCopyWith<_$PaymentChargesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
