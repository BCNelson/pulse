// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workspace.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GCreateWorkspaceVars> _$gCreateWorkspaceVarsSerializer =
    _$GCreateWorkspaceVarsSerializer();
Serializer<GUpdateWorkspaceVars> _$gUpdateWorkspaceVarsSerializer =
    _$GUpdateWorkspaceVarsSerializer();
Serializer<GAddWorkspaceMemberVars> _$gAddWorkspaceMemberVarsSerializer =
    _$GAddWorkspaceMemberVarsSerializer();
Serializer<GRemoveWorkspaceMemberVars> _$gRemoveWorkspaceMemberVarsSerializer =
    _$GRemoveWorkspaceMemberVarsSerializer();
Serializer<GWorkspaceMembersVars> _$gWorkspaceMembersVarsSerializer =
    _$GWorkspaceMembersVarsSerializer();

class _$GCreateWorkspaceVarsSerializer
    implements StructuredSerializer<GCreateWorkspaceVars> {
  @override
  final Iterable<Type> types = const [
    GCreateWorkspaceVars,
    _$GCreateWorkspaceVars
  ];
  @override
  final String wireName = 'GCreateWorkspaceVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GCreateWorkspaceVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'input',
      serializers.serialize(object.input,
          specifiedType: const FullType(_i1.GCreateWorkspaceInput)),
    ];

    return result;
  }

  @override
  GCreateWorkspaceVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GCreateWorkspaceVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'input':
          result.input.replace(serializers.deserialize(value,
                  specifiedType: const FullType(_i1.GCreateWorkspaceInput))!
              as _i1.GCreateWorkspaceInput);
          break;
      }
    }

    return result.build();
  }
}

class _$GUpdateWorkspaceVarsSerializer
    implements StructuredSerializer<GUpdateWorkspaceVars> {
  @override
  final Iterable<Type> types = const [
    GUpdateWorkspaceVars,
    _$GUpdateWorkspaceVars
  ];
  @override
  final String wireName = 'GUpdateWorkspaceVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GUpdateWorkspaceVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'input',
      serializers.serialize(object.input,
          specifiedType: const FullType(_i1.GUpdateWorkspaceInput)),
    ];

    return result;
  }

  @override
  GUpdateWorkspaceVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GUpdateWorkspaceVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'input':
          result.input.replace(serializers.deserialize(value,
                  specifiedType: const FullType(_i1.GUpdateWorkspaceInput))!
              as _i1.GUpdateWorkspaceInput);
          break;
      }
    }

    return result.build();
  }
}

class _$GAddWorkspaceMemberVarsSerializer
    implements StructuredSerializer<GAddWorkspaceMemberVars> {
  @override
  final Iterable<Type> types = const [
    GAddWorkspaceMemberVars,
    _$GAddWorkspaceMemberVars
  ];
  @override
  final String wireName = 'GAddWorkspaceMemberVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GAddWorkspaceMemberVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'input',
      serializers.serialize(object.input,
          specifiedType: const FullType(_i1.GWorkspaceMembershipInput)),
    ];

    return result;
  }

  @override
  GAddWorkspaceMemberVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GAddWorkspaceMemberVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'input':
          result.input.replace(serializers.deserialize(value,
                  specifiedType: const FullType(_i1.GWorkspaceMembershipInput))!
              as _i1.GWorkspaceMembershipInput);
          break;
      }
    }

    return result.build();
  }
}

class _$GRemoveWorkspaceMemberVarsSerializer
    implements StructuredSerializer<GRemoveWorkspaceMemberVars> {
  @override
  final Iterable<Type> types = const [
    GRemoveWorkspaceMemberVars,
    _$GRemoveWorkspaceMemberVars
  ];
  @override
  final String wireName = 'GRemoveWorkspaceMemberVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GRemoveWorkspaceMemberVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'input',
      serializers.serialize(object.input,
          specifiedType: const FullType(_i1.GWorkspaceMembershipInput)),
    ];

    return result;
  }

  @override
  GRemoveWorkspaceMemberVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GRemoveWorkspaceMemberVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'input':
          result.input.replace(serializers.deserialize(value,
                  specifiedType: const FullType(_i1.GWorkspaceMembershipInput))!
              as _i1.GWorkspaceMembershipInput);
          break;
      }
    }

    return result.build();
  }
}

class _$GWorkspaceMembersVarsSerializer
    implements StructuredSerializer<GWorkspaceMembersVars> {
  @override
  final Iterable<Type> types = const [
    GWorkspaceMembersVars,
    _$GWorkspaceMembersVars
  ];
  @override
  final String wireName = 'GWorkspaceMembersVars';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GWorkspaceMembersVars object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'id',
      serializers.serialize(object.id, specifiedType: const FullType(String)),
    ];

    return result;
  }

  @override
  GWorkspaceMembersVars deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GWorkspaceMembersVarsBuilder();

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

class _$GCreateWorkspaceVars extends GCreateWorkspaceVars {
  @override
  final _i1.GCreateWorkspaceInput input;

  factory _$GCreateWorkspaceVars(
          [void Function(GCreateWorkspaceVarsBuilder)? updates]) =>
      (GCreateWorkspaceVarsBuilder()..update(updates))._build();

  _$GCreateWorkspaceVars._({required this.input}) : super._();
  @override
  GCreateWorkspaceVars rebuild(
          void Function(GCreateWorkspaceVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GCreateWorkspaceVarsBuilder toBuilder() =>
      GCreateWorkspaceVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GCreateWorkspaceVars && input == other.input;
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
    return (newBuiltValueToStringHelper(r'GCreateWorkspaceVars')
          ..add('input', input))
        .toString();
  }
}

class GCreateWorkspaceVarsBuilder
    implements Builder<GCreateWorkspaceVars, GCreateWorkspaceVarsBuilder> {
  _$GCreateWorkspaceVars? _$v;

  _i1.GCreateWorkspaceInputBuilder? _input;
  _i1.GCreateWorkspaceInputBuilder get input =>
      _$this._input ??= _i1.GCreateWorkspaceInputBuilder();
  set input(_i1.GCreateWorkspaceInputBuilder? input) => _$this._input = input;

  GCreateWorkspaceVarsBuilder();

  GCreateWorkspaceVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _input = $v.input.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GCreateWorkspaceVars other) {
    _$v = other as _$GCreateWorkspaceVars;
  }

  @override
  void update(void Function(GCreateWorkspaceVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GCreateWorkspaceVars build() => _build();

  _$GCreateWorkspaceVars _build() {
    _$GCreateWorkspaceVars _$result;
    try {
      _$result = _$v ??
          _$GCreateWorkspaceVars._(
            input: input.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'input';
        input.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GCreateWorkspaceVars', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GUpdateWorkspaceVars extends GUpdateWorkspaceVars {
  @override
  final _i1.GUpdateWorkspaceInput input;

  factory _$GUpdateWorkspaceVars(
          [void Function(GUpdateWorkspaceVarsBuilder)? updates]) =>
      (GUpdateWorkspaceVarsBuilder()..update(updates))._build();

  _$GUpdateWorkspaceVars._({required this.input}) : super._();
  @override
  GUpdateWorkspaceVars rebuild(
          void Function(GUpdateWorkspaceVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GUpdateWorkspaceVarsBuilder toBuilder() =>
      GUpdateWorkspaceVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GUpdateWorkspaceVars && input == other.input;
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
    return (newBuiltValueToStringHelper(r'GUpdateWorkspaceVars')
          ..add('input', input))
        .toString();
  }
}

class GUpdateWorkspaceVarsBuilder
    implements Builder<GUpdateWorkspaceVars, GUpdateWorkspaceVarsBuilder> {
  _$GUpdateWorkspaceVars? _$v;

  _i1.GUpdateWorkspaceInputBuilder? _input;
  _i1.GUpdateWorkspaceInputBuilder get input =>
      _$this._input ??= _i1.GUpdateWorkspaceInputBuilder();
  set input(_i1.GUpdateWorkspaceInputBuilder? input) => _$this._input = input;

  GUpdateWorkspaceVarsBuilder();

  GUpdateWorkspaceVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _input = $v.input.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GUpdateWorkspaceVars other) {
    _$v = other as _$GUpdateWorkspaceVars;
  }

  @override
  void update(void Function(GUpdateWorkspaceVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GUpdateWorkspaceVars build() => _build();

  _$GUpdateWorkspaceVars _build() {
    _$GUpdateWorkspaceVars _$result;
    try {
      _$result = _$v ??
          _$GUpdateWorkspaceVars._(
            input: input.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'input';
        input.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GUpdateWorkspaceVars', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GAddWorkspaceMemberVars extends GAddWorkspaceMemberVars {
  @override
  final _i1.GWorkspaceMembershipInput input;

  factory _$GAddWorkspaceMemberVars(
          [void Function(GAddWorkspaceMemberVarsBuilder)? updates]) =>
      (GAddWorkspaceMemberVarsBuilder()..update(updates))._build();

  _$GAddWorkspaceMemberVars._({required this.input}) : super._();
  @override
  GAddWorkspaceMemberVars rebuild(
          void Function(GAddWorkspaceMemberVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GAddWorkspaceMemberVarsBuilder toBuilder() =>
      GAddWorkspaceMemberVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GAddWorkspaceMemberVars && input == other.input;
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
    return (newBuiltValueToStringHelper(r'GAddWorkspaceMemberVars')
          ..add('input', input))
        .toString();
  }
}

class GAddWorkspaceMemberVarsBuilder
    implements
        Builder<GAddWorkspaceMemberVars, GAddWorkspaceMemberVarsBuilder> {
  _$GAddWorkspaceMemberVars? _$v;

  _i1.GWorkspaceMembershipInputBuilder? _input;
  _i1.GWorkspaceMembershipInputBuilder get input =>
      _$this._input ??= _i1.GWorkspaceMembershipInputBuilder();
  set input(_i1.GWorkspaceMembershipInputBuilder? input) =>
      _$this._input = input;

  GAddWorkspaceMemberVarsBuilder();

  GAddWorkspaceMemberVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _input = $v.input.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GAddWorkspaceMemberVars other) {
    _$v = other as _$GAddWorkspaceMemberVars;
  }

  @override
  void update(void Function(GAddWorkspaceMemberVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GAddWorkspaceMemberVars build() => _build();

  _$GAddWorkspaceMemberVars _build() {
    _$GAddWorkspaceMemberVars _$result;
    try {
      _$result = _$v ??
          _$GAddWorkspaceMemberVars._(
            input: input.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'input';
        input.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GAddWorkspaceMemberVars', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GRemoveWorkspaceMemberVars extends GRemoveWorkspaceMemberVars {
  @override
  final _i1.GWorkspaceMembershipInput input;

  factory _$GRemoveWorkspaceMemberVars(
          [void Function(GRemoveWorkspaceMemberVarsBuilder)? updates]) =>
      (GRemoveWorkspaceMemberVarsBuilder()..update(updates))._build();

  _$GRemoveWorkspaceMemberVars._({required this.input}) : super._();
  @override
  GRemoveWorkspaceMemberVars rebuild(
          void Function(GRemoveWorkspaceMemberVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GRemoveWorkspaceMemberVarsBuilder toBuilder() =>
      GRemoveWorkspaceMemberVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GRemoveWorkspaceMemberVars && input == other.input;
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
    return (newBuiltValueToStringHelper(r'GRemoveWorkspaceMemberVars')
          ..add('input', input))
        .toString();
  }
}

class GRemoveWorkspaceMemberVarsBuilder
    implements
        Builder<GRemoveWorkspaceMemberVars, GRemoveWorkspaceMemberVarsBuilder> {
  _$GRemoveWorkspaceMemberVars? _$v;

  _i1.GWorkspaceMembershipInputBuilder? _input;
  _i1.GWorkspaceMembershipInputBuilder get input =>
      _$this._input ??= _i1.GWorkspaceMembershipInputBuilder();
  set input(_i1.GWorkspaceMembershipInputBuilder? input) =>
      _$this._input = input;

  GRemoveWorkspaceMemberVarsBuilder();

  GRemoveWorkspaceMemberVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _input = $v.input.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GRemoveWorkspaceMemberVars other) {
    _$v = other as _$GRemoveWorkspaceMemberVars;
  }

  @override
  void update(void Function(GRemoveWorkspaceMemberVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GRemoveWorkspaceMemberVars build() => _build();

  _$GRemoveWorkspaceMemberVars _build() {
    _$GRemoveWorkspaceMemberVars _$result;
    try {
      _$result = _$v ??
          _$GRemoveWorkspaceMemberVars._(
            input: input.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'input';
        input.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GRemoveWorkspaceMemberVars', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GWorkspaceMembersVars extends GWorkspaceMembersVars {
  @override
  final String id;

  factory _$GWorkspaceMembersVars(
          [void Function(GWorkspaceMembersVarsBuilder)? updates]) =>
      (GWorkspaceMembersVarsBuilder()..update(updates))._build();

  _$GWorkspaceMembersVars._({required this.id}) : super._();
  @override
  GWorkspaceMembersVars rebuild(
          void Function(GWorkspaceMembersVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GWorkspaceMembersVarsBuilder toBuilder() =>
      GWorkspaceMembersVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GWorkspaceMembersVars && id == other.id;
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
    return (newBuiltValueToStringHelper(r'GWorkspaceMembersVars')
          ..add('id', id))
        .toString();
  }
}

class GWorkspaceMembersVarsBuilder
    implements Builder<GWorkspaceMembersVars, GWorkspaceMembersVarsBuilder> {
  _$GWorkspaceMembersVars? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  GWorkspaceMembersVarsBuilder();

  GWorkspaceMembersVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GWorkspaceMembersVars other) {
    _$v = other as _$GWorkspaceMembersVars;
  }

  @override
  void update(void Function(GWorkspaceMembersVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GWorkspaceMembersVars build() => _build();

  _$GWorkspaceMembersVars _build() {
    final _$result = _$v ??
        _$GWorkspaceMembersVars._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'GWorkspaceMembersVars', 'id'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
