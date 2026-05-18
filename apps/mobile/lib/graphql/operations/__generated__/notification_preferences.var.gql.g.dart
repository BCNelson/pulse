// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_preferences.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GMyNotificationPreferencesVars>
    _$gMyNotificationPreferencesVarsSerializer =
    _$GMyNotificationPreferencesVarsSerializer();
Serializer<GMyTagNotificationOverridesVars>
    _$gMyTagNotificationOverridesVarsSerializer =
    _$GMyTagNotificationOverridesVarsSerializer();
Serializer<GMyTagNotificationOverrideVars>
    _$gMyTagNotificationOverrideVarsSerializer =
    _$GMyTagNotificationOverrideVarsSerializer();
Serializer<GSetNotificationPreferencesVars>
    _$gSetNotificationPreferencesVarsSerializer =
    _$GSetNotificationPreferencesVarsSerializer();
Serializer<GSetTagNotificationOverrideVars>
    _$gSetTagNotificationOverrideVarsSerializer =
    _$GSetTagNotificationOverrideVarsSerializer();
Serializer<GClearTagNotificationOverrideVars>
    _$gClearTagNotificationOverrideVarsSerializer =
    _$GClearTagNotificationOverrideVarsSerializer();
Serializer<GSnoozeNotificationsVars> _$gSnoozeNotificationsVarsSerializer =
    _$GSnoozeNotificationsVarsSerializer();
Serializer<GCancelSnoozeVars> _$gCancelSnoozeVarsSerializer =
    _$GCancelSnoozeVarsSerializer();
Serializer<GChannelPrefsFieldsVars> _$gChannelPrefsFieldsVarsSerializer =
    _$GChannelPrefsFieldsVarsSerializer();
Serializer<GReasonChannelMatrixFieldsVars>
    _$gReasonChannelMatrixFieldsVarsSerializer =
    _$GReasonChannelMatrixFieldsVarsSerializer();
Serializer<GQuietHoursFieldsVars> _$gQuietHoursFieldsVarsSerializer =
    _$GQuietHoursFieldsVarsSerializer();
Serializer<GNotificationPreferencesFieldsVars>
    _$gNotificationPreferencesFieldsVarsSerializer =
    _$GNotificationPreferencesFieldsVarsSerializer();
Serializer<GTagNotificationOverrideFieldsVars>
    _$gTagNotificationOverrideFieldsVarsSerializer =
    _$GTagNotificationOverrideFieldsVarsSerializer();

class _$GMyNotificationPreferencesVarsSerializer
    implements StructuredSerializer<GMyNotificationPreferencesVars> {
  @override
  final Iterable<Type> types = const [
    GMyNotificationPreferencesVars,
    _$GMyNotificationPreferencesVars
  ];
  @override
  final String wireName = 'GMyNotificationPreferencesVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GMyNotificationPreferencesVars object,
      {FullType specifiedType = FullType.unspecified}) {
    return <Object?>[];
  }

  @override
  GMyNotificationPreferencesVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    return GMyNotificationPreferencesVarsBuilder().build();
  }
}

class _$GMyTagNotificationOverridesVarsSerializer
    implements StructuredSerializer<GMyTagNotificationOverridesVars> {
  @override
  final Iterable<Type> types = const [
    GMyTagNotificationOverridesVars,
    _$GMyTagNotificationOverridesVars
  ];
  @override
  final String wireName = 'GMyTagNotificationOverridesVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GMyTagNotificationOverridesVars object,
      {FullType specifiedType = FullType.unspecified}) {
    return <Object?>[];
  }

  @override
  GMyTagNotificationOverridesVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    return GMyTagNotificationOverridesVarsBuilder().build();
  }
}

class _$GMyTagNotificationOverrideVarsSerializer
    implements StructuredSerializer<GMyTagNotificationOverrideVars> {
  @override
  final Iterable<Type> types = const [
    GMyTagNotificationOverrideVars,
    _$GMyTagNotificationOverrideVars
  ];
  @override
  final String wireName = 'GMyTagNotificationOverrideVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GMyTagNotificationOverrideVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'tagId',
      serializers.serialize(object.tagId,
          specifiedType: const FullType(String)),
    ];

    return result;
  }

  @override
  GMyTagNotificationOverrideVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GMyTagNotificationOverrideVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'tagId':
          result.tagId = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
      }
    }

    return result.build();
  }
}

class _$GSetNotificationPreferencesVarsSerializer
    implements StructuredSerializer<GSetNotificationPreferencesVars> {
  @override
  final Iterable<Type> types = const [
    GSetNotificationPreferencesVars,
    _$GSetNotificationPreferencesVars
  ];
  @override
  final String wireName = 'GSetNotificationPreferencesVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GSetNotificationPreferencesVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'input',
      serializers.serialize(object.input,
          specifiedType: const FullType(_i2.GSetNotificationPreferencesInput)),
    ];

    return result;
  }

  @override
  GSetNotificationPreferencesVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GSetNotificationPreferencesVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'input':
          result.input.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(_i2.GSetNotificationPreferencesInput))!
              as _i2.GSetNotificationPreferencesInput);
          break;
      }
    }

    return result.build();
  }
}

class _$GSetTagNotificationOverrideVarsSerializer
    implements StructuredSerializer<GSetTagNotificationOverrideVars> {
  @override
  final Iterable<Type> types = const [
    GSetTagNotificationOverrideVars,
    _$GSetTagNotificationOverrideVars
  ];
  @override
  final String wireName = 'GSetTagNotificationOverrideVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GSetTagNotificationOverrideVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'input',
      serializers.serialize(object.input,
          specifiedType: const FullType(_i2.GSetTagNotificationOverrideInput)),
    ];

    return result;
  }

  @override
  GSetTagNotificationOverrideVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GSetTagNotificationOverrideVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'input':
          result.input.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(_i2.GSetTagNotificationOverrideInput))!
              as _i2.GSetTagNotificationOverrideInput);
          break;
      }
    }

    return result.build();
  }
}

class _$GClearTagNotificationOverrideVarsSerializer
    implements StructuredSerializer<GClearTagNotificationOverrideVars> {
  @override
  final Iterable<Type> types = const [
    GClearTagNotificationOverrideVars,
    _$GClearTagNotificationOverrideVars
  ];
  @override
  final String wireName = 'GClearTagNotificationOverrideVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GClearTagNotificationOverrideVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'tagId',
      serializers.serialize(object.tagId,
          specifiedType: const FullType(String)),
    ];

    return result;
  }

  @override
  GClearTagNotificationOverrideVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GClearTagNotificationOverrideVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'tagId':
          result.tagId = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
      }
    }

    return result.build();
  }
}

class _$GSnoozeNotificationsVarsSerializer
    implements StructuredSerializer<GSnoozeNotificationsVars> {
  @override
  final Iterable<Type> types = const [
    GSnoozeNotificationsVars,
    _$GSnoozeNotificationsVars
  ];
  @override
  final String wireName = 'GSnoozeNotificationsVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GSnoozeNotificationsVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'until',
      serializers.serialize(object.until,
          specifiedType: const FullType(_i2.GTime)),
    ];

    return result;
  }

  @override
  GSnoozeNotificationsVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GSnoozeNotificationsVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'until':
          result.until.replace(serializers.deserialize(value,
              specifiedType: const FullType(_i2.GTime))! as _i2.GTime);
          break;
      }
    }

    return result.build();
  }
}

class _$GCancelSnoozeVarsSerializer
    implements StructuredSerializer<GCancelSnoozeVars> {
  @override
  final Iterable<Type> types = const [GCancelSnoozeVars, _$GCancelSnoozeVars];
  @override
  final String wireName = 'GCancelSnoozeVars';

  @override
  Iterable<Object?> serialize(Serializers serializers, GCancelSnoozeVars object,
      {FullType specifiedType = FullType.unspecified}) {
    return <Object?>[];
  }

  @override
  GCancelSnoozeVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    return GCancelSnoozeVarsBuilder().build();
  }
}

class _$GChannelPrefsFieldsVarsSerializer
    implements StructuredSerializer<GChannelPrefsFieldsVars> {
  @override
  final Iterable<Type> types = const [
    GChannelPrefsFieldsVars,
    _$GChannelPrefsFieldsVars
  ];
  @override
  final String wireName = 'GChannelPrefsFieldsVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GChannelPrefsFieldsVars object,
      {FullType specifiedType = FullType.unspecified}) {
    return <Object?>[];
  }

  @override
  GChannelPrefsFieldsVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    return GChannelPrefsFieldsVarsBuilder().build();
  }
}

class _$GReasonChannelMatrixFieldsVarsSerializer
    implements StructuredSerializer<GReasonChannelMatrixFieldsVars> {
  @override
  final Iterable<Type> types = const [
    GReasonChannelMatrixFieldsVars,
    _$GReasonChannelMatrixFieldsVars
  ];
  @override
  final String wireName = 'GReasonChannelMatrixFieldsVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GReasonChannelMatrixFieldsVars object,
      {FullType specifiedType = FullType.unspecified}) {
    return <Object?>[];
  }

  @override
  GReasonChannelMatrixFieldsVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    return GReasonChannelMatrixFieldsVarsBuilder().build();
  }
}

class _$GQuietHoursFieldsVarsSerializer
    implements StructuredSerializer<GQuietHoursFieldsVars> {
  @override
  final Iterable<Type> types = const [
    GQuietHoursFieldsVars,
    _$GQuietHoursFieldsVars
  ];
  @override
  final String wireName = 'GQuietHoursFieldsVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GQuietHoursFieldsVars object,
      {FullType specifiedType = FullType.unspecified}) {
    return <Object?>[];
  }

  @override
  GQuietHoursFieldsVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    return GQuietHoursFieldsVarsBuilder().build();
  }
}

class _$GNotificationPreferencesFieldsVarsSerializer
    implements StructuredSerializer<GNotificationPreferencesFieldsVars> {
  @override
  final Iterable<Type> types = const [
    GNotificationPreferencesFieldsVars,
    _$GNotificationPreferencesFieldsVars
  ];
  @override
  final String wireName = 'GNotificationPreferencesFieldsVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GNotificationPreferencesFieldsVars object,
      {FullType specifiedType = FullType.unspecified}) {
    return <Object?>[];
  }

  @override
  GNotificationPreferencesFieldsVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    return GNotificationPreferencesFieldsVarsBuilder().build();
  }
}

class _$GTagNotificationOverrideFieldsVarsSerializer
    implements StructuredSerializer<GTagNotificationOverrideFieldsVars> {
  @override
  final Iterable<Type> types = const [
    GTagNotificationOverrideFieldsVars,
    _$GTagNotificationOverrideFieldsVars
  ];
  @override
  final String wireName = 'GTagNotificationOverrideFieldsVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GTagNotificationOverrideFieldsVars object,
      {FullType specifiedType = FullType.unspecified}) {
    return <Object?>[];
  }

  @override
  GTagNotificationOverrideFieldsVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    return GTagNotificationOverrideFieldsVarsBuilder().build();
  }
}

class _$GMyNotificationPreferencesVars extends GMyNotificationPreferencesVars {
  factory _$GMyNotificationPreferencesVars(
          [void Function(GMyNotificationPreferencesVarsBuilder)? updates]) =>
      (GMyNotificationPreferencesVarsBuilder()..update(updates))._build();

  _$GMyNotificationPreferencesVars._() : super._();
  @override
  GMyNotificationPreferencesVars rebuild(
          void Function(GMyNotificationPreferencesVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GMyNotificationPreferencesVarsBuilder toBuilder() =>
      GMyNotificationPreferencesVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GMyNotificationPreferencesVars;
  }

  @override
  int get hashCode {
    return 1072975251;
  }

  @override
  String toString() {
    return newBuiltValueToStringHelper(r'GMyNotificationPreferencesVars')
        .toString();
  }
}

class GMyNotificationPreferencesVarsBuilder
    implements
        Builder<GMyNotificationPreferencesVars,
            GMyNotificationPreferencesVarsBuilder> {
  _$GMyNotificationPreferencesVars? _$v;

  GMyNotificationPreferencesVarsBuilder();

  @override
  void replace(GMyNotificationPreferencesVars other) {
    _$v = other as _$GMyNotificationPreferencesVars;
  }

  @override
  void update(void Function(GMyNotificationPreferencesVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GMyNotificationPreferencesVars build() => _build();

  _$GMyNotificationPreferencesVars _build() {
    final _$result = _$v ?? _$GMyNotificationPreferencesVars._();
    replace(_$result);
    return _$result;
  }
}

class _$GMyTagNotificationOverridesVars
    extends GMyTagNotificationOverridesVars {
  factory _$GMyTagNotificationOverridesVars(
          [void Function(GMyTagNotificationOverridesVarsBuilder)? updates]) =>
      (GMyTagNotificationOverridesVarsBuilder()..update(updates))._build();

  _$GMyTagNotificationOverridesVars._() : super._();
  @override
  GMyTagNotificationOverridesVars rebuild(
          void Function(GMyTagNotificationOverridesVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GMyTagNotificationOverridesVarsBuilder toBuilder() =>
      GMyTagNotificationOverridesVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GMyTagNotificationOverridesVars;
  }

  @override
  int get hashCode {
    return 324587221;
  }

  @override
  String toString() {
    return newBuiltValueToStringHelper(r'GMyTagNotificationOverridesVars')
        .toString();
  }
}

class GMyTagNotificationOverridesVarsBuilder
    implements
        Builder<GMyTagNotificationOverridesVars,
            GMyTagNotificationOverridesVarsBuilder> {
  _$GMyTagNotificationOverridesVars? _$v;

  GMyTagNotificationOverridesVarsBuilder();

  @override
  void replace(GMyTagNotificationOverridesVars other) {
    _$v = other as _$GMyTagNotificationOverridesVars;
  }

  @override
  void update(void Function(GMyTagNotificationOverridesVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GMyTagNotificationOverridesVars build() => _build();

  _$GMyTagNotificationOverridesVars _build() {
    final _$result = _$v ?? _$GMyTagNotificationOverridesVars._();
    replace(_$result);
    return _$result;
  }
}

class _$GMyTagNotificationOverrideVars extends GMyTagNotificationOverrideVars {
  @override
  final String tagId;

  factory _$GMyTagNotificationOverrideVars(
          [void Function(GMyTagNotificationOverrideVarsBuilder)? updates]) =>
      (GMyTagNotificationOverrideVarsBuilder()..update(updates))._build();

  _$GMyTagNotificationOverrideVars._({required this.tagId}) : super._();
  @override
  GMyTagNotificationOverrideVars rebuild(
          void Function(GMyTagNotificationOverrideVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GMyTagNotificationOverrideVarsBuilder toBuilder() =>
      GMyTagNotificationOverrideVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GMyTagNotificationOverrideVars && tagId == other.tagId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, tagId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GMyTagNotificationOverrideVars')
          ..add('tagId', tagId))
        .toString();
  }
}

class GMyTagNotificationOverrideVarsBuilder
    implements
        Builder<GMyTagNotificationOverrideVars,
            GMyTagNotificationOverrideVarsBuilder> {
  _$GMyTagNotificationOverrideVars? _$v;

  String? _tagId;
  String? get tagId => _$this._tagId;
  set tagId(String? tagId) => _$this._tagId = tagId;

  GMyTagNotificationOverrideVarsBuilder();

  GMyTagNotificationOverrideVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _tagId = $v.tagId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GMyTagNotificationOverrideVars other) {
    _$v = other as _$GMyTagNotificationOverrideVars;
  }

  @override
  void update(void Function(GMyTagNotificationOverrideVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GMyTagNotificationOverrideVars build() => _build();

  _$GMyTagNotificationOverrideVars _build() {
    final _$result = _$v ??
        _$GMyTagNotificationOverrideVars._(
          tagId: BuiltValueNullFieldError.checkNotNull(
              tagId, r'GMyTagNotificationOverrideVars', 'tagId'),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GSetNotificationPreferencesVars
    extends GSetNotificationPreferencesVars {
  @override
  final _i2.GSetNotificationPreferencesInput input;

  factory _$GSetNotificationPreferencesVars(
          [void Function(GSetNotificationPreferencesVarsBuilder)? updates]) =>
      (GSetNotificationPreferencesVarsBuilder()..update(updates))._build();

  _$GSetNotificationPreferencesVars._({required this.input}) : super._();
  @override
  GSetNotificationPreferencesVars rebuild(
          void Function(GSetNotificationPreferencesVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GSetNotificationPreferencesVarsBuilder toBuilder() =>
      GSetNotificationPreferencesVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GSetNotificationPreferencesVars && input == other.input;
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
    return (newBuiltValueToStringHelper(r'GSetNotificationPreferencesVars')
          ..add('input', input))
        .toString();
  }
}

class GSetNotificationPreferencesVarsBuilder
    implements
        Builder<GSetNotificationPreferencesVars,
            GSetNotificationPreferencesVarsBuilder> {
  _$GSetNotificationPreferencesVars? _$v;

  _i2.GSetNotificationPreferencesInputBuilder? _input;
  _i2.GSetNotificationPreferencesInputBuilder get input =>
      _$this._input ??= _i2.GSetNotificationPreferencesInputBuilder();
  set input(_i2.GSetNotificationPreferencesInputBuilder? input) =>
      _$this._input = input;

  GSetNotificationPreferencesVarsBuilder();

  GSetNotificationPreferencesVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _input = $v.input.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GSetNotificationPreferencesVars other) {
    _$v = other as _$GSetNotificationPreferencesVars;
  }

  @override
  void update(void Function(GSetNotificationPreferencesVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GSetNotificationPreferencesVars build() => _build();

  _$GSetNotificationPreferencesVars _build() {
    _$GSetNotificationPreferencesVars _$result;
    try {
      _$result = _$v ??
          _$GSetNotificationPreferencesVars._(
            input: input.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'input';
        input.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GSetNotificationPreferencesVars', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GSetTagNotificationOverrideVars
    extends GSetTagNotificationOverrideVars {
  @override
  final _i2.GSetTagNotificationOverrideInput input;

  factory _$GSetTagNotificationOverrideVars(
          [void Function(GSetTagNotificationOverrideVarsBuilder)? updates]) =>
      (GSetTagNotificationOverrideVarsBuilder()..update(updates))._build();

  _$GSetTagNotificationOverrideVars._({required this.input}) : super._();
  @override
  GSetTagNotificationOverrideVars rebuild(
          void Function(GSetTagNotificationOverrideVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GSetTagNotificationOverrideVarsBuilder toBuilder() =>
      GSetTagNotificationOverrideVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GSetTagNotificationOverrideVars && input == other.input;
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
    return (newBuiltValueToStringHelper(r'GSetTagNotificationOverrideVars')
          ..add('input', input))
        .toString();
  }
}

class GSetTagNotificationOverrideVarsBuilder
    implements
        Builder<GSetTagNotificationOverrideVars,
            GSetTagNotificationOverrideVarsBuilder> {
  _$GSetTagNotificationOverrideVars? _$v;

  _i2.GSetTagNotificationOverrideInputBuilder? _input;
  _i2.GSetTagNotificationOverrideInputBuilder get input =>
      _$this._input ??= _i2.GSetTagNotificationOverrideInputBuilder();
  set input(_i2.GSetTagNotificationOverrideInputBuilder? input) =>
      _$this._input = input;

  GSetTagNotificationOverrideVarsBuilder();

  GSetTagNotificationOverrideVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _input = $v.input.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GSetTagNotificationOverrideVars other) {
    _$v = other as _$GSetTagNotificationOverrideVars;
  }

  @override
  void update(void Function(GSetTagNotificationOverrideVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GSetTagNotificationOverrideVars build() => _build();

  _$GSetTagNotificationOverrideVars _build() {
    _$GSetTagNotificationOverrideVars _$result;
    try {
      _$result = _$v ??
          _$GSetTagNotificationOverrideVars._(
            input: input.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'input';
        input.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GSetTagNotificationOverrideVars', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GClearTagNotificationOverrideVars
    extends GClearTagNotificationOverrideVars {
  @override
  final String tagId;

  factory _$GClearTagNotificationOverrideVars(
          [void Function(GClearTagNotificationOverrideVarsBuilder)? updates]) =>
      (GClearTagNotificationOverrideVarsBuilder()..update(updates))._build();

  _$GClearTagNotificationOverrideVars._({required this.tagId}) : super._();
  @override
  GClearTagNotificationOverrideVars rebuild(
          void Function(GClearTagNotificationOverrideVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GClearTagNotificationOverrideVarsBuilder toBuilder() =>
      GClearTagNotificationOverrideVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GClearTagNotificationOverrideVars && tagId == other.tagId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, tagId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GClearTagNotificationOverrideVars')
          ..add('tagId', tagId))
        .toString();
  }
}

class GClearTagNotificationOverrideVarsBuilder
    implements
        Builder<GClearTagNotificationOverrideVars,
            GClearTagNotificationOverrideVarsBuilder> {
  _$GClearTagNotificationOverrideVars? _$v;

  String? _tagId;
  String? get tagId => _$this._tagId;
  set tagId(String? tagId) => _$this._tagId = tagId;

  GClearTagNotificationOverrideVarsBuilder();

  GClearTagNotificationOverrideVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _tagId = $v.tagId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GClearTagNotificationOverrideVars other) {
    _$v = other as _$GClearTagNotificationOverrideVars;
  }

  @override
  void update(
      void Function(GClearTagNotificationOverrideVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GClearTagNotificationOverrideVars build() => _build();

  _$GClearTagNotificationOverrideVars _build() {
    final _$result = _$v ??
        _$GClearTagNotificationOverrideVars._(
          tagId: BuiltValueNullFieldError.checkNotNull(
              tagId, r'GClearTagNotificationOverrideVars', 'tagId'),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GSnoozeNotificationsVars extends GSnoozeNotificationsVars {
  @override
  final _i2.GTime until;

  factory _$GSnoozeNotificationsVars(
          [void Function(GSnoozeNotificationsVarsBuilder)? updates]) =>
      (GSnoozeNotificationsVarsBuilder()..update(updates))._build();

  _$GSnoozeNotificationsVars._({required this.until}) : super._();
  @override
  GSnoozeNotificationsVars rebuild(
          void Function(GSnoozeNotificationsVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GSnoozeNotificationsVarsBuilder toBuilder() =>
      GSnoozeNotificationsVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GSnoozeNotificationsVars && until == other.until;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, until.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GSnoozeNotificationsVars')
          ..add('until', until))
        .toString();
  }
}

class GSnoozeNotificationsVarsBuilder
    implements
        Builder<GSnoozeNotificationsVars, GSnoozeNotificationsVarsBuilder> {
  _$GSnoozeNotificationsVars? _$v;

  _i2.GTimeBuilder? _until;
  _i2.GTimeBuilder get until => _$this._until ??= _i2.GTimeBuilder();
  set until(_i2.GTimeBuilder? until) => _$this._until = until;

  GSnoozeNotificationsVarsBuilder();

  GSnoozeNotificationsVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _until = $v.until.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GSnoozeNotificationsVars other) {
    _$v = other as _$GSnoozeNotificationsVars;
  }

  @override
  void update(void Function(GSnoozeNotificationsVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GSnoozeNotificationsVars build() => _build();

  _$GSnoozeNotificationsVars _build() {
    _$GSnoozeNotificationsVars _$result;
    try {
      _$result = _$v ??
          _$GSnoozeNotificationsVars._(
            until: until.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'until';
        until.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GSnoozeNotificationsVars', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GCancelSnoozeVars extends GCancelSnoozeVars {
  factory _$GCancelSnoozeVars(
          [void Function(GCancelSnoozeVarsBuilder)? updates]) =>
      (GCancelSnoozeVarsBuilder()..update(updates))._build();

  _$GCancelSnoozeVars._() : super._();
  @override
  GCancelSnoozeVars rebuild(void Function(GCancelSnoozeVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GCancelSnoozeVarsBuilder toBuilder() =>
      GCancelSnoozeVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GCancelSnoozeVars;
  }

  @override
  int get hashCode {
    return 51176757;
  }

  @override
  String toString() {
    return newBuiltValueToStringHelper(r'GCancelSnoozeVars').toString();
  }
}

class GCancelSnoozeVarsBuilder
    implements Builder<GCancelSnoozeVars, GCancelSnoozeVarsBuilder> {
  _$GCancelSnoozeVars? _$v;

  GCancelSnoozeVarsBuilder();

  @override
  void replace(GCancelSnoozeVars other) {
    _$v = other as _$GCancelSnoozeVars;
  }

  @override
  void update(void Function(GCancelSnoozeVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GCancelSnoozeVars build() => _build();

  _$GCancelSnoozeVars _build() {
    final _$result = _$v ?? _$GCancelSnoozeVars._();
    replace(_$result);
    return _$result;
  }
}

class _$GChannelPrefsFieldsVars extends GChannelPrefsFieldsVars {
  factory _$GChannelPrefsFieldsVars(
          [void Function(GChannelPrefsFieldsVarsBuilder)? updates]) =>
      (GChannelPrefsFieldsVarsBuilder()..update(updates))._build();

  _$GChannelPrefsFieldsVars._() : super._();
  @override
  GChannelPrefsFieldsVars rebuild(
          void Function(GChannelPrefsFieldsVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GChannelPrefsFieldsVarsBuilder toBuilder() =>
      GChannelPrefsFieldsVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GChannelPrefsFieldsVars;
  }

  @override
  int get hashCode {
    return 558357124;
  }

  @override
  String toString() {
    return newBuiltValueToStringHelper(r'GChannelPrefsFieldsVars').toString();
  }
}

class GChannelPrefsFieldsVarsBuilder
    implements
        Builder<GChannelPrefsFieldsVars, GChannelPrefsFieldsVarsBuilder> {
  _$GChannelPrefsFieldsVars? _$v;

  GChannelPrefsFieldsVarsBuilder();

  @override
  void replace(GChannelPrefsFieldsVars other) {
    _$v = other as _$GChannelPrefsFieldsVars;
  }

  @override
  void update(void Function(GChannelPrefsFieldsVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GChannelPrefsFieldsVars build() => _build();

  _$GChannelPrefsFieldsVars _build() {
    final _$result = _$v ?? _$GChannelPrefsFieldsVars._();
    replace(_$result);
    return _$result;
  }
}

class _$GReasonChannelMatrixFieldsVars extends GReasonChannelMatrixFieldsVars {
  factory _$GReasonChannelMatrixFieldsVars(
          [void Function(GReasonChannelMatrixFieldsVarsBuilder)? updates]) =>
      (GReasonChannelMatrixFieldsVarsBuilder()..update(updates))._build();

  _$GReasonChannelMatrixFieldsVars._() : super._();
  @override
  GReasonChannelMatrixFieldsVars rebuild(
          void Function(GReasonChannelMatrixFieldsVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GReasonChannelMatrixFieldsVarsBuilder toBuilder() =>
      GReasonChannelMatrixFieldsVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GReasonChannelMatrixFieldsVars;
  }

  @override
  int get hashCode {
    return 248157870;
  }

  @override
  String toString() {
    return newBuiltValueToStringHelper(r'GReasonChannelMatrixFieldsVars')
        .toString();
  }
}

class GReasonChannelMatrixFieldsVarsBuilder
    implements
        Builder<GReasonChannelMatrixFieldsVars,
            GReasonChannelMatrixFieldsVarsBuilder> {
  _$GReasonChannelMatrixFieldsVars? _$v;

  GReasonChannelMatrixFieldsVarsBuilder();

  @override
  void replace(GReasonChannelMatrixFieldsVars other) {
    _$v = other as _$GReasonChannelMatrixFieldsVars;
  }

  @override
  void update(void Function(GReasonChannelMatrixFieldsVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GReasonChannelMatrixFieldsVars build() => _build();

  _$GReasonChannelMatrixFieldsVars _build() {
    final _$result = _$v ?? _$GReasonChannelMatrixFieldsVars._();
    replace(_$result);
    return _$result;
  }
}

class _$GQuietHoursFieldsVars extends GQuietHoursFieldsVars {
  factory _$GQuietHoursFieldsVars(
          [void Function(GQuietHoursFieldsVarsBuilder)? updates]) =>
      (GQuietHoursFieldsVarsBuilder()..update(updates))._build();

  _$GQuietHoursFieldsVars._() : super._();
  @override
  GQuietHoursFieldsVars rebuild(
          void Function(GQuietHoursFieldsVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GQuietHoursFieldsVarsBuilder toBuilder() =>
      GQuietHoursFieldsVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GQuietHoursFieldsVars;
  }

  @override
  int get hashCode {
    return 598362496;
  }

  @override
  String toString() {
    return newBuiltValueToStringHelper(r'GQuietHoursFieldsVars').toString();
  }
}

class GQuietHoursFieldsVarsBuilder
    implements Builder<GQuietHoursFieldsVars, GQuietHoursFieldsVarsBuilder> {
  _$GQuietHoursFieldsVars? _$v;

  GQuietHoursFieldsVarsBuilder();

  @override
  void replace(GQuietHoursFieldsVars other) {
    _$v = other as _$GQuietHoursFieldsVars;
  }

  @override
  void update(void Function(GQuietHoursFieldsVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GQuietHoursFieldsVars build() => _build();

  _$GQuietHoursFieldsVars _build() {
    final _$result = _$v ?? _$GQuietHoursFieldsVars._();
    replace(_$result);
    return _$result;
  }
}

class _$GNotificationPreferencesFieldsVars
    extends GNotificationPreferencesFieldsVars {
  factory _$GNotificationPreferencesFieldsVars(
          [void Function(GNotificationPreferencesFieldsVarsBuilder)?
              updates]) =>
      (GNotificationPreferencesFieldsVarsBuilder()..update(updates))._build();

  _$GNotificationPreferencesFieldsVars._() : super._();
  @override
  GNotificationPreferencesFieldsVars rebuild(
          void Function(GNotificationPreferencesFieldsVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GNotificationPreferencesFieldsVarsBuilder toBuilder() =>
      GNotificationPreferencesFieldsVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GNotificationPreferencesFieldsVars;
  }

  @override
  int get hashCode {
    return 822677528;
  }

  @override
  String toString() {
    return newBuiltValueToStringHelper(r'GNotificationPreferencesFieldsVars')
        .toString();
  }
}

class GNotificationPreferencesFieldsVarsBuilder
    implements
        Builder<GNotificationPreferencesFieldsVars,
            GNotificationPreferencesFieldsVarsBuilder> {
  _$GNotificationPreferencesFieldsVars? _$v;

  GNotificationPreferencesFieldsVarsBuilder();

  @override
  void replace(GNotificationPreferencesFieldsVars other) {
    _$v = other as _$GNotificationPreferencesFieldsVars;
  }

  @override
  void update(
      void Function(GNotificationPreferencesFieldsVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GNotificationPreferencesFieldsVars build() => _build();

  _$GNotificationPreferencesFieldsVars _build() {
    final _$result = _$v ?? _$GNotificationPreferencesFieldsVars._();
    replace(_$result);
    return _$result;
  }
}

class _$GTagNotificationOverrideFieldsVars
    extends GTagNotificationOverrideFieldsVars {
  factory _$GTagNotificationOverrideFieldsVars(
          [void Function(GTagNotificationOverrideFieldsVarsBuilder)?
              updates]) =>
      (GTagNotificationOverrideFieldsVarsBuilder()..update(updates))._build();

  _$GTagNotificationOverrideFieldsVars._() : super._();
  @override
  GTagNotificationOverrideFieldsVars rebuild(
          void Function(GTagNotificationOverrideFieldsVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GTagNotificationOverrideFieldsVarsBuilder toBuilder() =>
      GTagNotificationOverrideFieldsVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GTagNotificationOverrideFieldsVars;
  }

  @override
  int get hashCode {
    return 651467136;
  }

  @override
  String toString() {
    return newBuiltValueToStringHelper(r'GTagNotificationOverrideFieldsVars')
        .toString();
  }
}

class GTagNotificationOverrideFieldsVarsBuilder
    implements
        Builder<GTagNotificationOverrideFieldsVars,
            GTagNotificationOverrideFieldsVarsBuilder> {
  _$GTagNotificationOverrideFieldsVars? _$v;

  GTagNotificationOverrideFieldsVarsBuilder();

  @override
  void replace(GTagNotificationOverrideFieldsVars other) {
    _$v = other as _$GTagNotificationOverrideFieldsVars;
  }

  @override
  void update(
      void Function(GTagNotificationOverrideFieldsVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GTagNotificationOverrideFieldsVars build() => _build();

  _$GTagNotificationOverrideFieldsVars _build() {
    final _$result = _$v ?? _$GTagNotificationOverrideFieldsVars._();
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
