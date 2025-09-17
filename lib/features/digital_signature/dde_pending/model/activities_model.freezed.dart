// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'activities_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ActivitiesModel _$ActivitiesModelFromJson(Map<String, dynamic> json) {
  return _ActivitiesModel.fromJson(json);
}

/// @nodoc
mixin _$ActivitiesModel {
  String get state => throw _privateConstructorUsedError;
  @JsonKey(name: 'e_stamp_flag')
  String get eStampFlag => throw _privateConstructorUsedError;
  @JsonKey(name: 'stamp_duty_amount')
  int get stampDutyAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'consideration_price')
  int get considerationPrice => throw _privateConstructorUsedError;
  @JsonKey(name: 'individual_or_commercial')
  String get individualOrCommercial => throw _privateConstructorUsedError;

  /// Serializes this ActivitiesModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ActivitiesModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ActivitiesModelCopyWith<ActivitiesModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ActivitiesModelCopyWith<$Res> {
  factory $ActivitiesModelCopyWith(
          ActivitiesModel value, $Res Function(ActivitiesModel) then) =
      _$ActivitiesModelCopyWithImpl<$Res, ActivitiesModel>;
  @useResult
  $Res call(
      {String state,
      @JsonKey(name: 'e_stamp_flag') String eStampFlag,
      @JsonKey(name: 'stamp_duty_amount') int stampDutyAmount,
      @JsonKey(name: 'consideration_price') int considerationPrice,
      @JsonKey(name: 'individual_or_commercial')
      String individualOrCommercial});
}

/// @nodoc
class _$ActivitiesModelCopyWithImpl<$Res, $Val extends ActivitiesModel>
    implements $ActivitiesModelCopyWith<$Res> {
  _$ActivitiesModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ActivitiesModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? state = null,
    Object? eStampFlag = null,
    Object? stampDutyAmount = null,
    Object? considerationPrice = null,
    Object? individualOrCommercial = null,
  }) {
    return _then(_value.copyWith(
      state: null == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String,
      eStampFlag: null == eStampFlag
          ? _value.eStampFlag
          : eStampFlag // ignore: cast_nullable_to_non_nullable
              as String,
      stampDutyAmount: null == stampDutyAmount
          ? _value.stampDutyAmount
          : stampDutyAmount // ignore: cast_nullable_to_non_nullable
              as int,
      considerationPrice: null == considerationPrice
          ? _value.considerationPrice
          : considerationPrice // ignore: cast_nullable_to_non_nullable
              as int,
      individualOrCommercial: null == individualOrCommercial
          ? _value.individualOrCommercial
          : individualOrCommercial // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ActivitiesModelImplCopyWith<$Res>
    implements $ActivitiesModelCopyWith<$Res> {
  factory _$$ActivitiesModelImplCopyWith(_$ActivitiesModelImpl value,
          $Res Function(_$ActivitiesModelImpl) then) =
      __$$ActivitiesModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String state,
      @JsonKey(name: 'e_stamp_flag') String eStampFlag,
      @JsonKey(name: 'stamp_duty_amount') int stampDutyAmount,
      @JsonKey(name: 'consideration_price') int considerationPrice,
      @JsonKey(name: 'individual_or_commercial')
      String individualOrCommercial});
}

/// @nodoc
class __$$ActivitiesModelImplCopyWithImpl<$Res>
    extends _$ActivitiesModelCopyWithImpl<$Res, _$ActivitiesModelImpl>
    implements _$$ActivitiesModelImplCopyWith<$Res> {
  __$$ActivitiesModelImplCopyWithImpl(
      _$ActivitiesModelImpl _value, $Res Function(_$ActivitiesModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ActivitiesModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? state = null,
    Object? eStampFlag = null,
    Object? stampDutyAmount = null,
    Object? considerationPrice = null,
    Object? individualOrCommercial = null,
  }) {
    return _then(_$ActivitiesModelImpl(
      state: null == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String,
      eStampFlag: null == eStampFlag
          ? _value.eStampFlag
          : eStampFlag // ignore: cast_nullable_to_non_nullable
              as String,
      stampDutyAmount: null == stampDutyAmount
          ? _value.stampDutyAmount
          : stampDutyAmount // ignore: cast_nullable_to_non_nullable
              as int,
      considerationPrice: null == considerationPrice
          ? _value.considerationPrice
          : considerationPrice // ignore: cast_nullable_to_non_nullable
              as int,
      individualOrCommercial: null == individualOrCommercial
          ? _value.individualOrCommercial
          : individualOrCommercial // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ActivitiesModelImpl implements _ActivitiesModel {
  const _$ActivitiesModelImpl(
      {required this.state,
      @JsonKey(name: 'e_stamp_flag') required this.eStampFlag,
      @JsonKey(name: 'stamp_duty_amount') required this.stampDutyAmount,
      @JsonKey(name: 'consideration_price') required this.considerationPrice,
      @JsonKey(name: 'individual_or_commercial')
      required this.individualOrCommercial});

  factory _$ActivitiesModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ActivitiesModelImplFromJson(json);

  @override
  final String state;
  @override
  @JsonKey(name: 'e_stamp_flag')
  final String eStampFlag;
  @override
  @JsonKey(name: 'stamp_duty_amount')
  final int stampDutyAmount;
  @override
  @JsonKey(name: 'consideration_price')
  final int considerationPrice;
  @override
  @JsonKey(name: 'individual_or_commercial')
  final String individualOrCommercial;

  @override
  String toString() {
    return 'ActivitiesModel(state: $state, eStampFlag: $eStampFlag, stampDutyAmount: $stampDutyAmount, considerationPrice: $considerationPrice, individualOrCommercial: $individualOrCommercial)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ActivitiesModelImpl &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.eStampFlag, eStampFlag) ||
                other.eStampFlag == eStampFlag) &&
            (identical(other.stampDutyAmount, stampDutyAmount) ||
                other.stampDutyAmount == stampDutyAmount) &&
            (identical(other.considerationPrice, considerationPrice) ||
                other.considerationPrice == considerationPrice) &&
            (identical(other.individualOrCommercial, individualOrCommercial) ||
                other.individualOrCommercial == individualOrCommercial));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, state, eStampFlag,
      stampDutyAmount, considerationPrice, individualOrCommercial);

  /// Create a copy of ActivitiesModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ActivitiesModelImplCopyWith<_$ActivitiesModelImpl> get copyWith =>
      __$$ActivitiesModelImplCopyWithImpl<_$ActivitiesModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ActivitiesModelImplToJson(
      this,
    );
  }
}

abstract class _ActivitiesModel implements ActivitiesModel {
  const factory _ActivitiesModel(
      {required final String state,
      @JsonKey(name: 'e_stamp_flag') required final String eStampFlag,
      @JsonKey(name: 'stamp_duty_amount') required final int stampDutyAmount,
      @JsonKey(name: 'consideration_price')
      required final int considerationPrice,
      @JsonKey(name: 'individual_or_commercial')
      required final String individualOrCommercial}) = _$ActivitiesModelImpl;

  factory _ActivitiesModel.fromJson(Map<String, dynamic> json) =
      _$ActivitiesModelImpl.fromJson;

  @override
  String get state;
  @override
  @JsonKey(name: 'e_stamp_flag')
  String get eStampFlag;
  @override
  @JsonKey(name: 'stamp_duty_amount')
  int get stampDutyAmount;
  @override
  @JsonKey(name: 'consideration_price')
  int get considerationPrice;
  @override
  @JsonKey(name: 'individual_or_commercial')
  String get individualOrCommercial;

  /// Create a copy of ActivitiesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ActivitiesModelImplCopyWith<_$ActivitiesModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
