// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dde_charges_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PaymentModelWrapper _$PaymentModelWrapperFromJson(Map<String, dynamic> json) {
  return _PaymentModelWrapper.fromJson(json);
}

/// @nodoc
mixin _$PaymentModelWrapper {
  DdeChargesModel get paymentModel => throw _privateConstructorUsedError;
  String get Status => throw _privateConstructorUsedError;
  String? get StatusMessage => throw _privateConstructorUsedError;

  /// Serializes this PaymentModelWrapper to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PaymentModelWrapper
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaymentModelWrapperCopyWith<PaymentModelWrapper> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentModelWrapperCopyWith<$Res> {
  factory $PaymentModelWrapperCopyWith(
          PaymentModelWrapper value, $Res Function(PaymentModelWrapper) then) =
      _$PaymentModelWrapperCopyWithImpl<$Res, PaymentModelWrapper>;
  @useResult
  $Res call(
      {DdeChargesModel paymentModel, String Status, String? StatusMessage});

  $DdeChargesModelCopyWith<$Res> get paymentModel;
}

/// @nodoc
class _$PaymentModelWrapperCopyWithImpl<$Res, $Val extends PaymentModelWrapper>
    implements $PaymentModelWrapperCopyWith<$Res> {
  _$PaymentModelWrapperCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaymentModelWrapper
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? paymentModel = null,
    Object? Status = null,
    Object? StatusMessage = freezed,
  }) {
    return _then(_value.copyWith(
      paymentModel: null == paymentModel
          ? _value.paymentModel
          : paymentModel // ignore: cast_nullable_to_non_nullable
              as DdeChargesModel,
      Status: null == Status
          ? _value.Status
          : Status // ignore: cast_nullable_to_non_nullable
              as String,
      StatusMessage: freezed == StatusMessage
          ? _value.StatusMessage
          : StatusMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of PaymentModelWrapper
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DdeChargesModelCopyWith<$Res> get paymentModel {
    return $DdeChargesModelCopyWith<$Res>(_value.paymentModel, (value) {
      return _then(_value.copyWith(paymentModel: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PaymentModelWrapperImplCopyWith<$Res>
    implements $PaymentModelWrapperCopyWith<$Res> {
  factory _$$PaymentModelWrapperImplCopyWith(_$PaymentModelWrapperImpl value,
          $Res Function(_$PaymentModelWrapperImpl) then) =
      __$$PaymentModelWrapperImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {DdeChargesModel paymentModel, String Status, String? StatusMessage});

  @override
  $DdeChargesModelCopyWith<$Res> get paymentModel;
}

/// @nodoc
class __$$PaymentModelWrapperImplCopyWithImpl<$Res>
    extends _$PaymentModelWrapperCopyWithImpl<$Res, _$PaymentModelWrapperImpl>
    implements _$$PaymentModelWrapperImplCopyWith<$Res> {
  __$$PaymentModelWrapperImplCopyWithImpl(_$PaymentModelWrapperImpl _value,
      $Res Function(_$PaymentModelWrapperImpl) _then)
      : super(_value, _then);

  /// Create a copy of PaymentModelWrapper
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? paymentModel = null,
    Object? Status = null,
    Object? StatusMessage = freezed,
  }) {
    return _then(_$PaymentModelWrapperImpl(
      paymentModel: null == paymentModel
          ? _value.paymentModel
          : paymentModel // ignore: cast_nullable_to_non_nullable
              as DdeChargesModel,
      Status: null == Status
          ? _value.Status
          : Status // ignore: cast_nullable_to_non_nullable
              as String,
      StatusMessage: freezed == StatusMessage
          ? _value.StatusMessage
          : StatusMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PaymentModelWrapperImpl implements _PaymentModelWrapper {
  const _$PaymentModelWrapperImpl(
      {required this.paymentModel, required this.Status, this.StatusMessage});

  factory _$PaymentModelWrapperImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaymentModelWrapperImplFromJson(json);

  @override
  final DdeChargesModel paymentModel;
  @override
  final String Status;
  @override
  final String? StatusMessage;

  @override
  String toString() {
    return 'PaymentModelWrapper(paymentModel: $paymentModel, Status: $Status, StatusMessage: $StatusMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentModelWrapperImpl &&
            (identical(other.paymentModel, paymentModel) ||
                other.paymentModel == paymentModel) &&
            (identical(other.Status, Status) || other.Status == Status) &&
            (identical(other.StatusMessage, StatusMessage) ||
                other.StatusMessage == StatusMessage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, paymentModel, Status, StatusMessage);

  /// Create a copy of PaymentModelWrapper
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentModelWrapperImplCopyWith<_$PaymentModelWrapperImpl> get copyWith =>
      __$$PaymentModelWrapperImplCopyWithImpl<_$PaymentModelWrapperImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentModelWrapperImplToJson(
      this,
    );
  }
}

abstract class _PaymentModelWrapper implements PaymentModelWrapper {
  const factory _PaymentModelWrapper(
      {required final DdeChargesModel paymentModel,
      required final String Status,
      final String? StatusMessage}) = _$PaymentModelWrapperImpl;

  factory _PaymentModelWrapper.fromJson(Map<String, dynamic> json) =
      _$PaymentModelWrapperImpl.fromJson;

  @override
  DdeChargesModel get paymentModel;
  @override
  String get Status;
  @override
  String? get StatusMessage;

  /// Create a copy of PaymentModelWrapper
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaymentModelWrapperImplCopyWith<_$PaymentModelWrapperImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DdeChargesModel _$DdeChargesModelFromJson(Map<String, dynamic> json) {
  return _DdeChargesModel.fromJson(json);
}

/// @nodoc
mixin _$DdeChargesModel {
  String get UniquePaymentRequestId => throw _privateConstructorUsedError;
  bool get IsPaymentDone => throw _privateConstructorUsedError;
  String get AgencyCode => throw _privateConstructorUsedError;
  double get Amount => throw _privateConstructorUsedError;
  String get ApplicationNumber =>
      throw _privateConstructorUsedError; // Newly added field
  String? get UserFirstName => throw _privateConstructorUsedError;
  String? get UserEmail => throw _privateConstructorUsedError;
  String? get UserMobileNo => throw _privateConstructorUsedError;
  dynamic? get paymentResponseModel => throw _privateConstructorUsedError;

  /// Serializes this DdeChargesModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DdeChargesModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DdeChargesModelCopyWith<DdeChargesModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DdeChargesModelCopyWith<$Res> {
  factory $DdeChargesModelCopyWith(
          DdeChargesModel value, $Res Function(DdeChargesModel) then) =
      _$DdeChargesModelCopyWithImpl<$Res, DdeChargesModel>;
  @useResult
  $Res call(
      {String UniquePaymentRequestId,
      bool IsPaymentDone,
      String AgencyCode,
      double Amount,
      String ApplicationNumber,
      String? UserFirstName,
      String? UserEmail,
      String? UserMobileNo,
      dynamic? paymentResponseModel});
}

/// @nodoc
class _$DdeChargesModelCopyWithImpl<$Res, $Val extends DdeChargesModel>
    implements $DdeChargesModelCopyWith<$Res> {
  _$DdeChargesModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DdeChargesModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? UniquePaymentRequestId = null,
    Object? IsPaymentDone = null,
    Object? AgencyCode = null,
    Object? Amount = null,
    Object? ApplicationNumber = null,
    Object? UserFirstName = freezed,
    Object? UserEmail = freezed,
    Object? UserMobileNo = freezed,
    Object? paymentResponseModel = freezed,
  }) {
    return _then(_value.copyWith(
      UniquePaymentRequestId: null == UniquePaymentRequestId
          ? _value.UniquePaymentRequestId
          : UniquePaymentRequestId // ignore: cast_nullable_to_non_nullable
              as String,
      IsPaymentDone: null == IsPaymentDone
          ? _value.IsPaymentDone
          : IsPaymentDone // ignore: cast_nullable_to_non_nullable
              as bool,
      AgencyCode: null == AgencyCode
          ? _value.AgencyCode
          : AgencyCode // ignore: cast_nullable_to_non_nullable
              as String,
      Amount: null == Amount
          ? _value.Amount
          : Amount // ignore: cast_nullable_to_non_nullable
              as double,
      ApplicationNumber: null == ApplicationNumber
          ? _value.ApplicationNumber
          : ApplicationNumber // ignore: cast_nullable_to_non_nullable
              as String,
      UserFirstName: freezed == UserFirstName
          ? _value.UserFirstName
          : UserFirstName // ignore: cast_nullable_to_non_nullable
              as String?,
      UserEmail: freezed == UserEmail
          ? _value.UserEmail
          : UserEmail // ignore: cast_nullable_to_non_nullable
              as String?,
      UserMobileNo: freezed == UserMobileNo
          ? _value.UserMobileNo
          : UserMobileNo // ignore: cast_nullable_to_non_nullable
              as String?,
      paymentResponseModel: freezed == paymentResponseModel
          ? _value.paymentResponseModel
          : paymentResponseModel // ignore: cast_nullable_to_non_nullable
              as dynamic?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DdeChargesModelImplCopyWith<$Res>
    implements $DdeChargesModelCopyWith<$Res> {
  factory _$$DdeChargesModelImplCopyWith(_$DdeChargesModelImpl value,
          $Res Function(_$DdeChargesModelImpl) then) =
      __$$DdeChargesModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String UniquePaymentRequestId,
      bool IsPaymentDone,
      String AgencyCode,
      double Amount,
      String ApplicationNumber,
      String? UserFirstName,
      String? UserEmail,
      String? UserMobileNo,
      dynamic? paymentResponseModel});
}

/// @nodoc
class __$$DdeChargesModelImplCopyWithImpl<$Res>
    extends _$DdeChargesModelCopyWithImpl<$Res, _$DdeChargesModelImpl>
    implements _$$DdeChargesModelImplCopyWith<$Res> {
  __$$DdeChargesModelImplCopyWithImpl(
      _$DdeChargesModelImpl _value, $Res Function(_$DdeChargesModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of DdeChargesModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? UniquePaymentRequestId = null,
    Object? IsPaymentDone = null,
    Object? AgencyCode = null,
    Object? Amount = null,
    Object? ApplicationNumber = null,
    Object? UserFirstName = freezed,
    Object? UserEmail = freezed,
    Object? UserMobileNo = freezed,
    Object? paymentResponseModel = freezed,
  }) {
    return _then(_$DdeChargesModelImpl(
      UniquePaymentRequestId: null == UniquePaymentRequestId
          ? _value.UniquePaymentRequestId
          : UniquePaymentRequestId // ignore: cast_nullable_to_non_nullable
              as String,
      IsPaymentDone: null == IsPaymentDone
          ? _value.IsPaymentDone
          : IsPaymentDone // ignore: cast_nullable_to_non_nullable
              as bool,
      AgencyCode: null == AgencyCode
          ? _value.AgencyCode
          : AgencyCode // ignore: cast_nullable_to_non_nullable
              as String,
      Amount: null == Amount
          ? _value.Amount
          : Amount // ignore: cast_nullable_to_non_nullable
              as double,
      ApplicationNumber: null == ApplicationNumber
          ? _value.ApplicationNumber
          : ApplicationNumber // ignore: cast_nullable_to_non_nullable
              as String,
      UserFirstName: freezed == UserFirstName
          ? _value.UserFirstName
          : UserFirstName // ignore: cast_nullable_to_non_nullable
              as String?,
      UserEmail: freezed == UserEmail
          ? _value.UserEmail
          : UserEmail // ignore: cast_nullable_to_non_nullable
              as String?,
      UserMobileNo: freezed == UserMobileNo
          ? _value.UserMobileNo
          : UserMobileNo // ignore: cast_nullable_to_non_nullable
              as String?,
      paymentResponseModel: freezed == paymentResponseModel
          ? _value.paymentResponseModel
          : paymentResponseModel // ignore: cast_nullable_to_non_nullable
              as dynamic?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DdeChargesModelImpl implements _DdeChargesModel {
  const _$DdeChargesModelImpl(
      {required this.UniquePaymentRequestId,
      required this.IsPaymentDone,
      required this.AgencyCode,
      required this.Amount,
      required this.ApplicationNumber,
      this.UserFirstName,
      this.UserEmail,
      this.UserMobileNo,
      this.paymentResponseModel});

  factory _$DdeChargesModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DdeChargesModelImplFromJson(json);

  @override
  final String UniquePaymentRequestId;
  @override
  final bool IsPaymentDone;
  @override
  final String AgencyCode;
  @override
  final double Amount;
  @override
  final String ApplicationNumber;
// Newly added field
  @override
  final String? UserFirstName;
  @override
  final String? UserEmail;
  @override
  final String? UserMobileNo;
  @override
  final dynamic? paymentResponseModel;

  @override
  String toString() {
    return 'DdeChargesModel(UniquePaymentRequestId: $UniquePaymentRequestId, IsPaymentDone: $IsPaymentDone, AgencyCode: $AgencyCode, Amount: $Amount, ApplicationNumber: $ApplicationNumber, UserFirstName: $UserFirstName, UserEmail: $UserEmail, UserMobileNo: $UserMobileNo, paymentResponseModel: $paymentResponseModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DdeChargesModelImpl &&
            (identical(other.UniquePaymentRequestId, UniquePaymentRequestId) ||
                other.UniquePaymentRequestId == UniquePaymentRequestId) &&
            (identical(other.IsPaymentDone, IsPaymentDone) ||
                other.IsPaymentDone == IsPaymentDone) &&
            (identical(other.AgencyCode, AgencyCode) ||
                other.AgencyCode == AgencyCode) &&
            (identical(other.Amount, Amount) || other.Amount == Amount) &&
            (identical(other.ApplicationNumber, ApplicationNumber) ||
                other.ApplicationNumber == ApplicationNumber) &&
            (identical(other.UserFirstName, UserFirstName) ||
                other.UserFirstName == UserFirstName) &&
            (identical(other.UserEmail, UserEmail) ||
                other.UserEmail == UserEmail) &&
            (identical(other.UserMobileNo, UserMobileNo) ||
                other.UserMobileNo == UserMobileNo) &&
            const DeepCollectionEquality()
                .equals(other.paymentResponseModel, paymentResponseModel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      UniquePaymentRequestId,
      IsPaymentDone,
      AgencyCode,
      Amount,
      ApplicationNumber,
      UserFirstName,
      UserEmail,
      UserMobileNo,
      const DeepCollectionEquality().hash(paymentResponseModel));

  /// Create a copy of DdeChargesModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DdeChargesModelImplCopyWith<_$DdeChargesModelImpl> get copyWith =>
      __$$DdeChargesModelImplCopyWithImpl<_$DdeChargesModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DdeChargesModelImplToJson(
      this,
    );
  }
}

abstract class _DdeChargesModel implements DdeChargesModel {
  const factory _DdeChargesModel(
      {required final String UniquePaymentRequestId,
      required final bool IsPaymentDone,
      required final String AgencyCode,
      required final double Amount,
      required final String ApplicationNumber,
      final String? UserFirstName,
      final String? UserEmail,
      final String? UserMobileNo,
      final dynamic? paymentResponseModel}) = _$DdeChargesModelImpl;

  factory _DdeChargesModel.fromJson(Map<String, dynamic> json) =
      _$DdeChargesModelImpl.fromJson;

  @override
  String get UniquePaymentRequestId;
  @override
  bool get IsPaymentDone;
  @override
  String get AgencyCode;
  @override
  double get Amount;
  @override
  String get ApplicationNumber; // Newly added field
  @override
  String? get UserFirstName;
  @override
  String? get UserEmail;
  @override
  String? get UserMobileNo;
  @override
  dynamic? get paymentResponseModel;

  /// Create a copy of DdeChargesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DdeChargesModelImplCopyWith<_$DdeChargesModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
