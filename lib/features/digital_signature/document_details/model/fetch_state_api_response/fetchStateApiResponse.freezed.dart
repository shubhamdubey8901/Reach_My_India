// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fetchStateApiResponse.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

FetchStateApiResponseModel _$FetchStateApiResponseModelFromJson(
    Map<String, dynamic> json) {
  return _FetchStateApiResponseModel.fromJson(json);
}

/// @nodoc
mixin _$FetchStateApiResponseModel {
  List<StatesModel> get ResponseData => throw _privateConstructorUsedError;
  int get ResponseVal => throw _privateConstructorUsedError;
  String get Reason => throw _privateConstructorUsedError;

  /// Serializes this FetchStateApiResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FetchStateApiResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FetchStateApiResponseModelCopyWith<FetchStateApiResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FetchStateApiResponseModelCopyWith<$Res> {
  factory $FetchStateApiResponseModelCopyWith(FetchStateApiResponseModel value,
          $Res Function(FetchStateApiResponseModel) then) =
      _$FetchStateApiResponseModelCopyWithImpl<$Res,
          FetchStateApiResponseModel>;
  @useResult
  $Res call({List<StatesModel> ResponseData, int ResponseVal, String Reason});
}

/// @nodoc
class _$FetchStateApiResponseModelCopyWithImpl<$Res,
        $Val extends FetchStateApiResponseModel>
    implements $FetchStateApiResponseModelCopyWith<$Res> {
  _$FetchStateApiResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FetchStateApiResponseModel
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
              as List<StatesModel>,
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
abstract class _$$FetchStateApiResponseModelImplCopyWith<$Res>
    implements $FetchStateApiResponseModelCopyWith<$Res> {
  factory _$$FetchStateApiResponseModelImplCopyWith(
          _$FetchStateApiResponseModelImpl value,
          $Res Function(_$FetchStateApiResponseModelImpl) then) =
      __$$FetchStateApiResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<StatesModel> ResponseData, int ResponseVal, String Reason});
}

/// @nodoc
class __$$FetchStateApiResponseModelImplCopyWithImpl<$Res>
    extends _$FetchStateApiResponseModelCopyWithImpl<$Res,
        _$FetchStateApiResponseModelImpl>
    implements _$$FetchStateApiResponseModelImplCopyWith<$Res> {
  __$$FetchStateApiResponseModelImplCopyWithImpl(
      _$FetchStateApiResponseModelImpl _value,
      $Res Function(_$FetchStateApiResponseModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of FetchStateApiResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ResponseData = null,
    Object? ResponseVal = null,
    Object? Reason = null,
  }) {
    return _then(_$FetchStateApiResponseModelImpl(
      ResponseData: null == ResponseData
          ? _value._ResponseData
          : ResponseData // ignore: cast_nullable_to_non_nullable
              as List<StatesModel>,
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
class _$FetchStateApiResponseModelImpl implements _FetchStateApiResponseModel {
  const _$FetchStateApiResponseModelImpl(
      {required final List<StatesModel> ResponseData,
      required this.ResponseVal,
      required this.Reason})
      : _ResponseData = ResponseData;

  factory _$FetchStateApiResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$FetchStateApiResponseModelImplFromJson(json);

  final List<StatesModel> _ResponseData;
  @override
  List<StatesModel> get ResponseData {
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
    return 'FetchStateApiResponseModel(ResponseData: $ResponseData, ResponseVal: $ResponseVal, Reason: $Reason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FetchStateApiResponseModelImpl &&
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

  /// Create a copy of FetchStateApiResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FetchStateApiResponseModelImplCopyWith<_$FetchStateApiResponseModelImpl>
      get copyWith => __$$FetchStateApiResponseModelImplCopyWithImpl<
          _$FetchStateApiResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FetchStateApiResponseModelImplToJson(
      this,
    );
  }
}

abstract class _FetchStateApiResponseModel
    implements FetchStateApiResponseModel {
  const factory _FetchStateApiResponseModel(
      {required final List<StatesModel> ResponseData,
      required final int ResponseVal,
      required final String Reason}) = _$FetchStateApiResponseModelImpl;

  factory _FetchStateApiResponseModel.fromJson(Map<String, dynamic> json) =
      _$FetchStateApiResponseModelImpl.fromJson;

  @override
  List<StatesModel> get ResponseData;
  @override
  int get ResponseVal;
  @override
  String get Reason;

  /// Create a copy of FetchStateApiResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FetchStateApiResponseModelImplCopyWith<_$FetchStateApiResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
