// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dde_document_type_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DocumentResponse _$DocumentResponseFromJson(Map<String, dynamic> json) {
  return _DocumentResponse.fromJson(json);
}

/// @nodoc
mixin _$DocumentResponse {
  List<DdeDocumentTypeModel> get ResponseData =>
      throw _privateConstructorUsedError;
  int get ResponseVal => throw _privateConstructorUsedError;
  String? get Reason => throw _privateConstructorUsedError;

  /// Serializes this DocumentResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DocumentResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DocumentResponseCopyWith<DocumentResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DocumentResponseCopyWith<$Res> {
  factory $DocumentResponseCopyWith(
          DocumentResponse value, $Res Function(DocumentResponse) then) =
      _$DocumentResponseCopyWithImpl<$Res, DocumentResponse>;
  @useResult
  $Res call(
      {List<DdeDocumentTypeModel> ResponseData,
      int ResponseVal,
      String? Reason});
}

/// @nodoc
class _$DocumentResponseCopyWithImpl<$Res, $Val extends DocumentResponse>
    implements $DocumentResponseCopyWith<$Res> {
  _$DocumentResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DocumentResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ResponseData = null,
    Object? ResponseVal = null,
    Object? Reason = freezed,
  }) {
    return _then(_value.copyWith(
      ResponseData: null == ResponseData
          ? _value.ResponseData
          : ResponseData // ignore: cast_nullable_to_non_nullable
              as List<DdeDocumentTypeModel>,
      ResponseVal: null == ResponseVal
          ? _value.ResponseVal
          : ResponseVal // ignore: cast_nullable_to_non_nullable
              as int,
      Reason: freezed == Reason
          ? _value.Reason
          : Reason // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DocumentResponseImplCopyWith<$Res>
    implements $DocumentResponseCopyWith<$Res> {
  factory _$$DocumentResponseImplCopyWith(_$DocumentResponseImpl value,
          $Res Function(_$DocumentResponseImpl) then) =
      __$$DocumentResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<DdeDocumentTypeModel> ResponseData,
      int ResponseVal,
      String? Reason});
}

/// @nodoc
class __$$DocumentResponseImplCopyWithImpl<$Res>
    extends _$DocumentResponseCopyWithImpl<$Res, _$DocumentResponseImpl>
    implements _$$DocumentResponseImplCopyWith<$Res> {
  __$$DocumentResponseImplCopyWithImpl(_$DocumentResponseImpl _value,
      $Res Function(_$DocumentResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of DocumentResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ResponseData = null,
    Object? ResponseVal = null,
    Object? Reason = freezed,
  }) {
    return _then(_$DocumentResponseImpl(
      ResponseData: null == ResponseData
          ? _value._ResponseData
          : ResponseData // ignore: cast_nullable_to_non_nullable
              as List<DdeDocumentTypeModel>,
      ResponseVal: null == ResponseVal
          ? _value.ResponseVal
          : ResponseVal // ignore: cast_nullable_to_non_nullable
              as int,
      Reason: freezed == Reason
          ? _value.Reason
          : Reason // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DocumentResponseImpl implements _DocumentResponse {
  const _$DocumentResponseImpl(
      {required final List<DdeDocumentTypeModel> ResponseData,
      required this.ResponseVal,
      this.Reason})
      : _ResponseData = ResponseData;

  factory _$DocumentResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$DocumentResponseImplFromJson(json);

  final List<DdeDocumentTypeModel> _ResponseData;
  @override
  List<DdeDocumentTypeModel> get ResponseData {
    if (_ResponseData is EqualUnmodifiableListView) return _ResponseData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_ResponseData);
  }

  @override
  final int ResponseVal;
  @override
  final String? Reason;

  @override
  String toString() {
    return 'DocumentResponse(ResponseData: $ResponseData, ResponseVal: $ResponseVal, Reason: $Reason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DocumentResponseImpl &&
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

  /// Create a copy of DocumentResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DocumentResponseImplCopyWith<_$DocumentResponseImpl> get copyWith =>
      __$$DocumentResponseImplCopyWithImpl<_$DocumentResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DocumentResponseImplToJson(
      this,
    );
  }
}

abstract class _DocumentResponse implements DocumentResponse {
  const factory _DocumentResponse(
      {required final List<DdeDocumentTypeModel> ResponseData,
      required final int ResponseVal,
      final String? Reason}) = _$DocumentResponseImpl;

  factory _DocumentResponse.fromJson(Map<String, dynamic> json) =
      _$DocumentResponseImpl.fromJson;

  @override
  List<DdeDocumentTypeModel> get ResponseData;
  @override
  int get ResponseVal;
  @override
  String? get Reason;

  /// Create a copy of DocumentResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DocumentResponseImplCopyWith<_$DocumentResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DdeDocumentTypeModel _$DdeDocumentTypeModelFromJson(Map<String, dynamic> json) {
  return _DdeDocumentTypeModel.fromJson(json);
}

/// @nodoc
mixin _$DdeDocumentTypeModel {
  String get Id => throw _privateConstructorUsedError;
  String get DocumentName => throw _privateConstructorUsedError;
  String get DocumentValue => throw _privateConstructorUsedError;

  /// Serializes this DdeDocumentTypeModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DdeDocumentTypeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DdeDocumentTypeModelCopyWith<DdeDocumentTypeModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DdeDocumentTypeModelCopyWith<$Res> {
  factory $DdeDocumentTypeModelCopyWith(DdeDocumentTypeModel value,
          $Res Function(DdeDocumentTypeModel) then) =
      _$DdeDocumentTypeModelCopyWithImpl<$Res, DdeDocumentTypeModel>;
  @useResult
  $Res call({String Id, String DocumentName, String DocumentValue});
}

/// @nodoc
class _$DdeDocumentTypeModelCopyWithImpl<$Res,
        $Val extends DdeDocumentTypeModel>
    implements $DdeDocumentTypeModelCopyWith<$Res> {
  _$DdeDocumentTypeModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DdeDocumentTypeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? Id = null,
    Object? DocumentName = null,
    Object? DocumentValue = null,
  }) {
    return _then(_value.copyWith(
      Id: null == Id
          ? _value.Id
          : Id // ignore: cast_nullable_to_non_nullable
              as String,
      DocumentName: null == DocumentName
          ? _value.DocumentName
          : DocumentName // ignore: cast_nullable_to_non_nullable
              as String,
      DocumentValue: null == DocumentValue
          ? _value.DocumentValue
          : DocumentValue // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DdeDocumentTypeModelImplCopyWith<$Res>
    implements $DdeDocumentTypeModelCopyWith<$Res> {
  factory _$$DdeDocumentTypeModelImplCopyWith(_$DdeDocumentTypeModelImpl value,
          $Res Function(_$DdeDocumentTypeModelImpl) then) =
      __$$DdeDocumentTypeModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String Id, String DocumentName, String DocumentValue});
}

/// @nodoc
class __$$DdeDocumentTypeModelImplCopyWithImpl<$Res>
    extends _$DdeDocumentTypeModelCopyWithImpl<$Res, _$DdeDocumentTypeModelImpl>
    implements _$$DdeDocumentTypeModelImplCopyWith<$Res> {
  __$$DdeDocumentTypeModelImplCopyWithImpl(_$DdeDocumentTypeModelImpl _value,
      $Res Function(_$DdeDocumentTypeModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of DdeDocumentTypeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? Id = null,
    Object? DocumentName = null,
    Object? DocumentValue = null,
  }) {
    return _then(_$DdeDocumentTypeModelImpl(
      Id: null == Id
          ? _value.Id
          : Id // ignore: cast_nullable_to_non_nullable
              as String,
      DocumentName: null == DocumentName
          ? _value.DocumentName
          : DocumentName // ignore: cast_nullable_to_non_nullable
              as String,
      DocumentValue: null == DocumentValue
          ? _value.DocumentValue
          : DocumentValue // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DdeDocumentTypeModelImpl implements _DdeDocumentTypeModel {
  const _$DdeDocumentTypeModelImpl(
      {required this.Id,
      required this.DocumentName,
      required this.DocumentValue});

  factory _$DdeDocumentTypeModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DdeDocumentTypeModelImplFromJson(json);

  @override
  final String Id;
  @override
  final String DocumentName;
  @override
  final String DocumentValue;

  @override
  String toString() {
    return 'DdeDocumentTypeModel(Id: $Id, DocumentName: $DocumentName, DocumentValue: $DocumentValue)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DdeDocumentTypeModelImpl &&
            (identical(other.Id, Id) || other.Id == Id) &&
            (identical(other.DocumentName, DocumentName) ||
                other.DocumentName == DocumentName) &&
            (identical(other.DocumentValue, DocumentValue) ||
                other.DocumentValue == DocumentValue));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, Id, DocumentName, DocumentValue);

  /// Create a copy of DdeDocumentTypeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DdeDocumentTypeModelImplCopyWith<_$DdeDocumentTypeModelImpl>
      get copyWith =>
          __$$DdeDocumentTypeModelImplCopyWithImpl<_$DdeDocumentTypeModelImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DdeDocumentTypeModelImplToJson(
      this,
    );
  }
}

abstract class _DdeDocumentTypeModel implements DdeDocumentTypeModel {
  const factory _DdeDocumentTypeModel(
      {required final String Id,
      required final String DocumentName,
      required final String DocumentValue}) = _$DdeDocumentTypeModelImpl;

  factory _DdeDocumentTypeModel.fromJson(Map<String, dynamic> json) =
      _$DdeDocumentTypeModelImpl.fromJson;

  @override
  String get Id;
  @override
  String get DocumentName;
  @override
  String get DocumentValue;

  /// Create a copy of DdeDocumentTypeModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DdeDocumentTypeModelImplCopyWith<_$DdeDocumentTypeModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
