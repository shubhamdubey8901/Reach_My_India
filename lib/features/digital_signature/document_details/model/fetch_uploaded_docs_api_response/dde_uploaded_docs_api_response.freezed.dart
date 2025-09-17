// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dde_uploaded_docs_api_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DDEUploadedDocsApiResponseModel _$DDEUploadedDocsApiResponseModelFromJson(
    Map<String, dynamic> json) {
  return _DDEUploadedDocsApiResponseModel.fromJson(json);
}

/// @nodoc
mixin _$DDEUploadedDocsApiResponseModel {
  List<DDEUploadedDocsModel> get ResponseData =>
      throw _privateConstructorUsedError;
  int get ResponseVal => throw _privateConstructorUsedError;
  String get Reason => throw _privateConstructorUsedError;

  /// Serializes this DDEUploadedDocsApiResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DDEUploadedDocsApiResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DDEUploadedDocsApiResponseModelCopyWith<DDEUploadedDocsApiResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DDEUploadedDocsApiResponseModelCopyWith<$Res> {
  factory $DDEUploadedDocsApiResponseModelCopyWith(
          DDEUploadedDocsApiResponseModel value,
          $Res Function(DDEUploadedDocsApiResponseModel) then) =
      _$DDEUploadedDocsApiResponseModelCopyWithImpl<$Res,
          DDEUploadedDocsApiResponseModel>;
  @useResult
  $Res call(
      {List<DDEUploadedDocsModel> ResponseData,
      int ResponseVal,
      String Reason});
}

/// @nodoc
class _$DDEUploadedDocsApiResponseModelCopyWithImpl<$Res,
        $Val extends DDEUploadedDocsApiResponseModel>
    implements $DDEUploadedDocsApiResponseModelCopyWith<$Res> {
  _$DDEUploadedDocsApiResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DDEUploadedDocsApiResponseModel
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
              as List<DDEUploadedDocsModel>,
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
}

/// @nodoc
abstract class _$$DDEUploadedDocsApiResponseModelImplCopyWith<$Res>
    implements $DDEUploadedDocsApiResponseModelCopyWith<$Res> {
  factory _$$DDEUploadedDocsApiResponseModelImplCopyWith(
          _$DDEUploadedDocsApiResponseModelImpl value,
          $Res Function(_$DDEUploadedDocsApiResponseModelImpl) then) =
      __$$DDEUploadedDocsApiResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<DDEUploadedDocsModel> ResponseData,
      int ResponseVal,
      String Reason});
}

/// @nodoc
class __$$DDEUploadedDocsApiResponseModelImplCopyWithImpl<$Res>
    extends _$DDEUploadedDocsApiResponseModelCopyWithImpl<$Res,
        _$DDEUploadedDocsApiResponseModelImpl>
    implements _$$DDEUploadedDocsApiResponseModelImplCopyWith<$Res> {
  __$$DDEUploadedDocsApiResponseModelImplCopyWithImpl(
      _$DDEUploadedDocsApiResponseModelImpl _value,
      $Res Function(_$DDEUploadedDocsApiResponseModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of DDEUploadedDocsApiResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ResponseData = null,
    Object? ResponseVal = null,
    Object? Reason = null,
  }) {
    return _then(_$DDEUploadedDocsApiResponseModelImpl(
      ResponseData: null == ResponseData
          ? _value._ResponseData
          : ResponseData // ignore: cast_nullable_to_non_nullable
              as List<DDEUploadedDocsModel>,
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
class _$DDEUploadedDocsApiResponseModelImpl
    implements _DDEUploadedDocsApiResponseModel {
  const _$DDEUploadedDocsApiResponseModelImpl(
      {required final List<DDEUploadedDocsModel> ResponseData,
      required this.ResponseVal,
      required this.Reason})
      : _ResponseData = ResponseData;

  factory _$DDEUploadedDocsApiResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$DDEUploadedDocsApiResponseModelImplFromJson(json);

  final List<DDEUploadedDocsModel> _ResponseData;
  @override
  List<DDEUploadedDocsModel> get ResponseData {
    if (_ResponseData is EqualUnmodifiableListView) return _ResponseData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_ResponseData);
  }

  @override
  final int ResponseVal;
  @override
  final String Reason;

  @override
  String toString() {
    return 'DDEUploadedDocsApiResponseModel(ResponseData: $ResponseData, ResponseVal: $ResponseVal, Reason: $Reason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DDEUploadedDocsApiResponseModelImpl &&
            const DeepCollectionEquality()
                .equals(other._ResponseData, _ResponseData) &&
            (identical(other.ResponseVal, ResponseVal) ||
                other.ResponseVal == ResponseVal) &&
            (identical(other.Reason, Reason) || other.Reason == Reason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(_ResponseData), ResponseVal, Reason);

  /// Create a copy of DDEUploadedDocsApiResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DDEUploadedDocsApiResponseModelImplCopyWith<
          _$DDEUploadedDocsApiResponseModelImpl>
      get copyWith => __$$DDEUploadedDocsApiResponseModelImplCopyWithImpl<
          _$DDEUploadedDocsApiResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DDEUploadedDocsApiResponseModelImplToJson(
      this,
    );
  }
}

abstract class _DDEUploadedDocsApiResponseModel
    implements DDEUploadedDocsApiResponseModel {
  const factory _DDEUploadedDocsApiResponseModel(
      {required final List<DDEUploadedDocsModel> ResponseData,
      required final int ResponseVal,
      required final String Reason}) = _$DDEUploadedDocsApiResponseModelImpl;

  factory _DDEUploadedDocsApiResponseModel.fromJson(Map<String, dynamic> json) =
      _$DDEUploadedDocsApiResponseModelImpl.fromJson;

  @override
  List<DDEUploadedDocsModel> get ResponseData;
  @override
  int get ResponseVal;
  @override
  String get Reason;

  /// Create a copy of DDEUploadedDocsApiResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DDEUploadedDocsApiResponseModelImplCopyWith<
          _$DDEUploadedDocsApiResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
