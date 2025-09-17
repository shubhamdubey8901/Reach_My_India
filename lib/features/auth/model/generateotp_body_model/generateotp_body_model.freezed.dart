// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'generateotp_body_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GenerateOtpApiBodyModel _$GenerateOtpApiBodyModelFromJson(
    Map<String, dynamic> json) {
  return _GenerateOtpApiBodyModel.fromJson(json);
}

/// @nodoc
mixin _$GenerateOtpApiBodyModel {
  String get Type => throw _privateConstructorUsedError;
  String get SendTo => throw _privateConstructorUsedError;

  /// Serializes this GenerateOtpApiBodyModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GenerateOtpApiBodyModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GenerateOtpApiBodyModelCopyWith<GenerateOtpApiBodyModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GenerateOtpApiBodyModelCopyWith<$Res> {
  factory $GenerateOtpApiBodyModelCopyWith(GenerateOtpApiBodyModel value,
          $Res Function(GenerateOtpApiBodyModel) then) =
      _$GenerateOtpApiBodyModelCopyWithImpl<$Res, GenerateOtpApiBodyModel>;
  @useResult
  $Res call({String Type, String SendTo});
}

/// @nodoc
class _$GenerateOtpApiBodyModelCopyWithImpl<$Res,
        $Val extends GenerateOtpApiBodyModel>
    implements $GenerateOtpApiBodyModelCopyWith<$Res> {
  _$GenerateOtpApiBodyModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GenerateOtpApiBodyModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? Type = null,
    Object? SendTo = null,
  }) {
    return _then(_value.copyWith(
      Type: null == Type
          ? _value.Type
          : Type // ignore: cast_nullable_to_non_nullable
              as String,
      SendTo: null == SendTo
          ? _value.SendTo
          : SendTo // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GenerateOtpApiBodyModelImplCopyWith<$Res>
    implements $GenerateOtpApiBodyModelCopyWith<$Res> {
  factory _$$GenerateOtpApiBodyModelImplCopyWith(
          _$GenerateOtpApiBodyModelImpl value,
          $Res Function(_$GenerateOtpApiBodyModelImpl) then) =
      __$$GenerateOtpApiBodyModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String Type, String SendTo});
}

/// @nodoc
class __$$GenerateOtpApiBodyModelImplCopyWithImpl<$Res>
    extends _$GenerateOtpApiBodyModelCopyWithImpl<$Res,
        _$GenerateOtpApiBodyModelImpl>
    implements _$$GenerateOtpApiBodyModelImplCopyWith<$Res> {
  __$$GenerateOtpApiBodyModelImplCopyWithImpl(
      _$GenerateOtpApiBodyModelImpl _value,
      $Res Function(_$GenerateOtpApiBodyModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of GenerateOtpApiBodyModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? Type = null,
    Object? SendTo = null,
  }) {
    return _then(_$GenerateOtpApiBodyModelImpl(
      Type: null == Type
          ? _value.Type
          : Type // ignore: cast_nullable_to_non_nullable
              as String,
      SendTo: null == SendTo
          ? _value.SendTo
          : SendTo // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GenerateOtpApiBodyModelImpl implements _GenerateOtpApiBodyModel {
  const _$GenerateOtpApiBodyModelImpl(
      {required this.Type, required this.SendTo});

  factory _$GenerateOtpApiBodyModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$GenerateOtpApiBodyModelImplFromJson(json);

  @override
  final String Type;
  @override
  final String SendTo;

  @override
  String toString() {
    return 'GenerateOtpApiBodyModel(Type: $Type, SendTo: $SendTo)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GenerateOtpApiBodyModelImpl &&
            (identical(other.Type, Type) || other.Type == Type) &&
            (identical(other.SendTo, SendTo) || other.SendTo == SendTo));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, Type, SendTo);

  /// Create a copy of GenerateOtpApiBodyModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GenerateOtpApiBodyModelImplCopyWith<_$GenerateOtpApiBodyModelImpl>
      get copyWith => __$$GenerateOtpApiBodyModelImplCopyWithImpl<
          _$GenerateOtpApiBodyModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GenerateOtpApiBodyModelImplToJson(
      this,
    );
  }
}

abstract class _GenerateOtpApiBodyModel implements GenerateOtpApiBodyModel {
  const factory _GenerateOtpApiBodyModel(
      {required final String Type,
      required final String SendTo}) = _$GenerateOtpApiBodyModelImpl;

  factory _GenerateOtpApiBodyModel.fromJson(Map<String, dynamic> json) =
      _$GenerateOtpApiBodyModelImpl.fromJson;

  @override
  String get Type;
  @override
  String get SendTo;

  /// Create a copy of GenerateOtpApiBodyModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GenerateOtpApiBodyModelImplCopyWith<_$GenerateOtpApiBodyModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
