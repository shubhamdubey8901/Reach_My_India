// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PaymentModel _$PaymentModelFromJson(Map<String, dynamic> json) {
  return _PaymentModel.fromJson(json);
}

/// @nodoc
mixin _$PaymentModel {
  PaymentDetailModel get ResponseData => throw _privateConstructorUsedError;
  int get ResponseVal => throw _privateConstructorUsedError;
  String get Reason => throw _privateConstructorUsedError;

  /// Serializes this PaymentModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PaymentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaymentModelCopyWith<PaymentModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentModelCopyWith<$Res> {
  factory $PaymentModelCopyWith(
          PaymentModel value, $Res Function(PaymentModel) then) =
      _$PaymentModelCopyWithImpl<$Res, PaymentModel>;
  @useResult
  $Res call({PaymentDetailModel ResponseData, int ResponseVal, String Reason});

  $PaymentDetailModelCopyWith<$Res> get ResponseData;
}

/// @nodoc
class _$PaymentModelCopyWithImpl<$Res, $Val extends PaymentModel>
    implements $PaymentModelCopyWith<$Res> {
  _$PaymentModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaymentModel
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
              as PaymentDetailModel,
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

  /// Create a copy of PaymentModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PaymentDetailModelCopyWith<$Res> get ResponseData {
    return $PaymentDetailModelCopyWith<$Res>(_value.ResponseData, (value) {
      return _then(_value.copyWith(ResponseData: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PaymentModelImplCopyWith<$Res>
    implements $PaymentModelCopyWith<$Res> {
  factory _$$PaymentModelImplCopyWith(
          _$PaymentModelImpl value, $Res Function(_$PaymentModelImpl) then) =
      __$$PaymentModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({PaymentDetailModel ResponseData, int ResponseVal, String Reason});

  @override
  $PaymentDetailModelCopyWith<$Res> get ResponseData;
}

/// @nodoc
class __$$PaymentModelImplCopyWithImpl<$Res>
    extends _$PaymentModelCopyWithImpl<$Res, _$PaymentModelImpl>
    implements _$$PaymentModelImplCopyWith<$Res> {
  __$$PaymentModelImplCopyWithImpl(
      _$PaymentModelImpl _value, $Res Function(_$PaymentModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of PaymentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ResponseData = null,
    Object? ResponseVal = null,
    Object? Reason = null,
  }) {
    return _then(_$PaymentModelImpl(
      ResponseData: null == ResponseData
          ? _value.ResponseData
          : ResponseData // ignore: cast_nullable_to_non_nullable
              as PaymentDetailModel,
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
class _$PaymentModelImpl implements _PaymentModel {
  const _$PaymentModelImpl(
      {required this.ResponseData,
      required this.ResponseVal,
      required this.Reason});

  factory _$PaymentModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaymentModelImplFromJson(json);

  @override
  final PaymentDetailModel ResponseData;
  @override
  final int ResponseVal;
  @override
  final String Reason;

  @override
  String toString() {
    return 'PaymentModel(ResponseData: $ResponseData, ResponseVal: $ResponseVal, Reason: $Reason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentModelImpl &&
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

  /// Create a copy of PaymentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentModelImplCopyWith<_$PaymentModelImpl> get copyWith =>
      __$$PaymentModelImplCopyWithImpl<_$PaymentModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentModelImplToJson(
      this,
    );
  }
}

abstract class _PaymentModel implements PaymentModel {
  const factory _PaymentModel(
      {required final PaymentDetailModel ResponseData,
      required final int ResponseVal,
      required final String Reason}) = _$PaymentModelImpl;

  factory _PaymentModel.fromJson(Map<String, dynamic> json) =
      _$PaymentModelImpl.fromJson;

  @override
  PaymentDetailModel get ResponseData;
  @override
  int get ResponseVal;
  @override
  String get Reason;

  /// Create a copy of PaymentModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaymentModelImplCopyWith<_$PaymentModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PaymentDetailModel _$PaymentDetailModelFromJson(Map<String, dynamic> json) {
  return _PaymentDetailModel.fromJson(json);
}

/// @nodoc
mixin _$PaymentDetailModel {
  double get DeptCharge => throw _privateConstructorUsedError;
  double get DeptChargeGST => throw _privateConstructorUsedError;
  double get ESTampCertificateCharge => throw _privateConstructorUsedError;
  double get SignatoryBaseCharge => throw _privateConstructorUsedError;
  double get TotalSignatoryCharge => throw _privateConstructorUsedError;
  double get SignatoryChargeGST => throw _privateConstructorUsedError;
  double get CESSPerc => throw _privateConstructorUsedError;
  double get CESSCharge => throw _privateConstructorUsedError;
  double get CESSChargeGST => throw _privateConstructorUsedError;
  double get StampDutyAmount => throw _privateConstructorUsedError;
  double get CMSCharge => throw _privateConstructorUsedError;
  double get TotalDepartmentCharge => throw _privateConstructorUsedError;
  double get TotalAmount => throw _privateConstructorUsedError;
  double get GSTPercentage => throw _privateConstructorUsedError;

  /// Serializes this PaymentDetailModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PaymentDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaymentDetailModelCopyWith<PaymentDetailModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentDetailModelCopyWith<$Res> {
  factory $PaymentDetailModelCopyWith(
          PaymentDetailModel value, $Res Function(PaymentDetailModel) then) =
      _$PaymentDetailModelCopyWithImpl<$Res, PaymentDetailModel>;
  @useResult
  $Res call(
      {double DeptCharge,
      double DeptChargeGST,
      double ESTampCertificateCharge,
      double SignatoryBaseCharge,
      double TotalSignatoryCharge,
      double SignatoryChargeGST,
      double CESSPerc,
      double CESSCharge,
      double CESSChargeGST,
      double StampDutyAmount,
      double CMSCharge,
      double TotalDepartmentCharge,
      double TotalAmount,
      double GSTPercentage});
}

/// @nodoc
class _$PaymentDetailModelCopyWithImpl<$Res, $Val extends PaymentDetailModel>
    implements $PaymentDetailModelCopyWith<$Res> {
  _$PaymentDetailModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaymentDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? DeptCharge = null,
    Object? DeptChargeGST = null,
    Object? ESTampCertificateCharge = null,
    Object? SignatoryBaseCharge = null,
    Object? TotalSignatoryCharge = null,
    Object? SignatoryChargeGST = null,
    Object? CESSPerc = null,
    Object? CESSCharge = null,
    Object? CESSChargeGST = null,
    Object? StampDutyAmount = null,
    Object? CMSCharge = null,
    Object? TotalDepartmentCharge = null,
    Object? TotalAmount = null,
    Object? GSTPercentage = null,
  }) {
    return _then(_value.copyWith(
      DeptCharge: null == DeptCharge
          ? _value.DeptCharge
          : DeptCharge // ignore: cast_nullable_to_non_nullable
              as double,
      DeptChargeGST: null == DeptChargeGST
          ? _value.DeptChargeGST
          : DeptChargeGST // ignore: cast_nullable_to_non_nullable
              as double,
      ESTampCertificateCharge: null == ESTampCertificateCharge
          ? _value.ESTampCertificateCharge
          : ESTampCertificateCharge // ignore: cast_nullable_to_non_nullable
              as double,
      SignatoryBaseCharge: null == SignatoryBaseCharge
          ? _value.SignatoryBaseCharge
          : SignatoryBaseCharge // ignore: cast_nullable_to_non_nullable
              as double,
      TotalSignatoryCharge: null == TotalSignatoryCharge
          ? _value.TotalSignatoryCharge
          : TotalSignatoryCharge // ignore: cast_nullable_to_non_nullable
              as double,
      SignatoryChargeGST: null == SignatoryChargeGST
          ? _value.SignatoryChargeGST
          : SignatoryChargeGST // ignore: cast_nullable_to_non_nullable
              as double,
      CESSPerc: null == CESSPerc
          ? _value.CESSPerc
          : CESSPerc // ignore: cast_nullable_to_non_nullable
              as double,
      CESSCharge: null == CESSCharge
          ? _value.CESSCharge
          : CESSCharge // ignore: cast_nullable_to_non_nullable
              as double,
      CESSChargeGST: null == CESSChargeGST
          ? _value.CESSChargeGST
          : CESSChargeGST // ignore: cast_nullable_to_non_nullable
              as double,
      StampDutyAmount: null == StampDutyAmount
          ? _value.StampDutyAmount
          : StampDutyAmount // ignore: cast_nullable_to_non_nullable
              as double,
      CMSCharge: null == CMSCharge
          ? _value.CMSCharge
          : CMSCharge // ignore: cast_nullable_to_non_nullable
              as double,
      TotalDepartmentCharge: null == TotalDepartmentCharge
          ? _value.TotalDepartmentCharge
          : TotalDepartmentCharge // ignore: cast_nullable_to_non_nullable
              as double,
      TotalAmount: null == TotalAmount
          ? _value.TotalAmount
          : TotalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      GSTPercentage: null == GSTPercentage
          ? _value.GSTPercentage
          : GSTPercentage // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PaymentDetailModelImplCopyWith<$Res>
    implements $PaymentDetailModelCopyWith<$Res> {
  factory _$$PaymentDetailModelImplCopyWith(_$PaymentDetailModelImpl value,
          $Res Function(_$PaymentDetailModelImpl) then) =
      __$$PaymentDetailModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double DeptCharge,
      double DeptChargeGST,
      double ESTampCertificateCharge,
      double SignatoryBaseCharge,
      double TotalSignatoryCharge,
      double SignatoryChargeGST,
      double CESSPerc,
      double CESSCharge,
      double CESSChargeGST,
      double StampDutyAmount,
      double CMSCharge,
      double TotalDepartmentCharge,
      double TotalAmount,
      double GSTPercentage});
}

/// @nodoc
class __$$PaymentDetailModelImplCopyWithImpl<$Res>
    extends _$PaymentDetailModelCopyWithImpl<$Res, _$PaymentDetailModelImpl>
    implements _$$PaymentDetailModelImplCopyWith<$Res> {
  __$$PaymentDetailModelImplCopyWithImpl(_$PaymentDetailModelImpl _value,
      $Res Function(_$PaymentDetailModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of PaymentDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? DeptCharge = null,
    Object? DeptChargeGST = null,
    Object? ESTampCertificateCharge = null,
    Object? SignatoryBaseCharge = null,
    Object? TotalSignatoryCharge = null,
    Object? SignatoryChargeGST = null,
    Object? CESSPerc = null,
    Object? CESSCharge = null,
    Object? CESSChargeGST = null,
    Object? StampDutyAmount = null,
    Object? CMSCharge = null,
    Object? TotalDepartmentCharge = null,
    Object? TotalAmount = null,
    Object? GSTPercentage = null,
  }) {
    return _then(_$PaymentDetailModelImpl(
      DeptCharge: null == DeptCharge
          ? _value.DeptCharge
          : DeptCharge // ignore: cast_nullable_to_non_nullable
              as double,
      DeptChargeGST: null == DeptChargeGST
          ? _value.DeptChargeGST
          : DeptChargeGST // ignore: cast_nullable_to_non_nullable
              as double,
      ESTampCertificateCharge: null == ESTampCertificateCharge
          ? _value.ESTampCertificateCharge
          : ESTampCertificateCharge // ignore: cast_nullable_to_non_nullable
              as double,
      SignatoryBaseCharge: null == SignatoryBaseCharge
          ? _value.SignatoryBaseCharge
          : SignatoryBaseCharge // ignore: cast_nullable_to_non_nullable
              as double,
      TotalSignatoryCharge: null == TotalSignatoryCharge
          ? _value.TotalSignatoryCharge
          : TotalSignatoryCharge // ignore: cast_nullable_to_non_nullable
              as double,
      SignatoryChargeGST: null == SignatoryChargeGST
          ? _value.SignatoryChargeGST
          : SignatoryChargeGST // ignore: cast_nullable_to_non_nullable
              as double,
      CESSPerc: null == CESSPerc
          ? _value.CESSPerc
          : CESSPerc // ignore: cast_nullable_to_non_nullable
              as double,
      CESSCharge: null == CESSCharge
          ? _value.CESSCharge
          : CESSCharge // ignore: cast_nullable_to_non_nullable
              as double,
      CESSChargeGST: null == CESSChargeGST
          ? _value.CESSChargeGST
          : CESSChargeGST // ignore: cast_nullable_to_non_nullable
              as double,
      StampDutyAmount: null == StampDutyAmount
          ? _value.StampDutyAmount
          : StampDutyAmount // ignore: cast_nullable_to_non_nullable
              as double,
      CMSCharge: null == CMSCharge
          ? _value.CMSCharge
          : CMSCharge // ignore: cast_nullable_to_non_nullable
              as double,
      TotalDepartmentCharge: null == TotalDepartmentCharge
          ? _value.TotalDepartmentCharge
          : TotalDepartmentCharge // ignore: cast_nullable_to_non_nullable
              as double,
      TotalAmount: null == TotalAmount
          ? _value.TotalAmount
          : TotalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      GSTPercentage: null == GSTPercentage
          ? _value.GSTPercentage
          : GSTPercentage // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PaymentDetailModelImpl implements _PaymentDetailModel {
  const _$PaymentDetailModelImpl(
      {required this.DeptCharge,
      required this.DeptChargeGST,
      required this.ESTampCertificateCharge,
      required this.SignatoryBaseCharge,
      required this.TotalSignatoryCharge,
      required this.SignatoryChargeGST,
      required this.CESSPerc,
      required this.CESSCharge,
      required this.CESSChargeGST,
      required this.StampDutyAmount,
      required this.CMSCharge,
      required this.TotalDepartmentCharge,
      required this.TotalAmount,
      required this.GSTPercentage});

  factory _$PaymentDetailModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaymentDetailModelImplFromJson(json);

  @override
  final double DeptCharge;
  @override
  final double DeptChargeGST;
  @override
  final double ESTampCertificateCharge;
  @override
  final double SignatoryBaseCharge;
  @override
  final double TotalSignatoryCharge;
  @override
  final double SignatoryChargeGST;
  @override
  final double CESSPerc;
  @override
  final double CESSCharge;
  @override
  final double CESSChargeGST;
  @override
  final double StampDutyAmount;
  @override
  final double CMSCharge;
  @override
  final double TotalDepartmentCharge;
  @override
  final double TotalAmount;
  @override
  final double GSTPercentage;

  @override
  String toString() {
    return 'PaymentDetailModel(DeptCharge: $DeptCharge, DeptChargeGST: $DeptChargeGST, ESTampCertificateCharge: $ESTampCertificateCharge, SignatoryBaseCharge: $SignatoryBaseCharge, TotalSignatoryCharge: $TotalSignatoryCharge, SignatoryChargeGST: $SignatoryChargeGST, CESSPerc: $CESSPerc, CESSCharge: $CESSCharge, CESSChargeGST: $CESSChargeGST, StampDutyAmount: $StampDutyAmount, CMSCharge: $CMSCharge, TotalDepartmentCharge: $TotalDepartmentCharge, TotalAmount: $TotalAmount, GSTPercentage: $GSTPercentage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentDetailModelImpl &&
            (identical(other.DeptCharge, DeptCharge) ||
                other.DeptCharge == DeptCharge) &&
            (identical(other.DeptChargeGST, DeptChargeGST) ||
                other.DeptChargeGST == DeptChargeGST) &&
            (identical(
                    other.ESTampCertificateCharge, ESTampCertificateCharge) ||
                other.ESTampCertificateCharge == ESTampCertificateCharge) &&
            (identical(other.SignatoryBaseCharge, SignatoryBaseCharge) ||
                other.SignatoryBaseCharge == SignatoryBaseCharge) &&
            (identical(other.TotalSignatoryCharge, TotalSignatoryCharge) ||
                other.TotalSignatoryCharge == TotalSignatoryCharge) &&
            (identical(other.SignatoryChargeGST, SignatoryChargeGST) ||
                other.SignatoryChargeGST == SignatoryChargeGST) &&
            (identical(other.CESSPerc, CESSPerc) ||
                other.CESSPerc == CESSPerc) &&
            (identical(other.CESSCharge, CESSCharge) ||
                other.CESSCharge == CESSCharge) &&
            (identical(other.CESSChargeGST, CESSChargeGST) ||
                other.CESSChargeGST == CESSChargeGST) &&
            (identical(other.StampDutyAmount, StampDutyAmount) ||
                other.StampDutyAmount == StampDutyAmount) &&
            (identical(other.CMSCharge, CMSCharge) ||
                other.CMSCharge == CMSCharge) &&
            (identical(other.TotalDepartmentCharge, TotalDepartmentCharge) ||
                other.TotalDepartmentCharge == TotalDepartmentCharge) &&
            (identical(other.TotalAmount, TotalAmount) ||
                other.TotalAmount == TotalAmount) &&
            (identical(other.GSTPercentage, GSTPercentage) ||
                other.GSTPercentage == GSTPercentage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      DeptCharge,
      DeptChargeGST,
      ESTampCertificateCharge,
      SignatoryBaseCharge,
      TotalSignatoryCharge,
      SignatoryChargeGST,
      CESSPerc,
      CESSCharge,
      CESSChargeGST,
      StampDutyAmount,
      CMSCharge,
      TotalDepartmentCharge,
      TotalAmount,
      GSTPercentage);

  /// Create a copy of PaymentDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentDetailModelImplCopyWith<_$PaymentDetailModelImpl> get copyWith =>
      __$$PaymentDetailModelImplCopyWithImpl<_$PaymentDetailModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentDetailModelImplToJson(
      this,
    );
  }
}

abstract class _PaymentDetailModel implements PaymentDetailModel {
  const factory _PaymentDetailModel(
      {required final double DeptCharge,
      required final double DeptChargeGST,
      required final double ESTampCertificateCharge,
      required final double SignatoryBaseCharge,
      required final double TotalSignatoryCharge,
      required final double SignatoryChargeGST,
      required final double CESSPerc,
      required final double CESSCharge,
      required final double CESSChargeGST,
      required final double StampDutyAmount,
      required final double CMSCharge,
      required final double TotalDepartmentCharge,
      required final double TotalAmount,
      required final double GSTPercentage}) = _$PaymentDetailModelImpl;

  factory _PaymentDetailModel.fromJson(Map<String, dynamic> json) =
      _$PaymentDetailModelImpl.fromJson;

  @override
  double get DeptCharge;
  @override
  double get DeptChargeGST;
  @override
  double get ESTampCertificateCharge;
  @override
  double get SignatoryBaseCharge;
  @override
  double get TotalSignatoryCharge;
  @override
  double get SignatoryChargeGST;
  @override
  double get CESSPerc;
  @override
  double get CESSCharge;
  @override
  double get CESSChargeGST;
  @override
  double get StampDutyAmount;
  @override
  double get CMSCharge;
  @override
  double get TotalDepartmentCharge;
  @override
  double get TotalAmount;
  @override
  double get GSTPercentage;

  /// Create a copy of PaymentDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaymentDetailModelImplCopyWith<_$PaymentDetailModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
