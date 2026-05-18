// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_preferences.req.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GMyNotificationPreferencesReq>
    _$gMyNotificationPreferencesReqSerializer =
    _$GMyNotificationPreferencesReqSerializer();
Serializer<GMyTagNotificationOverridesReq>
    _$gMyTagNotificationOverridesReqSerializer =
    _$GMyTagNotificationOverridesReqSerializer();
Serializer<GMyTagNotificationOverrideReq>
    _$gMyTagNotificationOverrideReqSerializer =
    _$GMyTagNotificationOverrideReqSerializer();
Serializer<GSetNotificationPreferencesReq>
    _$gSetNotificationPreferencesReqSerializer =
    _$GSetNotificationPreferencesReqSerializer();
Serializer<GSetTagNotificationOverrideReq>
    _$gSetTagNotificationOverrideReqSerializer =
    _$GSetTagNotificationOverrideReqSerializer();
Serializer<GClearTagNotificationOverrideReq>
    _$gClearTagNotificationOverrideReqSerializer =
    _$GClearTagNotificationOverrideReqSerializer();
Serializer<GSnoozeNotificationsReq> _$gSnoozeNotificationsReqSerializer =
    _$GSnoozeNotificationsReqSerializer();
Serializer<GCancelSnoozeReq> _$gCancelSnoozeReqSerializer =
    _$GCancelSnoozeReqSerializer();
Serializer<GChannelPrefsFieldsReq> _$gChannelPrefsFieldsReqSerializer =
    _$GChannelPrefsFieldsReqSerializer();
Serializer<GReasonChannelMatrixFieldsReq>
    _$gReasonChannelMatrixFieldsReqSerializer =
    _$GReasonChannelMatrixFieldsReqSerializer();
Serializer<GQuietHoursFieldsReq> _$gQuietHoursFieldsReqSerializer =
    _$GQuietHoursFieldsReqSerializer();
Serializer<GNotificationPreferencesFieldsReq>
    _$gNotificationPreferencesFieldsReqSerializer =
    _$GNotificationPreferencesFieldsReqSerializer();
Serializer<GTagNotificationOverrideFieldsReq>
    _$gTagNotificationOverrideFieldsReqSerializer =
    _$GTagNotificationOverrideFieldsReqSerializer();

class _$GMyNotificationPreferencesReqSerializer
    implements StructuredSerializer<GMyNotificationPreferencesReq> {
  @override
  final Iterable<Type> types = const [
    GMyNotificationPreferencesReq,
    _$GMyNotificationPreferencesReq
  ];
  @override
  final String wireName = 'GMyNotificationPreferencesReq';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GMyNotificationPreferencesReq object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'vars',
      serializers.serialize(object.vars,
          specifiedType: const FullType(_i3.GMyNotificationPreferencesVars)),
      'operation',
      serializers.serialize(object.operation,
          specifiedType: const FullType(_i4.Operation)),
      'executeOnListen',
      serializers.serialize(object.executeOnListen,
          specifiedType: const FullType(bool)),
    ];
    Object? value;
    value = object.requestId;
    if (value != null) {
      result
        ..add('requestId')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.optimisticResponse;
    if (value != null) {
      result
        ..add('optimisticResponse')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(_i2.GMyNotificationPreferencesData)));
    }
    value = object.updateCacheHandlerKey;
    if (value != null) {
      result
        ..add('updateCacheHandlerKey')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.updateCacheHandlerContext;
    if (value != null) {
      result
        ..add('updateCacheHandlerContext')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                Map, const [const FullType(String), const FullType(dynamic)])));
    }
    value = object.fetchPolicy;
    if (value != null) {
      result
        ..add('fetchPolicy')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(_i1.FetchPolicy)));
    }
    return result;
  }

  @override
  GMyNotificationPreferencesReq deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GMyNotificationPreferencesReqBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'vars':
          result.vars.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(_i3.GMyNotificationPreferencesVars))!
              as _i3.GMyNotificationPreferencesVars);
          break;
        case 'operation':
          result.operation = serializers.deserialize(value,
              specifiedType: const FullType(_i4.Operation))! as _i4.Operation;
          break;
        case 'requestId':
          result.requestId = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'optimisticResponse':
          result.optimisticResponse.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(_i2.GMyNotificationPreferencesData))!
              as _i2.GMyNotificationPreferencesData);
          break;
        case 'updateCacheHandlerKey':
          result.updateCacheHandlerKey = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'updateCacheHandlerContext':
          result.updateCacheHandlerContext = serializers.deserialize(value,
              specifiedType: const FullType(Map, const [
                const FullType(String),
                const FullType(dynamic)
              ])) as Map<String, dynamic>?;
          break;
        case 'fetchPolicy':
          result.fetchPolicy = serializers.deserialize(value,
                  specifiedType: const FullType(_i1.FetchPolicy))
              as _i1.FetchPolicy?;
          break;
        case 'executeOnListen':
          result.executeOnListen = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
      }
    }

    return result.build();
  }
}

class _$GMyTagNotificationOverridesReqSerializer
    implements StructuredSerializer<GMyTagNotificationOverridesReq> {
  @override
  final Iterable<Type> types = const [
    GMyTagNotificationOverridesReq,
    _$GMyTagNotificationOverridesReq
  ];
  @override
  final String wireName = 'GMyTagNotificationOverridesReq';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GMyTagNotificationOverridesReq object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'vars',
      serializers.serialize(object.vars,
          specifiedType: const FullType(_i3.GMyTagNotificationOverridesVars)),
      'operation',
      serializers.serialize(object.operation,
          specifiedType: const FullType(_i4.Operation)),
      'executeOnListen',
      serializers.serialize(object.executeOnListen,
          specifiedType: const FullType(bool)),
    ];
    Object? value;
    value = object.requestId;
    if (value != null) {
      result
        ..add('requestId')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.optimisticResponse;
    if (value != null) {
      result
        ..add('optimisticResponse')
        ..add(serializers.serialize(value,
            specifiedType:
                const FullType(_i2.GMyTagNotificationOverridesData)));
    }
    value = object.updateCacheHandlerKey;
    if (value != null) {
      result
        ..add('updateCacheHandlerKey')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.updateCacheHandlerContext;
    if (value != null) {
      result
        ..add('updateCacheHandlerContext')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                Map, const [const FullType(String), const FullType(dynamic)])));
    }
    value = object.fetchPolicy;
    if (value != null) {
      result
        ..add('fetchPolicy')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(_i1.FetchPolicy)));
    }
    return result;
  }

  @override
  GMyTagNotificationOverridesReq deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GMyTagNotificationOverridesReqBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'vars':
          result.vars.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(_i3.GMyTagNotificationOverridesVars))!
              as _i3.GMyTagNotificationOverridesVars);
          break;
        case 'operation':
          result.operation = serializers.deserialize(value,
              specifiedType: const FullType(_i4.Operation))! as _i4.Operation;
          break;
        case 'requestId':
          result.requestId = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'optimisticResponse':
          result.optimisticResponse.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(_i2.GMyTagNotificationOverridesData))!
              as _i2.GMyTagNotificationOverridesData);
          break;
        case 'updateCacheHandlerKey':
          result.updateCacheHandlerKey = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'updateCacheHandlerContext':
          result.updateCacheHandlerContext = serializers.deserialize(value,
              specifiedType: const FullType(Map, const [
                const FullType(String),
                const FullType(dynamic)
              ])) as Map<String, dynamic>?;
          break;
        case 'fetchPolicy':
          result.fetchPolicy = serializers.deserialize(value,
                  specifiedType: const FullType(_i1.FetchPolicy))
              as _i1.FetchPolicy?;
          break;
        case 'executeOnListen':
          result.executeOnListen = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
      }
    }

    return result.build();
  }
}

class _$GMyTagNotificationOverrideReqSerializer
    implements StructuredSerializer<GMyTagNotificationOverrideReq> {
  @override
  final Iterable<Type> types = const [
    GMyTagNotificationOverrideReq,
    _$GMyTagNotificationOverrideReq
  ];
  @override
  final String wireName = 'GMyTagNotificationOverrideReq';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GMyTagNotificationOverrideReq object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'vars',
      serializers.serialize(object.vars,
          specifiedType: const FullType(_i3.GMyTagNotificationOverrideVars)),
      'operation',
      serializers.serialize(object.operation,
          specifiedType: const FullType(_i4.Operation)),
      'executeOnListen',
      serializers.serialize(object.executeOnListen,
          specifiedType: const FullType(bool)),
    ];
    Object? value;
    value = object.requestId;
    if (value != null) {
      result
        ..add('requestId')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.optimisticResponse;
    if (value != null) {
      result
        ..add('optimisticResponse')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(_i2.GMyTagNotificationOverrideData)));
    }
    value = object.updateCacheHandlerKey;
    if (value != null) {
      result
        ..add('updateCacheHandlerKey')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.updateCacheHandlerContext;
    if (value != null) {
      result
        ..add('updateCacheHandlerContext')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                Map, const [const FullType(String), const FullType(dynamic)])));
    }
    value = object.fetchPolicy;
    if (value != null) {
      result
        ..add('fetchPolicy')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(_i1.FetchPolicy)));
    }
    return result;
  }

  @override
  GMyTagNotificationOverrideReq deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GMyTagNotificationOverrideReqBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'vars':
          result.vars.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(_i3.GMyTagNotificationOverrideVars))!
              as _i3.GMyTagNotificationOverrideVars);
          break;
        case 'operation':
          result.operation = serializers.deserialize(value,
              specifiedType: const FullType(_i4.Operation))! as _i4.Operation;
          break;
        case 'requestId':
          result.requestId = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'optimisticResponse':
          result.optimisticResponse.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(_i2.GMyTagNotificationOverrideData))!
              as _i2.GMyTagNotificationOverrideData);
          break;
        case 'updateCacheHandlerKey':
          result.updateCacheHandlerKey = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'updateCacheHandlerContext':
          result.updateCacheHandlerContext = serializers.deserialize(value,
              specifiedType: const FullType(Map, const [
                const FullType(String),
                const FullType(dynamic)
              ])) as Map<String, dynamic>?;
          break;
        case 'fetchPolicy':
          result.fetchPolicy = serializers.deserialize(value,
                  specifiedType: const FullType(_i1.FetchPolicy))
              as _i1.FetchPolicy?;
          break;
        case 'executeOnListen':
          result.executeOnListen = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
      }
    }

    return result.build();
  }
}

class _$GSetNotificationPreferencesReqSerializer
    implements StructuredSerializer<GSetNotificationPreferencesReq> {
  @override
  final Iterable<Type> types = const [
    GSetNotificationPreferencesReq,
    _$GSetNotificationPreferencesReq
  ];
  @override
  final String wireName = 'GSetNotificationPreferencesReq';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GSetNotificationPreferencesReq object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'vars',
      serializers.serialize(object.vars,
          specifiedType: const FullType(_i3.GSetNotificationPreferencesVars)),
      'operation',
      serializers.serialize(object.operation,
          specifiedType: const FullType(_i4.Operation)),
      'executeOnListen',
      serializers.serialize(object.executeOnListen,
          specifiedType: const FullType(bool)),
    ];
    Object? value;
    value = object.requestId;
    if (value != null) {
      result
        ..add('requestId')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.optimisticResponse;
    if (value != null) {
      result
        ..add('optimisticResponse')
        ..add(serializers.serialize(value,
            specifiedType:
                const FullType(_i2.GSetNotificationPreferencesData)));
    }
    value = object.updateCacheHandlerKey;
    if (value != null) {
      result
        ..add('updateCacheHandlerKey')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.updateCacheHandlerContext;
    if (value != null) {
      result
        ..add('updateCacheHandlerContext')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                Map, const [const FullType(String), const FullType(dynamic)])));
    }
    value = object.fetchPolicy;
    if (value != null) {
      result
        ..add('fetchPolicy')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(_i1.FetchPolicy)));
    }
    return result;
  }

  @override
  GSetNotificationPreferencesReq deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GSetNotificationPreferencesReqBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'vars':
          result.vars.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(_i3.GSetNotificationPreferencesVars))!
              as _i3.GSetNotificationPreferencesVars);
          break;
        case 'operation':
          result.operation = serializers.deserialize(value,
              specifiedType: const FullType(_i4.Operation))! as _i4.Operation;
          break;
        case 'requestId':
          result.requestId = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'optimisticResponse':
          result.optimisticResponse.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(_i2.GSetNotificationPreferencesData))!
              as _i2.GSetNotificationPreferencesData);
          break;
        case 'updateCacheHandlerKey':
          result.updateCacheHandlerKey = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'updateCacheHandlerContext':
          result.updateCacheHandlerContext = serializers.deserialize(value,
              specifiedType: const FullType(Map, const [
                const FullType(String),
                const FullType(dynamic)
              ])) as Map<String, dynamic>?;
          break;
        case 'fetchPolicy':
          result.fetchPolicy = serializers.deserialize(value,
                  specifiedType: const FullType(_i1.FetchPolicy))
              as _i1.FetchPolicy?;
          break;
        case 'executeOnListen':
          result.executeOnListen = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
      }
    }

    return result.build();
  }
}

class _$GSetTagNotificationOverrideReqSerializer
    implements StructuredSerializer<GSetTagNotificationOverrideReq> {
  @override
  final Iterable<Type> types = const [
    GSetTagNotificationOverrideReq,
    _$GSetTagNotificationOverrideReq
  ];
  @override
  final String wireName = 'GSetTagNotificationOverrideReq';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GSetTagNotificationOverrideReq object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'vars',
      serializers.serialize(object.vars,
          specifiedType: const FullType(_i3.GSetTagNotificationOverrideVars)),
      'operation',
      serializers.serialize(object.operation,
          specifiedType: const FullType(_i4.Operation)),
      'executeOnListen',
      serializers.serialize(object.executeOnListen,
          specifiedType: const FullType(bool)),
    ];
    Object? value;
    value = object.requestId;
    if (value != null) {
      result
        ..add('requestId')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.optimisticResponse;
    if (value != null) {
      result
        ..add('optimisticResponse')
        ..add(serializers.serialize(value,
            specifiedType:
                const FullType(_i2.GSetTagNotificationOverrideData)));
    }
    value = object.updateCacheHandlerKey;
    if (value != null) {
      result
        ..add('updateCacheHandlerKey')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.updateCacheHandlerContext;
    if (value != null) {
      result
        ..add('updateCacheHandlerContext')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                Map, const [const FullType(String), const FullType(dynamic)])));
    }
    value = object.fetchPolicy;
    if (value != null) {
      result
        ..add('fetchPolicy')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(_i1.FetchPolicy)));
    }
    return result;
  }

  @override
  GSetTagNotificationOverrideReq deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GSetTagNotificationOverrideReqBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'vars':
          result.vars.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(_i3.GSetTagNotificationOverrideVars))!
              as _i3.GSetTagNotificationOverrideVars);
          break;
        case 'operation':
          result.operation = serializers.deserialize(value,
              specifiedType: const FullType(_i4.Operation))! as _i4.Operation;
          break;
        case 'requestId':
          result.requestId = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'optimisticResponse':
          result.optimisticResponse.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(_i2.GSetTagNotificationOverrideData))!
              as _i2.GSetTagNotificationOverrideData);
          break;
        case 'updateCacheHandlerKey':
          result.updateCacheHandlerKey = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'updateCacheHandlerContext':
          result.updateCacheHandlerContext = serializers.deserialize(value,
              specifiedType: const FullType(Map, const [
                const FullType(String),
                const FullType(dynamic)
              ])) as Map<String, dynamic>?;
          break;
        case 'fetchPolicy':
          result.fetchPolicy = serializers.deserialize(value,
                  specifiedType: const FullType(_i1.FetchPolicy))
              as _i1.FetchPolicy?;
          break;
        case 'executeOnListen':
          result.executeOnListen = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
      }
    }

    return result.build();
  }
}

class _$GClearTagNotificationOverrideReqSerializer
    implements StructuredSerializer<GClearTagNotificationOverrideReq> {
  @override
  final Iterable<Type> types = const [
    GClearTagNotificationOverrideReq,
    _$GClearTagNotificationOverrideReq
  ];
  @override
  final String wireName = 'GClearTagNotificationOverrideReq';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GClearTagNotificationOverrideReq object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'vars',
      serializers.serialize(object.vars,
          specifiedType: const FullType(_i3.GClearTagNotificationOverrideVars)),
      'operation',
      serializers.serialize(object.operation,
          specifiedType: const FullType(_i4.Operation)),
      'executeOnListen',
      serializers.serialize(object.executeOnListen,
          specifiedType: const FullType(bool)),
    ];
    Object? value;
    value = object.requestId;
    if (value != null) {
      result
        ..add('requestId')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.optimisticResponse;
    if (value != null) {
      result
        ..add('optimisticResponse')
        ..add(serializers.serialize(value,
            specifiedType:
                const FullType(_i2.GClearTagNotificationOverrideData)));
    }
    value = object.updateCacheHandlerKey;
    if (value != null) {
      result
        ..add('updateCacheHandlerKey')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.updateCacheHandlerContext;
    if (value != null) {
      result
        ..add('updateCacheHandlerContext')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                Map, const [const FullType(String), const FullType(dynamic)])));
    }
    value = object.fetchPolicy;
    if (value != null) {
      result
        ..add('fetchPolicy')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(_i1.FetchPolicy)));
    }
    return result;
  }

  @override
  GClearTagNotificationOverrideReq deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GClearTagNotificationOverrideReqBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'vars':
          result.vars.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(_i3.GClearTagNotificationOverrideVars))!
              as _i3.GClearTagNotificationOverrideVars);
          break;
        case 'operation':
          result.operation = serializers.deserialize(value,
              specifiedType: const FullType(_i4.Operation))! as _i4.Operation;
          break;
        case 'requestId':
          result.requestId = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'optimisticResponse':
          result.optimisticResponse.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(_i2.GClearTagNotificationOverrideData))!
              as _i2.GClearTagNotificationOverrideData);
          break;
        case 'updateCacheHandlerKey':
          result.updateCacheHandlerKey = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'updateCacheHandlerContext':
          result.updateCacheHandlerContext = serializers.deserialize(value,
              specifiedType: const FullType(Map, const [
                const FullType(String),
                const FullType(dynamic)
              ])) as Map<String, dynamic>?;
          break;
        case 'fetchPolicy':
          result.fetchPolicy = serializers.deserialize(value,
                  specifiedType: const FullType(_i1.FetchPolicy))
              as _i1.FetchPolicy?;
          break;
        case 'executeOnListen':
          result.executeOnListen = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
      }
    }

    return result.build();
  }
}

class _$GSnoozeNotificationsReqSerializer
    implements StructuredSerializer<GSnoozeNotificationsReq> {
  @override
  final Iterable<Type> types = const [
    GSnoozeNotificationsReq,
    _$GSnoozeNotificationsReq
  ];
  @override
  final String wireName = 'GSnoozeNotificationsReq';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GSnoozeNotificationsReq object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'vars',
      serializers.serialize(object.vars,
          specifiedType: const FullType(_i3.GSnoozeNotificationsVars)),
      'operation',
      serializers.serialize(object.operation,
          specifiedType: const FullType(_i4.Operation)),
      'executeOnListen',
      serializers.serialize(object.executeOnListen,
          specifiedType: const FullType(bool)),
    ];
    Object? value;
    value = object.requestId;
    if (value != null) {
      result
        ..add('requestId')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.optimisticResponse;
    if (value != null) {
      result
        ..add('optimisticResponse')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(_i2.GSnoozeNotificationsData)));
    }
    value = object.updateCacheHandlerKey;
    if (value != null) {
      result
        ..add('updateCacheHandlerKey')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.updateCacheHandlerContext;
    if (value != null) {
      result
        ..add('updateCacheHandlerContext')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                Map, const [const FullType(String), const FullType(dynamic)])));
    }
    value = object.fetchPolicy;
    if (value != null) {
      result
        ..add('fetchPolicy')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(_i1.FetchPolicy)));
    }
    return result;
  }

  @override
  GSnoozeNotificationsReq deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GSnoozeNotificationsReqBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'vars':
          result.vars.replace(serializers.deserialize(value,
                  specifiedType: const FullType(_i3.GSnoozeNotificationsVars))!
              as _i3.GSnoozeNotificationsVars);
          break;
        case 'operation':
          result.operation = serializers.deserialize(value,
              specifiedType: const FullType(_i4.Operation))! as _i4.Operation;
          break;
        case 'requestId':
          result.requestId = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'optimisticResponse':
          result.optimisticResponse.replace(serializers.deserialize(value,
                  specifiedType: const FullType(_i2.GSnoozeNotificationsData))!
              as _i2.GSnoozeNotificationsData);
          break;
        case 'updateCacheHandlerKey':
          result.updateCacheHandlerKey = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'updateCacheHandlerContext':
          result.updateCacheHandlerContext = serializers.deserialize(value,
              specifiedType: const FullType(Map, const [
                const FullType(String),
                const FullType(dynamic)
              ])) as Map<String, dynamic>?;
          break;
        case 'fetchPolicy':
          result.fetchPolicy = serializers.deserialize(value,
                  specifiedType: const FullType(_i1.FetchPolicy))
              as _i1.FetchPolicy?;
          break;
        case 'executeOnListen':
          result.executeOnListen = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
      }
    }

    return result.build();
  }
}

class _$GCancelSnoozeReqSerializer
    implements StructuredSerializer<GCancelSnoozeReq> {
  @override
  final Iterable<Type> types = const [GCancelSnoozeReq, _$GCancelSnoozeReq];
  @override
  final String wireName = 'GCancelSnoozeReq';

  @override
  Iterable<Object?> serialize(Serializers serializers, GCancelSnoozeReq object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'vars',
      serializers.serialize(object.vars,
          specifiedType: const FullType(_i3.GCancelSnoozeVars)),
      'operation',
      serializers.serialize(object.operation,
          specifiedType: const FullType(_i4.Operation)),
      'executeOnListen',
      serializers.serialize(object.executeOnListen,
          specifiedType: const FullType(bool)),
    ];
    Object? value;
    value = object.requestId;
    if (value != null) {
      result
        ..add('requestId')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.optimisticResponse;
    if (value != null) {
      result
        ..add('optimisticResponse')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(_i2.GCancelSnoozeData)));
    }
    value = object.updateCacheHandlerKey;
    if (value != null) {
      result
        ..add('updateCacheHandlerKey')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.updateCacheHandlerContext;
    if (value != null) {
      result
        ..add('updateCacheHandlerContext')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                Map, const [const FullType(String), const FullType(dynamic)])));
    }
    value = object.fetchPolicy;
    if (value != null) {
      result
        ..add('fetchPolicy')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(_i1.FetchPolicy)));
    }
    return result;
  }

  @override
  GCancelSnoozeReq deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GCancelSnoozeReqBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'vars':
          result.vars.replace(serializers.deserialize(value,
                  specifiedType: const FullType(_i3.GCancelSnoozeVars))!
              as _i3.GCancelSnoozeVars);
          break;
        case 'operation':
          result.operation = serializers.deserialize(value,
              specifiedType: const FullType(_i4.Operation))! as _i4.Operation;
          break;
        case 'requestId':
          result.requestId = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'optimisticResponse':
          result.optimisticResponse.replace(serializers.deserialize(value,
                  specifiedType: const FullType(_i2.GCancelSnoozeData))!
              as _i2.GCancelSnoozeData);
          break;
        case 'updateCacheHandlerKey':
          result.updateCacheHandlerKey = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'updateCacheHandlerContext':
          result.updateCacheHandlerContext = serializers.deserialize(value,
              specifiedType: const FullType(Map, const [
                const FullType(String),
                const FullType(dynamic)
              ])) as Map<String, dynamic>?;
          break;
        case 'fetchPolicy':
          result.fetchPolicy = serializers.deserialize(value,
                  specifiedType: const FullType(_i1.FetchPolicy))
              as _i1.FetchPolicy?;
          break;
        case 'executeOnListen':
          result.executeOnListen = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
      }
    }

    return result.build();
  }
}

class _$GChannelPrefsFieldsReqSerializer
    implements StructuredSerializer<GChannelPrefsFieldsReq> {
  @override
  final Iterable<Type> types = const [
    GChannelPrefsFieldsReq,
    _$GChannelPrefsFieldsReq
  ];
  @override
  final String wireName = 'GChannelPrefsFieldsReq';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GChannelPrefsFieldsReq object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'vars',
      serializers.serialize(object.vars,
          specifiedType: const FullType(_i3.GChannelPrefsFieldsVars)),
      'document',
      serializers.serialize(object.document,
          specifiedType: const FullType(_i7.DocumentNode)),
      'idFields',
      serializers.serialize(object.idFields,
          specifiedType: const FullType(
              Map, const [const FullType(String), const FullType(dynamic)])),
    ];
    Object? value;
    value = object.fragmentName;
    if (value != null) {
      result
        ..add('fragmentName')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  GChannelPrefsFieldsReq deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GChannelPrefsFieldsReqBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'vars':
          result.vars.replace(serializers.deserialize(value,
                  specifiedType: const FullType(_i3.GChannelPrefsFieldsVars))!
              as _i3.GChannelPrefsFieldsVars);
          break;
        case 'document':
          result.document = serializers.deserialize(value,
                  specifiedType: const FullType(_i7.DocumentNode))!
              as _i7.DocumentNode;
          break;
        case 'fragmentName':
          result.fragmentName = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'idFields':
          result.idFields = serializers.deserialize(value,
              specifiedType: const FullType(Map, const [
                const FullType(String),
                const FullType(dynamic)
              ]))! as Map<String, dynamic>;
          break;
      }
    }

    return result.build();
  }
}

class _$GReasonChannelMatrixFieldsReqSerializer
    implements StructuredSerializer<GReasonChannelMatrixFieldsReq> {
  @override
  final Iterable<Type> types = const [
    GReasonChannelMatrixFieldsReq,
    _$GReasonChannelMatrixFieldsReq
  ];
  @override
  final String wireName = 'GReasonChannelMatrixFieldsReq';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GReasonChannelMatrixFieldsReq object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'vars',
      serializers.serialize(object.vars,
          specifiedType: const FullType(_i3.GReasonChannelMatrixFieldsVars)),
      'document',
      serializers.serialize(object.document,
          specifiedType: const FullType(_i7.DocumentNode)),
      'idFields',
      serializers.serialize(object.idFields,
          specifiedType: const FullType(
              Map, const [const FullType(String), const FullType(dynamic)])),
    ];
    Object? value;
    value = object.fragmentName;
    if (value != null) {
      result
        ..add('fragmentName')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  GReasonChannelMatrixFieldsReq deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GReasonChannelMatrixFieldsReqBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'vars':
          result.vars.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(_i3.GReasonChannelMatrixFieldsVars))!
              as _i3.GReasonChannelMatrixFieldsVars);
          break;
        case 'document':
          result.document = serializers.deserialize(value,
                  specifiedType: const FullType(_i7.DocumentNode))!
              as _i7.DocumentNode;
          break;
        case 'fragmentName':
          result.fragmentName = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'idFields':
          result.idFields = serializers.deserialize(value,
              specifiedType: const FullType(Map, const [
                const FullType(String),
                const FullType(dynamic)
              ]))! as Map<String, dynamic>;
          break;
      }
    }

    return result.build();
  }
}

class _$GQuietHoursFieldsReqSerializer
    implements StructuredSerializer<GQuietHoursFieldsReq> {
  @override
  final Iterable<Type> types = const [
    GQuietHoursFieldsReq,
    _$GQuietHoursFieldsReq
  ];
  @override
  final String wireName = 'GQuietHoursFieldsReq';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GQuietHoursFieldsReq object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'vars',
      serializers.serialize(object.vars,
          specifiedType: const FullType(_i3.GQuietHoursFieldsVars)),
      'document',
      serializers.serialize(object.document,
          specifiedType: const FullType(_i7.DocumentNode)),
      'idFields',
      serializers.serialize(object.idFields,
          specifiedType: const FullType(
              Map, const [const FullType(String), const FullType(dynamic)])),
    ];
    Object? value;
    value = object.fragmentName;
    if (value != null) {
      result
        ..add('fragmentName')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  GQuietHoursFieldsReq deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GQuietHoursFieldsReqBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'vars':
          result.vars.replace(serializers.deserialize(value,
                  specifiedType: const FullType(_i3.GQuietHoursFieldsVars))!
              as _i3.GQuietHoursFieldsVars);
          break;
        case 'document':
          result.document = serializers.deserialize(value,
                  specifiedType: const FullType(_i7.DocumentNode))!
              as _i7.DocumentNode;
          break;
        case 'fragmentName':
          result.fragmentName = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'idFields':
          result.idFields = serializers.deserialize(value,
              specifiedType: const FullType(Map, const [
                const FullType(String),
                const FullType(dynamic)
              ]))! as Map<String, dynamic>;
          break;
      }
    }

    return result.build();
  }
}

class _$GNotificationPreferencesFieldsReqSerializer
    implements StructuredSerializer<GNotificationPreferencesFieldsReq> {
  @override
  final Iterable<Type> types = const [
    GNotificationPreferencesFieldsReq,
    _$GNotificationPreferencesFieldsReq
  ];
  @override
  final String wireName = 'GNotificationPreferencesFieldsReq';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GNotificationPreferencesFieldsReq object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'vars',
      serializers.serialize(object.vars,
          specifiedType:
              const FullType(_i3.GNotificationPreferencesFieldsVars)),
      'document',
      serializers.serialize(object.document,
          specifiedType: const FullType(_i7.DocumentNode)),
      'idFields',
      serializers.serialize(object.idFields,
          specifiedType: const FullType(
              Map, const [const FullType(String), const FullType(dynamic)])),
    ];
    Object? value;
    value = object.fragmentName;
    if (value != null) {
      result
        ..add('fragmentName')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  GNotificationPreferencesFieldsReq deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GNotificationPreferencesFieldsReqBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'vars':
          result.vars.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(_i3.GNotificationPreferencesFieldsVars))!
              as _i3.GNotificationPreferencesFieldsVars);
          break;
        case 'document':
          result.document = serializers.deserialize(value,
                  specifiedType: const FullType(_i7.DocumentNode))!
              as _i7.DocumentNode;
          break;
        case 'fragmentName':
          result.fragmentName = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'idFields':
          result.idFields = serializers.deserialize(value,
              specifiedType: const FullType(Map, const [
                const FullType(String),
                const FullType(dynamic)
              ]))! as Map<String, dynamic>;
          break;
      }
    }

    return result.build();
  }
}

class _$GTagNotificationOverrideFieldsReqSerializer
    implements StructuredSerializer<GTagNotificationOverrideFieldsReq> {
  @override
  final Iterable<Type> types = const [
    GTagNotificationOverrideFieldsReq,
    _$GTagNotificationOverrideFieldsReq
  ];
  @override
  final String wireName = 'GTagNotificationOverrideFieldsReq';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GTagNotificationOverrideFieldsReq object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'vars',
      serializers.serialize(object.vars,
          specifiedType:
              const FullType(_i3.GTagNotificationOverrideFieldsVars)),
      'document',
      serializers.serialize(object.document,
          specifiedType: const FullType(_i7.DocumentNode)),
      'idFields',
      serializers.serialize(object.idFields,
          specifiedType: const FullType(
              Map, const [const FullType(String), const FullType(dynamic)])),
    ];
    Object? value;
    value = object.fragmentName;
    if (value != null) {
      result
        ..add('fragmentName')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  GTagNotificationOverrideFieldsReq deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GTagNotificationOverrideFieldsReqBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'vars':
          result.vars.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(_i3.GTagNotificationOverrideFieldsVars))!
              as _i3.GTagNotificationOverrideFieldsVars);
          break;
        case 'document':
          result.document = serializers.deserialize(value,
                  specifiedType: const FullType(_i7.DocumentNode))!
              as _i7.DocumentNode;
          break;
        case 'fragmentName':
          result.fragmentName = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'idFields':
          result.idFields = serializers.deserialize(value,
              specifiedType: const FullType(Map, const [
                const FullType(String),
                const FullType(dynamic)
              ]))! as Map<String, dynamic>;
          break;
      }
    }

    return result.build();
  }
}

class _$GMyNotificationPreferencesReq extends GMyNotificationPreferencesReq {
  @override
  final _i3.GMyNotificationPreferencesVars vars;
  @override
  final _i4.Operation operation;
  @override
  final String? requestId;
  @override
  final _i2.GMyNotificationPreferencesData? Function(
      _i2.GMyNotificationPreferencesData?,
      _i2.GMyNotificationPreferencesData?)? updateResult;
  @override
  final _i2.GMyNotificationPreferencesData? optimisticResponse;
  @override
  final String? updateCacheHandlerKey;
  @override
  final Map<String, dynamic>? updateCacheHandlerContext;
  @override
  final _i1.FetchPolicy? fetchPolicy;
  @override
  final bool executeOnListen;
  @override
  final _i4.Context? context;

  factory _$GMyNotificationPreferencesReq(
          [void Function(GMyNotificationPreferencesReqBuilder)? updates]) =>
      (GMyNotificationPreferencesReqBuilder()..update(updates))._build();

  _$GMyNotificationPreferencesReq._(
      {required this.vars,
      required this.operation,
      this.requestId,
      this.updateResult,
      this.optimisticResponse,
      this.updateCacheHandlerKey,
      this.updateCacheHandlerContext,
      this.fetchPolicy,
      required this.executeOnListen,
      this.context})
      : super._();
  @override
  GMyNotificationPreferencesReq rebuild(
          void Function(GMyNotificationPreferencesReqBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GMyNotificationPreferencesReqBuilder toBuilder() =>
      GMyNotificationPreferencesReqBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GMyNotificationPreferencesReq &&
        vars == other.vars &&
        operation == other.operation &&
        requestId == other.requestId &&
        updateResult == other.updateResult &&
        optimisticResponse == other.optimisticResponse &&
        updateCacheHandlerKey == other.updateCacheHandlerKey &&
        updateCacheHandlerContext == other.updateCacheHandlerContext &&
        fetchPolicy == other.fetchPolicy &&
        executeOnListen == other.executeOnListen &&
        context == other.context;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, vars.hashCode);
    _$hash = $jc(_$hash, operation.hashCode);
    _$hash = $jc(_$hash, requestId.hashCode);
    _$hash = $jc(_$hash, updateResult.hashCode);
    _$hash = $jc(_$hash, optimisticResponse.hashCode);
    _$hash = $jc(_$hash, updateCacheHandlerKey.hashCode);
    _$hash = $jc(_$hash, updateCacheHandlerContext.hashCode);
    _$hash = $jc(_$hash, fetchPolicy.hashCode);
    _$hash = $jc(_$hash, executeOnListen.hashCode);
    _$hash = $jc(_$hash, context.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GMyNotificationPreferencesReq')
          ..add('vars', vars)
          ..add('operation', operation)
          ..add('requestId', requestId)
          ..add('updateResult', updateResult)
          ..add('optimisticResponse', optimisticResponse)
          ..add('updateCacheHandlerKey', updateCacheHandlerKey)
          ..add('updateCacheHandlerContext', updateCacheHandlerContext)
          ..add('fetchPolicy', fetchPolicy)
          ..add('executeOnListen', executeOnListen)
          ..add('context', context))
        .toString();
  }
}

class GMyNotificationPreferencesReqBuilder
    implements
        Builder<GMyNotificationPreferencesReq,
            GMyNotificationPreferencesReqBuilder> {
  _$GMyNotificationPreferencesReq? _$v;

  _i3.GMyNotificationPreferencesVarsBuilder? _vars;
  _i3.GMyNotificationPreferencesVarsBuilder get vars =>
      _$this._vars ??= _i3.GMyNotificationPreferencesVarsBuilder();
  set vars(_i3.GMyNotificationPreferencesVarsBuilder? vars) =>
      _$this._vars = vars;

  _i4.Operation? _operation;
  _i4.Operation? get operation => _$this._operation;
  set operation(_i4.Operation? operation) => _$this._operation = operation;

  String? _requestId;
  String? get requestId => _$this._requestId;
  set requestId(String? requestId) => _$this._requestId = requestId;

  _i2.GMyNotificationPreferencesData? Function(
      _i2.GMyNotificationPreferencesData?,
      _i2.GMyNotificationPreferencesData?)? _updateResult;
  _i2.GMyNotificationPreferencesData? Function(
          _i2.GMyNotificationPreferencesData?,
          _i2.GMyNotificationPreferencesData?)?
      get updateResult => _$this._updateResult;
  set updateResult(
          _i2.GMyNotificationPreferencesData? Function(
                  _i2.GMyNotificationPreferencesData?,
                  _i2.GMyNotificationPreferencesData?)?
              updateResult) =>
      _$this._updateResult = updateResult;

  _i2.GMyNotificationPreferencesDataBuilder? _optimisticResponse;
  _i2.GMyNotificationPreferencesDataBuilder get optimisticResponse =>
      _$this._optimisticResponse ??=
          _i2.GMyNotificationPreferencesDataBuilder();
  set optimisticResponse(
          _i2.GMyNotificationPreferencesDataBuilder? optimisticResponse) =>
      _$this._optimisticResponse = optimisticResponse;

  String? _updateCacheHandlerKey;
  String? get updateCacheHandlerKey => _$this._updateCacheHandlerKey;
  set updateCacheHandlerKey(String? updateCacheHandlerKey) =>
      _$this._updateCacheHandlerKey = updateCacheHandlerKey;

  Map<String, dynamic>? _updateCacheHandlerContext;
  Map<String, dynamic>? get updateCacheHandlerContext =>
      _$this._updateCacheHandlerContext;
  set updateCacheHandlerContext(
          Map<String, dynamic>? updateCacheHandlerContext) =>
      _$this._updateCacheHandlerContext = updateCacheHandlerContext;

  _i1.FetchPolicy? _fetchPolicy;
  _i1.FetchPolicy? get fetchPolicy => _$this._fetchPolicy;
  set fetchPolicy(_i1.FetchPolicy? fetchPolicy) =>
      _$this._fetchPolicy = fetchPolicy;

  bool? _executeOnListen;
  bool? get executeOnListen => _$this._executeOnListen;
  set executeOnListen(bool? executeOnListen) =>
      _$this._executeOnListen = executeOnListen;

  _i4.Context? _context;
  _i4.Context? get context => _$this._context;
  set context(_i4.Context? context) => _$this._context = context;

  GMyNotificationPreferencesReqBuilder() {
    GMyNotificationPreferencesReq._initializeBuilder(this);
  }

  GMyNotificationPreferencesReqBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _vars = $v.vars.toBuilder();
      _operation = $v.operation;
      _requestId = $v.requestId;
      _updateResult = $v.updateResult;
      _optimisticResponse = $v.optimisticResponse?.toBuilder();
      _updateCacheHandlerKey = $v.updateCacheHandlerKey;
      _updateCacheHandlerContext = $v.updateCacheHandlerContext;
      _fetchPolicy = $v.fetchPolicy;
      _executeOnListen = $v.executeOnListen;
      _context = $v.context;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GMyNotificationPreferencesReq other) {
    _$v = other as _$GMyNotificationPreferencesReq;
  }

  @override
  void update(void Function(GMyNotificationPreferencesReqBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GMyNotificationPreferencesReq build() => _build();

  _$GMyNotificationPreferencesReq _build() {
    _$GMyNotificationPreferencesReq _$result;
    try {
      _$result = _$v ??
          _$GMyNotificationPreferencesReq._(
            vars: vars.build(),
            operation: BuiltValueNullFieldError.checkNotNull(
                operation, r'GMyNotificationPreferencesReq', 'operation'),
            requestId: requestId,
            updateResult: updateResult,
            optimisticResponse: _optimisticResponse?.build(),
            updateCacheHandlerKey: updateCacheHandlerKey,
            updateCacheHandlerContext: updateCacheHandlerContext,
            fetchPolicy: fetchPolicy,
            executeOnListen: BuiltValueNullFieldError.checkNotNull(
                executeOnListen,
                r'GMyNotificationPreferencesReq',
                'executeOnListen'),
            context: context,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'vars';
        vars.build();

        _$failedField = 'optimisticResponse';
        _optimisticResponse?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GMyNotificationPreferencesReq', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GMyTagNotificationOverridesReq extends GMyTagNotificationOverridesReq {
  @override
  final _i3.GMyTagNotificationOverridesVars vars;
  @override
  final _i4.Operation operation;
  @override
  final String? requestId;
  @override
  final _i2.GMyTagNotificationOverridesData? Function(
      _i2.GMyTagNotificationOverridesData?,
      _i2.GMyTagNotificationOverridesData?)? updateResult;
  @override
  final _i2.GMyTagNotificationOverridesData? optimisticResponse;
  @override
  final String? updateCacheHandlerKey;
  @override
  final Map<String, dynamic>? updateCacheHandlerContext;
  @override
  final _i1.FetchPolicy? fetchPolicy;
  @override
  final bool executeOnListen;
  @override
  final _i4.Context? context;

  factory _$GMyTagNotificationOverridesReq(
          [void Function(GMyTagNotificationOverridesReqBuilder)? updates]) =>
      (GMyTagNotificationOverridesReqBuilder()..update(updates))._build();

  _$GMyTagNotificationOverridesReq._(
      {required this.vars,
      required this.operation,
      this.requestId,
      this.updateResult,
      this.optimisticResponse,
      this.updateCacheHandlerKey,
      this.updateCacheHandlerContext,
      this.fetchPolicy,
      required this.executeOnListen,
      this.context})
      : super._();
  @override
  GMyTagNotificationOverridesReq rebuild(
          void Function(GMyTagNotificationOverridesReqBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GMyTagNotificationOverridesReqBuilder toBuilder() =>
      GMyTagNotificationOverridesReqBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GMyTagNotificationOverridesReq &&
        vars == other.vars &&
        operation == other.operation &&
        requestId == other.requestId &&
        updateResult == other.updateResult &&
        optimisticResponse == other.optimisticResponse &&
        updateCacheHandlerKey == other.updateCacheHandlerKey &&
        updateCacheHandlerContext == other.updateCacheHandlerContext &&
        fetchPolicy == other.fetchPolicy &&
        executeOnListen == other.executeOnListen &&
        context == other.context;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, vars.hashCode);
    _$hash = $jc(_$hash, operation.hashCode);
    _$hash = $jc(_$hash, requestId.hashCode);
    _$hash = $jc(_$hash, updateResult.hashCode);
    _$hash = $jc(_$hash, optimisticResponse.hashCode);
    _$hash = $jc(_$hash, updateCacheHandlerKey.hashCode);
    _$hash = $jc(_$hash, updateCacheHandlerContext.hashCode);
    _$hash = $jc(_$hash, fetchPolicy.hashCode);
    _$hash = $jc(_$hash, executeOnListen.hashCode);
    _$hash = $jc(_$hash, context.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GMyTagNotificationOverridesReq')
          ..add('vars', vars)
          ..add('operation', operation)
          ..add('requestId', requestId)
          ..add('updateResult', updateResult)
          ..add('optimisticResponse', optimisticResponse)
          ..add('updateCacheHandlerKey', updateCacheHandlerKey)
          ..add('updateCacheHandlerContext', updateCacheHandlerContext)
          ..add('fetchPolicy', fetchPolicy)
          ..add('executeOnListen', executeOnListen)
          ..add('context', context))
        .toString();
  }
}

class GMyTagNotificationOverridesReqBuilder
    implements
        Builder<GMyTagNotificationOverridesReq,
            GMyTagNotificationOverridesReqBuilder> {
  _$GMyTagNotificationOverridesReq? _$v;

  _i3.GMyTagNotificationOverridesVarsBuilder? _vars;
  _i3.GMyTagNotificationOverridesVarsBuilder get vars =>
      _$this._vars ??= _i3.GMyTagNotificationOverridesVarsBuilder();
  set vars(_i3.GMyTagNotificationOverridesVarsBuilder? vars) =>
      _$this._vars = vars;

  _i4.Operation? _operation;
  _i4.Operation? get operation => _$this._operation;
  set operation(_i4.Operation? operation) => _$this._operation = operation;

  String? _requestId;
  String? get requestId => _$this._requestId;
  set requestId(String? requestId) => _$this._requestId = requestId;

  _i2.GMyTagNotificationOverridesData? Function(
      _i2.GMyTagNotificationOverridesData?,
      _i2.GMyTagNotificationOverridesData?)? _updateResult;
  _i2.GMyTagNotificationOverridesData? Function(
          _i2.GMyTagNotificationOverridesData?,
          _i2.GMyTagNotificationOverridesData?)?
      get updateResult => _$this._updateResult;
  set updateResult(
          _i2.GMyTagNotificationOverridesData? Function(
                  _i2.GMyTagNotificationOverridesData?,
                  _i2.GMyTagNotificationOverridesData?)?
              updateResult) =>
      _$this._updateResult = updateResult;

  _i2.GMyTagNotificationOverridesDataBuilder? _optimisticResponse;
  _i2.GMyTagNotificationOverridesDataBuilder get optimisticResponse =>
      _$this._optimisticResponse ??=
          _i2.GMyTagNotificationOverridesDataBuilder();
  set optimisticResponse(
          _i2.GMyTagNotificationOverridesDataBuilder? optimisticResponse) =>
      _$this._optimisticResponse = optimisticResponse;

  String? _updateCacheHandlerKey;
  String? get updateCacheHandlerKey => _$this._updateCacheHandlerKey;
  set updateCacheHandlerKey(String? updateCacheHandlerKey) =>
      _$this._updateCacheHandlerKey = updateCacheHandlerKey;

  Map<String, dynamic>? _updateCacheHandlerContext;
  Map<String, dynamic>? get updateCacheHandlerContext =>
      _$this._updateCacheHandlerContext;
  set updateCacheHandlerContext(
          Map<String, dynamic>? updateCacheHandlerContext) =>
      _$this._updateCacheHandlerContext = updateCacheHandlerContext;

  _i1.FetchPolicy? _fetchPolicy;
  _i1.FetchPolicy? get fetchPolicy => _$this._fetchPolicy;
  set fetchPolicy(_i1.FetchPolicy? fetchPolicy) =>
      _$this._fetchPolicy = fetchPolicy;

  bool? _executeOnListen;
  bool? get executeOnListen => _$this._executeOnListen;
  set executeOnListen(bool? executeOnListen) =>
      _$this._executeOnListen = executeOnListen;

  _i4.Context? _context;
  _i4.Context? get context => _$this._context;
  set context(_i4.Context? context) => _$this._context = context;

  GMyTagNotificationOverridesReqBuilder() {
    GMyTagNotificationOverridesReq._initializeBuilder(this);
  }

  GMyTagNotificationOverridesReqBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _vars = $v.vars.toBuilder();
      _operation = $v.operation;
      _requestId = $v.requestId;
      _updateResult = $v.updateResult;
      _optimisticResponse = $v.optimisticResponse?.toBuilder();
      _updateCacheHandlerKey = $v.updateCacheHandlerKey;
      _updateCacheHandlerContext = $v.updateCacheHandlerContext;
      _fetchPolicy = $v.fetchPolicy;
      _executeOnListen = $v.executeOnListen;
      _context = $v.context;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GMyTagNotificationOverridesReq other) {
    _$v = other as _$GMyTagNotificationOverridesReq;
  }

  @override
  void update(void Function(GMyTagNotificationOverridesReqBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GMyTagNotificationOverridesReq build() => _build();

  _$GMyTagNotificationOverridesReq _build() {
    _$GMyTagNotificationOverridesReq _$result;
    try {
      _$result = _$v ??
          _$GMyTagNotificationOverridesReq._(
            vars: vars.build(),
            operation: BuiltValueNullFieldError.checkNotNull(
                operation, r'GMyTagNotificationOverridesReq', 'operation'),
            requestId: requestId,
            updateResult: updateResult,
            optimisticResponse: _optimisticResponse?.build(),
            updateCacheHandlerKey: updateCacheHandlerKey,
            updateCacheHandlerContext: updateCacheHandlerContext,
            fetchPolicy: fetchPolicy,
            executeOnListen: BuiltValueNullFieldError.checkNotNull(
                executeOnListen,
                r'GMyTagNotificationOverridesReq',
                'executeOnListen'),
            context: context,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'vars';
        vars.build();

        _$failedField = 'optimisticResponse';
        _optimisticResponse?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GMyTagNotificationOverridesReq', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GMyTagNotificationOverrideReq extends GMyTagNotificationOverrideReq {
  @override
  final _i3.GMyTagNotificationOverrideVars vars;
  @override
  final _i4.Operation operation;
  @override
  final String? requestId;
  @override
  final _i2.GMyTagNotificationOverrideData? Function(
      _i2.GMyTagNotificationOverrideData?,
      _i2.GMyTagNotificationOverrideData?)? updateResult;
  @override
  final _i2.GMyTagNotificationOverrideData? optimisticResponse;
  @override
  final String? updateCacheHandlerKey;
  @override
  final Map<String, dynamic>? updateCacheHandlerContext;
  @override
  final _i1.FetchPolicy? fetchPolicy;
  @override
  final bool executeOnListen;
  @override
  final _i4.Context? context;

  factory _$GMyTagNotificationOverrideReq(
          [void Function(GMyTagNotificationOverrideReqBuilder)? updates]) =>
      (GMyTagNotificationOverrideReqBuilder()..update(updates))._build();

  _$GMyTagNotificationOverrideReq._(
      {required this.vars,
      required this.operation,
      this.requestId,
      this.updateResult,
      this.optimisticResponse,
      this.updateCacheHandlerKey,
      this.updateCacheHandlerContext,
      this.fetchPolicy,
      required this.executeOnListen,
      this.context})
      : super._();
  @override
  GMyTagNotificationOverrideReq rebuild(
          void Function(GMyTagNotificationOverrideReqBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GMyTagNotificationOverrideReqBuilder toBuilder() =>
      GMyTagNotificationOverrideReqBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GMyTagNotificationOverrideReq &&
        vars == other.vars &&
        operation == other.operation &&
        requestId == other.requestId &&
        updateResult == other.updateResult &&
        optimisticResponse == other.optimisticResponse &&
        updateCacheHandlerKey == other.updateCacheHandlerKey &&
        updateCacheHandlerContext == other.updateCacheHandlerContext &&
        fetchPolicy == other.fetchPolicy &&
        executeOnListen == other.executeOnListen &&
        context == other.context;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, vars.hashCode);
    _$hash = $jc(_$hash, operation.hashCode);
    _$hash = $jc(_$hash, requestId.hashCode);
    _$hash = $jc(_$hash, updateResult.hashCode);
    _$hash = $jc(_$hash, optimisticResponse.hashCode);
    _$hash = $jc(_$hash, updateCacheHandlerKey.hashCode);
    _$hash = $jc(_$hash, updateCacheHandlerContext.hashCode);
    _$hash = $jc(_$hash, fetchPolicy.hashCode);
    _$hash = $jc(_$hash, executeOnListen.hashCode);
    _$hash = $jc(_$hash, context.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GMyTagNotificationOverrideReq')
          ..add('vars', vars)
          ..add('operation', operation)
          ..add('requestId', requestId)
          ..add('updateResult', updateResult)
          ..add('optimisticResponse', optimisticResponse)
          ..add('updateCacheHandlerKey', updateCacheHandlerKey)
          ..add('updateCacheHandlerContext', updateCacheHandlerContext)
          ..add('fetchPolicy', fetchPolicy)
          ..add('executeOnListen', executeOnListen)
          ..add('context', context))
        .toString();
  }
}

class GMyTagNotificationOverrideReqBuilder
    implements
        Builder<GMyTagNotificationOverrideReq,
            GMyTagNotificationOverrideReqBuilder> {
  _$GMyTagNotificationOverrideReq? _$v;

  _i3.GMyTagNotificationOverrideVarsBuilder? _vars;
  _i3.GMyTagNotificationOverrideVarsBuilder get vars =>
      _$this._vars ??= _i3.GMyTagNotificationOverrideVarsBuilder();
  set vars(_i3.GMyTagNotificationOverrideVarsBuilder? vars) =>
      _$this._vars = vars;

  _i4.Operation? _operation;
  _i4.Operation? get operation => _$this._operation;
  set operation(_i4.Operation? operation) => _$this._operation = operation;

  String? _requestId;
  String? get requestId => _$this._requestId;
  set requestId(String? requestId) => _$this._requestId = requestId;

  _i2.GMyTagNotificationOverrideData? Function(
      _i2.GMyTagNotificationOverrideData?,
      _i2.GMyTagNotificationOverrideData?)? _updateResult;
  _i2.GMyTagNotificationOverrideData? Function(
          _i2.GMyTagNotificationOverrideData?,
          _i2.GMyTagNotificationOverrideData?)?
      get updateResult => _$this._updateResult;
  set updateResult(
          _i2.GMyTagNotificationOverrideData? Function(
                  _i2.GMyTagNotificationOverrideData?,
                  _i2.GMyTagNotificationOverrideData?)?
              updateResult) =>
      _$this._updateResult = updateResult;

  _i2.GMyTagNotificationOverrideDataBuilder? _optimisticResponse;
  _i2.GMyTagNotificationOverrideDataBuilder get optimisticResponse =>
      _$this._optimisticResponse ??=
          _i2.GMyTagNotificationOverrideDataBuilder();
  set optimisticResponse(
          _i2.GMyTagNotificationOverrideDataBuilder? optimisticResponse) =>
      _$this._optimisticResponse = optimisticResponse;

  String? _updateCacheHandlerKey;
  String? get updateCacheHandlerKey => _$this._updateCacheHandlerKey;
  set updateCacheHandlerKey(String? updateCacheHandlerKey) =>
      _$this._updateCacheHandlerKey = updateCacheHandlerKey;

  Map<String, dynamic>? _updateCacheHandlerContext;
  Map<String, dynamic>? get updateCacheHandlerContext =>
      _$this._updateCacheHandlerContext;
  set updateCacheHandlerContext(
          Map<String, dynamic>? updateCacheHandlerContext) =>
      _$this._updateCacheHandlerContext = updateCacheHandlerContext;

  _i1.FetchPolicy? _fetchPolicy;
  _i1.FetchPolicy? get fetchPolicy => _$this._fetchPolicy;
  set fetchPolicy(_i1.FetchPolicy? fetchPolicy) =>
      _$this._fetchPolicy = fetchPolicy;

  bool? _executeOnListen;
  bool? get executeOnListen => _$this._executeOnListen;
  set executeOnListen(bool? executeOnListen) =>
      _$this._executeOnListen = executeOnListen;

  _i4.Context? _context;
  _i4.Context? get context => _$this._context;
  set context(_i4.Context? context) => _$this._context = context;

  GMyTagNotificationOverrideReqBuilder() {
    GMyTagNotificationOverrideReq._initializeBuilder(this);
  }

  GMyTagNotificationOverrideReqBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _vars = $v.vars.toBuilder();
      _operation = $v.operation;
      _requestId = $v.requestId;
      _updateResult = $v.updateResult;
      _optimisticResponse = $v.optimisticResponse?.toBuilder();
      _updateCacheHandlerKey = $v.updateCacheHandlerKey;
      _updateCacheHandlerContext = $v.updateCacheHandlerContext;
      _fetchPolicy = $v.fetchPolicy;
      _executeOnListen = $v.executeOnListen;
      _context = $v.context;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GMyTagNotificationOverrideReq other) {
    _$v = other as _$GMyTagNotificationOverrideReq;
  }

  @override
  void update(void Function(GMyTagNotificationOverrideReqBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GMyTagNotificationOverrideReq build() => _build();

  _$GMyTagNotificationOverrideReq _build() {
    _$GMyTagNotificationOverrideReq _$result;
    try {
      _$result = _$v ??
          _$GMyTagNotificationOverrideReq._(
            vars: vars.build(),
            operation: BuiltValueNullFieldError.checkNotNull(
                operation, r'GMyTagNotificationOverrideReq', 'operation'),
            requestId: requestId,
            updateResult: updateResult,
            optimisticResponse: _optimisticResponse?.build(),
            updateCacheHandlerKey: updateCacheHandlerKey,
            updateCacheHandlerContext: updateCacheHandlerContext,
            fetchPolicy: fetchPolicy,
            executeOnListen: BuiltValueNullFieldError.checkNotNull(
                executeOnListen,
                r'GMyTagNotificationOverrideReq',
                'executeOnListen'),
            context: context,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'vars';
        vars.build();

        _$failedField = 'optimisticResponse';
        _optimisticResponse?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GMyTagNotificationOverrideReq', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GSetNotificationPreferencesReq extends GSetNotificationPreferencesReq {
  @override
  final _i3.GSetNotificationPreferencesVars vars;
  @override
  final _i4.Operation operation;
  @override
  final String? requestId;
  @override
  final _i2.GSetNotificationPreferencesData? Function(
      _i2.GSetNotificationPreferencesData?,
      _i2.GSetNotificationPreferencesData?)? updateResult;
  @override
  final _i2.GSetNotificationPreferencesData? optimisticResponse;
  @override
  final String? updateCacheHandlerKey;
  @override
  final Map<String, dynamic>? updateCacheHandlerContext;
  @override
  final _i1.FetchPolicy? fetchPolicy;
  @override
  final bool executeOnListen;
  @override
  final _i4.Context? context;

  factory _$GSetNotificationPreferencesReq(
          [void Function(GSetNotificationPreferencesReqBuilder)? updates]) =>
      (GSetNotificationPreferencesReqBuilder()..update(updates))._build();

  _$GSetNotificationPreferencesReq._(
      {required this.vars,
      required this.operation,
      this.requestId,
      this.updateResult,
      this.optimisticResponse,
      this.updateCacheHandlerKey,
      this.updateCacheHandlerContext,
      this.fetchPolicy,
      required this.executeOnListen,
      this.context})
      : super._();
  @override
  GSetNotificationPreferencesReq rebuild(
          void Function(GSetNotificationPreferencesReqBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GSetNotificationPreferencesReqBuilder toBuilder() =>
      GSetNotificationPreferencesReqBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GSetNotificationPreferencesReq &&
        vars == other.vars &&
        operation == other.operation &&
        requestId == other.requestId &&
        updateResult == other.updateResult &&
        optimisticResponse == other.optimisticResponse &&
        updateCacheHandlerKey == other.updateCacheHandlerKey &&
        updateCacheHandlerContext == other.updateCacheHandlerContext &&
        fetchPolicy == other.fetchPolicy &&
        executeOnListen == other.executeOnListen &&
        context == other.context;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, vars.hashCode);
    _$hash = $jc(_$hash, operation.hashCode);
    _$hash = $jc(_$hash, requestId.hashCode);
    _$hash = $jc(_$hash, updateResult.hashCode);
    _$hash = $jc(_$hash, optimisticResponse.hashCode);
    _$hash = $jc(_$hash, updateCacheHandlerKey.hashCode);
    _$hash = $jc(_$hash, updateCacheHandlerContext.hashCode);
    _$hash = $jc(_$hash, fetchPolicy.hashCode);
    _$hash = $jc(_$hash, executeOnListen.hashCode);
    _$hash = $jc(_$hash, context.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GSetNotificationPreferencesReq')
          ..add('vars', vars)
          ..add('operation', operation)
          ..add('requestId', requestId)
          ..add('updateResult', updateResult)
          ..add('optimisticResponse', optimisticResponse)
          ..add('updateCacheHandlerKey', updateCacheHandlerKey)
          ..add('updateCacheHandlerContext', updateCacheHandlerContext)
          ..add('fetchPolicy', fetchPolicy)
          ..add('executeOnListen', executeOnListen)
          ..add('context', context))
        .toString();
  }
}

class GSetNotificationPreferencesReqBuilder
    implements
        Builder<GSetNotificationPreferencesReq,
            GSetNotificationPreferencesReqBuilder> {
  _$GSetNotificationPreferencesReq? _$v;

  _i3.GSetNotificationPreferencesVarsBuilder? _vars;
  _i3.GSetNotificationPreferencesVarsBuilder get vars =>
      _$this._vars ??= _i3.GSetNotificationPreferencesVarsBuilder();
  set vars(_i3.GSetNotificationPreferencesVarsBuilder? vars) =>
      _$this._vars = vars;

  _i4.Operation? _operation;
  _i4.Operation? get operation => _$this._operation;
  set operation(_i4.Operation? operation) => _$this._operation = operation;

  String? _requestId;
  String? get requestId => _$this._requestId;
  set requestId(String? requestId) => _$this._requestId = requestId;

  _i2.GSetNotificationPreferencesData? Function(
      _i2.GSetNotificationPreferencesData?,
      _i2.GSetNotificationPreferencesData?)? _updateResult;
  _i2.GSetNotificationPreferencesData? Function(
          _i2.GSetNotificationPreferencesData?,
          _i2.GSetNotificationPreferencesData?)?
      get updateResult => _$this._updateResult;
  set updateResult(
          _i2.GSetNotificationPreferencesData? Function(
                  _i2.GSetNotificationPreferencesData?,
                  _i2.GSetNotificationPreferencesData?)?
              updateResult) =>
      _$this._updateResult = updateResult;

  _i2.GSetNotificationPreferencesDataBuilder? _optimisticResponse;
  _i2.GSetNotificationPreferencesDataBuilder get optimisticResponse =>
      _$this._optimisticResponse ??=
          _i2.GSetNotificationPreferencesDataBuilder();
  set optimisticResponse(
          _i2.GSetNotificationPreferencesDataBuilder? optimisticResponse) =>
      _$this._optimisticResponse = optimisticResponse;

  String? _updateCacheHandlerKey;
  String? get updateCacheHandlerKey => _$this._updateCacheHandlerKey;
  set updateCacheHandlerKey(String? updateCacheHandlerKey) =>
      _$this._updateCacheHandlerKey = updateCacheHandlerKey;

  Map<String, dynamic>? _updateCacheHandlerContext;
  Map<String, dynamic>? get updateCacheHandlerContext =>
      _$this._updateCacheHandlerContext;
  set updateCacheHandlerContext(
          Map<String, dynamic>? updateCacheHandlerContext) =>
      _$this._updateCacheHandlerContext = updateCacheHandlerContext;

  _i1.FetchPolicy? _fetchPolicy;
  _i1.FetchPolicy? get fetchPolicy => _$this._fetchPolicy;
  set fetchPolicy(_i1.FetchPolicy? fetchPolicy) =>
      _$this._fetchPolicy = fetchPolicy;

  bool? _executeOnListen;
  bool? get executeOnListen => _$this._executeOnListen;
  set executeOnListen(bool? executeOnListen) =>
      _$this._executeOnListen = executeOnListen;

  _i4.Context? _context;
  _i4.Context? get context => _$this._context;
  set context(_i4.Context? context) => _$this._context = context;

  GSetNotificationPreferencesReqBuilder() {
    GSetNotificationPreferencesReq._initializeBuilder(this);
  }

  GSetNotificationPreferencesReqBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _vars = $v.vars.toBuilder();
      _operation = $v.operation;
      _requestId = $v.requestId;
      _updateResult = $v.updateResult;
      _optimisticResponse = $v.optimisticResponse?.toBuilder();
      _updateCacheHandlerKey = $v.updateCacheHandlerKey;
      _updateCacheHandlerContext = $v.updateCacheHandlerContext;
      _fetchPolicy = $v.fetchPolicy;
      _executeOnListen = $v.executeOnListen;
      _context = $v.context;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GSetNotificationPreferencesReq other) {
    _$v = other as _$GSetNotificationPreferencesReq;
  }

  @override
  void update(void Function(GSetNotificationPreferencesReqBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GSetNotificationPreferencesReq build() => _build();

  _$GSetNotificationPreferencesReq _build() {
    _$GSetNotificationPreferencesReq _$result;
    try {
      _$result = _$v ??
          _$GSetNotificationPreferencesReq._(
            vars: vars.build(),
            operation: BuiltValueNullFieldError.checkNotNull(
                operation, r'GSetNotificationPreferencesReq', 'operation'),
            requestId: requestId,
            updateResult: updateResult,
            optimisticResponse: _optimisticResponse?.build(),
            updateCacheHandlerKey: updateCacheHandlerKey,
            updateCacheHandlerContext: updateCacheHandlerContext,
            fetchPolicy: fetchPolicy,
            executeOnListen: BuiltValueNullFieldError.checkNotNull(
                executeOnListen,
                r'GSetNotificationPreferencesReq',
                'executeOnListen'),
            context: context,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'vars';
        vars.build();

        _$failedField = 'optimisticResponse';
        _optimisticResponse?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GSetNotificationPreferencesReq', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GSetTagNotificationOverrideReq extends GSetTagNotificationOverrideReq {
  @override
  final _i3.GSetTagNotificationOverrideVars vars;
  @override
  final _i4.Operation operation;
  @override
  final String? requestId;
  @override
  final _i2.GSetTagNotificationOverrideData? Function(
      _i2.GSetTagNotificationOverrideData?,
      _i2.GSetTagNotificationOverrideData?)? updateResult;
  @override
  final _i2.GSetTagNotificationOverrideData? optimisticResponse;
  @override
  final String? updateCacheHandlerKey;
  @override
  final Map<String, dynamic>? updateCacheHandlerContext;
  @override
  final _i1.FetchPolicy? fetchPolicy;
  @override
  final bool executeOnListen;
  @override
  final _i4.Context? context;

  factory _$GSetTagNotificationOverrideReq(
          [void Function(GSetTagNotificationOverrideReqBuilder)? updates]) =>
      (GSetTagNotificationOverrideReqBuilder()..update(updates))._build();

  _$GSetTagNotificationOverrideReq._(
      {required this.vars,
      required this.operation,
      this.requestId,
      this.updateResult,
      this.optimisticResponse,
      this.updateCacheHandlerKey,
      this.updateCacheHandlerContext,
      this.fetchPolicy,
      required this.executeOnListen,
      this.context})
      : super._();
  @override
  GSetTagNotificationOverrideReq rebuild(
          void Function(GSetTagNotificationOverrideReqBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GSetTagNotificationOverrideReqBuilder toBuilder() =>
      GSetTagNotificationOverrideReqBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GSetTagNotificationOverrideReq &&
        vars == other.vars &&
        operation == other.operation &&
        requestId == other.requestId &&
        updateResult == other.updateResult &&
        optimisticResponse == other.optimisticResponse &&
        updateCacheHandlerKey == other.updateCacheHandlerKey &&
        updateCacheHandlerContext == other.updateCacheHandlerContext &&
        fetchPolicy == other.fetchPolicy &&
        executeOnListen == other.executeOnListen &&
        context == other.context;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, vars.hashCode);
    _$hash = $jc(_$hash, operation.hashCode);
    _$hash = $jc(_$hash, requestId.hashCode);
    _$hash = $jc(_$hash, updateResult.hashCode);
    _$hash = $jc(_$hash, optimisticResponse.hashCode);
    _$hash = $jc(_$hash, updateCacheHandlerKey.hashCode);
    _$hash = $jc(_$hash, updateCacheHandlerContext.hashCode);
    _$hash = $jc(_$hash, fetchPolicy.hashCode);
    _$hash = $jc(_$hash, executeOnListen.hashCode);
    _$hash = $jc(_$hash, context.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GSetTagNotificationOverrideReq')
          ..add('vars', vars)
          ..add('operation', operation)
          ..add('requestId', requestId)
          ..add('updateResult', updateResult)
          ..add('optimisticResponse', optimisticResponse)
          ..add('updateCacheHandlerKey', updateCacheHandlerKey)
          ..add('updateCacheHandlerContext', updateCacheHandlerContext)
          ..add('fetchPolicy', fetchPolicy)
          ..add('executeOnListen', executeOnListen)
          ..add('context', context))
        .toString();
  }
}

class GSetTagNotificationOverrideReqBuilder
    implements
        Builder<GSetTagNotificationOverrideReq,
            GSetTagNotificationOverrideReqBuilder> {
  _$GSetTagNotificationOverrideReq? _$v;

  _i3.GSetTagNotificationOverrideVarsBuilder? _vars;
  _i3.GSetTagNotificationOverrideVarsBuilder get vars =>
      _$this._vars ??= _i3.GSetTagNotificationOverrideVarsBuilder();
  set vars(_i3.GSetTagNotificationOverrideVarsBuilder? vars) =>
      _$this._vars = vars;

  _i4.Operation? _operation;
  _i4.Operation? get operation => _$this._operation;
  set operation(_i4.Operation? operation) => _$this._operation = operation;

  String? _requestId;
  String? get requestId => _$this._requestId;
  set requestId(String? requestId) => _$this._requestId = requestId;

  _i2.GSetTagNotificationOverrideData? Function(
      _i2.GSetTagNotificationOverrideData?,
      _i2.GSetTagNotificationOverrideData?)? _updateResult;
  _i2.GSetTagNotificationOverrideData? Function(
          _i2.GSetTagNotificationOverrideData?,
          _i2.GSetTagNotificationOverrideData?)?
      get updateResult => _$this._updateResult;
  set updateResult(
          _i2.GSetTagNotificationOverrideData? Function(
                  _i2.GSetTagNotificationOverrideData?,
                  _i2.GSetTagNotificationOverrideData?)?
              updateResult) =>
      _$this._updateResult = updateResult;

  _i2.GSetTagNotificationOverrideDataBuilder? _optimisticResponse;
  _i2.GSetTagNotificationOverrideDataBuilder get optimisticResponse =>
      _$this._optimisticResponse ??=
          _i2.GSetTagNotificationOverrideDataBuilder();
  set optimisticResponse(
          _i2.GSetTagNotificationOverrideDataBuilder? optimisticResponse) =>
      _$this._optimisticResponse = optimisticResponse;

  String? _updateCacheHandlerKey;
  String? get updateCacheHandlerKey => _$this._updateCacheHandlerKey;
  set updateCacheHandlerKey(String? updateCacheHandlerKey) =>
      _$this._updateCacheHandlerKey = updateCacheHandlerKey;

  Map<String, dynamic>? _updateCacheHandlerContext;
  Map<String, dynamic>? get updateCacheHandlerContext =>
      _$this._updateCacheHandlerContext;
  set updateCacheHandlerContext(
          Map<String, dynamic>? updateCacheHandlerContext) =>
      _$this._updateCacheHandlerContext = updateCacheHandlerContext;

  _i1.FetchPolicy? _fetchPolicy;
  _i1.FetchPolicy? get fetchPolicy => _$this._fetchPolicy;
  set fetchPolicy(_i1.FetchPolicy? fetchPolicy) =>
      _$this._fetchPolicy = fetchPolicy;

  bool? _executeOnListen;
  bool? get executeOnListen => _$this._executeOnListen;
  set executeOnListen(bool? executeOnListen) =>
      _$this._executeOnListen = executeOnListen;

  _i4.Context? _context;
  _i4.Context? get context => _$this._context;
  set context(_i4.Context? context) => _$this._context = context;

  GSetTagNotificationOverrideReqBuilder() {
    GSetTagNotificationOverrideReq._initializeBuilder(this);
  }

  GSetTagNotificationOverrideReqBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _vars = $v.vars.toBuilder();
      _operation = $v.operation;
      _requestId = $v.requestId;
      _updateResult = $v.updateResult;
      _optimisticResponse = $v.optimisticResponse?.toBuilder();
      _updateCacheHandlerKey = $v.updateCacheHandlerKey;
      _updateCacheHandlerContext = $v.updateCacheHandlerContext;
      _fetchPolicy = $v.fetchPolicy;
      _executeOnListen = $v.executeOnListen;
      _context = $v.context;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GSetTagNotificationOverrideReq other) {
    _$v = other as _$GSetTagNotificationOverrideReq;
  }

  @override
  void update(void Function(GSetTagNotificationOverrideReqBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GSetTagNotificationOverrideReq build() => _build();

  _$GSetTagNotificationOverrideReq _build() {
    _$GSetTagNotificationOverrideReq _$result;
    try {
      _$result = _$v ??
          _$GSetTagNotificationOverrideReq._(
            vars: vars.build(),
            operation: BuiltValueNullFieldError.checkNotNull(
                operation, r'GSetTagNotificationOverrideReq', 'operation'),
            requestId: requestId,
            updateResult: updateResult,
            optimisticResponse: _optimisticResponse?.build(),
            updateCacheHandlerKey: updateCacheHandlerKey,
            updateCacheHandlerContext: updateCacheHandlerContext,
            fetchPolicy: fetchPolicy,
            executeOnListen: BuiltValueNullFieldError.checkNotNull(
                executeOnListen,
                r'GSetTagNotificationOverrideReq',
                'executeOnListen'),
            context: context,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'vars';
        vars.build();

        _$failedField = 'optimisticResponse';
        _optimisticResponse?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GSetTagNotificationOverrideReq', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GClearTagNotificationOverrideReq
    extends GClearTagNotificationOverrideReq {
  @override
  final _i3.GClearTagNotificationOverrideVars vars;
  @override
  final _i4.Operation operation;
  @override
  final String? requestId;
  @override
  final _i2.GClearTagNotificationOverrideData? Function(
      _i2.GClearTagNotificationOverrideData?,
      _i2.GClearTagNotificationOverrideData?)? updateResult;
  @override
  final _i2.GClearTagNotificationOverrideData? optimisticResponse;
  @override
  final String? updateCacheHandlerKey;
  @override
  final Map<String, dynamic>? updateCacheHandlerContext;
  @override
  final _i1.FetchPolicy? fetchPolicy;
  @override
  final bool executeOnListen;
  @override
  final _i4.Context? context;

  factory _$GClearTagNotificationOverrideReq(
          [void Function(GClearTagNotificationOverrideReqBuilder)? updates]) =>
      (GClearTagNotificationOverrideReqBuilder()..update(updates))._build();

  _$GClearTagNotificationOverrideReq._(
      {required this.vars,
      required this.operation,
      this.requestId,
      this.updateResult,
      this.optimisticResponse,
      this.updateCacheHandlerKey,
      this.updateCacheHandlerContext,
      this.fetchPolicy,
      required this.executeOnListen,
      this.context})
      : super._();
  @override
  GClearTagNotificationOverrideReq rebuild(
          void Function(GClearTagNotificationOverrideReqBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GClearTagNotificationOverrideReqBuilder toBuilder() =>
      GClearTagNotificationOverrideReqBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GClearTagNotificationOverrideReq &&
        vars == other.vars &&
        operation == other.operation &&
        requestId == other.requestId &&
        updateResult == other.updateResult &&
        optimisticResponse == other.optimisticResponse &&
        updateCacheHandlerKey == other.updateCacheHandlerKey &&
        updateCacheHandlerContext == other.updateCacheHandlerContext &&
        fetchPolicy == other.fetchPolicy &&
        executeOnListen == other.executeOnListen &&
        context == other.context;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, vars.hashCode);
    _$hash = $jc(_$hash, operation.hashCode);
    _$hash = $jc(_$hash, requestId.hashCode);
    _$hash = $jc(_$hash, updateResult.hashCode);
    _$hash = $jc(_$hash, optimisticResponse.hashCode);
    _$hash = $jc(_$hash, updateCacheHandlerKey.hashCode);
    _$hash = $jc(_$hash, updateCacheHandlerContext.hashCode);
    _$hash = $jc(_$hash, fetchPolicy.hashCode);
    _$hash = $jc(_$hash, executeOnListen.hashCode);
    _$hash = $jc(_$hash, context.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GClearTagNotificationOverrideReq')
          ..add('vars', vars)
          ..add('operation', operation)
          ..add('requestId', requestId)
          ..add('updateResult', updateResult)
          ..add('optimisticResponse', optimisticResponse)
          ..add('updateCacheHandlerKey', updateCacheHandlerKey)
          ..add('updateCacheHandlerContext', updateCacheHandlerContext)
          ..add('fetchPolicy', fetchPolicy)
          ..add('executeOnListen', executeOnListen)
          ..add('context', context))
        .toString();
  }
}

class GClearTagNotificationOverrideReqBuilder
    implements
        Builder<GClearTagNotificationOverrideReq,
            GClearTagNotificationOverrideReqBuilder> {
  _$GClearTagNotificationOverrideReq? _$v;

  _i3.GClearTagNotificationOverrideVarsBuilder? _vars;
  _i3.GClearTagNotificationOverrideVarsBuilder get vars =>
      _$this._vars ??= _i3.GClearTagNotificationOverrideVarsBuilder();
  set vars(_i3.GClearTagNotificationOverrideVarsBuilder? vars) =>
      _$this._vars = vars;

  _i4.Operation? _operation;
  _i4.Operation? get operation => _$this._operation;
  set operation(_i4.Operation? operation) => _$this._operation = operation;

  String? _requestId;
  String? get requestId => _$this._requestId;
  set requestId(String? requestId) => _$this._requestId = requestId;

  _i2.GClearTagNotificationOverrideData? Function(
      _i2.GClearTagNotificationOverrideData?,
      _i2.GClearTagNotificationOverrideData?)? _updateResult;
  _i2.GClearTagNotificationOverrideData? Function(
          _i2.GClearTagNotificationOverrideData?,
          _i2.GClearTagNotificationOverrideData?)?
      get updateResult => _$this._updateResult;
  set updateResult(
          _i2.GClearTagNotificationOverrideData? Function(
                  _i2.GClearTagNotificationOverrideData?,
                  _i2.GClearTagNotificationOverrideData?)?
              updateResult) =>
      _$this._updateResult = updateResult;

  _i2.GClearTagNotificationOverrideDataBuilder? _optimisticResponse;
  _i2.GClearTagNotificationOverrideDataBuilder get optimisticResponse =>
      _$this._optimisticResponse ??=
          _i2.GClearTagNotificationOverrideDataBuilder();
  set optimisticResponse(
          _i2.GClearTagNotificationOverrideDataBuilder? optimisticResponse) =>
      _$this._optimisticResponse = optimisticResponse;

  String? _updateCacheHandlerKey;
  String? get updateCacheHandlerKey => _$this._updateCacheHandlerKey;
  set updateCacheHandlerKey(String? updateCacheHandlerKey) =>
      _$this._updateCacheHandlerKey = updateCacheHandlerKey;

  Map<String, dynamic>? _updateCacheHandlerContext;
  Map<String, dynamic>? get updateCacheHandlerContext =>
      _$this._updateCacheHandlerContext;
  set updateCacheHandlerContext(
          Map<String, dynamic>? updateCacheHandlerContext) =>
      _$this._updateCacheHandlerContext = updateCacheHandlerContext;

  _i1.FetchPolicy? _fetchPolicy;
  _i1.FetchPolicy? get fetchPolicy => _$this._fetchPolicy;
  set fetchPolicy(_i1.FetchPolicy? fetchPolicy) =>
      _$this._fetchPolicy = fetchPolicy;

  bool? _executeOnListen;
  bool? get executeOnListen => _$this._executeOnListen;
  set executeOnListen(bool? executeOnListen) =>
      _$this._executeOnListen = executeOnListen;

  _i4.Context? _context;
  _i4.Context? get context => _$this._context;
  set context(_i4.Context? context) => _$this._context = context;

  GClearTagNotificationOverrideReqBuilder() {
    GClearTagNotificationOverrideReq._initializeBuilder(this);
  }

  GClearTagNotificationOverrideReqBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _vars = $v.vars.toBuilder();
      _operation = $v.operation;
      _requestId = $v.requestId;
      _updateResult = $v.updateResult;
      _optimisticResponse = $v.optimisticResponse?.toBuilder();
      _updateCacheHandlerKey = $v.updateCacheHandlerKey;
      _updateCacheHandlerContext = $v.updateCacheHandlerContext;
      _fetchPolicy = $v.fetchPolicy;
      _executeOnListen = $v.executeOnListen;
      _context = $v.context;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GClearTagNotificationOverrideReq other) {
    _$v = other as _$GClearTagNotificationOverrideReq;
  }

  @override
  void update(void Function(GClearTagNotificationOverrideReqBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GClearTagNotificationOverrideReq build() => _build();

  _$GClearTagNotificationOverrideReq _build() {
    _$GClearTagNotificationOverrideReq _$result;
    try {
      _$result = _$v ??
          _$GClearTagNotificationOverrideReq._(
            vars: vars.build(),
            operation: BuiltValueNullFieldError.checkNotNull(
                operation, r'GClearTagNotificationOverrideReq', 'operation'),
            requestId: requestId,
            updateResult: updateResult,
            optimisticResponse: _optimisticResponse?.build(),
            updateCacheHandlerKey: updateCacheHandlerKey,
            updateCacheHandlerContext: updateCacheHandlerContext,
            fetchPolicy: fetchPolicy,
            executeOnListen: BuiltValueNullFieldError.checkNotNull(
                executeOnListen,
                r'GClearTagNotificationOverrideReq',
                'executeOnListen'),
            context: context,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'vars';
        vars.build();

        _$failedField = 'optimisticResponse';
        _optimisticResponse?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GClearTagNotificationOverrideReq', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GSnoozeNotificationsReq extends GSnoozeNotificationsReq {
  @override
  final _i3.GSnoozeNotificationsVars vars;
  @override
  final _i4.Operation operation;
  @override
  final String? requestId;
  @override
  final _i2.GSnoozeNotificationsData? Function(
          _i2.GSnoozeNotificationsData?, _i2.GSnoozeNotificationsData?)?
      updateResult;
  @override
  final _i2.GSnoozeNotificationsData? optimisticResponse;
  @override
  final String? updateCacheHandlerKey;
  @override
  final Map<String, dynamic>? updateCacheHandlerContext;
  @override
  final _i1.FetchPolicy? fetchPolicy;
  @override
  final bool executeOnListen;
  @override
  final _i4.Context? context;

  factory _$GSnoozeNotificationsReq(
          [void Function(GSnoozeNotificationsReqBuilder)? updates]) =>
      (GSnoozeNotificationsReqBuilder()..update(updates))._build();

  _$GSnoozeNotificationsReq._(
      {required this.vars,
      required this.operation,
      this.requestId,
      this.updateResult,
      this.optimisticResponse,
      this.updateCacheHandlerKey,
      this.updateCacheHandlerContext,
      this.fetchPolicy,
      required this.executeOnListen,
      this.context})
      : super._();
  @override
  GSnoozeNotificationsReq rebuild(
          void Function(GSnoozeNotificationsReqBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GSnoozeNotificationsReqBuilder toBuilder() =>
      GSnoozeNotificationsReqBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GSnoozeNotificationsReq &&
        vars == other.vars &&
        operation == other.operation &&
        requestId == other.requestId &&
        updateResult == other.updateResult &&
        optimisticResponse == other.optimisticResponse &&
        updateCacheHandlerKey == other.updateCacheHandlerKey &&
        updateCacheHandlerContext == other.updateCacheHandlerContext &&
        fetchPolicy == other.fetchPolicy &&
        executeOnListen == other.executeOnListen &&
        context == other.context;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, vars.hashCode);
    _$hash = $jc(_$hash, operation.hashCode);
    _$hash = $jc(_$hash, requestId.hashCode);
    _$hash = $jc(_$hash, updateResult.hashCode);
    _$hash = $jc(_$hash, optimisticResponse.hashCode);
    _$hash = $jc(_$hash, updateCacheHandlerKey.hashCode);
    _$hash = $jc(_$hash, updateCacheHandlerContext.hashCode);
    _$hash = $jc(_$hash, fetchPolicy.hashCode);
    _$hash = $jc(_$hash, executeOnListen.hashCode);
    _$hash = $jc(_$hash, context.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GSnoozeNotificationsReq')
          ..add('vars', vars)
          ..add('operation', operation)
          ..add('requestId', requestId)
          ..add('updateResult', updateResult)
          ..add('optimisticResponse', optimisticResponse)
          ..add('updateCacheHandlerKey', updateCacheHandlerKey)
          ..add('updateCacheHandlerContext', updateCacheHandlerContext)
          ..add('fetchPolicy', fetchPolicy)
          ..add('executeOnListen', executeOnListen)
          ..add('context', context))
        .toString();
  }
}

class GSnoozeNotificationsReqBuilder
    implements
        Builder<GSnoozeNotificationsReq, GSnoozeNotificationsReqBuilder> {
  _$GSnoozeNotificationsReq? _$v;

  _i3.GSnoozeNotificationsVarsBuilder? _vars;
  _i3.GSnoozeNotificationsVarsBuilder get vars =>
      _$this._vars ??= _i3.GSnoozeNotificationsVarsBuilder();
  set vars(_i3.GSnoozeNotificationsVarsBuilder? vars) => _$this._vars = vars;

  _i4.Operation? _operation;
  _i4.Operation? get operation => _$this._operation;
  set operation(_i4.Operation? operation) => _$this._operation = operation;

  String? _requestId;
  String? get requestId => _$this._requestId;
  set requestId(String? requestId) => _$this._requestId = requestId;

  _i2.GSnoozeNotificationsData? Function(
          _i2.GSnoozeNotificationsData?, _i2.GSnoozeNotificationsData?)?
      _updateResult;
  _i2.GSnoozeNotificationsData? Function(
          _i2.GSnoozeNotificationsData?, _i2.GSnoozeNotificationsData?)?
      get updateResult => _$this._updateResult;
  set updateResult(
          _i2.GSnoozeNotificationsData? Function(
                  _i2.GSnoozeNotificationsData?, _i2.GSnoozeNotificationsData?)?
              updateResult) =>
      _$this._updateResult = updateResult;

  _i2.GSnoozeNotificationsDataBuilder? _optimisticResponse;
  _i2.GSnoozeNotificationsDataBuilder get optimisticResponse =>
      _$this._optimisticResponse ??= _i2.GSnoozeNotificationsDataBuilder();
  set optimisticResponse(
          _i2.GSnoozeNotificationsDataBuilder? optimisticResponse) =>
      _$this._optimisticResponse = optimisticResponse;

  String? _updateCacheHandlerKey;
  String? get updateCacheHandlerKey => _$this._updateCacheHandlerKey;
  set updateCacheHandlerKey(String? updateCacheHandlerKey) =>
      _$this._updateCacheHandlerKey = updateCacheHandlerKey;

  Map<String, dynamic>? _updateCacheHandlerContext;
  Map<String, dynamic>? get updateCacheHandlerContext =>
      _$this._updateCacheHandlerContext;
  set updateCacheHandlerContext(
          Map<String, dynamic>? updateCacheHandlerContext) =>
      _$this._updateCacheHandlerContext = updateCacheHandlerContext;

  _i1.FetchPolicy? _fetchPolicy;
  _i1.FetchPolicy? get fetchPolicy => _$this._fetchPolicy;
  set fetchPolicy(_i1.FetchPolicy? fetchPolicy) =>
      _$this._fetchPolicy = fetchPolicy;

  bool? _executeOnListen;
  bool? get executeOnListen => _$this._executeOnListen;
  set executeOnListen(bool? executeOnListen) =>
      _$this._executeOnListen = executeOnListen;

  _i4.Context? _context;
  _i4.Context? get context => _$this._context;
  set context(_i4.Context? context) => _$this._context = context;

  GSnoozeNotificationsReqBuilder() {
    GSnoozeNotificationsReq._initializeBuilder(this);
  }

  GSnoozeNotificationsReqBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _vars = $v.vars.toBuilder();
      _operation = $v.operation;
      _requestId = $v.requestId;
      _updateResult = $v.updateResult;
      _optimisticResponse = $v.optimisticResponse?.toBuilder();
      _updateCacheHandlerKey = $v.updateCacheHandlerKey;
      _updateCacheHandlerContext = $v.updateCacheHandlerContext;
      _fetchPolicy = $v.fetchPolicy;
      _executeOnListen = $v.executeOnListen;
      _context = $v.context;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GSnoozeNotificationsReq other) {
    _$v = other as _$GSnoozeNotificationsReq;
  }

  @override
  void update(void Function(GSnoozeNotificationsReqBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GSnoozeNotificationsReq build() => _build();

  _$GSnoozeNotificationsReq _build() {
    _$GSnoozeNotificationsReq _$result;
    try {
      _$result = _$v ??
          _$GSnoozeNotificationsReq._(
            vars: vars.build(),
            operation: BuiltValueNullFieldError.checkNotNull(
                operation, r'GSnoozeNotificationsReq', 'operation'),
            requestId: requestId,
            updateResult: updateResult,
            optimisticResponse: _optimisticResponse?.build(),
            updateCacheHandlerKey: updateCacheHandlerKey,
            updateCacheHandlerContext: updateCacheHandlerContext,
            fetchPolicy: fetchPolicy,
            executeOnListen: BuiltValueNullFieldError.checkNotNull(
                executeOnListen, r'GSnoozeNotificationsReq', 'executeOnListen'),
            context: context,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'vars';
        vars.build();

        _$failedField = 'optimisticResponse';
        _optimisticResponse?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GSnoozeNotificationsReq', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GCancelSnoozeReq extends GCancelSnoozeReq {
  @override
  final _i3.GCancelSnoozeVars vars;
  @override
  final _i4.Operation operation;
  @override
  final String? requestId;
  @override
  final _i2.GCancelSnoozeData? Function(
      _i2.GCancelSnoozeData?, _i2.GCancelSnoozeData?)? updateResult;
  @override
  final _i2.GCancelSnoozeData? optimisticResponse;
  @override
  final String? updateCacheHandlerKey;
  @override
  final Map<String, dynamic>? updateCacheHandlerContext;
  @override
  final _i1.FetchPolicy? fetchPolicy;
  @override
  final bool executeOnListen;
  @override
  final _i4.Context? context;

  factory _$GCancelSnoozeReq(
          [void Function(GCancelSnoozeReqBuilder)? updates]) =>
      (GCancelSnoozeReqBuilder()..update(updates))._build();

  _$GCancelSnoozeReq._(
      {required this.vars,
      required this.operation,
      this.requestId,
      this.updateResult,
      this.optimisticResponse,
      this.updateCacheHandlerKey,
      this.updateCacheHandlerContext,
      this.fetchPolicy,
      required this.executeOnListen,
      this.context})
      : super._();
  @override
  GCancelSnoozeReq rebuild(void Function(GCancelSnoozeReqBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GCancelSnoozeReqBuilder toBuilder() =>
      GCancelSnoozeReqBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GCancelSnoozeReq &&
        vars == other.vars &&
        operation == other.operation &&
        requestId == other.requestId &&
        updateResult == other.updateResult &&
        optimisticResponse == other.optimisticResponse &&
        updateCacheHandlerKey == other.updateCacheHandlerKey &&
        updateCacheHandlerContext == other.updateCacheHandlerContext &&
        fetchPolicy == other.fetchPolicy &&
        executeOnListen == other.executeOnListen &&
        context == other.context;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, vars.hashCode);
    _$hash = $jc(_$hash, operation.hashCode);
    _$hash = $jc(_$hash, requestId.hashCode);
    _$hash = $jc(_$hash, updateResult.hashCode);
    _$hash = $jc(_$hash, optimisticResponse.hashCode);
    _$hash = $jc(_$hash, updateCacheHandlerKey.hashCode);
    _$hash = $jc(_$hash, updateCacheHandlerContext.hashCode);
    _$hash = $jc(_$hash, fetchPolicy.hashCode);
    _$hash = $jc(_$hash, executeOnListen.hashCode);
    _$hash = $jc(_$hash, context.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GCancelSnoozeReq')
          ..add('vars', vars)
          ..add('operation', operation)
          ..add('requestId', requestId)
          ..add('updateResult', updateResult)
          ..add('optimisticResponse', optimisticResponse)
          ..add('updateCacheHandlerKey', updateCacheHandlerKey)
          ..add('updateCacheHandlerContext', updateCacheHandlerContext)
          ..add('fetchPolicy', fetchPolicy)
          ..add('executeOnListen', executeOnListen)
          ..add('context', context))
        .toString();
  }
}

class GCancelSnoozeReqBuilder
    implements Builder<GCancelSnoozeReq, GCancelSnoozeReqBuilder> {
  _$GCancelSnoozeReq? _$v;

  _i3.GCancelSnoozeVarsBuilder? _vars;
  _i3.GCancelSnoozeVarsBuilder get vars =>
      _$this._vars ??= _i3.GCancelSnoozeVarsBuilder();
  set vars(_i3.GCancelSnoozeVarsBuilder? vars) => _$this._vars = vars;

  _i4.Operation? _operation;
  _i4.Operation? get operation => _$this._operation;
  set operation(_i4.Operation? operation) => _$this._operation = operation;

  String? _requestId;
  String? get requestId => _$this._requestId;
  set requestId(String? requestId) => _$this._requestId = requestId;

  _i2.GCancelSnoozeData? Function(
      _i2.GCancelSnoozeData?, _i2.GCancelSnoozeData?)? _updateResult;
  _i2.GCancelSnoozeData? Function(
          _i2.GCancelSnoozeData?, _i2.GCancelSnoozeData?)?
      get updateResult => _$this._updateResult;
  set updateResult(
          _i2.GCancelSnoozeData? Function(
                  _i2.GCancelSnoozeData?, _i2.GCancelSnoozeData?)?
              updateResult) =>
      _$this._updateResult = updateResult;

  _i2.GCancelSnoozeDataBuilder? _optimisticResponse;
  _i2.GCancelSnoozeDataBuilder get optimisticResponse =>
      _$this._optimisticResponse ??= _i2.GCancelSnoozeDataBuilder();
  set optimisticResponse(_i2.GCancelSnoozeDataBuilder? optimisticResponse) =>
      _$this._optimisticResponse = optimisticResponse;

  String? _updateCacheHandlerKey;
  String? get updateCacheHandlerKey => _$this._updateCacheHandlerKey;
  set updateCacheHandlerKey(String? updateCacheHandlerKey) =>
      _$this._updateCacheHandlerKey = updateCacheHandlerKey;

  Map<String, dynamic>? _updateCacheHandlerContext;
  Map<String, dynamic>? get updateCacheHandlerContext =>
      _$this._updateCacheHandlerContext;
  set updateCacheHandlerContext(
          Map<String, dynamic>? updateCacheHandlerContext) =>
      _$this._updateCacheHandlerContext = updateCacheHandlerContext;

  _i1.FetchPolicy? _fetchPolicy;
  _i1.FetchPolicy? get fetchPolicy => _$this._fetchPolicy;
  set fetchPolicy(_i1.FetchPolicy? fetchPolicy) =>
      _$this._fetchPolicy = fetchPolicy;

  bool? _executeOnListen;
  bool? get executeOnListen => _$this._executeOnListen;
  set executeOnListen(bool? executeOnListen) =>
      _$this._executeOnListen = executeOnListen;

  _i4.Context? _context;
  _i4.Context? get context => _$this._context;
  set context(_i4.Context? context) => _$this._context = context;

  GCancelSnoozeReqBuilder() {
    GCancelSnoozeReq._initializeBuilder(this);
  }

  GCancelSnoozeReqBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _vars = $v.vars.toBuilder();
      _operation = $v.operation;
      _requestId = $v.requestId;
      _updateResult = $v.updateResult;
      _optimisticResponse = $v.optimisticResponse?.toBuilder();
      _updateCacheHandlerKey = $v.updateCacheHandlerKey;
      _updateCacheHandlerContext = $v.updateCacheHandlerContext;
      _fetchPolicy = $v.fetchPolicy;
      _executeOnListen = $v.executeOnListen;
      _context = $v.context;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GCancelSnoozeReq other) {
    _$v = other as _$GCancelSnoozeReq;
  }

  @override
  void update(void Function(GCancelSnoozeReqBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GCancelSnoozeReq build() => _build();

  _$GCancelSnoozeReq _build() {
    _$GCancelSnoozeReq _$result;
    try {
      _$result = _$v ??
          _$GCancelSnoozeReq._(
            vars: vars.build(),
            operation: BuiltValueNullFieldError.checkNotNull(
                operation, r'GCancelSnoozeReq', 'operation'),
            requestId: requestId,
            updateResult: updateResult,
            optimisticResponse: _optimisticResponse?.build(),
            updateCacheHandlerKey: updateCacheHandlerKey,
            updateCacheHandlerContext: updateCacheHandlerContext,
            fetchPolicy: fetchPolicy,
            executeOnListen: BuiltValueNullFieldError.checkNotNull(
                executeOnListen, r'GCancelSnoozeReq', 'executeOnListen'),
            context: context,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'vars';
        vars.build();

        _$failedField = 'optimisticResponse';
        _optimisticResponse?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GCancelSnoozeReq', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GChannelPrefsFieldsReq extends GChannelPrefsFieldsReq {
  @override
  final _i3.GChannelPrefsFieldsVars vars;
  @override
  final _i7.DocumentNode document;
  @override
  final String? fragmentName;
  @override
  final Map<String, dynamic> idFields;

  factory _$GChannelPrefsFieldsReq(
          [void Function(GChannelPrefsFieldsReqBuilder)? updates]) =>
      (GChannelPrefsFieldsReqBuilder()..update(updates))._build();

  _$GChannelPrefsFieldsReq._(
      {required this.vars,
      required this.document,
      this.fragmentName,
      required this.idFields})
      : super._();
  @override
  GChannelPrefsFieldsReq rebuild(
          void Function(GChannelPrefsFieldsReqBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GChannelPrefsFieldsReqBuilder toBuilder() =>
      GChannelPrefsFieldsReqBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GChannelPrefsFieldsReq &&
        vars == other.vars &&
        document == other.document &&
        fragmentName == other.fragmentName &&
        idFields == other.idFields;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, vars.hashCode);
    _$hash = $jc(_$hash, document.hashCode);
    _$hash = $jc(_$hash, fragmentName.hashCode);
    _$hash = $jc(_$hash, idFields.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GChannelPrefsFieldsReq')
          ..add('vars', vars)
          ..add('document', document)
          ..add('fragmentName', fragmentName)
          ..add('idFields', idFields))
        .toString();
  }
}

class GChannelPrefsFieldsReqBuilder
    implements Builder<GChannelPrefsFieldsReq, GChannelPrefsFieldsReqBuilder> {
  _$GChannelPrefsFieldsReq? _$v;

  _i3.GChannelPrefsFieldsVarsBuilder? _vars;
  _i3.GChannelPrefsFieldsVarsBuilder get vars =>
      _$this._vars ??= _i3.GChannelPrefsFieldsVarsBuilder();
  set vars(_i3.GChannelPrefsFieldsVarsBuilder? vars) => _$this._vars = vars;

  _i7.DocumentNode? _document;
  _i7.DocumentNode? get document => _$this._document;
  set document(_i7.DocumentNode? document) => _$this._document = document;

  String? _fragmentName;
  String? get fragmentName => _$this._fragmentName;
  set fragmentName(String? fragmentName) => _$this._fragmentName = fragmentName;

  Map<String, dynamic>? _idFields;
  Map<String, dynamic>? get idFields => _$this._idFields;
  set idFields(Map<String, dynamic>? idFields) => _$this._idFields = idFields;

  GChannelPrefsFieldsReqBuilder() {
    GChannelPrefsFieldsReq._initializeBuilder(this);
  }

  GChannelPrefsFieldsReqBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _vars = $v.vars.toBuilder();
      _document = $v.document;
      _fragmentName = $v.fragmentName;
      _idFields = $v.idFields;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GChannelPrefsFieldsReq other) {
    _$v = other as _$GChannelPrefsFieldsReq;
  }

  @override
  void update(void Function(GChannelPrefsFieldsReqBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GChannelPrefsFieldsReq build() => _build();

  _$GChannelPrefsFieldsReq _build() {
    _$GChannelPrefsFieldsReq _$result;
    try {
      _$result = _$v ??
          _$GChannelPrefsFieldsReq._(
            vars: vars.build(),
            document: BuiltValueNullFieldError.checkNotNull(
                document, r'GChannelPrefsFieldsReq', 'document'),
            fragmentName: fragmentName,
            idFields: BuiltValueNullFieldError.checkNotNull(
                idFields, r'GChannelPrefsFieldsReq', 'idFields'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'vars';
        vars.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GChannelPrefsFieldsReq', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GReasonChannelMatrixFieldsReq extends GReasonChannelMatrixFieldsReq {
  @override
  final _i3.GReasonChannelMatrixFieldsVars vars;
  @override
  final _i7.DocumentNode document;
  @override
  final String? fragmentName;
  @override
  final Map<String, dynamic> idFields;

  factory _$GReasonChannelMatrixFieldsReq(
          [void Function(GReasonChannelMatrixFieldsReqBuilder)? updates]) =>
      (GReasonChannelMatrixFieldsReqBuilder()..update(updates))._build();

  _$GReasonChannelMatrixFieldsReq._(
      {required this.vars,
      required this.document,
      this.fragmentName,
      required this.idFields})
      : super._();
  @override
  GReasonChannelMatrixFieldsReq rebuild(
          void Function(GReasonChannelMatrixFieldsReqBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GReasonChannelMatrixFieldsReqBuilder toBuilder() =>
      GReasonChannelMatrixFieldsReqBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GReasonChannelMatrixFieldsReq &&
        vars == other.vars &&
        document == other.document &&
        fragmentName == other.fragmentName &&
        idFields == other.idFields;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, vars.hashCode);
    _$hash = $jc(_$hash, document.hashCode);
    _$hash = $jc(_$hash, fragmentName.hashCode);
    _$hash = $jc(_$hash, idFields.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GReasonChannelMatrixFieldsReq')
          ..add('vars', vars)
          ..add('document', document)
          ..add('fragmentName', fragmentName)
          ..add('idFields', idFields))
        .toString();
  }
}

class GReasonChannelMatrixFieldsReqBuilder
    implements
        Builder<GReasonChannelMatrixFieldsReq,
            GReasonChannelMatrixFieldsReqBuilder> {
  _$GReasonChannelMatrixFieldsReq? _$v;

  _i3.GReasonChannelMatrixFieldsVarsBuilder? _vars;
  _i3.GReasonChannelMatrixFieldsVarsBuilder get vars =>
      _$this._vars ??= _i3.GReasonChannelMatrixFieldsVarsBuilder();
  set vars(_i3.GReasonChannelMatrixFieldsVarsBuilder? vars) =>
      _$this._vars = vars;

  _i7.DocumentNode? _document;
  _i7.DocumentNode? get document => _$this._document;
  set document(_i7.DocumentNode? document) => _$this._document = document;

  String? _fragmentName;
  String? get fragmentName => _$this._fragmentName;
  set fragmentName(String? fragmentName) => _$this._fragmentName = fragmentName;

  Map<String, dynamic>? _idFields;
  Map<String, dynamic>? get idFields => _$this._idFields;
  set idFields(Map<String, dynamic>? idFields) => _$this._idFields = idFields;

  GReasonChannelMatrixFieldsReqBuilder() {
    GReasonChannelMatrixFieldsReq._initializeBuilder(this);
  }

  GReasonChannelMatrixFieldsReqBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _vars = $v.vars.toBuilder();
      _document = $v.document;
      _fragmentName = $v.fragmentName;
      _idFields = $v.idFields;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GReasonChannelMatrixFieldsReq other) {
    _$v = other as _$GReasonChannelMatrixFieldsReq;
  }

  @override
  void update(void Function(GReasonChannelMatrixFieldsReqBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GReasonChannelMatrixFieldsReq build() => _build();

  _$GReasonChannelMatrixFieldsReq _build() {
    _$GReasonChannelMatrixFieldsReq _$result;
    try {
      _$result = _$v ??
          _$GReasonChannelMatrixFieldsReq._(
            vars: vars.build(),
            document: BuiltValueNullFieldError.checkNotNull(
                document, r'GReasonChannelMatrixFieldsReq', 'document'),
            fragmentName: fragmentName,
            idFields: BuiltValueNullFieldError.checkNotNull(
                idFields, r'GReasonChannelMatrixFieldsReq', 'idFields'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'vars';
        vars.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GReasonChannelMatrixFieldsReq', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GQuietHoursFieldsReq extends GQuietHoursFieldsReq {
  @override
  final _i3.GQuietHoursFieldsVars vars;
  @override
  final _i7.DocumentNode document;
  @override
  final String? fragmentName;
  @override
  final Map<String, dynamic> idFields;

  factory _$GQuietHoursFieldsReq(
          [void Function(GQuietHoursFieldsReqBuilder)? updates]) =>
      (GQuietHoursFieldsReqBuilder()..update(updates))._build();

  _$GQuietHoursFieldsReq._(
      {required this.vars,
      required this.document,
      this.fragmentName,
      required this.idFields})
      : super._();
  @override
  GQuietHoursFieldsReq rebuild(
          void Function(GQuietHoursFieldsReqBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GQuietHoursFieldsReqBuilder toBuilder() =>
      GQuietHoursFieldsReqBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GQuietHoursFieldsReq &&
        vars == other.vars &&
        document == other.document &&
        fragmentName == other.fragmentName &&
        idFields == other.idFields;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, vars.hashCode);
    _$hash = $jc(_$hash, document.hashCode);
    _$hash = $jc(_$hash, fragmentName.hashCode);
    _$hash = $jc(_$hash, idFields.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GQuietHoursFieldsReq')
          ..add('vars', vars)
          ..add('document', document)
          ..add('fragmentName', fragmentName)
          ..add('idFields', idFields))
        .toString();
  }
}

class GQuietHoursFieldsReqBuilder
    implements Builder<GQuietHoursFieldsReq, GQuietHoursFieldsReqBuilder> {
  _$GQuietHoursFieldsReq? _$v;

  _i3.GQuietHoursFieldsVarsBuilder? _vars;
  _i3.GQuietHoursFieldsVarsBuilder get vars =>
      _$this._vars ??= _i3.GQuietHoursFieldsVarsBuilder();
  set vars(_i3.GQuietHoursFieldsVarsBuilder? vars) => _$this._vars = vars;

  _i7.DocumentNode? _document;
  _i7.DocumentNode? get document => _$this._document;
  set document(_i7.DocumentNode? document) => _$this._document = document;

  String? _fragmentName;
  String? get fragmentName => _$this._fragmentName;
  set fragmentName(String? fragmentName) => _$this._fragmentName = fragmentName;

  Map<String, dynamic>? _idFields;
  Map<String, dynamic>? get idFields => _$this._idFields;
  set idFields(Map<String, dynamic>? idFields) => _$this._idFields = idFields;

  GQuietHoursFieldsReqBuilder() {
    GQuietHoursFieldsReq._initializeBuilder(this);
  }

  GQuietHoursFieldsReqBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _vars = $v.vars.toBuilder();
      _document = $v.document;
      _fragmentName = $v.fragmentName;
      _idFields = $v.idFields;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GQuietHoursFieldsReq other) {
    _$v = other as _$GQuietHoursFieldsReq;
  }

  @override
  void update(void Function(GQuietHoursFieldsReqBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GQuietHoursFieldsReq build() => _build();

  _$GQuietHoursFieldsReq _build() {
    _$GQuietHoursFieldsReq _$result;
    try {
      _$result = _$v ??
          _$GQuietHoursFieldsReq._(
            vars: vars.build(),
            document: BuiltValueNullFieldError.checkNotNull(
                document, r'GQuietHoursFieldsReq', 'document'),
            fragmentName: fragmentName,
            idFields: BuiltValueNullFieldError.checkNotNull(
                idFields, r'GQuietHoursFieldsReq', 'idFields'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'vars';
        vars.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GQuietHoursFieldsReq', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GNotificationPreferencesFieldsReq
    extends GNotificationPreferencesFieldsReq {
  @override
  final _i3.GNotificationPreferencesFieldsVars vars;
  @override
  final _i7.DocumentNode document;
  @override
  final String? fragmentName;
  @override
  final Map<String, dynamic> idFields;

  factory _$GNotificationPreferencesFieldsReq(
          [void Function(GNotificationPreferencesFieldsReqBuilder)? updates]) =>
      (GNotificationPreferencesFieldsReqBuilder()..update(updates))._build();

  _$GNotificationPreferencesFieldsReq._(
      {required this.vars,
      required this.document,
      this.fragmentName,
      required this.idFields})
      : super._();
  @override
  GNotificationPreferencesFieldsReq rebuild(
          void Function(GNotificationPreferencesFieldsReqBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GNotificationPreferencesFieldsReqBuilder toBuilder() =>
      GNotificationPreferencesFieldsReqBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GNotificationPreferencesFieldsReq &&
        vars == other.vars &&
        document == other.document &&
        fragmentName == other.fragmentName &&
        idFields == other.idFields;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, vars.hashCode);
    _$hash = $jc(_$hash, document.hashCode);
    _$hash = $jc(_$hash, fragmentName.hashCode);
    _$hash = $jc(_$hash, idFields.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GNotificationPreferencesFieldsReq')
          ..add('vars', vars)
          ..add('document', document)
          ..add('fragmentName', fragmentName)
          ..add('idFields', idFields))
        .toString();
  }
}

class GNotificationPreferencesFieldsReqBuilder
    implements
        Builder<GNotificationPreferencesFieldsReq,
            GNotificationPreferencesFieldsReqBuilder> {
  _$GNotificationPreferencesFieldsReq? _$v;

  _i3.GNotificationPreferencesFieldsVarsBuilder? _vars;
  _i3.GNotificationPreferencesFieldsVarsBuilder get vars =>
      _$this._vars ??= _i3.GNotificationPreferencesFieldsVarsBuilder();
  set vars(_i3.GNotificationPreferencesFieldsVarsBuilder? vars) =>
      _$this._vars = vars;

  _i7.DocumentNode? _document;
  _i7.DocumentNode? get document => _$this._document;
  set document(_i7.DocumentNode? document) => _$this._document = document;

  String? _fragmentName;
  String? get fragmentName => _$this._fragmentName;
  set fragmentName(String? fragmentName) => _$this._fragmentName = fragmentName;

  Map<String, dynamic>? _idFields;
  Map<String, dynamic>? get idFields => _$this._idFields;
  set idFields(Map<String, dynamic>? idFields) => _$this._idFields = idFields;

  GNotificationPreferencesFieldsReqBuilder() {
    GNotificationPreferencesFieldsReq._initializeBuilder(this);
  }

  GNotificationPreferencesFieldsReqBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _vars = $v.vars.toBuilder();
      _document = $v.document;
      _fragmentName = $v.fragmentName;
      _idFields = $v.idFields;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GNotificationPreferencesFieldsReq other) {
    _$v = other as _$GNotificationPreferencesFieldsReq;
  }

  @override
  void update(
      void Function(GNotificationPreferencesFieldsReqBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GNotificationPreferencesFieldsReq build() => _build();

  _$GNotificationPreferencesFieldsReq _build() {
    _$GNotificationPreferencesFieldsReq _$result;
    try {
      _$result = _$v ??
          _$GNotificationPreferencesFieldsReq._(
            vars: vars.build(),
            document: BuiltValueNullFieldError.checkNotNull(
                document, r'GNotificationPreferencesFieldsReq', 'document'),
            fragmentName: fragmentName,
            idFields: BuiltValueNullFieldError.checkNotNull(
                idFields, r'GNotificationPreferencesFieldsReq', 'idFields'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'vars';
        vars.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GNotificationPreferencesFieldsReq', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GTagNotificationOverrideFieldsReq
    extends GTagNotificationOverrideFieldsReq {
  @override
  final _i3.GTagNotificationOverrideFieldsVars vars;
  @override
  final _i7.DocumentNode document;
  @override
  final String? fragmentName;
  @override
  final Map<String, dynamic> idFields;

  factory _$GTagNotificationOverrideFieldsReq(
          [void Function(GTagNotificationOverrideFieldsReqBuilder)? updates]) =>
      (GTagNotificationOverrideFieldsReqBuilder()..update(updates))._build();

  _$GTagNotificationOverrideFieldsReq._(
      {required this.vars,
      required this.document,
      this.fragmentName,
      required this.idFields})
      : super._();
  @override
  GTagNotificationOverrideFieldsReq rebuild(
          void Function(GTagNotificationOverrideFieldsReqBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GTagNotificationOverrideFieldsReqBuilder toBuilder() =>
      GTagNotificationOverrideFieldsReqBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GTagNotificationOverrideFieldsReq &&
        vars == other.vars &&
        document == other.document &&
        fragmentName == other.fragmentName &&
        idFields == other.idFields;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, vars.hashCode);
    _$hash = $jc(_$hash, document.hashCode);
    _$hash = $jc(_$hash, fragmentName.hashCode);
    _$hash = $jc(_$hash, idFields.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GTagNotificationOverrideFieldsReq')
          ..add('vars', vars)
          ..add('document', document)
          ..add('fragmentName', fragmentName)
          ..add('idFields', idFields))
        .toString();
  }
}

class GTagNotificationOverrideFieldsReqBuilder
    implements
        Builder<GTagNotificationOverrideFieldsReq,
            GTagNotificationOverrideFieldsReqBuilder> {
  _$GTagNotificationOverrideFieldsReq? _$v;

  _i3.GTagNotificationOverrideFieldsVarsBuilder? _vars;
  _i3.GTagNotificationOverrideFieldsVarsBuilder get vars =>
      _$this._vars ??= _i3.GTagNotificationOverrideFieldsVarsBuilder();
  set vars(_i3.GTagNotificationOverrideFieldsVarsBuilder? vars) =>
      _$this._vars = vars;

  _i7.DocumentNode? _document;
  _i7.DocumentNode? get document => _$this._document;
  set document(_i7.DocumentNode? document) => _$this._document = document;

  String? _fragmentName;
  String? get fragmentName => _$this._fragmentName;
  set fragmentName(String? fragmentName) => _$this._fragmentName = fragmentName;

  Map<String, dynamic>? _idFields;
  Map<String, dynamic>? get idFields => _$this._idFields;
  set idFields(Map<String, dynamic>? idFields) => _$this._idFields = idFields;

  GTagNotificationOverrideFieldsReqBuilder() {
    GTagNotificationOverrideFieldsReq._initializeBuilder(this);
  }

  GTagNotificationOverrideFieldsReqBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _vars = $v.vars.toBuilder();
      _document = $v.document;
      _fragmentName = $v.fragmentName;
      _idFields = $v.idFields;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GTagNotificationOverrideFieldsReq other) {
    _$v = other as _$GTagNotificationOverrideFieldsReq;
  }

  @override
  void update(
      void Function(GTagNotificationOverrideFieldsReqBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GTagNotificationOverrideFieldsReq build() => _build();

  _$GTagNotificationOverrideFieldsReq _build() {
    _$GTagNotificationOverrideFieldsReq _$result;
    try {
      _$result = _$v ??
          _$GTagNotificationOverrideFieldsReq._(
            vars: vars.build(),
            document: BuiltValueNullFieldError.checkNotNull(
                document, r'GTagNotificationOverrideFieldsReq', 'document'),
            fragmentName: fragmentName,
            idFields: BuiltValueNullFieldError.checkNotNull(
                idFields, r'GTagNotificationOverrideFieldsReq', 'idFields'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'vars';
        vars.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GTagNotificationOverrideFieldsReq', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
