// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quick_actions_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

QuickActionsModel _$QuickActionsModelFromJson(Map<String, dynamic> json) {
  return _QuickActionsModel.fromJson(json);
}

/// @nodoc
mixin _$QuickActionsModel {
  String get title => throw _privateConstructorUsedError;
  String get subtitle => throw _privateConstructorUsedError;
  String get assetPath => throw _privateConstructorUsedError;

  /// Serializes this QuickActionsModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of QuickActionsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QuickActionsModelCopyWith<QuickActionsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuickActionsModelCopyWith<$Res> {
  factory $QuickActionsModelCopyWith(
          QuickActionsModel value, $Res Function(QuickActionsModel) then) =
      _$QuickActionsModelCopyWithImpl<$Res, QuickActionsModel>;
  @useResult
  $Res call({String title, String subtitle, String assetPath});
}

/// @nodoc
class _$QuickActionsModelCopyWithImpl<$Res, $Val extends QuickActionsModel>
    implements $QuickActionsModelCopyWith<$Res> {
  _$QuickActionsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuickActionsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? subtitle = null,
    Object? assetPath = null,
  }) {
    return _then(_value.copyWith(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      subtitle: null == subtitle
          ? _value.subtitle
          : subtitle // ignore: cast_nullable_to_non_nullable
              as String,
      assetPath: null == assetPath
          ? _value.assetPath
          : assetPath // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$QuickActionsModelImplCopyWith<$Res>
    implements $QuickActionsModelCopyWith<$Res> {
  factory _$$QuickActionsModelImplCopyWith(_$QuickActionsModelImpl value,
          $Res Function(_$QuickActionsModelImpl) then) =
      __$$QuickActionsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String title, String subtitle, String assetPath});
}

/// @nodoc
class __$$QuickActionsModelImplCopyWithImpl<$Res>
    extends _$QuickActionsModelCopyWithImpl<$Res, _$QuickActionsModelImpl>
    implements _$$QuickActionsModelImplCopyWith<$Res> {
  __$$QuickActionsModelImplCopyWithImpl(_$QuickActionsModelImpl _value,
      $Res Function(_$QuickActionsModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of QuickActionsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? subtitle = null,
    Object? assetPath = null,
  }) {
    return _then(_$QuickActionsModelImpl(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      subtitle: null == subtitle
          ? _value.subtitle
          : subtitle // ignore: cast_nullable_to_non_nullable
              as String,
      assetPath: null == assetPath
          ? _value.assetPath
          : assetPath // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$QuickActionsModelImpl implements _QuickActionsModel {
  _$QuickActionsModelImpl(
      {required this.title, required this.subtitle, required this.assetPath});

  factory _$QuickActionsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuickActionsModelImplFromJson(json);

  @override
  final String title;
  @override
  final String subtitle;
  @override
  final String assetPath;

  @override
  String toString() {
    return 'QuickActionsModel(title: $title, subtitle: $subtitle, assetPath: $assetPath)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuickActionsModelImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.subtitle, subtitle) ||
                other.subtitle == subtitle) &&
            (identical(other.assetPath, assetPath) ||
                other.assetPath == assetPath));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, title, subtitle, assetPath);

  /// Create a copy of QuickActionsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QuickActionsModelImplCopyWith<_$QuickActionsModelImpl> get copyWith =>
      __$$QuickActionsModelImplCopyWithImpl<_$QuickActionsModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuickActionsModelImplToJson(
      this,
    );
  }
}

abstract class _QuickActionsModel implements QuickActionsModel {
  factory _QuickActionsModel(
      {required final String title,
      required final String subtitle,
      required final String assetPath}) = _$QuickActionsModelImpl;

  factory _QuickActionsModel.fromJson(Map<String, dynamic> json) =
      _$QuickActionsModelImpl.fromJson;

  @override
  String get title;
  @override
  String get subtitle;
  @override
  String get assetPath;

  /// Create a copy of QuickActionsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QuickActionsModelImplCopyWith<_$QuickActionsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
