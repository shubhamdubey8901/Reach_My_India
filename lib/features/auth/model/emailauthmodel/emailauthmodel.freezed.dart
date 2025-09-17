// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'emailauthmodel.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

EmailAuthModel _$EmailAuthModelFromJson(Map<String, dynamic> json) {
  return _EmailAuthModel.fromJson(json);
}

/// @nodoc
mixin _$EmailAuthModel {
  String get email => throw _privateConstructorUsedError;
  String get otp => throw _privateConstructorUsedError;

  /// Serializes this EmailAuthModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EmailAuthModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EmailAuthModelCopyWith<EmailAuthModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmailAuthModelCopyWith<$Res> {
  factory $EmailAuthModelCopyWith(
          EmailAuthModel value, $Res Function(EmailAuthModel) then) =
      _$EmailAuthModelCopyWithImpl<$Res, EmailAuthModel>;
  @useResult
  $Res call({String email, String otp});
}

/// @nodoc
class _$EmailAuthModelCopyWithImpl<$Res, $Val extends EmailAuthModel>
    implements $EmailAuthModelCopyWith<$Res> {
  _$EmailAuthModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EmailAuthModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? otp = null,
  }) {
    return _then(_value.copyWith(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      otp: null == otp
          ? _value.otp
          : otp // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EmailAuthModelImplCopyWith<$Res>
    implements $EmailAuthModelCopyWith<$Res> {
  factory _$$EmailAuthModelImplCopyWith(_$EmailAuthModelImpl value,
          $Res Function(_$EmailAuthModelImpl) then) =
      __$$EmailAuthModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String email, String otp});
}

/// @nodoc
class __$$EmailAuthModelImplCopyWithImpl<$Res>
    extends _$EmailAuthModelCopyWithImpl<$Res, _$EmailAuthModelImpl>
    implements _$$EmailAuthModelImplCopyWith<$Res> {
  __$$EmailAuthModelImplCopyWithImpl(
      _$EmailAuthModelImpl _value, $Res Function(_$EmailAuthModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of EmailAuthModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? otp = null,
  }) {
    return _then(_$EmailAuthModelImpl(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      otp: null == otp
          ? _value.otp
          : otp // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EmailAuthModelImpl implements _EmailAuthModel {
  const _$EmailAuthModelImpl({required this.email, required this.otp});

  factory _$EmailAuthModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$EmailAuthModelImplFromJson(json);

  @override
  final String email;
  @override
  final String otp;

  @override
  String toString() {
    return 'EmailAuthModel(email: $email, otp: $otp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmailAuthModelImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.otp, otp) || other.otp == otp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, email, otp);

  /// Create a copy of EmailAuthModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EmailAuthModelImplCopyWith<_$EmailAuthModelImpl> get copyWith =>
      __$$EmailAuthModelImplCopyWithImpl<_$EmailAuthModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EmailAuthModelImplToJson(
      this,
    );
  }
}

abstract class _EmailAuthModel implements EmailAuthModel {
  const factory _EmailAuthModel(
      {required final String email,
      required final String otp}) = _$EmailAuthModelImpl;

  factory _EmailAuthModel.fromJson(Map<String, dynamic> json) =
      _$EmailAuthModelImpl.fromJson;

  @override
  String get email;
  @override
  String get otp;

  /// Create a copy of EmailAuthModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EmailAuthModelImplCopyWith<_$EmailAuthModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
