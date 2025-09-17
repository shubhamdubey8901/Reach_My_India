// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'edit_profile_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

EditProfileModel _$EditProfileModelFromJson(Map<String, dynamic> json) {
  return _EditProfileModel.fromJson(json);
}

/// @nodoc
mixin _$EditProfileModel {
  String get email => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get pincode => throw _privateConstructorUsedError;
  String get imagePath => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  String get dob => throw _privateConstructorUsedError;
  String get gender => throw _privateConstructorUsedError;

  /// Serializes this EditProfileModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EditProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EditProfileModelCopyWith<EditProfileModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EditProfileModelCopyWith<$Res> {
  factory $EditProfileModelCopyWith(
          EditProfileModel value, $Res Function(EditProfileModel) then) =
      _$EditProfileModelCopyWithImpl<$Res, EditProfileModel>;
  @useResult
  $Res call(
      {String email,
      String name,
      String pincode,
      String imagePath,
      String address,
      String dob,
      String gender});
}

/// @nodoc
class _$EditProfileModelCopyWithImpl<$Res, $Val extends EditProfileModel>
    implements $EditProfileModelCopyWith<$Res> {
  _$EditProfileModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EditProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? name = null,
    Object? pincode = null,
    Object? imagePath = null,
    Object? address = null,
    Object? dob = null,
    Object? gender = null,
  }) {
    return _then(_value.copyWith(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      pincode: null == pincode
          ? _value.pincode
          : pincode // ignore: cast_nullable_to_non_nullable
              as String,
      imagePath: null == imagePath
          ? _value.imagePath
          : imagePath // ignore: cast_nullable_to_non_nullable
              as String,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      dob: null == dob
          ? _value.dob
          : dob // ignore: cast_nullable_to_non_nullable
              as String,
      gender: null == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EditProfileModelImplCopyWith<$Res>
    implements $EditProfileModelCopyWith<$Res> {
  factory _$$EditProfileModelImplCopyWith(_$EditProfileModelImpl value,
          $Res Function(_$EditProfileModelImpl) then) =
      __$$EditProfileModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String email,
      String name,
      String pincode,
      String imagePath,
      String address,
      String dob,
      String gender});
}

/// @nodoc
class __$$EditProfileModelImplCopyWithImpl<$Res>
    extends _$EditProfileModelCopyWithImpl<$Res, _$EditProfileModelImpl>
    implements _$$EditProfileModelImplCopyWith<$Res> {
  __$$EditProfileModelImplCopyWithImpl(_$EditProfileModelImpl _value,
      $Res Function(_$EditProfileModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of EditProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? name = null,
    Object? pincode = null,
    Object? imagePath = null,
    Object? address = null,
    Object? dob = null,
    Object? gender = null,
  }) {
    return _then(_$EditProfileModelImpl(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      pincode: null == pincode
          ? _value.pincode
          : pincode // ignore: cast_nullable_to_non_nullable
              as String,
      imagePath: null == imagePath
          ? _value.imagePath
          : imagePath // ignore: cast_nullable_to_non_nullable
              as String,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      dob: null == dob
          ? _value.dob
          : dob // ignore: cast_nullable_to_non_nullable
              as String,
      gender: null == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EditProfileModelImpl implements _EditProfileModel {
  _$EditProfileModelImpl(
      {required this.email,
      required this.name,
      required this.pincode,
      required this.imagePath,
      required this.address,
      required this.dob,
      required this.gender});

  factory _$EditProfileModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$EditProfileModelImplFromJson(json);

  @override
  final String email;
  @override
  final String name;
  @override
  final String pincode;
  @override
  final String imagePath;
  @override
  final String address;
  @override
  final String dob;
  @override
  final String gender;

  @override
  String toString() {
    return 'EditProfileModel(email: $email, name: $name, pincode: $pincode, imagePath: $imagePath, address: $address, dob: $dob, gender: $gender)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EditProfileModelImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.pincode, pincode) || other.pincode == pincode) &&
            (identical(other.imagePath, imagePath) ||
                other.imagePath == imagePath) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.dob, dob) || other.dob == dob) &&
            (identical(other.gender, gender) || other.gender == gender));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, email, name, pincode, imagePath, address, dob, gender);

  /// Create a copy of EditProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EditProfileModelImplCopyWith<_$EditProfileModelImpl> get copyWith =>
      __$$EditProfileModelImplCopyWithImpl<_$EditProfileModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EditProfileModelImplToJson(
      this,
    );
  }
}

abstract class _EditProfileModel implements EditProfileModel {
  factory _EditProfileModel(
      {required final String email,
      required final String name,
      required final String pincode,
      required final String imagePath,
      required final String address,
      required final String dob,
      required final String gender}) = _$EditProfileModelImpl;

  factory _EditProfileModel.fromJson(Map<String, dynamic> json) =
      _$EditProfileModelImpl.fromJson;

  @override
  String get email;
  @override
  String get name;
  @override
  String get pincode;
  @override
  String get imagePath;
  @override
  String get address;
  @override
  String get dob;
  @override
  String get gender;

  /// Create a copy of EditProfileModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EditProfileModelImplCopyWith<_$EditProfileModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
