// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'party_types_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PartyTypesModel _$PartyTypesModelFromJson(Map<String, dynamic> json) {
  return _PartyTypesModel.fromJson(json);
}

/// @nodoc
mixin _$PartyTypesModel {
  String get Id => throw _privateConstructorUsedError;
  String get PartyName => throw _privateConstructorUsedError;
  String get PartyValue => throw _privateConstructorUsedError;
  String get PartyType => throw _privateConstructorUsedError;

  /// Serializes this PartyTypesModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PartyTypesModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PartyTypesModelCopyWith<PartyTypesModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PartyTypesModelCopyWith<$Res> {
  factory $PartyTypesModelCopyWith(
          PartyTypesModel value, $Res Function(PartyTypesModel) then) =
      _$PartyTypesModelCopyWithImpl<$Res, PartyTypesModel>;
  @useResult
  $Res call({String Id, String PartyName, String PartyValue, String PartyType});
}

/// @nodoc
class _$PartyTypesModelCopyWithImpl<$Res, $Val extends PartyTypesModel>
    implements $PartyTypesModelCopyWith<$Res> {
  _$PartyTypesModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PartyTypesModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? Id = null,
    Object? PartyName = null,
    Object? PartyValue = null,
    Object? PartyType = null,
  }) {
    return _then(_value.copyWith(
      Id: null == Id
          ? _value.Id
          : Id // ignore: cast_nullable_to_non_nullable
              as String,
      PartyName: null == PartyName
          ? _value.PartyName
          : PartyName // ignore: cast_nullable_to_non_nullable
              as String,
      PartyValue: null == PartyValue
          ? _value.PartyValue
          : PartyValue // ignore: cast_nullable_to_non_nullable
              as String,
      PartyType: null == PartyType
          ? _value.PartyType
          : PartyType // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PartyTypesModelImplCopyWith<$Res>
    implements $PartyTypesModelCopyWith<$Res> {
  factory _$$PartyTypesModelImplCopyWith(_$PartyTypesModelImpl value,
          $Res Function(_$PartyTypesModelImpl) then) =
      __$$PartyTypesModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String Id, String PartyName, String PartyValue, String PartyType});
}

/// @nodoc
class __$$PartyTypesModelImplCopyWithImpl<$Res>
    extends _$PartyTypesModelCopyWithImpl<$Res, _$PartyTypesModelImpl>
    implements _$$PartyTypesModelImplCopyWith<$Res> {
  __$$PartyTypesModelImplCopyWithImpl(
      _$PartyTypesModelImpl _value, $Res Function(_$PartyTypesModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of PartyTypesModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? Id = null,
    Object? PartyName = null,
    Object? PartyValue = null,
    Object? PartyType = null,
  }) {
    return _then(_$PartyTypesModelImpl(
      Id: null == Id
          ? _value.Id
          : Id // ignore: cast_nullable_to_non_nullable
              as String,
      PartyName: null == PartyName
          ? _value.PartyName
          : PartyName // ignore: cast_nullable_to_non_nullable
              as String,
      PartyValue: null == PartyValue
          ? _value.PartyValue
          : PartyValue // ignore: cast_nullable_to_non_nullable
              as String,
      PartyType: null == PartyType
          ? _value.PartyType
          : PartyType // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PartyTypesModelImpl implements _PartyTypesModel {
  const _$PartyTypesModelImpl(
      {this.Id = '',
      this.PartyName = '',
      this.PartyValue = '',
      this.PartyType = ''});

  factory _$PartyTypesModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PartyTypesModelImplFromJson(json);

  @override
  @JsonKey()
  final String Id;
  @override
  @JsonKey()
  final String PartyName;
  @override
  @JsonKey()
  final String PartyValue;
  @override
  @JsonKey()
  final String PartyType;

  @override
  String toString() {
    return 'PartyTypesModel(Id: $Id, PartyName: $PartyName, PartyValue: $PartyValue, PartyType: $PartyType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PartyTypesModelImpl &&
            (identical(other.Id, Id) || other.Id == Id) &&
            (identical(other.PartyName, PartyName) ||
                other.PartyName == PartyName) &&
            (identical(other.PartyValue, PartyValue) ||
                other.PartyValue == PartyValue) &&
            (identical(other.PartyType, PartyType) ||
                other.PartyType == PartyType));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, Id, PartyName, PartyValue, PartyType);

  /// Create a copy of PartyTypesModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PartyTypesModelImplCopyWith<_$PartyTypesModelImpl> get copyWith =>
      __$$PartyTypesModelImplCopyWithImpl<_$PartyTypesModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PartyTypesModelImplToJson(
      this,
    );
  }
}

abstract class _PartyTypesModel implements PartyTypesModel {
  const factory _PartyTypesModel(
      {final String Id,
      final String PartyName,
      final String PartyValue,
      final String PartyType}) = _$PartyTypesModelImpl;

  factory _PartyTypesModel.fromJson(Map<String, dynamic> json) =
      _$PartyTypesModelImpl.fromJson;

  @override
  String get Id;
  @override
  String get PartyName;
  @override
  String get PartyValue;
  @override
  String get PartyType;

  /// Create a copy of PartyTypesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PartyTypesModelImplCopyWith<_$PartyTypesModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PartyDetailsResponseData _$PartyDetailsResponseDataFromJson(
    Map<String, dynamic> json) {
  return _PartyDetailsResponseData.fromJson(json);
}

/// @nodoc
mixin _$PartyDetailsResponseData {
  @JsonKey(name: 'ResponseData')
  List<PartyTypesModel> get partyTypes => throw _privateConstructorUsedError;
  int get ResponseVal => throw _privateConstructorUsedError;
  String get Reason => throw _privateConstructorUsedError;

  /// Serializes this PartyDetailsResponseData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PartyDetailsResponseData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PartyDetailsResponseDataCopyWith<PartyDetailsResponseData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PartyDetailsResponseDataCopyWith<$Res> {
  factory $PartyDetailsResponseDataCopyWith(PartyDetailsResponseData value,
          $Res Function(PartyDetailsResponseData) then) =
      _$PartyDetailsResponseDataCopyWithImpl<$Res, PartyDetailsResponseData>;
  @useResult
  $Res call(
      {@JsonKey(name: 'ResponseData') List<PartyTypesModel> partyTypes,
      int ResponseVal,
      String Reason});
}

/// @nodoc
class _$PartyDetailsResponseDataCopyWithImpl<$Res,
        $Val extends PartyDetailsResponseData>
    implements $PartyDetailsResponseDataCopyWith<$Res> {
  _$PartyDetailsResponseDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PartyDetailsResponseData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? partyTypes = null,
    Object? ResponseVal = null,
    Object? Reason = null,
  }) {
    return _then(_value.copyWith(
      partyTypes: null == partyTypes
          ? _value.partyTypes
          : partyTypes // ignore: cast_nullable_to_non_nullable
              as List<PartyTypesModel>,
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
abstract class _$$PartyDetailsResponseDataImplCopyWith<$Res>
    implements $PartyDetailsResponseDataCopyWith<$Res> {
  factory _$$PartyDetailsResponseDataImplCopyWith(
          _$PartyDetailsResponseDataImpl value,
          $Res Function(_$PartyDetailsResponseDataImpl) then) =
      __$$PartyDetailsResponseDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ResponseData') List<PartyTypesModel> partyTypes,
      int ResponseVal,
      String Reason});
}

/// @nodoc
class __$$PartyDetailsResponseDataImplCopyWithImpl<$Res>
    extends _$PartyDetailsResponseDataCopyWithImpl<$Res,
        _$PartyDetailsResponseDataImpl>
    implements _$$PartyDetailsResponseDataImplCopyWith<$Res> {
  __$$PartyDetailsResponseDataImplCopyWithImpl(
      _$PartyDetailsResponseDataImpl _value,
      $Res Function(_$PartyDetailsResponseDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of PartyDetailsResponseData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? partyTypes = null,
    Object? ResponseVal = null,
    Object? Reason = null,
  }) {
    return _then(_$PartyDetailsResponseDataImpl(
      partyTypes: null == partyTypes
          ? _value._partyTypes
          : partyTypes // ignore: cast_nullable_to_non_nullable
              as List<PartyTypesModel>,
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
class _$PartyDetailsResponseDataImpl implements _PartyDetailsResponseData {
  _$PartyDetailsResponseDataImpl(
      {@JsonKey(name: 'ResponseData')
      required final List<PartyTypesModel> partyTypes,
      required this.ResponseVal,
      required this.Reason})
      : _partyTypes = partyTypes;

  factory _$PartyDetailsResponseDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$PartyDetailsResponseDataImplFromJson(json);

  final List<PartyTypesModel> _partyTypes;
  @override
  @JsonKey(name: 'ResponseData')
  List<PartyTypesModel> get partyTypes {
    if (_partyTypes is EqualUnmodifiableListView) return _partyTypes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_partyTypes);
  }

  @override
  final int ResponseVal;
  @override
  final String Reason;

  @override
  String toString() {
    return 'PartyDetailsResponseData(partyTypes: $partyTypes, ResponseVal: $ResponseVal, Reason: $Reason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PartyDetailsResponseDataImpl &&
            const DeepCollectionEquality()
                .equals(other._partyTypes, _partyTypes) &&
            (identical(other.ResponseVal, ResponseVal) ||
                other.ResponseVal == ResponseVal) &&
            (identical(other.Reason, Reason) || other.Reason == Reason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(_partyTypes), ResponseVal, Reason);

  /// Create a copy of PartyDetailsResponseData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PartyDetailsResponseDataImplCopyWith<_$PartyDetailsResponseDataImpl>
      get copyWith => __$$PartyDetailsResponseDataImplCopyWithImpl<
          _$PartyDetailsResponseDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PartyDetailsResponseDataImplToJson(
      this,
    );
  }
}

abstract class _PartyDetailsResponseData implements PartyDetailsResponseData {
  factory _PartyDetailsResponseData(
      {@JsonKey(name: 'ResponseData')
      required final List<PartyTypesModel> partyTypes,
      required final int ResponseVal,
      required final String Reason}) = _$PartyDetailsResponseDataImpl;

  factory _PartyDetailsResponseData.fromJson(Map<String, dynamic> json) =
      _$PartyDetailsResponseDataImpl.fromJson;

  @override
  @JsonKey(name: 'ResponseData')
  List<PartyTypesModel> get partyTypes;
  @override
  int get ResponseVal;
  @override
  String get Reason;

  /// Create a copy of PartyDetailsResponseData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PartyDetailsResponseDataImplCopyWith<_$PartyDetailsResponseDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}
