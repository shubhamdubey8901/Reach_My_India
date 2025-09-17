// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sample_document_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SampleDocumentResponseModel _$SampleDocumentResponseModelFromJson(
    Map<String, dynamic> json) {
  return _SampleDocumentResponseModel.fromJson(json);
}

/// @nodoc
mixin _$SampleDocumentResponseModel {
  List<DocumentData> get ResponseData => throw _privateConstructorUsedError;
  int get ResponseVal => throw _privateConstructorUsedError;
  String get Reason => throw _privateConstructorUsedError;

  /// Serializes this SampleDocumentResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SampleDocumentResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SampleDocumentResponseModelCopyWith<SampleDocumentResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SampleDocumentResponseModelCopyWith<$Res> {
  factory $SampleDocumentResponseModelCopyWith(
          SampleDocumentResponseModel value,
          $Res Function(SampleDocumentResponseModel) then) =
      _$SampleDocumentResponseModelCopyWithImpl<$Res,
          SampleDocumentResponseModel>;
  @useResult
  $Res call({List<DocumentData> ResponseData, int ResponseVal, String Reason});
}

/// @nodoc
class _$SampleDocumentResponseModelCopyWithImpl<$Res,
        $Val extends SampleDocumentResponseModel>
    implements $SampleDocumentResponseModelCopyWith<$Res> {
  _$SampleDocumentResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SampleDocumentResponseModel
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
              as List<DocumentData>,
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
abstract class _$$SampleDocumentResponseModelImplCopyWith<$Res>
    implements $SampleDocumentResponseModelCopyWith<$Res> {
  factory _$$SampleDocumentResponseModelImplCopyWith(
          _$SampleDocumentResponseModelImpl value,
          $Res Function(_$SampleDocumentResponseModelImpl) then) =
      __$$SampleDocumentResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<DocumentData> ResponseData, int ResponseVal, String Reason});
}

/// @nodoc
class __$$SampleDocumentResponseModelImplCopyWithImpl<$Res>
    extends _$SampleDocumentResponseModelCopyWithImpl<$Res,
        _$SampleDocumentResponseModelImpl>
    implements _$$SampleDocumentResponseModelImplCopyWith<$Res> {
  __$$SampleDocumentResponseModelImplCopyWithImpl(
      _$SampleDocumentResponseModelImpl _value,
      $Res Function(_$SampleDocumentResponseModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of SampleDocumentResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ResponseData = null,
    Object? ResponseVal = null,
    Object? Reason = null,
  }) {
    return _then(_$SampleDocumentResponseModelImpl(
      ResponseData: null == ResponseData
          ? _value._ResponseData
          : ResponseData // ignore: cast_nullable_to_non_nullable
              as List<DocumentData>,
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
class _$SampleDocumentResponseModelImpl
    implements _SampleDocumentResponseModel {
  const _$SampleDocumentResponseModelImpl(
      {required final List<DocumentData> ResponseData,
      required this.ResponseVal,
      required this.Reason})
      : _ResponseData = ResponseData;

  factory _$SampleDocumentResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$SampleDocumentResponseModelImplFromJson(json);

  final List<DocumentData> _ResponseData;
  @override
  List<DocumentData> get ResponseData {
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
    return 'SampleDocumentResponseModel(ResponseData: $ResponseData, ResponseVal: $ResponseVal, Reason: $Reason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SampleDocumentResponseModelImpl &&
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

  /// Create a copy of SampleDocumentResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SampleDocumentResponseModelImplCopyWith<_$SampleDocumentResponseModelImpl>
      get copyWith => __$$SampleDocumentResponseModelImplCopyWithImpl<
          _$SampleDocumentResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SampleDocumentResponseModelImplToJson(
      this,
    );
  }
}

abstract class _SampleDocumentResponseModel
    implements SampleDocumentResponseModel {
  const factory _SampleDocumentResponseModel(
      {required final List<DocumentData> ResponseData,
      required final int ResponseVal,
      required final String Reason}) = _$SampleDocumentResponseModelImpl;

  factory _SampleDocumentResponseModel.fromJson(Map<String, dynamic> json) =
      _$SampleDocumentResponseModelImpl.fromJson;

  @override
  List<DocumentData> get ResponseData;
  @override
  int get ResponseVal;
  @override
  String get Reason;

  /// Create a copy of SampleDocumentResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SampleDocumentResponseModelImplCopyWith<_$SampleDocumentResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

DocumentData _$DocumentDataFromJson(Map<String, dynamic> json) {
  return _DocumentData.fromJson(json);
}

/// @nodoc
mixin _$DocumentData {
  String get Id => throw _privateConstructorUsedError;
  String get DocumentName => throw _privateConstructorUsedError;
  String get DocumentPath => throw _privateConstructorUsedError;

  /// Serializes this DocumentData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DocumentData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DocumentDataCopyWith<DocumentData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DocumentDataCopyWith<$Res> {
  factory $DocumentDataCopyWith(
          DocumentData value, $Res Function(DocumentData) then) =
      _$DocumentDataCopyWithImpl<$Res, DocumentData>;
  @useResult
  $Res call({String Id, String DocumentName, String DocumentPath});
}

/// @nodoc
class _$DocumentDataCopyWithImpl<$Res, $Val extends DocumentData>
    implements $DocumentDataCopyWith<$Res> {
  _$DocumentDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DocumentData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? Id = null,
    Object? DocumentName = null,
    Object? DocumentPath = null,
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
      DocumentPath: null == DocumentPath
          ? _value.DocumentPath
          : DocumentPath // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DocumentDataImplCopyWith<$Res>
    implements $DocumentDataCopyWith<$Res> {
  factory _$$DocumentDataImplCopyWith(
          _$DocumentDataImpl value, $Res Function(_$DocumentDataImpl) then) =
      __$$DocumentDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String Id, String DocumentName, String DocumentPath});
}

/// @nodoc
class __$$DocumentDataImplCopyWithImpl<$Res>
    extends _$DocumentDataCopyWithImpl<$Res, _$DocumentDataImpl>
    implements _$$DocumentDataImplCopyWith<$Res> {
  __$$DocumentDataImplCopyWithImpl(
      _$DocumentDataImpl _value, $Res Function(_$DocumentDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of DocumentData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? Id = null,
    Object? DocumentName = null,
    Object? DocumentPath = null,
  }) {
    return _then(_$DocumentDataImpl(
      Id: null == Id
          ? _value.Id
          : Id // ignore: cast_nullable_to_non_nullable
              as String,
      DocumentName: null == DocumentName
          ? _value.DocumentName
          : DocumentName // ignore: cast_nullable_to_non_nullable
              as String,
      DocumentPath: null == DocumentPath
          ? _value.DocumentPath
          : DocumentPath // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DocumentDataImpl implements _DocumentData {
  const _$DocumentDataImpl(
      {required this.Id,
      required this.DocumentName,
      required this.DocumentPath});

  factory _$DocumentDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$DocumentDataImplFromJson(json);

  @override
  final String Id;
  @override
  final String DocumentName;
  @override
  final String DocumentPath;

  @override
  String toString() {
    return 'DocumentData(Id: $Id, DocumentName: $DocumentName, DocumentPath: $DocumentPath)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DocumentDataImpl &&
            (identical(other.Id, Id) || other.Id == Id) &&
            (identical(other.DocumentName, DocumentName) ||
                other.DocumentName == DocumentName) &&
            (identical(other.DocumentPath, DocumentPath) ||
                other.DocumentPath == DocumentPath));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, Id, DocumentName, DocumentPath);

  /// Create a copy of DocumentData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DocumentDataImplCopyWith<_$DocumentDataImpl> get copyWith =>
      __$$DocumentDataImplCopyWithImpl<_$DocumentDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DocumentDataImplToJson(
      this,
    );
  }
}

abstract class _DocumentData implements DocumentData {
  const factory _DocumentData(
      {required final String Id,
      required final String DocumentName,
      required final String DocumentPath}) = _$DocumentDataImpl;

  factory _DocumentData.fromJson(Map<String, dynamic> json) =
      _$DocumentDataImpl.fromJson;

  @override
  String get Id;
  @override
  String get DocumentName;
  @override
  String get DocumentPath;

  /// Create a copy of DocumentData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DocumentDataImplCopyWith<_$DocumentDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
