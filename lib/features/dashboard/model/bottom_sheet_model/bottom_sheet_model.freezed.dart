// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bottom_sheet_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

BottomSheetModel _$BottomSheetModelFromJson(Map<String, dynamic> json) {
  return _BottomSheetModel.fromJson(json);
}

/// @nodoc
mixin _$BottomSheetModel {
  String get assetPath => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get subTitle => throw _privateConstructorUsedError;

  /// Serializes this BottomSheetModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BottomSheetModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BottomSheetModelCopyWith<BottomSheetModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BottomSheetModelCopyWith<$Res> {
  factory $BottomSheetModelCopyWith(
          BottomSheetModel value, $Res Function(BottomSheetModel) then) =
      _$BottomSheetModelCopyWithImpl<$Res, BottomSheetModel>;
  @useResult
  $Res call({String assetPath, String title, String subTitle});
}

/// @nodoc
class _$BottomSheetModelCopyWithImpl<$Res, $Val extends BottomSheetModel>
    implements $BottomSheetModelCopyWith<$Res> {
  _$BottomSheetModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BottomSheetModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? assetPath = null,
    Object? title = null,
    Object? subTitle = null,
  }) {
    return _then(_value.copyWith(
      assetPath: null == assetPath
          ? _value.assetPath
          : assetPath // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      subTitle: null == subTitle
          ? _value.subTitle
          : subTitle // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BottomSheetModelImplCopyWith<$Res>
    implements $BottomSheetModelCopyWith<$Res> {
  factory _$$BottomSheetModelImplCopyWith(_$BottomSheetModelImpl value,
          $Res Function(_$BottomSheetModelImpl) then) =
      __$$BottomSheetModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String assetPath, String title, String subTitle});
}

/// @nodoc
class __$$BottomSheetModelImplCopyWithImpl<$Res>
    extends _$BottomSheetModelCopyWithImpl<$Res, _$BottomSheetModelImpl>
    implements _$$BottomSheetModelImplCopyWith<$Res> {
  __$$BottomSheetModelImplCopyWithImpl(_$BottomSheetModelImpl _value,
      $Res Function(_$BottomSheetModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of BottomSheetModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? assetPath = null,
    Object? title = null,
    Object? subTitle = null,
  }) {
    return _then(_$BottomSheetModelImpl(
      assetPath: null == assetPath
          ? _value.assetPath
          : assetPath // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      subTitle: null == subTitle
          ? _value.subTitle
          : subTitle // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BottomSheetModelImpl implements _BottomSheetModel {
  _$BottomSheetModelImpl(
      {required this.assetPath, required this.title, required this.subTitle});

  factory _$BottomSheetModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$BottomSheetModelImplFromJson(json);

  @override
  final String assetPath;
  @override
  final String title;
  @override
  final String subTitle;

  @override
  String toString() {
    return 'BottomSheetModel(assetPath: $assetPath, title: $title, subTitle: $subTitle)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BottomSheetModelImpl &&
            (identical(other.assetPath, assetPath) ||
                other.assetPath == assetPath) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.subTitle, subTitle) ||
                other.subTitle == subTitle));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, assetPath, title, subTitle);

  /// Create a copy of BottomSheetModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BottomSheetModelImplCopyWith<_$BottomSheetModelImpl> get copyWith =>
      __$$BottomSheetModelImplCopyWithImpl<_$BottomSheetModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BottomSheetModelImplToJson(
      this,
    );
  }
}

abstract class _BottomSheetModel implements BottomSheetModel {
  factory _BottomSheetModel(
      {required final String assetPath,
      required final String title,
      required final String subTitle}) = _$BottomSheetModelImpl;

  factory _BottomSheetModel.fromJson(Map<String, dynamic> json) =
      _$BottomSheetModelImpl.fromJson;

  @override
  String get assetPath;
  @override
  String get title;
  @override
  String get subTitle;

  /// Create a copy of BottomSheetModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BottomSheetModelImplCopyWith<_$BottomSheetModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
