// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GChatRoomDetailVars> _$gChatRoomDetailVarsSerializer =
    _$GChatRoomDetailVarsSerializer();
Serializer<GMyChatRoomsVars> _$gMyChatRoomsVarsSerializer =
    _$GMyChatRoomsVarsSerializer();
Serializer<GSendMessageVars> _$gSendMessageVarsSerializer =
    _$GSendMessageVarsSerializer();
Serializer<GCreateChatRoomVars> _$gCreateChatRoomVarsSerializer =
    _$GCreateChatRoomVarsSerializer();
Serializer<GCreateDMVars> _$gCreateDMVarsSerializer =
    _$GCreateDMVarsSerializer();
Serializer<GEditMessageVars> _$gEditMessageVarsSerializer =
    _$GEditMessageVarsSerializer();
Serializer<GDeleteMessageVars> _$gDeleteMessageVarsSerializer =
    _$GDeleteMessageVarsSerializer();
Serializer<GPromoteMessageVars> _$gPromoteMessageVarsSerializer =
    _$GPromoteMessageVarsSerializer();
Serializer<GMessageAddedVars> _$gMessageAddedVarsSerializer =
    _$GMessageAddedVarsSerializer();
Serializer<GRoomChangedVars> _$gRoomChangedVarsSerializer =
    _$GRoomChangedVarsSerializer();
Serializer<GMessageSummaryVars> _$gMessageSummaryVarsSerializer =
    _$GMessageSummaryVarsSerializer();
Serializer<GChatRoomSummaryVars> _$gChatRoomSummaryVarsSerializer =
    _$GChatRoomSummaryVarsSerializer();

class _$GChatRoomDetailVarsSerializer
    implements StructuredSerializer<GChatRoomDetailVars> {
  @override
  final Iterable<Type> types = const [
    GChatRoomDetailVars,
    _$GChatRoomDetailVars
  ];
  @override
  final String wireName = 'GChatRoomDetailVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GChatRoomDetailVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'id',
      serializers.serialize(object.id, specifiedType: const FullType(String)),
    ];

    return result;
  }

  @override
  GChatRoomDetailVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GChatRoomDetailVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'id':
          result.id = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
      }
    }

    return result.build();
  }
}

class _$GMyChatRoomsVarsSerializer
    implements StructuredSerializer<GMyChatRoomsVars> {
  @override
  final Iterable<Type> types = const [GMyChatRoomsVars, _$GMyChatRoomsVars];
  @override
  final String wireName = 'GMyChatRoomsVars';

  @override
  Iterable<Object?> serialize(Serializers serializers, GMyChatRoomsVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[];
    Object? value;
    value = object.first;
    if (value != null) {
      result
        ..add('first')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.before;
    if (value != null) {
      result
        ..add('before')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(_i2.GTime)));
    }
    return result;
  }

  @override
  GMyChatRoomsVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GMyChatRoomsVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'first':
          result.first = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
        case 'before':
          result.before.replace(serializers.deserialize(value,
              specifiedType: const FullType(_i2.GTime))! as _i2.GTime);
          break;
      }
    }

    return result.build();
  }
}

class _$GSendMessageVarsSerializer
    implements StructuredSerializer<GSendMessageVars> {
  @override
  final Iterable<Type> types = const [GSendMessageVars, _$GSendMessageVars];
  @override
  final String wireName = 'GSendMessageVars';

  @override
  Iterable<Object?> serialize(Serializers serializers, GSendMessageVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'input',
      serializers.serialize(object.input,
          specifiedType: const FullType(_i2.GSendMessageInput)),
    ];

    return result;
  }

  @override
  GSendMessageVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GSendMessageVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'input':
          result.input.replace(serializers.deserialize(value,
                  specifiedType: const FullType(_i2.GSendMessageInput))!
              as _i2.GSendMessageInput);
          break;
      }
    }

    return result.build();
  }
}

class _$GCreateChatRoomVarsSerializer
    implements StructuredSerializer<GCreateChatRoomVars> {
  @override
  final Iterable<Type> types = const [
    GCreateChatRoomVars,
    _$GCreateChatRoomVars
  ];
  @override
  final String wireName = 'GCreateChatRoomVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GCreateChatRoomVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'input',
      serializers.serialize(object.input,
          specifiedType: const FullType(_i2.GCreateChatRoomInput)),
    ];

    return result;
  }

  @override
  GCreateChatRoomVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GCreateChatRoomVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'input':
          result.input.replace(serializers.deserialize(value,
                  specifiedType: const FullType(_i2.GCreateChatRoomInput))!
              as _i2.GCreateChatRoomInput);
          break;
      }
    }

    return result.build();
  }
}

class _$GCreateDMVarsSerializer implements StructuredSerializer<GCreateDMVars> {
  @override
  final Iterable<Type> types = const [GCreateDMVars, _$GCreateDMVars];
  @override
  final String wireName = 'GCreateDMVars';

  @override
  Iterable<Object?> serialize(Serializers serializers, GCreateDMVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'input',
      serializers.serialize(object.input,
          specifiedType: const FullType(_i2.GCreateDMInput)),
    ];

    return result;
  }

  @override
  GCreateDMVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GCreateDMVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'input':
          result.input.replace(serializers.deserialize(value,
                  specifiedType: const FullType(_i2.GCreateDMInput))!
              as _i2.GCreateDMInput);
          break;
      }
    }

    return result.build();
  }
}

class _$GEditMessageVarsSerializer
    implements StructuredSerializer<GEditMessageVars> {
  @override
  final Iterable<Type> types = const [GEditMessageVars, _$GEditMessageVars];
  @override
  final String wireName = 'GEditMessageVars';

  @override
  Iterable<Object?> serialize(Serializers serializers, GEditMessageVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'messageId',
      serializers.serialize(object.messageId,
          specifiedType: const FullType(String)),
      'body',
      serializers.serialize(object.body, specifiedType: const FullType(String)),
    ];

    return result;
  }

  @override
  GEditMessageVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GEditMessageVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'messageId':
          result.messageId = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'body':
          result.body = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
      }
    }

    return result.build();
  }
}

class _$GDeleteMessageVarsSerializer
    implements StructuredSerializer<GDeleteMessageVars> {
  @override
  final Iterable<Type> types = const [GDeleteMessageVars, _$GDeleteMessageVars];
  @override
  final String wireName = 'GDeleteMessageVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GDeleteMessageVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'messageId',
      serializers.serialize(object.messageId,
          specifiedType: const FullType(String)),
    ];

    return result;
  }

  @override
  GDeleteMessageVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GDeleteMessageVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'messageId':
          result.messageId = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
      }
    }

    return result.build();
  }
}

class _$GPromoteMessageVarsSerializer
    implements StructuredSerializer<GPromoteMessageVars> {
  @override
  final Iterable<Type> types = const [
    GPromoteMessageVars,
    _$GPromoteMessageVars
  ];
  @override
  final String wireName = 'GPromoteMessageVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GPromoteMessageVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'messageId',
      serializers.serialize(object.messageId,
          specifiedType: const FullType(String)),
    ];

    return result;
  }

  @override
  GPromoteMessageVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GPromoteMessageVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'messageId':
          result.messageId = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
      }
    }

    return result.build();
  }
}

class _$GMessageAddedVarsSerializer
    implements StructuredSerializer<GMessageAddedVars> {
  @override
  final Iterable<Type> types = const [GMessageAddedVars, _$GMessageAddedVars];
  @override
  final String wireName = 'GMessageAddedVars';

  @override
  Iterable<Object?> serialize(Serializers serializers, GMessageAddedVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'roomId',
      serializers.serialize(object.roomId,
          specifiedType: const FullType(String)),
    ];

    return result;
  }

  @override
  GMessageAddedVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GMessageAddedVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'roomId':
          result.roomId = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
      }
    }

    return result.build();
  }
}

class _$GRoomChangedVarsSerializer
    implements StructuredSerializer<GRoomChangedVars> {
  @override
  final Iterable<Type> types = const [GRoomChangedVars, _$GRoomChangedVars];
  @override
  final String wireName = 'GRoomChangedVars';

  @override
  Iterable<Object?> serialize(Serializers serializers, GRoomChangedVars object,
      {FullType specifiedType = FullType.unspecified}) {
    return <Object?>[];
  }

  @override
  GRoomChangedVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    return GRoomChangedVarsBuilder().build();
  }
}

class _$GMessageSummaryVarsSerializer
    implements StructuredSerializer<GMessageSummaryVars> {
  @override
  final Iterable<Type> types = const [
    GMessageSummaryVars,
    _$GMessageSummaryVars
  ];
  @override
  final String wireName = 'GMessageSummaryVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GMessageSummaryVars object,
      {FullType specifiedType = FullType.unspecified}) {
    return <Object?>[];
  }

  @override
  GMessageSummaryVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    return GMessageSummaryVarsBuilder().build();
  }
}

class _$GChatRoomSummaryVarsSerializer
    implements StructuredSerializer<GChatRoomSummaryVars> {
  @override
  final Iterable<Type> types = const [
    GChatRoomSummaryVars,
    _$GChatRoomSummaryVars
  ];
  @override
  final String wireName = 'GChatRoomSummaryVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GChatRoomSummaryVars object,
      {FullType specifiedType = FullType.unspecified}) {
    return <Object?>[];
  }

  @override
  GChatRoomSummaryVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    return GChatRoomSummaryVarsBuilder().build();
  }
}

class _$GChatRoomDetailVars extends GChatRoomDetailVars {
  @override
  final String id;

  factory _$GChatRoomDetailVars(
          [void Function(GChatRoomDetailVarsBuilder)? updates]) =>
      (GChatRoomDetailVarsBuilder()..update(updates))._build();

  _$GChatRoomDetailVars._({required this.id}) : super._();
  @override
  GChatRoomDetailVars rebuild(
          void Function(GChatRoomDetailVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GChatRoomDetailVarsBuilder toBuilder() =>
      GChatRoomDetailVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GChatRoomDetailVars && id == other.id;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GChatRoomDetailVars')..add('id', id))
        .toString();
  }
}

class GChatRoomDetailVarsBuilder
    implements Builder<GChatRoomDetailVars, GChatRoomDetailVarsBuilder> {
  _$GChatRoomDetailVars? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  GChatRoomDetailVarsBuilder();

  GChatRoomDetailVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GChatRoomDetailVars other) {
    _$v = other as _$GChatRoomDetailVars;
  }

  @override
  void update(void Function(GChatRoomDetailVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GChatRoomDetailVars build() => _build();

  _$GChatRoomDetailVars _build() {
    final _$result = _$v ??
        _$GChatRoomDetailVars._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'GChatRoomDetailVars', 'id'),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GMyChatRoomsVars extends GMyChatRoomsVars {
  @override
  final int? first;
  @override
  final _i2.GTime? before;

  factory _$GMyChatRoomsVars(
          [void Function(GMyChatRoomsVarsBuilder)? updates]) =>
      (GMyChatRoomsVarsBuilder()..update(updates))._build();

  _$GMyChatRoomsVars._({this.first, this.before}) : super._();
  @override
  GMyChatRoomsVars rebuild(void Function(GMyChatRoomsVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GMyChatRoomsVarsBuilder toBuilder() =>
      GMyChatRoomsVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GMyChatRoomsVars &&
        first == other.first &&
        before == other.before;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, first.hashCode);
    _$hash = $jc(_$hash, before.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GMyChatRoomsVars')
          ..add('first', first)
          ..add('before', before))
        .toString();
  }
}

class GMyChatRoomsVarsBuilder
    implements Builder<GMyChatRoomsVars, GMyChatRoomsVarsBuilder> {
  _$GMyChatRoomsVars? _$v;

  int? _first;
  int? get first => _$this._first;
  set first(int? first) => _$this._first = first;

  _i2.GTimeBuilder? _before;
  _i2.GTimeBuilder get before => _$this._before ??= _i2.GTimeBuilder();
  set before(_i2.GTimeBuilder? before) => _$this._before = before;

  GMyChatRoomsVarsBuilder();

  GMyChatRoomsVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _first = $v.first;
      _before = $v.before?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GMyChatRoomsVars other) {
    _$v = other as _$GMyChatRoomsVars;
  }

  @override
  void update(void Function(GMyChatRoomsVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GMyChatRoomsVars build() => _build();

  _$GMyChatRoomsVars _build() {
    _$GMyChatRoomsVars _$result;
    try {
      _$result = _$v ??
          _$GMyChatRoomsVars._(
            first: first,
            before: _before?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'before';
        _before?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GMyChatRoomsVars', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GSendMessageVars extends GSendMessageVars {
  @override
  final _i2.GSendMessageInput input;

  factory _$GSendMessageVars(
          [void Function(GSendMessageVarsBuilder)? updates]) =>
      (GSendMessageVarsBuilder()..update(updates))._build();

  _$GSendMessageVars._({required this.input}) : super._();
  @override
  GSendMessageVars rebuild(void Function(GSendMessageVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GSendMessageVarsBuilder toBuilder() =>
      GSendMessageVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GSendMessageVars && input == other.input;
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
    return (newBuiltValueToStringHelper(r'GSendMessageVars')
          ..add('input', input))
        .toString();
  }
}

class GSendMessageVarsBuilder
    implements Builder<GSendMessageVars, GSendMessageVarsBuilder> {
  _$GSendMessageVars? _$v;

  _i2.GSendMessageInputBuilder? _input;
  _i2.GSendMessageInputBuilder get input =>
      _$this._input ??= _i2.GSendMessageInputBuilder();
  set input(_i2.GSendMessageInputBuilder? input) => _$this._input = input;

  GSendMessageVarsBuilder();

  GSendMessageVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _input = $v.input.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GSendMessageVars other) {
    _$v = other as _$GSendMessageVars;
  }

  @override
  void update(void Function(GSendMessageVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GSendMessageVars build() => _build();

  _$GSendMessageVars _build() {
    _$GSendMessageVars _$result;
    try {
      _$result = _$v ??
          _$GSendMessageVars._(
            input: input.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'input';
        input.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GSendMessageVars', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GCreateChatRoomVars extends GCreateChatRoomVars {
  @override
  final _i2.GCreateChatRoomInput input;

  factory _$GCreateChatRoomVars(
          [void Function(GCreateChatRoomVarsBuilder)? updates]) =>
      (GCreateChatRoomVarsBuilder()..update(updates))._build();

  _$GCreateChatRoomVars._({required this.input}) : super._();
  @override
  GCreateChatRoomVars rebuild(
          void Function(GCreateChatRoomVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GCreateChatRoomVarsBuilder toBuilder() =>
      GCreateChatRoomVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GCreateChatRoomVars && input == other.input;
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
    return (newBuiltValueToStringHelper(r'GCreateChatRoomVars')
          ..add('input', input))
        .toString();
  }
}

class GCreateChatRoomVarsBuilder
    implements Builder<GCreateChatRoomVars, GCreateChatRoomVarsBuilder> {
  _$GCreateChatRoomVars? _$v;

  _i2.GCreateChatRoomInputBuilder? _input;
  _i2.GCreateChatRoomInputBuilder get input =>
      _$this._input ??= _i2.GCreateChatRoomInputBuilder();
  set input(_i2.GCreateChatRoomInputBuilder? input) => _$this._input = input;

  GCreateChatRoomVarsBuilder();

  GCreateChatRoomVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _input = $v.input.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GCreateChatRoomVars other) {
    _$v = other as _$GCreateChatRoomVars;
  }

  @override
  void update(void Function(GCreateChatRoomVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GCreateChatRoomVars build() => _build();

  _$GCreateChatRoomVars _build() {
    _$GCreateChatRoomVars _$result;
    try {
      _$result = _$v ??
          _$GCreateChatRoomVars._(
            input: input.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'input';
        input.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GCreateChatRoomVars', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GCreateDMVars extends GCreateDMVars {
  @override
  final _i2.GCreateDMInput input;

  factory _$GCreateDMVars([void Function(GCreateDMVarsBuilder)? updates]) =>
      (GCreateDMVarsBuilder()..update(updates))._build();

  _$GCreateDMVars._({required this.input}) : super._();
  @override
  GCreateDMVars rebuild(void Function(GCreateDMVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GCreateDMVarsBuilder toBuilder() => GCreateDMVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GCreateDMVars && input == other.input;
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
    return (newBuiltValueToStringHelper(r'GCreateDMVars')..add('input', input))
        .toString();
  }
}

class GCreateDMVarsBuilder
    implements Builder<GCreateDMVars, GCreateDMVarsBuilder> {
  _$GCreateDMVars? _$v;

  _i2.GCreateDMInputBuilder? _input;
  _i2.GCreateDMInputBuilder get input =>
      _$this._input ??= _i2.GCreateDMInputBuilder();
  set input(_i2.GCreateDMInputBuilder? input) => _$this._input = input;

  GCreateDMVarsBuilder();

  GCreateDMVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _input = $v.input.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GCreateDMVars other) {
    _$v = other as _$GCreateDMVars;
  }

  @override
  void update(void Function(GCreateDMVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GCreateDMVars build() => _build();

  _$GCreateDMVars _build() {
    _$GCreateDMVars _$result;
    try {
      _$result = _$v ??
          _$GCreateDMVars._(
            input: input.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'input';
        input.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GCreateDMVars', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GEditMessageVars extends GEditMessageVars {
  @override
  final String messageId;
  @override
  final String body;

  factory _$GEditMessageVars(
          [void Function(GEditMessageVarsBuilder)? updates]) =>
      (GEditMessageVarsBuilder()..update(updates))._build();

  _$GEditMessageVars._({required this.messageId, required this.body})
      : super._();
  @override
  GEditMessageVars rebuild(void Function(GEditMessageVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GEditMessageVarsBuilder toBuilder() =>
      GEditMessageVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GEditMessageVars &&
        messageId == other.messageId &&
        body == other.body;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, messageId.hashCode);
    _$hash = $jc(_$hash, body.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GEditMessageVars')
          ..add('messageId', messageId)
          ..add('body', body))
        .toString();
  }
}

class GEditMessageVarsBuilder
    implements Builder<GEditMessageVars, GEditMessageVarsBuilder> {
  _$GEditMessageVars? _$v;

  String? _messageId;
  String? get messageId => _$this._messageId;
  set messageId(String? messageId) => _$this._messageId = messageId;

  String? _body;
  String? get body => _$this._body;
  set body(String? body) => _$this._body = body;

  GEditMessageVarsBuilder();

  GEditMessageVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _messageId = $v.messageId;
      _body = $v.body;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GEditMessageVars other) {
    _$v = other as _$GEditMessageVars;
  }

  @override
  void update(void Function(GEditMessageVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GEditMessageVars build() => _build();

  _$GEditMessageVars _build() {
    final _$result = _$v ??
        _$GEditMessageVars._(
          messageId: BuiltValueNullFieldError.checkNotNull(
              messageId, r'GEditMessageVars', 'messageId'),
          body: BuiltValueNullFieldError.checkNotNull(
              body, r'GEditMessageVars', 'body'),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GDeleteMessageVars extends GDeleteMessageVars {
  @override
  final String messageId;

  factory _$GDeleteMessageVars(
          [void Function(GDeleteMessageVarsBuilder)? updates]) =>
      (GDeleteMessageVarsBuilder()..update(updates))._build();

  _$GDeleteMessageVars._({required this.messageId}) : super._();
  @override
  GDeleteMessageVars rebuild(
          void Function(GDeleteMessageVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GDeleteMessageVarsBuilder toBuilder() =>
      GDeleteMessageVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GDeleteMessageVars && messageId == other.messageId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, messageId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GDeleteMessageVars')
          ..add('messageId', messageId))
        .toString();
  }
}

class GDeleteMessageVarsBuilder
    implements Builder<GDeleteMessageVars, GDeleteMessageVarsBuilder> {
  _$GDeleteMessageVars? _$v;

  String? _messageId;
  String? get messageId => _$this._messageId;
  set messageId(String? messageId) => _$this._messageId = messageId;

  GDeleteMessageVarsBuilder();

  GDeleteMessageVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _messageId = $v.messageId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GDeleteMessageVars other) {
    _$v = other as _$GDeleteMessageVars;
  }

  @override
  void update(void Function(GDeleteMessageVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GDeleteMessageVars build() => _build();

  _$GDeleteMessageVars _build() {
    final _$result = _$v ??
        _$GDeleteMessageVars._(
          messageId: BuiltValueNullFieldError.checkNotNull(
              messageId, r'GDeleteMessageVars', 'messageId'),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GPromoteMessageVars extends GPromoteMessageVars {
  @override
  final String messageId;

  factory _$GPromoteMessageVars(
          [void Function(GPromoteMessageVarsBuilder)? updates]) =>
      (GPromoteMessageVarsBuilder()..update(updates))._build();

  _$GPromoteMessageVars._({required this.messageId}) : super._();
  @override
  GPromoteMessageVars rebuild(
          void Function(GPromoteMessageVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GPromoteMessageVarsBuilder toBuilder() =>
      GPromoteMessageVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GPromoteMessageVars && messageId == other.messageId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, messageId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GPromoteMessageVars')
          ..add('messageId', messageId))
        .toString();
  }
}

class GPromoteMessageVarsBuilder
    implements Builder<GPromoteMessageVars, GPromoteMessageVarsBuilder> {
  _$GPromoteMessageVars? _$v;

  String? _messageId;
  String? get messageId => _$this._messageId;
  set messageId(String? messageId) => _$this._messageId = messageId;

  GPromoteMessageVarsBuilder();

  GPromoteMessageVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _messageId = $v.messageId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GPromoteMessageVars other) {
    _$v = other as _$GPromoteMessageVars;
  }

  @override
  void update(void Function(GPromoteMessageVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GPromoteMessageVars build() => _build();

  _$GPromoteMessageVars _build() {
    final _$result = _$v ??
        _$GPromoteMessageVars._(
          messageId: BuiltValueNullFieldError.checkNotNull(
              messageId, r'GPromoteMessageVars', 'messageId'),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GMessageAddedVars extends GMessageAddedVars {
  @override
  final String roomId;

  factory _$GMessageAddedVars(
          [void Function(GMessageAddedVarsBuilder)? updates]) =>
      (GMessageAddedVarsBuilder()..update(updates))._build();

  _$GMessageAddedVars._({required this.roomId}) : super._();
  @override
  GMessageAddedVars rebuild(void Function(GMessageAddedVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GMessageAddedVarsBuilder toBuilder() =>
      GMessageAddedVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GMessageAddedVars && roomId == other.roomId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, roomId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GMessageAddedVars')
          ..add('roomId', roomId))
        .toString();
  }
}

class GMessageAddedVarsBuilder
    implements Builder<GMessageAddedVars, GMessageAddedVarsBuilder> {
  _$GMessageAddedVars? _$v;

  String? _roomId;
  String? get roomId => _$this._roomId;
  set roomId(String? roomId) => _$this._roomId = roomId;

  GMessageAddedVarsBuilder();

  GMessageAddedVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _roomId = $v.roomId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GMessageAddedVars other) {
    _$v = other as _$GMessageAddedVars;
  }

  @override
  void update(void Function(GMessageAddedVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GMessageAddedVars build() => _build();

  _$GMessageAddedVars _build() {
    final _$result = _$v ??
        _$GMessageAddedVars._(
          roomId: BuiltValueNullFieldError.checkNotNull(
              roomId, r'GMessageAddedVars', 'roomId'),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GRoomChangedVars extends GRoomChangedVars {
  factory _$GRoomChangedVars(
          [void Function(GRoomChangedVarsBuilder)? updates]) =>
      (GRoomChangedVarsBuilder()..update(updates))._build();

  _$GRoomChangedVars._() : super._();
  @override
  GRoomChangedVars rebuild(void Function(GRoomChangedVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GRoomChangedVarsBuilder toBuilder() =>
      GRoomChangedVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GRoomChangedVars;
  }

  @override
  int get hashCode {
    return 520245027;
  }

  @override
  String toString() {
    return newBuiltValueToStringHelper(r'GRoomChangedVars').toString();
  }
}

class GRoomChangedVarsBuilder
    implements Builder<GRoomChangedVars, GRoomChangedVarsBuilder> {
  _$GRoomChangedVars? _$v;

  GRoomChangedVarsBuilder();

  @override
  void replace(GRoomChangedVars other) {
    _$v = other as _$GRoomChangedVars;
  }

  @override
  void update(void Function(GRoomChangedVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GRoomChangedVars build() => _build();

  _$GRoomChangedVars _build() {
    final _$result = _$v ?? _$GRoomChangedVars._();
    replace(_$result);
    return _$result;
  }
}

class _$GMessageSummaryVars extends GMessageSummaryVars {
  factory _$GMessageSummaryVars(
          [void Function(GMessageSummaryVarsBuilder)? updates]) =>
      (GMessageSummaryVarsBuilder()..update(updates))._build();

  _$GMessageSummaryVars._() : super._();
  @override
  GMessageSummaryVars rebuild(
          void Function(GMessageSummaryVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GMessageSummaryVarsBuilder toBuilder() =>
      GMessageSummaryVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GMessageSummaryVars;
  }

  @override
  int get hashCode {
    return 589066355;
  }

  @override
  String toString() {
    return newBuiltValueToStringHelper(r'GMessageSummaryVars').toString();
  }
}

class GMessageSummaryVarsBuilder
    implements Builder<GMessageSummaryVars, GMessageSummaryVarsBuilder> {
  _$GMessageSummaryVars? _$v;

  GMessageSummaryVarsBuilder();

  @override
  void replace(GMessageSummaryVars other) {
    _$v = other as _$GMessageSummaryVars;
  }

  @override
  void update(void Function(GMessageSummaryVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GMessageSummaryVars build() => _build();

  _$GMessageSummaryVars _build() {
    final _$result = _$v ?? _$GMessageSummaryVars._();
    replace(_$result);
    return _$result;
  }
}

class _$GChatRoomSummaryVars extends GChatRoomSummaryVars {
  factory _$GChatRoomSummaryVars(
          [void Function(GChatRoomSummaryVarsBuilder)? updates]) =>
      (GChatRoomSummaryVarsBuilder()..update(updates))._build();

  _$GChatRoomSummaryVars._() : super._();
  @override
  GChatRoomSummaryVars rebuild(
          void Function(GChatRoomSummaryVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GChatRoomSummaryVarsBuilder toBuilder() =>
      GChatRoomSummaryVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GChatRoomSummaryVars;
  }

  @override
  int get hashCode {
    return 724060298;
  }

  @override
  String toString() {
    return newBuiltValueToStringHelper(r'GChatRoomSummaryVars').toString();
  }
}

class GChatRoomSummaryVarsBuilder
    implements Builder<GChatRoomSummaryVars, GChatRoomSummaryVarsBuilder> {
  _$GChatRoomSummaryVars? _$v;

  GChatRoomSummaryVarsBuilder();

  @override
  void replace(GChatRoomSummaryVars other) {
    _$v = other as _$GChatRoomSummaryVars;
  }

  @override
  void update(void Function(GChatRoomSummaryVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GChatRoomSummaryVars build() => _build();

  _$GChatRoomSummaryVars _build() {
    final _$result = _$v ?? _$GChatRoomSummaryVars._();
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
