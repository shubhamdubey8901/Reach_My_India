// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'generateotp_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GenerateOtpResponseModel _$GenerateOtpResponseModelFromJson(
    Map<String, dynamic> json) {
  return _GenerateOtpResponseModel.fromJson(json);
}

/// @nodoc
mixin _$GenerateOtpResponseModel {
  String get responseData => throw _privateConstructorUsedError;
  int get responseVal => throw _privateConstructorUsedError;
  String get reason => throw _privateConstructorUsedError;

  /// Serializes this GenerateOtpResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GenerateOtpResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GenerateOtpResponseModelCopyWith<GenerateOtpResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GenerateOtpResponseModelCopyWith<$Res> {
  factory $GenerateOtpResponseModelCopyWith(GenerateOtpResponseModel value,
          $Res Function(GenerateOtpResponseModel) then) =
      _$GenerateOtpResponseModelCopyWithImpl<$Res, GenerateOtpResponseModel>;
  @useResult
  $Res call({String responseData, int responseVal, String reason});
}

/// @nodoc
class _$GenerateOtpResponseModelCopyWithImpl<$Res,
        $Val extends GenerateOtpResponseModel>
    implements $GenerateOtpResponseModelCopyWith<$Res> {
  _$GenerateOtpResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GenerateOtpResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? responseData = null,
    Object? responseVal = null,
    Object? reason = null,
  }) {
    return _then(_value.copyWith(
      responseData: null == responseData
          ? _value.responseData
          : responseData // ignore: cast_nullable_to_non_nullable
              as String,
      responseVal: null == responseVal
          ? _value.responseVal
          : responseVal // ignore: cast_nullable_to_non_nullable
              as int,
      reason: null == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GenerateOtpResponseModelImplCopyWith<$Res>
    implements $GenerateOtpResponseModelCopyWith<$Res> {
  factory _$$GenerateOtpResponseModelImplCopyWith(
          _$GenerateOtpResponseModelImpl value,
          $Res Function(_$GenerateOtpResponseModelImpl) then) =
      __$$GenerateOtpResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String responseData, int responseVal, String reason});
}

/// @nodoc
class __$$GenerateOtpResponseModelImplCopyWithImpl<$Res>
    extends _$GenerateOtpResponseModelCopyWithImpl<$Res,
        _$GenerateOtpResponseModelImpl>
    implements _$$GenerateOtpResponseModelImplCopyWith<$Res> {
  __$$GenerateOtpResponseModelImplCopyWithImpl(
      _$GenerateOtpResponseModelImpl _value,
      $Res Function(_$GenerateOtpResponseModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of GenerateOtpResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? responseData = null,
    Object? responseVal = null,
    Object? reason = null,
  }) {
    return _then(_$GenerateOtpResponseModelImpl(
      responseData: null == responseData
          ? _value.responseData
          : responseData // ignore: cast_nullable_to_non_nullable
              as String,
      responseVal: null == responseVal
          ? _value.responseVal
          : responseVal // ignore: cast_nullable_to_non_nullable
              as int,
      reason: null == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GenerateOtpResponseModelImpl implements _GenerateOtpResponseModel {
  const _$GenerateOtpResponseModelImpl(
      {required this.responseData,
      required this.responseVal,
      required this.reason});

  factory _$GenerateOtpResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$GenerateOtpResponseModelImplFromJson(json);

  @override
  final String responseData;
  @override
  final int responseVal;
  @override
  final String reason;

  @override
  String toString() {
    return 'GenerateOtpResponseModel(responseData: $responseData, responseVal: $responseVal, reason: $reason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GenerateOtpResponseModelImpl &&
            (identical(other.responseData, responseData) ||
                other.responseData == responseData) &&
            (identical(other.responseVal, responseVal) ||
                other.responseVal == responseVal) &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, responseData, responseVal, reason);

  /// Create a copy of GenerateOtpResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GenerateOtpResponseModelImplCopyWith<_$GenerateOtpResponseModelImpl>
      get copyWith => __$$GenerateOtpResponseModelImplCopyWithImpl<
          _$GenerateOtpResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GenerateOtpResponseModelImplToJson(
      this,
    );
  }
}

abstract class _GenerateOtpResponseModel implements GenerateOtpResponseModel {
  const factory _GenerateOtpResponseModel(
      {required final String responseData,
      required final int responseVal,
      required final String reason}) = _$GenerateOtpResponseModelImpl;

  factory _GenerateOtpResponseModel.fromJson(Map<String, dynamic> json) =
      _$GenerateOtpResponseModelImpl.fromJson;

  @override
  String get responseData;
  @override
  int get responseVal;
  @override
  String get reason;

  /// Create a copy of GenerateOtpResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GenerateOtpResponseModelImplCopyWith<_$GenerateOtpResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
