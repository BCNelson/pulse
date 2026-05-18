// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'devices.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GMyDevicesVars> _$gMyDevicesVarsSerializer =
    _$GMyDevicesVarsSerializer();
Serializer<GRenameDeviceVars> _$gRenameDeviceVarsSerializer =
    _$GRenameDeviceVarsSerializer();
Serializer<GSetDevicePushPrefsVars> _$gSetDevicePushPrefsVarsSerializer =
    _$GSetDevicePushPrefsVarsSerializer();
Serializer<GUnregisterDeviceVars> _$gUnregisterDeviceVarsSerializer =
    _$GUnregisterDeviceVarsSerializer();
Serializer<GReasonPushFilterFieldsVars>
    _$gReasonPushFilterFieldsVarsSerializer =
    _$GReasonPushFilterFieldsVarsSerializer();
Serializer<GDeviceFieldsVars> _$gDeviceFieldsVarsSerializer =
    _$GDeviceFieldsVarsSerializer();

class _$GMyDevicesVarsSerializer
    implements StructuredSerializer<GMyDevicesVars> {
  @override
  final Iterable<Type> types = const [GMyDevicesVars, _$GMyDevicesVars];
  @override
  final String wireName = 'GMyDevicesVars';

  @override
  Iterable<Object?> serialize(Serializers serializers, GMyDevicesVars object,
      {FullType specifiedType = FullType.unspecified}) {
    return <Object?>[];
  }

  @override
  GMyDevicesVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    return GMyDevicesVarsBuilder().build();
  }
}

class _$GRenameDeviceVarsSerializer
    implements StructuredSerializer<GRenameDeviceVars> {
  @override
  final Iterable<Type> types = const [GRenameDeviceVars, _$GRenameDeviceVars];
  @override
  final String wireName = 'GRenameDeviceVars';

  @override
  Iterable<Object?> serialize(Serializers serializers, GRenameDeviceVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'deviceId',
      serializers.serialize(object.deviceId,
          specifiedType: const FullType(String)),
      'displayName',
      serializers.serialize(object.displayName,
          specifiedType: const FullType(String)),
    ];

    return result;
  }

  @override
  GRenameDeviceVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GRenameDeviceVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'deviceId':
          result.deviceId = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'displayName':
          result.displayName = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
      }
    }

    return result.build();
  }
}

class _$GSetDevicePushPrefsVarsSerializer
    implements StructuredSerializer<GSetDevicePushPrefsVars> {
  @override
  final Iterable<Type> types = const [
    GSetDevicePushPrefsVars,
    _$GSetDevicePushPrefsVars
  ];
  @override
  final String wireName = 'GSetDevicePushPrefsVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GSetDevicePushPrefsVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'input',
      serializers.serialize(object.input,
          specifiedType: const FullType(_i2.GSetDevicePushPrefsInput)),
    ];

    return result;
  }

  @override
  GSetDevicePushPrefsVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GSetDevicePushPrefsVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'input':
          result.input.replace(serializers.deserialize(value,
                  specifiedType: const FullType(_i2.GSetDevicePushPrefsInput))!
              as _i2.GSetDevicePushPrefsInput);
          break;
      }
    }

    return result.build();
  }
}

class _$GUnregisterDeviceVarsSerializer
    implements StructuredSerializer<GUnregisterDeviceVars> {
  @override
  final Iterable<Type> types = const [
    GUnregisterDeviceVars,
    _$GUnregisterDeviceVars
  ];
  @override
  final String wireName = 'GUnregisterDeviceVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GUnregisterDeviceVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'deviceId',
      serializers.serialize(object.deviceId,
          specifiedType: const FullType(String)),
    ];

    return result;
  }

  @override
  GUnregisterDeviceVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GUnregisterDeviceVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'deviceId':
          result.deviceId = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
      }
    }

    return result.build();
  }
}

class _$GReasonPushFilterFieldsVarsSerializer
    implements StructuredSerializer<GReasonPushFilterFieldsVars> {
  @override
  final Iterable<Type> types = const [
    GReasonPushFilterFieldsVars,
    _$GReasonPushFilterFieldsVars
  ];
  @override
  final String wireName = 'GReasonPushFilterFieldsVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GReasonPushFilterFieldsVars object,
      {FullType specifiedType = FullType.unspecified}) {
    return <Object?>[];
  }

  @override
  GReasonPushFilterFieldsVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    return GReasonPushFilterFieldsVarsBuilder().build();
  }
}

class _$GDeviceFieldsVarsSerializer
    implements StructuredSerializer<GDeviceFieldsVars> {
  @override
  final Iterable<Type> types = const [GDeviceFieldsVars, _$GDeviceFieldsVars];
  @override
  final String wireName = 'GDeviceFieldsVars';

  @override
  Iterable<Object?> serialize(Serializers serializers, GDeviceFieldsVars object,
      {FullType specifiedType = FullType.unspecified}) {
    return <Object?>[];
  }

  @override
  GDeviceFieldsVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    return GDeviceFieldsVarsBuilder().build();
  }
}

class _$GMyDevicesVars extends GMyDevicesVars {
  factory _$GMyDevicesVars([void Function(GMyDevicesVarsBuilder)? updates]) =>
      (GMyDevicesVarsBuilder()..update(updates))._build();

  _$GMyDevicesVars._() : super._();
  @override
  GMyDevicesVars rebuild(void Function(GMyDevicesVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GMyDevicesVarsBuilder toBuilder() => GMyDevicesVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GMyDevicesVars;
  }

  @override
  int get hashCode {
    return 386011533;
  }

  @override
  String toString() {
    return newBuiltValueToStringHelper(r'GMyDevicesVars').toString();
  }
}

class GMyDevicesVarsBuilder
    implements Builder<GMyDevicesVars, GMyDevicesVarsBuilder> {
  _$GMyDevicesVars? _$v;

  GMyDevicesVarsBuilder();

  @override
  void replace(GMyDevicesVars other) {
    _$v = other as _$GMyDevicesVars;
  }

  @override
  void update(void Function(GMyDevicesVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GMyDevicesVars build() => _build();

  _$GMyDevicesVars _build() {
    final _$result = _$v ?? _$GMyDevicesVars._();
    replace(_$result);
    return _$result;
  }
}

class _$GRenameDeviceVars extends GRenameDeviceVars {
  @override
  final String deviceId;
  @override
  final String displayName;

  factory _$GRenameDeviceVars(
          [void Function(GRenameDeviceVarsBuilder)? updates]) =>
      (GRenameDeviceVarsBuilder()..update(updates))._build();

  _$GRenameDeviceVars._({required this.deviceId, required this.displayName})
      : super._();
  @override
  GRenameDeviceVars rebuild(void Function(GRenameDeviceVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GRenameDeviceVarsBuilder toBuilder() =>
      GRenameDeviceVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GRenameDeviceVars &&
        deviceId == other.deviceId &&
        displayName == other.displayName;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, deviceId.hashCode);
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GRenameDeviceVars')
          ..add('deviceId', deviceId)
          ..add('displayName', displayName))
        .toString();
  }
}

class GRenameDeviceVarsBuilder
    implements Builder<GRenameDeviceVars, GRenameDeviceVarsBuilder> {
  _$GRenameDeviceVars? _$v;

  String? _deviceId;
  String? get deviceId => _$this._deviceId;
  set deviceId(String? deviceId) => _$this._deviceId = deviceId;

  String? _displayName;
  String? get displayName => _$this._displayName;
  set displayName(String? displayName) => _$this._displayName = displayName;

  GRenameDeviceVarsBuilder();

  GRenameDeviceVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _deviceId = $v.deviceId;
      _displayName = $v.displayName;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GRenameDeviceVars other) {
    _$v = other as _$GRenameDeviceVars;
  }

  @override
  void update(void Function(GRenameDeviceVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GRenameDeviceVars build() => _build();

  _$GRenameDeviceVars _build() {
    final _$result = _$v ??
        _$GRenameDeviceVars._(
          deviceId: BuiltValueNullFieldError.checkNotNull(
              deviceId, r'GRenameDeviceVars', 'deviceId'),
          displayName: BuiltValueNullFieldError.checkNotNull(
              displayName, r'GRenameDeviceVars', 'displayName'),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GSetDevicePushPrefsVars extends GSetDevicePushPrefsVars {
  @override
  final _i2.GSetDevicePushPrefsInput input;

  factory _$GSetDevicePushPrefsVars(
          [void Function(GSetDevicePushPrefsVarsBuilder)? updates]) =>
      (GSetDevicePushPrefsVarsBuilder()..update(updates))._build();

  _$GSetDevicePushPrefsVars._({required this.input}) : super._();
  @override
  GSetDevicePushPrefsVars rebuild(
          void Function(GSetDevicePushPrefsVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GSetDevicePushPrefsVarsBuilder toBuilder() =>
      GSetDevicePushPrefsVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GSetDevicePushPrefsVars && input == other.input;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, input.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GSetDevicePushPrefsVars')
          ..add('input', input))
        .toString();
  }
}

class GSetDevicePushPrefsVarsBuilder
    implements
        Builder<GSetDevicePushPrefsVars, GSetDevicePushPrefsVarsBuilder> {
  _$GSetDevicePushPrefsVars? _$v;

  _i2.GSetDevicePushPrefsInputBuilder? _input;
  _i2.GSetDevicePushPrefsInputBuilder get input =>
      _$this._input ??= _i2.GSetDevicePushPrefsInputBuilder();
  set input(_i2.GSetDevicePushPrefsInputBuilder? input) =>
      _$this._input = input;

  GSetDevicePushPrefsVarsBuilder();

  GSetDevicePushPrefsVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _input = $v.input.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GSetDevicePushPrefsVars other) {
    _$v = other as _$GSetDevicePushPrefsVars;
  }

  @override
  void update(void Function(GSetDevicePushPrefsVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GSetDevicePushPrefsVars build() => _build();

  _$GSetDevicePushPrefsVars _build() {
    _$GSetDevicePushPrefsVars _$result;
    try {
      _$result = _$v ??
          _$GSetDevicePushPrefsVars._(
            input: input.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'input';
        input.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GSetDevicePushPrefsVars', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GUnregisterDeviceVars extends GUnregisterDeviceVars {
  @override
  final String deviceId;

  factory _$GUnregisterDeviceVars(
          [void Function(GUnregisterDeviceVarsBuilder)? updates]) =>
      (GUnregisterDeviceVarsBuilder()..update(updates))._build();

  _$GUnregisterDeviceVars._({required this.deviceId}) : super._();
  @override
  GUnregisterDeviceVars rebuild(
          void Function(GUnregisterDeviceVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GUnregisterDeviceVarsBuilder toBuilder() =>
      GUnregisterDeviceVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GUnregisterDeviceVars && deviceId == other.deviceId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, deviceId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GUnregisterDeviceVars')
          ..add('deviceId', deviceId))
        .toString();
  }
}

class GUnregisterDeviceVarsBuilder
    implements Builder<GUnregisterDeviceVars, GUnregisterDeviceVarsBuilder> {
  _$GUnregisterDeviceVars? _$v;

  String? _deviceId;
  String? get deviceId => _$this._deviceId;
  set deviceId(String? deviceId) => _$this._deviceId = deviceId;

  GUnregisterDeviceVarsBuilder();

  GUnregisterDeviceVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _deviceId = $v.deviceId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GUnregisterDeviceVars other) {
    _$v = other as _$GUnregisterDeviceVars;
  }

  @override
  void update(void Function(GUnregisterDeviceVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GUnregisterDeviceVars build() => _build();

  _$GUnregisterDeviceVars _build() {
    final _$result = _$v ??
        _$GUnregisterDeviceVars._(
          deviceId: BuiltValueNullFieldError.checkNotNull(
              deviceId, r'GUnregisterDeviceVars', 'deviceId'),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GReasonPushFilterFieldsVars extends GReasonPushFilterFieldsVars {
  factory _$GReasonPushFilterFieldsVars(
          [void Function(GReasonPushFilterFieldsVarsBuilder)? updates]) =>
      (GReasonPushFilterFieldsVarsBuilder()..update(updates))._build();

  _$GReasonPushFilterFieldsVars._() : super._();
  @override
  GReasonPushFilterFieldsVars rebuild(
          void Function(GReasonPushFilterFieldsVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GReasonPushFilterFieldsVarsBuilder toBuilder() =>
      GReasonPushFilterFieldsVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GReasonPushFilterFieldsVars;
  }

  @override
  int get hashCode {
    return 971625813;
  }

  @override
  String toString() {
    return newBuiltValueToStringHelper(r'GReasonPushFilterFieldsVars')
        .toString();
  }
}

class GReasonPushFilterFieldsVarsBuilder
    implements
        Builder<GReasonPushFilterFieldsVars,
            GReasonPushFilterFieldsVarsBuilder> {
  _$GReasonPushFilterFieldsVars? _$v;

  GReasonPushFilterFieldsVarsBuilder();

  @override
  void replace(GReasonPushFilterFieldsVars other) {
    _$v = other as _$GReasonPushFilterFieldsVars;
  }

  @override
  void update(void Function(GReasonPushFilterFieldsVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GReasonPushFilterFieldsVars build() => _build();

  _$GReasonPushFilterFieldsVars _build() {
    final _$result = _$v ?? _$GReasonPushFilterFieldsVars._();
    replace(_$result);
    return _$result;
  }
}

class _$GDeviceFieldsVars extends GDeviceFieldsVars {
  factory _$GDeviceFieldsVars(
          [void Function(GDeviceFieldsVarsBuilder)? updates]) =>
      (GDeviceFieldsVarsBuilder()..update(updates))._build();

  _$GDeviceFieldsVars._() : super._();
  @override
  GDeviceFieldsVars rebuild(void Function(GDeviceFieldsVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GDeviceFieldsVarsBuilder toBuilder() =>
      GDeviceFieldsVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GDeviceFieldsVars;
  }

  @override
  int get hashCode {
    return 676742852;
  }

  @override
  String toString() {
    return newBuiltValueToStringHelper(r'GDeviceFieldsVars').toString();
  }
}

class GDeviceFieldsVarsBuilder
    implements Builder<GDeviceFieldsVars, GDeviceFieldsVarsBuilder> {
  _$GDeviceFieldsVars? _$v;

  GDeviceFieldsVarsBuilder();

  @override
  void replace(GDeviceFieldsVars other) {
    _$v = other as _$GDeviceFieldsVars;
  }

  @override
  void update(void Function(GDeviceFieldsVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GDeviceFieldsVars build() => _build();

  _$GDeviceFieldsVars _build() {
    final _$result = _$v ?? _$GDeviceFieldsVars._();
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
