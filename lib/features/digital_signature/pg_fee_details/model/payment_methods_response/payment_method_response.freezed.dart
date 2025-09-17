// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_method_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PaymentMethodsResponse _$PaymentMethodsResponseFromJson(
    Map<String, dynamic> json) {
  return _PaymentMethodsResponse.fromJson(json);
}

/// @nodoc
mixin _$PaymentMethodsResponse {
  PaymentMethodResponseData get ResponseData =>
      throw _privateConstructorUsedError;
  int get ResponseVal => throw _privateConstructorUsedError;
  String get Reason => throw _privateConstructorUsedError;

  /// Serializes this PaymentMethodsResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PaymentMethodsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaymentMethodsResponseCopyWith<PaymentMethodsResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentMethodsResponseCopyWith<$Res> {
  factory $PaymentMethodsResponseCopyWith(PaymentMethodsResponse value,
          $Res Function(PaymentMethodsResponse) then) =
      _$PaymentMethodsResponseCopyWithImpl<$Res, PaymentMethodsResponse>;
  @useResult
  $Res call(
      {PaymentMethodResponseData ResponseData, int ResponseVal, String Reason});

  $PaymentMethodResponseDataCopyWith<$Res> get ResponseData;
}

/// @nodoc
class _$PaymentMethodsResponseCopyWithImpl<$Res,
        $Val extends PaymentMethodsResponse>
    implements $PaymentMethodsResponseCopyWith<$Res> {
  _$PaymentMethodsResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaymentMethodsResponse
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
              as PaymentMethodResponseData,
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

  /// Create a copy of PaymentMethodsResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PaymentMethodResponseDataCopyWith<$Res> get ResponseData {
    return $PaymentMethodResponseDataCopyWith<$Res>(_value.ResponseData,
        (value) {
      return _then(_value.copyWith(ResponseData: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PaymentMethodsResponseImplCopyWith<$Res>
    implements $PaymentMethodsResponseCopyWith<$Res> {
  factory _$$PaymentMethodsResponseImplCopyWith(
          _$PaymentMethodsResponseImpl value,
          $Res Function(_$PaymentMethodsResponseImpl) then) =
      __$$PaymentMethodsResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {PaymentMethodResponseData ResponseData, int ResponseVal, String Reason});

  @override
  $PaymentMethodResponseDataCopyWith<$Res> get ResponseData;
}

/// @nodoc
class __$$PaymentMethodsResponseImplCopyWithImpl<$Res>
    extends _$PaymentMethodsResponseCopyWithImpl<$Res,
        _$PaymentMethodsResponseImpl>
    implements _$$PaymentMethodsResponseImplCopyWith<$Res> {
  __$$PaymentMethodsResponseImplCopyWithImpl(
      _$PaymentMethodsResponseImpl _value,
      $Res Function(_$PaymentMethodsResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of PaymentMethodsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ResponseData = null,
    Object? ResponseVal = null,
    Object? Reason = null,
  }) {
    return _then(_$PaymentMethodsResponseImpl(
      ResponseData: null == ResponseData
          ? _value.ResponseData
          : ResponseData // ignore: cast_nullable_to_non_nullable
              as PaymentMethodResponseData,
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
class _$PaymentMethodsResponseImpl implements _PaymentMethodsResponse {
  _$PaymentMethodsResponseImpl(
      {required this.ResponseData,
      required this.ResponseVal,
      required this.Reason});

  factory _$PaymentMethodsResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaymentMethodsResponseImplFromJson(json);

  @override
  final PaymentMethodResponseData ResponseData;
  @override
  final int ResponseVal;
  @override
  final String Reason;

  @override
  String toString() {
    return 'PaymentMethodsResponse(ResponseData: $ResponseData, ResponseVal: $ResponseVal, Reason: $Reason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentMethodsResponseImpl &&
            (identical(other.ResponseData, ResponseData) ||
                other.ResponseData == ResponseData) &&
            (identical(other.ResponseVal, ResponseVal) ||
                other.ResponseVal == ResponseVal) &&
            (identical(other.Reason, Reason) || other.Reason == Reason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, ResponseData, ResponseVal, Reason);

  /// Create a copy of PaymentMethodsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentMethodsResponseImplCopyWith<_$PaymentMethodsResponseImpl>
      get copyWith => __$$PaymentMethodsResponseImplCopyWithImpl<
          _$PaymentMethodsResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentMethodsResponseImplToJson(
      this,
    );
  }
}

abstract class _PaymentMethodsResponse implements PaymentMethodsResponse {
  factory _PaymentMethodsResponse(
      {required final PaymentMethodResponseData ResponseData,
      required final int ResponseVal,
      required final String Reason}) = _$PaymentMethodsResponseImpl;

  factory _PaymentMethodsResponse.fromJson(Map<String, dynamic> json) =
      _$PaymentMethodsResponseImpl.fromJson;

  @override
  PaymentMethodResponseData get ResponseData;
  @override
  int get ResponseVal;
  @override
  String get Reason;

  /// Create a copy of PaymentMethodsResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaymentMethodsResponseImplCopyWith<_$PaymentMethodsResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

PaymentMethodResponseData _$PaymentMethodResponseDataFromJson(
    Map<String, dynamic> json) {
  return _PaymentMethodResponseData.fromJson(json);
}

/// @nodoc
mixin _$PaymentMethodResponseData {
  String get PaymodeCode => throw _privateConstructorUsedError;
  String get PaymodeDesc => throw _privateConstructorUsedError;
  List<SubPaymode> get SubPaymodes => throw _privateConstructorUsedError;

  /// Serializes this PaymentMethodResponseData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PaymentMethodResponseData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaymentMethodResponseDataCopyWith<PaymentMethodResponseData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentMethodResponseDataCopyWith<$Res> {
  factory $PaymentMethodResponseDataCopyWith(PaymentMethodResponseData value,
          $Res Function(PaymentMethodResponseData) then) =
      _$PaymentMethodResponseDataCopyWithImpl<$Res, PaymentMethodResponseData>;
  @useResult
  $Res call(
      {String PaymodeCode, String PaymodeDesc, List<SubPaymode> SubPaymodes});
}

/// @nodoc
class _$PaymentMethodResponseDataCopyWithImpl<$Res,
        $Val extends PaymentMethodResponseData>
    implements $PaymentMethodResponseDataCopyWith<$Res> {
  _$PaymentMethodResponseDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaymentMethodResponseData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? PaymodeCode = null,
    Object? PaymodeDesc = null,
    Object? SubPaymodes = null,
  }) {
    return _then(_value.copyWith(
      PaymodeCode: null == PaymodeCode
          ? _value.PaymodeCode
          : PaymodeCode // ignore: cast_nullable_to_non_nullable
              as String,
      PaymodeDesc: null == PaymodeDesc
          ? _value.PaymodeDesc
          : PaymodeDesc // ignore: cast_nullable_to_non_nullable
              as String,
      SubPaymodes: null == SubPaymodes
          ? _value.SubPaymodes
          : SubPaymodes // ignore: cast_nullable_to_non_nullable
              as List<SubPaymode>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PaymentMethodResponseDataImplCopyWith<$Res>
    implements $PaymentMethodResponseDataCopyWith<$Res> {
  factory _$$PaymentMethodResponseDataImplCopyWith(
          _$PaymentMethodResponseDataImpl value,
          $Res Function(_$PaymentMethodResponseDataImpl) then) =
      __$$PaymentMethodResponseDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String PaymodeCode, String PaymodeDesc, List<SubPaymode> SubPaymodes});
}

/// @nodoc
class __$$PaymentMethodResponseDataImplCopyWithImpl<$Res>
    extends _$PaymentMethodResponseDataCopyWithImpl<$Res,
        _$PaymentMethodResponseDataImpl>
    implements _$$PaymentMethodResponseDataImplCopyWith<$Res> {
  __$$PaymentMethodResponseDataImplCopyWithImpl(
      _$PaymentMethodResponseDataImpl _value,
      $Res Function(_$PaymentMethodResponseDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of PaymentMethodResponseData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? PaymodeCode = null,
    Object? PaymodeDesc = null,
    Object? SubPaymodes = null,
  }) {
    return _then(_$PaymentMethodResponseDataImpl(
      PaymodeCode: null == PaymodeCode
          ? _value.PaymodeCode
          : PaymodeCode // ignore: cast_nullable_to_non_nullable
              as String,
      PaymodeDesc: null == PaymodeDesc
          ? _value.PaymodeDesc
          : PaymodeDesc // ignore: cast_nullable_to_non_nullable
              as String,
      SubPaymodes: null == SubPaymodes
          ? _value._SubPaymodes
          : SubPaymodes // ignore: cast_nullable_to_non_nullable
              as List<SubPaymode>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PaymentMethodResponseDataImpl implements _PaymentMethodResponseData {
  _$PaymentMethodResponseDataImpl(
      {required this.PaymodeCode,
      required this.PaymodeDesc,
      required final List<SubPaymode> SubPaymodes})
      : _SubPaymodes = SubPaymodes;

  factory _$PaymentMethodResponseDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaymentMethodResponseDataImplFromJson(json);

  @override
  final String PaymodeCode;
  @override
  final String PaymodeDesc;
  final List<SubPaymode> _SubPaymodes;
  @override
  List<SubPaymode> get SubPaymodes {
    if (_SubPaymodes is EqualUnmodifiableListView) return _SubPaymodes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_SubPaymodes);
  }

  @override
  String toString() {
    return 'PaymentMethodResponseData(PaymodeCode: $PaymodeCode, PaymodeDesc: $PaymodeDesc, SubPaymodes: $SubPaymodes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentMethodResponseDataImpl &&
            (identical(other.PaymodeCode, PaymodeCode) ||
                other.PaymodeCode == PaymodeCode) &&
            (identical(other.PaymodeDesc, PaymodeDesc) ||
                other.PaymodeDesc == PaymodeDesc) &&
            const DeepCollectionEquality()
                .equals(other._SubPaymodes, _SubPaymodes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, PaymodeCode, PaymodeDesc,
      const DeepCollectionEquality().hash(_SubPaymodes));

  /// Create a copy of PaymentMethodResponseData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentMethodResponseDataImplCopyWith<_$PaymentMethodResponseDataImpl>
      get copyWith => __$$PaymentMethodResponseDataImplCopyWithImpl<
          _$PaymentMethodResponseDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentMethodResponseDataImplToJson(
      this,
    );
  }
}

abstract class _PaymentMethodResponseData implements PaymentMethodResponseData {
  factory _PaymentMethodResponseData(
          {required final String PaymodeCode,
          required final String PaymodeDesc,
          required final List<SubPaymode> SubPaymodes}) =
      _$PaymentMethodResponseDataImpl;

  factory _PaymentMethodResponseData.fromJson(Map<String, dynamic> json) =
      _$PaymentMethodResponseDataImpl.fromJson;

  @override
  String get PaymodeCode;
  @override
  String get PaymodeDesc;
  @override
  List<SubPaymode> get SubPaymodes;

  /// Create a copy of PaymentMethodResponseData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaymentMethodResponseDataImplCopyWith<_$PaymentMethodResponseDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}

SubPaymode _$SubPaymodeFromJson(Map<String, dynamic> json) {
  return _SubPaymode.fromJson(json);
}

/// @nodoc
mixin _$SubPaymode {
  String get SubPaymodeCode => throw _privateConstructorUsedError;
  String get SubPaymodeDesc => throw _privateConstructorUsedError;

  /// Serializes this SubPaymode to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubPaymode
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubPaymodeCopyWith<SubPaymode> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubPaymodeCopyWith<$Res> {
  factory $SubPaymodeCopyWith(
          SubPaymode value, $Res Function(SubPaymode) then) =
      _$SubPaymodeCopyWithImpl<$Res, SubPaymode>;
  @useResult
  $Res call({String SubPaymodeCode, String SubPaymodeDesc});
}

/// @nodoc
class _$SubPaymodeCopyWithImpl<$Res, $Val extends SubPaymode>
    implements $SubPaymodeCopyWith<$Res> {
  _$SubPaymodeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubPaymode
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? SubPaymodeCode = null,
    Object? SubPaymodeDesc = null,
  }) {
    return _then(_value.copyWith(
      SubPaymodeCode: null == SubPaymodeCode
          ? _value.SubPaymodeCode
          : SubPaymodeCode // ignore: cast_nullable_to_non_nullable
              as String,
      SubPaymodeDesc: null == SubPaymodeDesc
          ? _value.SubPaymodeDesc
          : SubPaymodeDesc // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubPaymodeImplCopyWith<$Res>
    implements $SubPaymodeCopyWith<$Res> {
  factory _$$SubPaymodeImplCopyWith(
          _$SubPaymodeImpl value, $Res Function(_$SubPaymodeImpl) then) =
      __$$SubPaymodeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String SubPaymodeCode, String SubPaymodeDesc});
}

/// @nodoc
class __$$SubPaymodeImplCopyWithImpl<$Res>
    extends _$SubPaymodeCopyWithImpl<$Res, _$SubPaymodeImpl>
    implements _$$SubPaymodeImplCopyWith<$Res> {
  __$$SubPaymodeImplCopyWithImpl(
      _$SubPaymodeImpl _value, $Res Function(_$SubPaymodeImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubPaymode
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? SubPaymodeCode = null,
    Object? SubPaymodeDesc = null,
  }) {
    return _then(_$SubPaymodeImpl(
      SubPaymodeCode: null == SubPaymodeCode
          ? _value.SubPaymodeCode
          : SubPaymodeCode // ignore: cast_nullable_to_non_nullable
              as String,
      SubPaymodeDesc: null == SubPaymodeDesc
          ? _value.SubPaymodeDesc
          : SubPaymodeDesc // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubPaymodeImpl implements _SubPaymode {
  _$SubPaymodeImpl(
      {required this.SubPaymodeCode, required this.SubPaymodeDesc});

  factory _$SubPaymodeImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubPaymodeImplFromJson(json);

  @override
  final String SubPaymodeCode;
  @override
  final String SubPaymodeDesc;

  @override
  String toString() {
    return 'SubPaymode(SubPaymodeCode: $SubPaymodeCode, SubPaymodeDesc: $SubPaymodeDesc)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubPaymodeImpl &&
            (identical(other.SubPaymodeCode, SubPaymodeCode) ||
                other.SubPaymodeCode == SubPaymodeCode) &&
            (identical(other.SubPaymodeDesc, SubPaymodeDesc) ||
                other.SubPaymodeDesc == SubPaymodeDesc));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, SubPaymodeCode, SubPaymodeDesc);

  /// Create a copy of SubPaymode
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubPaymodeImplCopyWith<_$SubPaymodeImpl> get copyWith =>
      __$$SubPaymodeImplCopyWithImpl<_$SubPaymodeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubPaymodeImplToJson(
      this,
    );
  }
}

abstract class _SubPaymode implements SubPaymode {
  factory _SubPaymode(
      {required final String SubPaymodeCode,
      required final String SubPaymodeDesc}) = _$SubPaymodeImpl;

  factory _SubPaymode.fromJson(Map<String, dynamic> json) =
      _$SubPaymodeImpl.fromJson;

  @override
  String get SubPaymodeCode;
  @override
  String get SubPaymodeDesc;

  /// Create a copy of SubPaymode
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubPaymodeImplCopyWith<_$SubPaymodeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
