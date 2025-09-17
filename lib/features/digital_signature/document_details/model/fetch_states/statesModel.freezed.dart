// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'statesModel.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

StatesModel _$StatesModelFromJson(Map<String, dynamic> json) {
  return _StatesModel.fromJson(json);
}

/// @nodoc
mixin _$StatesModel {
  String get StateName => throw _privateConstructorUsedError;
  String get StateCode => throw _privateConstructorUsedError;
  String get tranActive => throw _privateConstructorUsedError;
  String get reportActive => throw _privateConstructorUsedError;

  /// Serializes this StatesModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StatesModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StatesModelCopyWith<StatesModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StatesModelCopyWith<$Res> {
  factory $StatesModelCopyWith(
          StatesModel value, $Res Function(StatesModel) then) =
      _$StatesModelCopyWithImpl<$Res, StatesModel>;
  @useResult
  $Res call(
      {String StateName,
      String StateCode,
      String tranActive,
      String reportActive});
}

/// @nodoc
class _$StatesModelCopyWithImpl<$Res, $Val extends StatesModel>
    implements $StatesModelCopyWith<$Res> {
  _$StatesModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StatesModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? StateName = null,
    Object? StateCode = null,
    Object? tranActive = null,
    Object? reportActive = null,
  }) {
    return _then(_value.copyWith(
      StateName: null == StateName
          ? _value.StateName
          : StateName // ignore: cast_nullable_to_non_nullable
              as String,
      StateCode: null == StateCode
          ? _value.StateCode
          : StateCode // ignore: cast_nullable_to_non_nullable
              as String,
      tranActive: null == tranActive
          ? _value.tranActive
          : tranActive // ignore: cast_nullable_to_non_nullable
              as String,
      reportActive: null == reportActive
          ? _value.reportActive
          : reportActive // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StatesModelImplCopyWith<$Res>
    implements $StatesModelCopyWith<$Res> {
  factory _$$StatesModelImplCopyWith(
          _$StatesModelImpl value, $Res Function(_$StatesModelImpl) then) =
      __$$StatesModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String StateName,
      String StateCode,
      String tranActive,
      String reportActive});
}

/// @nodoc
class __$$StatesModelImplCopyWithImpl<$Res>
    extends _$StatesModelCopyWithImpl<$Res, _$StatesModelImpl>
    implements _$$StatesModelImplCopyWith<$Res> {
  __$$StatesModelImplCopyWithImpl(
      _$StatesModelImpl _value, $Res Function(_$StatesModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of StatesModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? StateName = null,
    Object? StateCode = null,
    Object? tranActive = null,
    Object? reportActive = null,
  }) {
    return _then(_$StatesModelImpl(
      StateName: null == StateName
          ? _value.StateName
          : StateName // ignore: cast_nullable_to_non_nullable
              as String,
      StateCode: null == StateCode
          ? _value.StateCode
          : StateCode // ignore: cast_nullable_to_non_nullable
              as String,
      tranActive: null == tranActive
          ? _value.tranActive
          : tranActive // ignore: cast_nullable_to_non_nullable
              as String,
      reportActive: null == reportActive
          ? _value.reportActive
          : reportActive // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StatesModelImpl implements _StatesModel {
  const _$StatesModelImpl(
      {required this.StateName,
      required this.StateCode,
      required this.tranActive,
      required this.reportActive});

  factory _$StatesModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$StatesModelImplFromJson(json);

  @override
  final String StateName;
  @override
  final String StateCode;
  @override
  final String tranActive;
  @override
  final String reportActive;

  @override
  String toString() {
    return 'StatesModel(StateName: $StateName, StateCode: $StateCode, tranActive: $tranActive, reportActive: $reportActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StatesModelImpl &&
            (identical(other.StateName, StateName) ||
                other.StateName == StateName) &&
            (identical(other.StateCode, StateCode) ||
                other.StateCode == StateCode) &&
            (identical(other.tranActive, tranActive) ||
                other.tranActive == tranActive) &&
            (identical(other.reportActive, reportActive) ||
                other.reportActive == reportActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, StateName, StateCode, tranActive, reportActive);

  /// Create a copy of StatesModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StatesModelImplCopyWith<_$StatesModelImpl> get copyWith =>
      __$$StatesModelImplCopyWithImpl<_$StatesModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StatesModelImplToJson(
      this,
    );
  }
}

abstract class _StatesModel implements StatesModel {
  const factory _StatesModel(
      {required final String StateName,
      required final String StateCode,
      required final String tranActive,
      required final String reportActive}) = _$StatesModelImpl;

  factory _StatesModel.fromJson(Map<String, dynamic> json) =
      _$StatesModelImpl.fromJson;

  @override
  String get StateName;
  @override
  String get StateCode;
  @override
  String get tranActive;
  @override
  String get reportActive;

  /// Create a copy of StatesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StatesModelImplCopyWith<_$StatesModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
