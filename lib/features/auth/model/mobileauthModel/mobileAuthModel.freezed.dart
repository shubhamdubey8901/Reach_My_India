// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mobileAuthModel.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MobileAuthModel _$MobileAuthModelFromJson(Map<String, dynamic> json) {
  return _MobileAuthModel.fromJson(json);
}

/// @nodoc
mixin _$MobileAuthModel {
  String get mobileNumber => throw _privateConstructorUsedError;
  String get otp => throw _privateConstructorUsedError;

  /// Serializes this MobileAuthModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MobileAuthModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MobileAuthModelCopyWith<MobileAuthModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MobileAuthModelCopyWith<$Res> {
  factory $MobileAuthModelCopyWith(
          MobileAuthModel value, $Res Function(MobileAuthModel) then) =
      _$MobileAuthModelCopyWithImpl<$Res, MobileAuthModel>;
  @useResult
  $Res call({String mobileNumber, String otp});
}

/// @nodoc
class _$MobileAuthModelCopyWithImpl<$Res, $Val extends MobileAuthModel>
    implements $MobileAuthModelCopyWith<$Res> {
  _$MobileAuthModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MobileAuthModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mobileNumber = null,
    Object? otp = null,
  }) {
    return _then(_value.copyWith(
      mobileNumber: null == mobileNumber
          ? _value.mobileNumber
          : mobileNumber // ignore: cast_nullable_to_non_nullable
              as String,
      otp: null == otp
          ? _value.otp
          : otp // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MobileAuthModelImplCopyWith<$Res>
    implements $MobileAuthModelCopyWith<$Res> {
  factory _$$MobileAuthModelImplCopyWith(_$MobileAuthModelImpl value,
          $Res Function(_$MobileAuthModelImpl) then) =
      __$$MobileAuthModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String mobileNumber, String otp});
}

/// @nodoc
class __$$MobileAuthModelImplCopyWithImpl<$Res>
    extends _$MobileAuthModelCopyWithImpl<$Res, _$MobileAuthModelImpl>
    implements _$$MobileAuthModelImplCopyWith<$Res> {
  __$$MobileAuthModelImplCopyWithImpl(
      _$MobileAuthModelImpl _value, $Res Function(_$MobileAuthModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of MobileAuthModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mobileNumber = null,
    Object? otp = null,
  }) {
    return _then(_$MobileAuthModelImpl(
      mobileNumber: null == mobileNumber
          ? _value.mobileNumber
          : mobileNumber // ignore: cast_nullable_to_non_nullable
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
class _$MobileAuthModelImpl implements _MobileAuthModel {
  const _$MobileAuthModelImpl({required this.mobileNumber, required this.otp});

  factory _$MobileAuthModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MobileAuthModelImplFromJson(json);

  @override
  final String mobileNumber;
  @override
  final String otp;

  @override
  String toString() {
    return 'MobileAuthModel(mobileNumber: $mobileNumber, otp: $otp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MobileAuthModelImpl &&
            (identical(other.mobileNumber, mobileNumber) ||
                other.mobileNumber == mobileNumber) &&
            (identical(other.otp, otp) || other.otp == otp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, mobileNumber, otp);

  /// Create a copy of MobileAuthModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MobileAuthModelImplCopyWith<_$MobileAuthModelImpl> get copyWith =>
      __$$MobileAuthModelImplCopyWithImpl<_$MobileAuthModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MobileAuthModelImplToJson(
      this,
    );
  }
}

abstract class _MobileAuthModel implements MobileAuthModel {
  const factory _MobileAuthModel(
      {required final String mobileNumber,
      required final String otp}) = _$MobileAuthModelImpl;

  factory _MobileAuthModel.fromJson(Map<String, dynamic> json) =
      _$MobileAuthModelImpl.fromJson;

  @override
  String get mobileNumber;
  @override
  String get otp;

  /// Create a copy of MobileAuthModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MobileAuthModelImplCopyWith<_$MobileAuthModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
