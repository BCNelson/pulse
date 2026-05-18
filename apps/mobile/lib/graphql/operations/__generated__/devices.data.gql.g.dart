// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'devices.data.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GMyDevicesData> _$gMyDevicesDataSerializer =
    _$GMyDevicesDataSerializer();
Serializer<GMyDevicesData_myDevices> _$gMyDevicesDataMyDevicesSerializer =
    _$GMyDevicesData_myDevicesSerializer();
Serializer<GMyDevicesData_myDevices_pushFilter>
    _$gMyDevicesDataMyDevicesPushFilterSerializer =
    _$GMyDevicesData_myDevices_pushFilterSerializer();
Serializer<GRenameDeviceData> _$gRenameDeviceDataSerializer =
    _$GRenameDeviceDataSerializer();
Serializer<GRenameDeviceData_renameDevice>
    _$gRenameDeviceDataRenameDeviceSerializer =
    _$GRenameDeviceData_renameDeviceSerializer();
Serializer<GRenameDeviceData_renameDevice_pushFilter>
    _$gRenameDeviceDataRenameDevicePushFilterSerializer =
    _$GRenameDeviceData_renameDevice_pushFilterSerializer();
Serializer<GSetDevicePushPrefsData> _$gSetDevicePushPrefsDataSerializer =
    _$GSetDevicePushPrefsDataSerializer();
Serializer<GSetDevicePushPrefsData_setDevicePushPrefs>
    _$gSetDevicePushPrefsDataSetDevicePushPrefsSerializer =
    _$GSetDevicePushPrefsData_setDevicePushPrefsSerializer();
Serializer<GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter>
    _$gSetDevicePushPrefsDataSetDevicePushPrefsPushFilterSerializer =
    _$GSetDevicePushPrefsData_setDevicePushPrefs_pushFilterSerializer();
Serializer<GUnregisterDeviceData> _$gUnregisterDeviceDataSerializer =
    _$GUnregisterDeviceDataSerializer();
Serializer<GReasonPushFilterFieldsData>
    _$gReasonPushFilterFieldsDataSerializer =
    _$GReasonPushFilterFieldsDataSerializer();
Serializer<GDeviceFieldsData> _$gDeviceFieldsDataSerializer =
    _$GDeviceFieldsDataSerializer();
Serializer<GDeviceFieldsData_pushFilter>
    _$gDeviceFieldsDataPushFilterSerializer =
    _$GDeviceFieldsData_pushFilterSerializer();

class _$GMyDevicesDataSerializer
    implements StructuredSerializer<GMyDevicesData> {
  @override
  final Iterable<Type> types = const [GMyDevicesData, _$GMyDevicesData];
  @override
  final String wireName = 'GMyDevicesData';

  @override
  Iterable<Object?> serialize(Serializers serializers, GMyDevicesData object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
      'myDevices',
      serializers.serialize(object.myDevices,
          specifiedType: const FullType(
              BuiltList, const [const FullType(GMyDevicesData_myDevices)])),
    ];

    return result;
  }

  @override
  GMyDevicesData deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GMyDevicesDataBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'myDevices':
          result.myDevices.replace(serializers.deserialize(value,
              specifiedType: const FullType(BuiltList, const [
                const FullType(GMyDevicesData_myDevices)
              ]))! as BuiltList<Object?>);
          break;
      }
    }

    return result.build();
  }
}

class _$GMyDevicesData_myDevicesSerializer
    implements StructuredSerializer<GMyDevicesData_myDevices> {
  @override
  final Iterable<Type> types = const [
    GMyDevicesData_myDevices,
    _$GMyDevicesData_myDevices
  ];
  @override
  final String wireName = 'GMyDevicesData_myDevices';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GMyDevicesData_myDevices object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
      'id',
      serializers.serialize(object.id, specifiedType: const FullType(String)),
      'platform',
      serializers.serialize(object.platform,
          specifiedType: const FullType(_i2.GDevicePlatform)),
      'registeredAt',
      serializers.serialize(object.registeredAt,
          specifiedType: const FullType(_i2.GTime)),
      'lastSeenAt',
      serializers.serialize(object.lastSeenAt,
          specifiedType: const FullType(_i2.GTime)),
      'pushEnabled',
      serializers.serialize(object.pushEnabled,
          specifiedType: const FullType(bool)),
      'pushFilter',
      serializers.serialize(object.pushFilter,
          specifiedType: const FullType(GMyDevicesData_myDevices_pushFilter)),
      'isCurrentDevice',
      serializers.serialize(object.isCurrentDevice,
          specifiedType: const FullType(bool)),
    ];
    Object? value;
    value = object.displayName;
    if (value != null) {
      result
        ..add('displayName')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  GMyDevicesData_myDevices deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GMyDevicesData_myDevicesBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'id':
          result.id = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'displayName':
          result.displayName = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'platform':
          result.platform = serializers.deserialize(value,
                  specifiedType: const FullType(_i2.GDevicePlatform))!
              as _i2.GDevicePlatform;
          break;
        case 'registeredAt':
          result.registeredAt.replace(serializers.deserialize(value,
              specifiedType: const FullType(_i2.GTime))! as _i2.GTime);
          break;
        case 'lastSeenAt':
          result.lastSeenAt.replace(serializers.deserialize(value,
              specifiedType: const FullType(_i2.GTime))! as _i2.GTime);
          break;
        case 'pushEnabled':
          result.pushEnabled = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
        case 'pushFilter':
          result.pushFilter.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(GMyDevicesData_myDevices_pushFilter))!
              as GMyDevicesData_myDevices_pushFilter);
          break;
        case 'isCurrentDevice':
          result.isCurrentDevice = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
      }
    }

    return result.build();
  }
}

class _$GMyDevicesData_myDevices_pushFilterSerializer
    implements StructuredSerializer<GMyDevicesData_myDevices_pushFilter> {
  @override
  final Iterable<Type> types = const [
    GMyDevicesData_myDevices_pushFilter,
    _$GMyDevicesData_myDevices_pushFilter
  ];
  @override
  final String wireName = 'GMyDevicesData_myDevices_pushFilter';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GMyDevicesData_myDevices_pushFilter object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
      'assignment',
      serializers.serialize(object.assignment,
          specifiedType: const FullType(bool)),
      'mention',
      serializers.serialize(object.mention,
          specifiedType: const FullType(bool)),
      'watcher',
      serializers.serialize(object.watcher,
          specifiedType: const FullType(bool)),
      'tagSubscription',
      serializers.serialize(object.tagSubscription,
          specifiedType: const FullType(bool)),
      'dm',
      serializers.serialize(object.dm, specifiedType: const FullType(bool)),
    ];

    return result;
  }

  @override
  GMyDevicesData_myDevices_pushFilter deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GMyDevicesData_myDevices_pushFilterBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'assignment':
          result.assignment = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
        case 'mention':
          result.mention = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
        case 'watcher':
          result.watcher = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
        case 'tagSubscription':
          result.tagSubscription = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
        case 'dm':
          result.dm = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
      }
    }

    return result.build();
  }
}

class _$GRenameDeviceDataSerializer
    implements StructuredSerializer<GRenameDeviceData> {
  @override
  final Iterable<Type> types = const [GRenameDeviceData, _$GRenameDeviceData];
  @override
  final String wireName = 'GRenameDeviceData';

  @override
  Iterable<Object?> serialize(Serializers serializers, GRenameDeviceData object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
      'renameDevice',
      serializers.serialize(object.renameDevice,
          specifiedType: const FullType(GRenameDeviceData_renameDevice)),
    ];

    return result;
  }

  @override
  GRenameDeviceData deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GRenameDeviceDataBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'renameDevice':
          result.renameDevice.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(GRenameDeviceData_renameDevice))!
              as GRenameDeviceData_renameDevice);
          break;
      }
    }

    return result.build();
  }
}

class _$GRenameDeviceData_renameDeviceSerializer
    implements StructuredSerializer<GRenameDeviceData_renameDevice> {
  @override
  final Iterable<Type> types = const [
    GRenameDeviceData_renameDevice,
    _$GRenameDeviceData_renameDevice
  ];
  @override
  final String wireName = 'GRenameDeviceData_renameDevice';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GRenameDeviceData_renameDevice object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
      'id',
      serializers.serialize(object.id, specifiedType: const FullType(String)),
      'platform',
      serializers.serialize(object.platform,
          specifiedType: const FullType(_i2.GDevicePlatform)),
      'registeredAt',
      serializers.serialize(object.registeredAt,
          specifiedType: const FullType(_i2.GTime)),
      'lastSeenAt',
      serializers.serialize(object.lastSeenAt,
          specifiedType: const FullType(_i2.GTime)),
      'pushEnabled',
      serializers.serialize(object.pushEnabled,
          specifiedType: const FullType(bool)),
      'pushFilter',
      serializers.serialize(object.pushFilter,
          specifiedType:
              const FullType(GRenameDeviceData_renameDevice_pushFilter)),
      'isCurrentDevice',
      serializers.serialize(object.isCurrentDevice,
          specifiedType: const FullType(bool)),
    ];
    Object? value;
    value = object.displayName;
    if (value != null) {
      result
        ..add('displayName')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  GRenameDeviceData_renameDevice deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GRenameDeviceData_renameDeviceBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'id':
          result.id = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'displayName':
          result.displayName = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'platform':
          result.platform = serializers.deserialize(value,
                  specifiedType: const FullType(_i2.GDevicePlatform))!
              as _i2.GDevicePlatform;
          break;
        case 'registeredAt':
          result.registeredAt.replace(serializers.deserialize(value,
              specifiedType: const FullType(_i2.GTime))! as _i2.GTime);
          break;
        case 'lastSeenAt':
          result.lastSeenAt.replace(serializers.deserialize(value,
              specifiedType: const FullType(_i2.GTime))! as _i2.GTime);
          break;
        case 'pushEnabled':
          result.pushEnabled = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
        case 'pushFilter':
          result.pushFilter.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      GRenameDeviceData_renameDevice_pushFilter))!
              as GRenameDeviceData_renameDevice_pushFilter);
          break;
        case 'isCurrentDevice':
          result.isCurrentDevice = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
      }
    }

    return result.build();
  }
}

class _$GRenameDeviceData_renameDevice_pushFilterSerializer
    implements StructuredSerializer<GRenameDeviceData_renameDevice_pushFilter> {
  @override
  final Iterable<Type> types = const [
    GRenameDeviceData_renameDevice_pushFilter,
    _$GRenameDeviceData_renameDevice_pushFilter
  ];
  @override
  final String wireName = 'GRenameDeviceData_renameDevice_pushFilter';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GRenameDeviceData_renameDevice_pushFilter object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
      'assignment',
      serializers.serialize(object.assignment,
          specifiedType: const FullType(bool)),
      'mention',
      serializers.serialize(object.mention,
          specifiedType: const FullType(bool)),
      'watcher',
      serializers.serialize(object.watcher,
          specifiedType: const FullType(bool)),
      'tagSubscription',
      serializers.serialize(object.tagSubscription,
          specifiedType: const FullType(bool)),
      'dm',
      serializers.serialize(object.dm, specifiedType: const FullType(bool)),
    ];

    return result;
  }

  @override
  GRenameDeviceData_renameDevice_pushFilter deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GRenameDeviceData_renameDevice_pushFilterBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'assignment':
          result.assignment = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
        case 'mention':
          result.mention = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
        case 'watcher':
          result.watcher = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
        case 'tagSubscription':
          result.tagSubscription = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
        case 'dm':
          result.dm = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
      }
    }

    return result.build();
  }
}

class _$GSetDevicePushPrefsDataSerializer
    implements StructuredSerializer<GSetDevicePushPrefsData> {
  @override
  final Iterable<Type> types = const [
    GSetDevicePushPrefsData,
    _$GSetDevicePushPrefsData
  ];
  @override
  final String wireName = 'GSetDevicePushPrefsData';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GSetDevicePushPrefsData object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
      'setDevicePushPrefs',
      serializers.serialize(object.setDevicePushPrefs,
          specifiedType:
              const FullType(GSetDevicePushPrefsData_setDevicePushPrefs)),
    ];

    return result;
  }

  @override
  GSetDevicePushPrefsData deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GSetDevicePushPrefsDataBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'setDevicePushPrefs':
          result.setDevicePushPrefs.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      GSetDevicePushPrefsData_setDevicePushPrefs))!
              as GSetDevicePushPrefsData_setDevicePushPrefs);
          break;
      }
    }

    return result.build();
  }
}

class _$GSetDevicePushPrefsData_setDevicePushPrefsSerializer
    implements
        StructuredSerializer<GSetDevicePushPrefsData_setDevicePushPrefs> {
  @override
  final Iterable<Type> types = const [
    GSetDevicePushPrefsData_setDevicePushPrefs,
    _$GSetDevicePushPrefsData_setDevicePushPrefs
  ];
  @override
  final String wireName = 'GSetDevicePushPrefsData_setDevicePushPrefs';

  @override
  Iterable<Object?> serialize(Serializers serializers,
      GSetDevicePushPrefsData_setDevicePushPrefs object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
      'id',
      serializers.serialize(object.id, specifiedType: const FullType(String)),
      'platform',
      serializers.serialize(object.platform,
          specifiedType: const FullType(_i2.GDevicePlatform)),
      'registeredAt',
      serializers.serialize(object.registeredAt,
          specifiedType: const FullType(_i2.GTime)),
      'lastSeenAt',
      serializers.serialize(object.lastSeenAt,
          specifiedType: const FullType(_i2.GTime)),
      'pushEnabled',
      serializers.serialize(object.pushEnabled,
          specifiedType: const FullType(bool)),
      'pushFilter',
      serializers.serialize(object.pushFilter,
          specifiedType: const FullType(
              GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter)),
      'isCurrentDevice',
      serializers.serialize(object.isCurrentDevice,
          specifiedType: const FullType(bool)),
    ];
    Object? value;
    value = object.displayName;
    if (value != null) {
      result
        ..add('displayName')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  GSetDevicePushPrefsData_setDevicePushPrefs deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GSetDevicePushPrefsData_setDevicePushPrefsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'id':
          result.id = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'displayName':
          result.displayName = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'platform':
          result.platform = serializers.deserialize(value,
                  specifiedType: const FullType(_i2.GDevicePlatform))!
              as _i2.GDevicePlatform;
          break;
        case 'registeredAt':
          result.registeredAt.replace(serializers.deserialize(value,
              specifiedType: const FullType(_i2.GTime))! as _i2.GTime);
          break;
        case 'lastSeenAt':
          result.lastSeenAt.replace(serializers.deserialize(value,
              specifiedType: const FullType(_i2.GTime))! as _i2.GTime);
          break;
        case 'pushEnabled':
          result.pushEnabled = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
        case 'pushFilter':
          result.pushFilter.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter))!
              as GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter);
          break;
        case 'isCurrentDevice':
          result.isCurrentDevice = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
      }
    }

    return result.build();
  }
}

class _$GSetDevicePushPrefsData_setDevicePushPrefs_pushFilterSerializer
    implements
        StructuredSerializer<
            GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter> {
  @override
  final Iterable<Type> types = const [
    GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter,
    _$GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter
  ];
  @override
  final String wireName =
      'GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter';

  @override
  Iterable<Object?> serialize(Serializers serializers,
      GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
      'assignment',
      serializers.serialize(object.assignment,
          specifiedType: const FullType(bool)),
      'mention',
      serializers.serialize(object.mention,
          specifiedType: const FullType(bool)),
      'watcher',
      serializers.serialize(object.watcher,
          specifiedType: const FullType(bool)),
      'tagSubscription',
      serializers.serialize(object.tagSubscription,
          specifiedType: const FullType(bool)),
      'dm',
      serializers.serialize(object.dm, specifiedType: const FullType(bool)),
    ];

    return result;
  }

  @override
  GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result =
        GSetDevicePushPrefsData_setDevicePushPrefs_pushFilterBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'assignment':
          result.assignment = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
        case 'mention':
          result.mention = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
        case 'watcher':
          result.watcher = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
        case 'tagSubscription':
          result.tagSubscription = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
        case 'dm':
          result.dm = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
      }
    }

    return result.build();
  }
}

class _$GUnregisterDeviceDataSerializer
    implements StructuredSerializer<GUnregisterDeviceData> {
  @override
  final Iterable<Type> types = const [
    GUnregisterDeviceData,
    _$GUnregisterDeviceData
  ];
  @override
  final String wireName = 'GUnregisterDeviceData';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GUnregisterDeviceData object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
      'unregisterDevice',
      serializers.serialize(object.unregisterDevice,
          specifiedType: const FullType(bool)),
    ];

    return result;
  }

  @override
  GUnregisterDeviceData deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GUnregisterDeviceDataBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'unregisterDevice':
          result.unregisterDevice = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
      }
    }

    return result.build();
  }
}

class _$GReasonPushFilterFieldsDataSerializer
    implements StructuredSerializer<GReasonPushFilterFieldsData> {
  @override
  final Iterable<Type> types = const [
    GReasonPushFilterFieldsData,
    _$GReasonPushFilterFieldsData
  ];
  @override
  final String wireName = 'GReasonPushFilterFieldsData';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GReasonPushFilterFieldsData object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
      'assignment',
      serializers.serialize(object.assignment,
          specifiedType: const FullType(bool)),
      'mention',
      serializers.serialize(object.mention,
          specifiedType: const FullType(bool)),
      'watcher',
      serializers.serialize(object.watcher,
          specifiedType: const FullType(bool)),
      'tagSubscription',
      serializers.serialize(object.tagSubscription,
          specifiedType: const FullType(bool)),
      'dm',
      serializers.serialize(object.dm, specifiedType: const FullType(bool)),
    ];

    return result;
  }

  @override
  GReasonPushFilterFieldsData deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GReasonPushFilterFieldsDataBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'assignment':
          result.assignment = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
        case 'mention':
          result.mention = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
        case 'watcher':
          result.watcher = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
        case 'tagSubscription':
          result.tagSubscription = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
        case 'dm':
          result.dm = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
      }
    }

    return result.build();
  }
}

class _$GDeviceFieldsDataSerializer
    implements StructuredSerializer<GDeviceFieldsData> {
  @override
  final Iterable<Type> types = const [GDeviceFieldsData, _$GDeviceFieldsData];
  @override
  final String wireName = 'GDeviceFieldsData';

  @override
  Iterable<Object?> serialize(Serializers serializers, GDeviceFieldsData object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
      'id',
      serializers.serialize(object.id, specifiedType: const FullType(String)),
      'platform',
      serializers.serialize(object.platform,
          specifiedType: const FullType(_i2.GDevicePlatform)),
      'registeredAt',
      serializers.serialize(object.registeredAt,
          specifiedType: const FullType(_i2.GTime)),
      'lastSeenAt',
      serializers.serialize(object.lastSeenAt,
          specifiedType: const FullType(_i2.GTime)),
      'pushEnabled',
      serializers.serialize(object.pushEnabled,
          specifiedType: const FullType(bool)),
      'pushFilter',
      serializers.serialize(object.pushFilter,
          specifiedType: const FullType(GDeviceFieldsData_pushFilter)),
      'isCurrentDevice',
      serializers.serialize(object.isCurrentDevice,
          specifiedType: const FullType(bool)),
    ];
    Object? value;
    value = object.displayName;
    if (value != null) {
      result
        ..add('displayName')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  GDeviceFieldsData deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GDeviceFieldsDataBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'id':
          result.id = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'displayName':
          result.displayName = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'platform':
          result.platform = serializers.deserialize(value,
                  specifiedType: const FullType(_i2.GDevicePlatform))!
              as _i2.GDevicePlatform;
          break;
        case 'registeredAt':
          result.registeredAt.replace(serializers.deserialize(value,
              specifiedType: const FullType(_i2.GTime))! as _i2.GTime);
          break;
        case 'lastSeenAt':
          result.lastSeenAt.replace(serializers.deserialize(value,
              specifiedType: const FullType(_i2.GTime))! as _i2.GTime);
          break;
        case 'pushEnabled':
          result.pushEnabled = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
        case 'pushFilter':
          result.pushFilter.replace(serializers.deserialize(value,
                  specifiedType: const FullType(GDeviceFieldsData_pushFilter))!
              as GDeviceFieldsData_pushFilter);
          break;
        case 'isCurrentDevice':
          result.isCurrentDevice = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
      }
    }

    return result.build();
  }
}

class _$GDeviceFieldsData_pushFilterSerializer
    implements StructuredSerializer<GDeviceFieldsData_pushFilter> {
  @override
  final Iterable<Type> types = const [
    GDeviceFieldsData_pushFilter,
    _$GDeviceFieldsData_pushFilter
  ];
  @override
  final String wireName = 'GDeviceFieldsData_pushFilter';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GDeviceFieldsData_pushFilter object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
      'assignment',
      serializers.serialize(object.assignment,
          specifiedType: const FullType(bool)),
      'mention',
      serializers.serialize(object.mention,
          specifiedType: const FullType(bool)),
      'watcher',
      serializers.serialize(object.watcher,
          specifiedType: const FullType(bool)),
      'tagSubscription',
      serializers.serialize(object.tagSubscription,
          specifiedType: const FullType(bool)),
      'dm',
      serializers.serialize(object.dm, specifiedType: const FullType(bool)),
    ];

    return result;
  }

  @override
  GDeviceFieldsData_pushFilter deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GDeviceFieldsData_pushFilterBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'assignment':
          result.assignment = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
        case 'mention':
          result.mention = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
        case 'watcher':
          result.watcher = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
        case 'tagSubscription':
          result.tagSubscription = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
        case 'dm':
          result.dm = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
      }
    }

    return result.build();
  }
}

class _$GMyDevicesData extends GMyDevicesData {
  @override
  final String G__typename;
  @override
  final BuiltList<GMyDevicesData_myDevices> myDevices;

  factory _$GMyDevicesData([void Function(GMyDevicesDataBuilder)? updates]) =>
      (GMyDevicesDataBuilder()..update(updates))._build();

  _$GMyDevicesData._({required this.G__typename, required this.myDevices})
      : super._();
  @override
  GMyDevicesData rebuild(void Function(GMyDevicesDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GMyDevicesDataBuilder toBuilder() => GMyDevicesDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GMyDevicesData &&
        G__typename == other.G__typename &&
        myDevices == other.myDevices;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, myDevices.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GMyDevicesData')
          ..add('G__typename', G__typename)
          ..add('myDevices', myDevices))
        .toString();
  }
}

class GMyDevicesDataBuilder
    implements Builder<GMyDevicesData, GMyDevicesDataBuilder> {
  _$GMyDevicesData? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  ListBuilder<GMyDevicesData_myDevices>? _myDevices;
  ListBuilder<GMyDevicesData_myDevices> get myDevices =>
      _$this._myDevices ??= ListBuilder<GMyDevicesData_myDevices>();
  set myDevices(ListBuilder<GMyDevicesData_myDevices>? myDevices) =>
      _$this._myDevices = myDevices;

  GMyDevicesDataBuilder() {
    GMyDevicesData._initializeBuilder(this);
  }

  GMyDevicesDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _myDevices = $v.myDevices.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GMyDevicesData other) {
    _$v = other as _$GMyDevicesData;
  }

  @override
  void update(void Function(GMyDevicesDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GMyDevicesData build() => _build();

  _$GMyDevicesData _build() {
    _$GMyDevicesData _$result;
    try {
      _$result = _$v ??
          _$GMyDevicesData._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename, r'GMyDevicesData', 'G__typename'),
            myDevices: myDevices.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'myDevices';
        myDevices.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GMyDevicesData', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GMyDevicesData_myDevices extends GMyDevicesData_myDevices {
  @override
  final String G__typename;
  @override
  final String id;
  @override
  final String? displayName;
  @override
  final _i2.GDevicePlatform platform;
  @override
  final _i2.GTime registeredAt;
  @override
  final _i2.GTime lastSeenAt;
  @override
  final bool pushEnabled;
  @override
  final GMyDevicesData_myDevices_pushFilter pushFilter;
  @override
  final bool isCurrentDevice;

  factory _$GMyDevicesData_myDevices(
          [void Function(GMyDevicesData_myDevicesBuilder)? updates]) =>
      (GMyDevicesData_myDevicesBuilder()..update(updates))._build();

  _$GMyDevicesData_myDevices._(
      {required this.G__typename,
      required this.id,
      this.displayName,
      required this.platform,
      required this.registeredAt,
      required this.lastSeenAt,
      required this.pushEnabled,
      required this.pushFilter,
      required this.isCurrentDevice})
      : super._();
  @override
  GMyDevicesData_myDevices rebuild(
          void Function(GMyDevicesData_myDevicesBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GMyDevicesData_myDevicesBuilder toBuilder() =>
      GMyDevicesData_myDevicesBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GMyDevicesData_myDevices &&
        G__typename == other.G__typename &&
        id == other.id &&
        displayName == other.displayName &&
        platform == other.platform &&
        registeredAt == other.registeredAt &&
        lastSeenAt == other.lastSeenAt &&
        pushEnabled == other.pushEnabled &&
        pushFilter == other.pushFilter &&
        isCurrentDevice == other.isCurrentDevice;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jc(_$hash, platform.hashCode);
    _$hash = $jc(_$hash, registeredAt.hashCode);
    _$hash = $jc(_$hash, lastSeenAt.hashCode);
    _$hash = $jc(_$hash, pushEnabled.hashCode);
    _$hash = $jc(_$hash, pushFilter.hashCode);
    _$hash = $jc(_$hash, isCurrentDevice.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GMyDevicesData_myDevices')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('displayName', displayName)
          ..add('platform', platform)
          ..add('registeredAt', registeredAt)
          ..add('lastSeenAt', lastSeenAt)
          ..add('pushEnabled', pushEnabled)
          ..add('pushFilter', pushFilter)
          ..add('isCurrentDevice', isCurrentDevice))
        .toString();
  }
}

class GMyDevicesData_myDevicesBuilder
    implements
        Builder<GMyDevicesData_myDevices, GMyDevicesData_myDevicesBuilder> {
  _$GMyDevicesData_myDevices? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _displayName;
  String? get displayName => _$this._displayName;
  set displayName(String? displayName) => _$this._displayName = displayName;

  _i2.GDevicePlatform? _platform;
  _i2.GDevicePlatform? get platform => _$this._platform;
  set platform(_i2.GDevicePlatform? platform) => _$this._platform = platform;

  _i2.GTimeBuilder? _registeredAt;
  _i2.GTimeBuilder get registeredAt =>
      _$this._registeredAt ??= _i2.GTimeBuilder();
  set registeredAt(_i2.GTimeBuilder? registeredAt) =>
      _$this._registeredAt = registeredAt;

  _i2.GTimeBuilder? _lastSeenAt;
  _i2.GTimeBuilder get lastSeenAt => _$this._lastSeenAt ??= _i2.GTimeBuilder();
  set lastSeenAt(_i2.GTimeBuilder? lastSeenAt) =>
      _$this._lastSeenAt = lastSeenAt;

  bool? _pushEnabled;
  bool? get pushEnabled => _$this._pushEnabled;
  set pushEnabled(bool? pushEnabled) => _$this._pushEnabled = pushEnabled;

  GMyDevicesData_myDevices_pushFilterBuilder? _pushFilter;
  GMyDevicesData_myDevices_pushFilterBuilder get pushFilter =>
      _$this._pushFilter ??= GMyDevicesData_myDevices_pushFilterBuilder();
  set pushFilter(GMyDevicesData_myDevices_pushFilterBuilder? pushFilter) =>
      _$this._pushFilter = pushFilter;

  bool? _isCurrentDevice;
  bool? get isCurrentDevice => _$this._isCurrentDevice;
  set isCurrentDevice(bool? isCurrentDevice) =>
      _$this._isCurrentDevice = isCurrentDevice;

  GMyDevicesData_myDevicesBuilder() {
    GMyDevicesData_myDevices._initializeBuilder(this);
  }

  GMyDevicesData_myDevicesBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _displayName = $v.displayName;
      _platform = $v.platform;
      _registeredAt = $v.registeredAt.toBuilder();
      _lastSeenAt = $v.lastSeenAt.toBuilder();
      _pushEnabled = $v.pushEnabled;
      _pushFilter = $v.pushFilter.toBuilder();
      _isCurrentDevice = $v.isCurrentDevice;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GMyDevicesData_myDevices other) {
    _$v = other as _$GMyDevicesData_myDevices;
  }

  @override
  void update(void Function(GMyDevicesData_myDevicesBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GMyDevicesData_myDevices build() => _build();

  _$GMyDevicesData_myDevices _build() {
    _$GMyDevicesData_myDevices _$result;
    try {
      _$result = _$v ??
          _$GMyDevicesData_myDevices._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename, r'GMyDevicesData_myDevices', 'G__typename'),
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'GMyDevicesData_myDevices', 'id'),
            displayName: displayName,
            platform: BuiltValueNullFieldError.checkNotNull(
                platform, r'GMyDevicesData_myDevices', 'platform'),
            registeredAt: registeredAt.build(),
            lastSeenAt: lastSeenAt.build(),
            pushEnabled: BuiltValueNullFieldError.checkNotNull(
                pushEnabled, r'GMyDevicesData_myDevices', 'pushEnabled'),
            pushFilter: pushFilter.build(),
            isCurrentDevice: BuiltValueNullFieldError.checkNotNull(
                isCurrentDevice,
                r'GMyDevicesData_myDevices',
                'isCurrentDevice'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'registeredAt';
        registeredAt.build();
        _$failedField = 'lastSeenAt';
        lastSeenAt.build();

        _$failedField = 'pushFilter';
        pushFilter.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GMyDevicesData_myDevices', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GMyDevicesData_myDevices_pushFilter
    extends GMyDevicesData_myDevices_pushFilter {
  @override
  final String G__typename;
  @override
  final bool assignment;
  @override
  final bool mention;
  @override
  final bool watcher;
  @override
  final bool tagSubscription;
  @override
  final bool dm;

  factory _$GMyDevicesData_myDevices_pushFilter(
          [void Function(GMyDevicesData_myDevices_pushFilterBuilder)?
              updates]) =>
      (GMyDevicesData_myDevices_pushFilterBuilder()..update(updates))._build();

  _$GMyDevicesData_myDevices_pushFilter._(
      {required this.G__typename,
      required this.assignment,
      required this.mention,
      required this.watcher,
      required this.tagSubscription,
      required this.dm})
      : super._();
  @override
  GMyDevicesData_myDevices_pushFilter rebuild(
          void Function(GMyDevicesData_myDevices_pushFilterBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GMyDevicesData_myDevices_pushFilterBuilder toBuilder() =>
      GMyDevicesData_myDevices_pushFilterBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GMyDevicesData_myDevices_pushFilter &&
        G__typename == other.G__typename &&
        assignment == other.assignment &&
        mention == other.mention &&
        watcher == other.watcher &&
        tagSubscription == other.tagSubscription &&
        dm == other.dm;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, assignment.hashCode);
    _$hash = $jc(_$hash, mention.hashCode);
    _$hash = $jc(_$hash, watcher.hashCode);
    _$hash = $jc(_$hash, tagSubscription.hashCode);
    _$hash = $jc(_$hash, dm.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GMyDevicesData_myDevices_pushFilter')
          ..add('G__typename', G__typename)
          ..add('assignment', assignment)
          ..add('mention', mention)
          ..add('watcher', watcher)
          ..add('tagSubscription', tagSubscription)
          ..add('dm', dm))
        .toString();
  }
}

class GMyDevicesData_myDevices_pushFilterBuilder
    implements
        Builder<GMyDevicesData_myDevices_pushFilter,
            GMyDevicesData_myDevices_pushFilterBuilder> {
  _$GMyDevicesData_myDevices_pushFilter? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  bool? _assignment;
  bool? get assignment => _$this._assignment;
  set assignment(bool? assignment) => _$this._assignment = assignment;

  bool? _mention;
  bool? get mention => _$this._mention;
  set mention(bool? mention) => _$this._mention = mention;

  bool? _watcher;
  bool? get watcher => _$this._watcher;
  set watcher(bool? watcher) => _$this._watcher = watcher;

  bool? _tagSubscription;
  bool? get tagSubscription => _$this._tagSubscription;
  set tagSubscription(bool? tagSubscription) =>
      _$this._tagSubscription = tagSubscription;

  bool? _dm;
  bool? get dm => _$this._dm;
  set dm(bool? dm) => _$this._dm = dm;

  GMyDevicesData_myDevices_pushFilterBuilder() {
    GMyDevicesData_myDevices_pushFilter._initializeBuilder(this);
  }

  GMyDevicesData_myDevices_pushFilterBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _assignment = $v.assignment;
      _mention = $v.mention;
      _watcher = $v.watcher;
      _tagSubscription = $v.tagSubscription;
      _dm = $v.dm;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GMyDevicesData_myDevices_pushFilter other) {
    _$v = other as _$GMyDevicesData_myDevices_pushFilter;
  }

  @override
  void update(
      void Function(GMyDevicesData_myDevices_pushFilterBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GMyDevicesData_myDevices_pushFilter build() => _build();

  _$GMyDevicesData_myDevices_pushFilter _build() {
    final _$result = _$v ??
        _$GMyDevicesData_myDevices_pushFilter._(
          G__typename: BuiltValueNullFieldError.checkNotNull(G__typename,
              r'GMyDevicesData_myDevices_pushFilter', 'G__typename'),
          assignment: BuiltValueNullFieldError.checkNotNull(
              assignment, r'GMyDevicesData_myDevices_pushFilter', 'assignment'),
          mention: BuiltValueNullFieldError.checkNotNull(
              mention, r'GMyDevicesData_myDevices_pushFilter', 'mention'),
          watcher: BuiltValueNullFieldError.checkNotNull(
              watcher, r'GMyDevicesData_myDevices_pushFilter', 'watcher'),
          tagSubscription: BuiltValueNullFieldError.checkNotNull(
              tagSubscription,
              r'GMyDevicesData_myDevices_pushFilter',
              'tagSubscription'),
          dm: BuiltValueNullFieldError.checkNotNull(
              dm, r'GMyDevicesData_myDevices_pushFilter', 'dm'),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GRenameDeviceData extends GRenameDeviceData {
  @override
  final String G__typename;
  @override
  final GRenameDeviceData_renameDevice renameDevice;

  factory _$GRenameDeviceData(
          [void Function(GRenameDeviceDataBuilder)? updates]) =>
      (GRenameDeviceDataBuilder()..update(updates))._build();

  _$GRenameDeviceData._({required this.G__typename, required this.renameDevice})
      : super._();
  @override
  GRenameDeviceData rebuild(void Function(GRenameDeviceDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GRenameDeviceDataBuilder toBuilder() =>
      GRenameDeviceDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GRenameDeviceData &&
        G__typename == other.G__typename &&
        renameDevice == other.renameDevice;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, renameDevice.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GRenameDeviceData')
          ..add('G__typename', G__typename)
          ..add('renameDevice', renameDevice))
        .toString();
  }
}

class GRenameDeviceDataBuilder
    implements Builder<GRenameDeviceData, GRenameDeviceDataBuilder> {
  _$GRenameDeviceData? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  GRenameDeviceData_renameDeviceBuilder? _renameDevice;
  GRenameDeviceData_renameDeviceBuilder get renameDevice =>
      _$this._renameDevice ??= GRenameDeviceData_renameDeviceBuilder();
  set renameDevice(GRenameDeviceData_renameDeviceBuilder? renameDevice) =>
      _$this._renameDevice = renameDevice;

  GRenameDeviceDataBuilder() {
    GRenameDeviceData._initializeBuilder(this);
  }

  GRenameDeviceDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _renameDevice = $v.renameDevice.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GRenameDeviceData other) {
    _$v = other as _$GRenameDeviceData;
  }

  @override
  void update(void Function(GRenameDeviceDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GRenameDeviceData build() => _build();

  _$GRenameDeviceData _build() {
    _$GRenameDeviceData _$result;
    try {
      _$result = _$v ??
          _$GRenameDeviceData._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename, r'GRenameDeviceData', 'G__typename'),
            renameDevice: renameDevice.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'renameDevice';
        renameDevice.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GRenameDeviceData', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GRenameDeviceData_renameDevice extends GRenameDeviceData_renameDevice {
  @override
  final String G__typename;
  @override
  final String id;
  @override
  final String? displayName;
  @override
  final _i2.GDevicePlatform platform;
  @override
  final _i2.GTime registeredAt;
  @override
  final _i2.GTime lastSeenAt;
  @override
  final bool pushEnabled;
  @override
  final GRenameDeviceData_renameDevice_pushFilter pushFilter;
  @override
  final bool isCurrentDevice;

  factory _$GRenameDeviceData_renameDevice(
          [void Function(GRenameDeviceData_renameDeviceBuilder)? updates]) =>
      (GRenameDeviceData_renameDeviceBuilder()..update(updates))._build();

  _$GRenameDeviceData_renameDevice._(
      {required this.G__typename,
      required this.id,
      this.displayName,
      required this.platform,
      required this.registeredAt,
      required this.lastSeenAt,
      required this.pushEnabled,
      required this.pushFilter,
      required this.isCurrentDevice})
      : super._();
  @override
  GRenameDeviceData_renameDevice rebuild(
          void Function(GRenameDeviceData_renameDeviceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GRenameDeviceData_renameDeviceBuilder toBuilder() =>
      GRenameDeviceData_renameDeviceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GRenameDeviceData_renameDevice &&
        G__typename == other.G__typename &&
        id == other.id &&
        displayName == other.displayName &&
        platform == other.platform &&
        registeredAt == other.registeredAt &&
        lastSeenAt == other.lastSeenAt &&
        pushEnabled == other.pushEnabled &&
        pushFilter == other.pushFilter &&
        isCurrentDevice == other.isCurrentDevice;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jc(_$hash, platform.hashCode);
    _$hash = $jc(_$hash, registeredAt.hashCode);
    _$hash = $jc(_$hash, lastSeenAt.hashCode);
    _$hash = $jc(_$hash, pushEnabled.hashCode);
    _$hash = $jc(_$hash, pushFilter.hashCode);
    _$hash = $jc(_$hash, isCurrentDevice.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GRenameDeviceData_renameDevice')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('displayName', displayName)
          ..add('platform', platform)
          ..add('registeredAt', registeredAt)
          ..add('lastSeenAt', lastSeenAt)
          ..add('pushEnabled', pushEnabled)
          ..add('pushFilter', pushFilter)
          ..add('isCurrentDevice', isCurrentDevice))
        .toString();
  }
}

class GRenameDeviceData_renameDeviceBuilder
    implements
        Builder<GRenameDeviceData_renameDevice,
            GRenameDeviceData_renameDeviceBuilder> {
  _$GRenameDeviceData_renameDevice? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _displayName;
  String? get displayName => _$this._displayName;
  set displayName(String? displayName) => _$this._displayName = displayName;

  _i2.GDevicePlatform? _platform;
  _i2.GDevicePlatform? get platform => _$this._platform;
  set platform(_i2.GDevicePlatform? platform) => _$this._platform = platform;

  _i2.GTimeBuilder? _registeredAt;
  _i2.GTimeBuilder get registeredAt =>
      _$this._registeredAt ??= _i2.GTimeBuilder();
  set registeredAt(_i2.GTimeBuilder? registeredAt) =>
      _$this._registeredAt = registeredAt;

  _i2.GTimeBuilder? _lastSeenAt;
  _i2.GTimeBuilder get lastSeenAt => _$this._lastSeenAt ??= _i2.GTimeBuilder();
  set lastSeenAt(_i2.GTimeBuilder? lastSeenAt) =>
      _$this._lastSeenAt = lastSeenAt;

  bool? _pushEnabled;
  bool? get pushEnabled => _$this._pushEnabled;
  set pushEnabled(bool? pushEnabled) => _$this._pushEnabled = pushEnabled;

  GRenameDeviceData_renameDevice_pushFilterBuilder? _pushFilter;
  GRenameDeviceData_renameDevice_pushFilterBuilder get pushFilter =>
      _$this._pushFilter ??= GRenameDeviceData_renameDevice_pushFilterBuilder();
  set pushFilter(
          GRenameDeviceData_renameDevice_pushFilterBuilder? pushFilter) =>
      _$this._pushFilter = pushFilter;

  bool? _isCurrentDevice;
  bool? get isCurrentDevice => _$this._isCurrentDevice;
  set isCurrentDevice(bool? isCurrentDevice) =>
      _$this._isCurrentDevice = isCurrentDevice;

  GRenameDeviceData_renameDeviceBuilder() {
    GRenameDeviceData_renameDevice._initializeBuilder(this);
  }

  GRenameDeviceData_renameDeviceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _displayName = $v.displayName;
      _platform = $v.platform;
      _registeredAt = $v.registeredAt.toBuilder();
      _lastSeenAt = $v.lastSeenAt.toBuilder();
      _pushEnabled = $v.pushEnabled;
      _pushFilter = $v.pushFilter.toBuilder();
      _isCurrentDevice = $v.isCurrentDevice;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GRenameDeviceData_renameDevice other) {
    _$v = other as _$GRenameDeviceData_renameDevice;
  }

  @override
  void update(void Function(GRenameDeviceData_renameDeviceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GRenameDeviceData_renameDevice build() => _build();

  _$GRenameDeviceData_renameDevice _build() {
    _$GRenameDeviceData_renameDevice _$result;
    try {
      _$result = _$v ??
          _$GRenameDeviceData_renameDevice._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename, r'GRenameDeviceData_renameDevice', 'G__typename'),
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'GRenameDeviceData_renameDevice', 'id'),
            displayName: displayName,
            platform: BuiltValueNullFieldError.checkNotNull(
                platform, r'GRenameDeviceData_renameDevice', 'platform'),
            registeredAt: registeredAt.build(),
            lastSeenAt: lastSeenAt.build(),
            pushEnabled: BuiltValueNullFieldError.checkNotNull(
                pushEnabled, r'GRenameDeviceData_renameDevice', 'pushEnabled'),
            pushFilter: pushFilter.build(),
            isCurrentDevice: BuiltValueNullFieldError.checkNotNull(
                isCurrentDevice,
                r'GRenameDeviceData_renameDevice',
                'isCurrentDevice'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'registeredAt';
        registeredAt.build();
        _$failedField = 'lastSeenAt';
        lastSeenAt.build();

        _$failedField = 'pushFilter';
        pushFilter.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GRenameDeviceData_renameDevice', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GRenameDeviceData_renameDevice_pushFilter
    extends GRenameDeviceData_renameDevice_pushFilter {
  @override
  final String G__typename;
  @override
  final bool assignment;
  @override
  final bool mention;
  @override
  final bool watcher;
  @override
  final bool tagSubscription;
  @override
  final bool dm;

  factory _$GRenameDeviceData_renameDevice_pushFilter(
          [void Function(GRenameDeviceData_renameDevice_pushFilterBuilder)?
              updates]) =>
      (GRenameDeviceData_renameDevice_pushFilterBuilder()..update(updates))
          ._build();

  _$GRenameDeviceData_renameDevice_pushFilter._(
      {required this.G__typename,
      required this.assignment,
      required this.mention,
      required this.watcher,
      required this.tagSubscription,
      required this.dm})
      : super._();
  @override
  GRenameDeviceData_renameDevice_pushFilter rebuild(
          void Function(GRenameDeviceData_renameDevice_pushFilterBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GRenameDeviceData_renameDevice_pushFilterBuilder toBuilder() =>
      GRenameDeviceData_renameDevice_pushFilterBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GRenameDeviceData_renameDevice_pushFilter &&
        G__typename == other.G__typename &&
        assignment == other.assignment &&
        mention == other.mention &&
        watcher == other.watcher &&
        tagSubscription == other.tagSubscription &&
        dm == other.dm;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, assignment.hashCode);
    _$hash = $jc(_$hash, mention.hashCode);
    _$hash = $jc(_$hash, watcher.hashCode);
    _$hash = $jc(_$hash, tagSubscription.hashCode);
    _$hash = $jc(_$hash, dm.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GRenameDeviceData_renameDevice_pushFilter')
          ..add('G__typename', G__typename)
          ..add('assignment', assignment)
          ..add('mention', mention)
          ..add('watcher', watcher)
          ..add('tagSubscription', tagSubscription)
          ..add('dm', dm))
        .toString();
  }
}

class GRenameDeviceData_renameDevice_pushFilterBuilder
    implements
        Builder<GRenameDeviceData_renameDevice_pushFilter,
            GRenameDeviceData_renameDevice_pushFilterBuilder> {
  _$GRenameDeviceData_renameDevice_pushFilter? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  bool? _assignment;
  bool? get assignment => _$this._assignment;
  set assignment(bool? assignment) => _$this._assignment = assignment;

  bool? _mention;
  bool? get mention => _$this._mention;
  set mention(bool? mention) => _$this._mention = mention;

  bool? _watcher;
  bool? get watcher => _$this._watcher;
  set watcher(bool? watcher) => _$this._watcher = watcher;

  bool? _tagSubscription;
  bool? get tagSubscription => _$this._tagSubscription;
  set tagSubscription(bool? tagSubscription) =>
      _$this._tagSubscription = tagSubscription;

  bool? _dm;
  bool? get dm => _$this._dm;
  set dm(bool? dm) => _$this._dm = dm;

  GRenameDeviceData_renameDevice_pushFilterBuilder() {
    GRenameDeviceData_renameDevice_pushFilter._initializeBuilder(this);
  }

  GRenameDeviceData_renameDevice_pushFilterBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _assignment = $v.assignment;
      _mention = $v.mention;
      _watcher = $v.watcher;
      _tagSubscription = $v.tagSubscription;
      _dm = $v.dm;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GRenameDeviceData_renameDevice_pushFilter other) {
    _$v = other as _$GRenameDeviceData_renameDevice_pushFilter;
  }

  @override
  void update(
      void Function(GRenameDeviceData_renameDevice_pushFilterBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GRenameDeviceData_renameDevice_pushFilter build() => _build();

  _$GRenameDeviceData_renameDevice_pushFilter _build() {
    final _$result = _$v ??
        _$GRenameDeviceData_renameDevice_pushFilter._(
          G__typename: BuiltValueNullFieldError.checkNotNull(G__typename,
              r'GRenameDeviceData_renameDevice_pushFilter', 'G__typename'),
          assignment: BuiltValueNullFieldError.checkNotNull(assignment,
              r'GRenameDeviceData_renameDevice_pushFilter', 'assignment'),
          mention: BuiltValueNullFieldError.checkNotNull(
              mention, r'GRenameDeviceData_renameDevice_pushFilter', 'mention'),
          watcher: BuiltValueNullFieldError.checkNotNull(
              watcher, r'GRenameDeviceData_renameDevice_pushFilter', 'watcher'),
          tagSubscription: BuiltValueNullFieldError.checkNotNull(
              tagSubscription,
              r'GRenameDeviceData_renameDevice_pushFilter',
              'tagSubscription'),
          dm: BuiltValueNullFieldError.checkNotNull(
              dm, r'GRenameDeviceData_renameDevice_pushFilter', 'dm'),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GSetDevicePushPrefsData extends GSetDevicePushPrefsData {
  @override
  final String G__typename;
  @override
  final GSetDevicePushPrefsData_setDevicePushPrefs setDevicePushPrefs;

  factory _$GSetDevicePushPrefsData(
          [void Function(GSetDevicePushPrefsDataBuilder)? updates]) =>
      (GSetDevicePushPrefsDataBuilder()..update(updates))._build();

  _$GSetDevicePushPrefsData._(
      {required this.G__typename, required this.setDevicePushPrefs})
      : super._();
  @override
  GSetDevicePushPrefsData rebuild(
          void Function(GSetDevicePushPrefsDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GSetDevicePushPrefsDataBuilder toBuilder() =>
      GSetDevicePushPrefsDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GSetDevicePushPrefsData &&
        G__typename == other.G__typename &&
        setDevicePushPrefs == other.setDevicePushPrefs;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, setDevicePushPrefs.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GSetDevicePushPrefsData')
          ..add('G__typename', G__typename)
          ..add('setDevicePushPrefs', setDevicePushPrefs))
        .toString();
  }
}

class GSetDevicePushPrefsDataBuilder
    implements
        Builder<GSetDevicePushPrefsData, GSetDevicePushPrefsDataBuilder> {
  _$GSetDevicePushPrefsData? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  GSetDevicePushPrefsData_setDevicePushPrefsBuilder? _setDevicePushPrefs;
  GSetDevicePushPrefsData_setDevicePushPrefsBuilder get setDevicePushPrefs =>
      _$this._setDevicePushPrefs ??=
          GSetDevicePushPrefsData_setDevicePushPrefsBuilder();
  set setDevicePushPrefs(
          GSetDevicePushPrefsData_setDevicePushPrefsBuilder?
              setDevicePushPrefs) =>
      _$this._setDevicePushPrefs = setDevicePushPrefs;

  GSetDevicePushPrefsDataBuilder() {
    GSetDevicePushPrefsData._initializeBuilder(this);
  }

  GSetDevicePushPrefsDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _setDevicePushPrefs = $v.setDevicePushPrefs.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GSetDevicePushPrefsData other) {
    _$v = other as _$GSetDevicePushPrefsData;
  }

  @override
  void update(void Function(GSetDevicePushPrefsDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GSetDevicePushPrefsData build() => _build();

  _$GSetDevicePushPrefsData _build() {
    _$GSetDevicePushPrefsData _$result;
    try {
      _$result = _$v ??
          _$GSetDevicePushPrefsData._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename, r'GSetDevicePushPrefsData', 'G__typename'),
            setDevicePushPrefs: setDevicePushPrefs.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'setDevicePushPrefs';
        setDevicePushPrefs.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GSetDevicePushPrefsData', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GSetDevicePushPrefsData_setDevicePushPrefs
    extends GSetDevicePushPrefsData_setDevicePushPrefs {
  @override
  final String G__typename;
  @override
  final String id;
  @override
  final String? displayName;
  @override
  final _i2.GDevicePlatform platform;
  @override
  final _i2.GTime registeredAt;
  @override
  final _i2.GTime lastSeenAt;
  @override
  final bool pushEnabled;
  @override
  final GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter pushFilter;
  @override
  final bool isCurrentDevice;

  factory _$GSetDevicePushPrefsData_setDevicePushPrefs(
          [void Function(GSetDevicePushPrefsData_setDevicePushPrefsBuilder)?
              updates]) =>
      (GSetDevicePushPrefsData_setDevicePushPrefsBuilder()..update(updates))
          ._build();

  _$GSetDevicePushPrefsData_setDevicePushPrefs._(
      {required this.G__typename,
      required this.id,
      this.displayName,
      required this.platform,
      required this.registeredAt,
      required this.lastSeenAt,
      required this.pushEnabled,
      required this.pushFilter,
      required this.isCurrentDevice})
      : super._();
  @override
  GSetDevicePushPrefsData_setDevicePushPrefs rebuild(
          void Function(GSetDevicePushPrefsData_setDevicePushPrefsBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GSetDevicePushPrefsData_setDevicePushPrefsBuilder toBuilder() =>
      GSetDevicePushPrefsData_setDevicePushPrefsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GSetDevicePushPrefsData_setDevicePushPrefs &&
        G__typename == other.G__typename &&
        id == other.id &&
        displayName == other.displayName &&
        platform == other.platform &&
        registeredAt == other.registeredAt &&
        lastSeenAt == other.lastSeenAt &&
        pushEnabled == other.pushEnabled &&
        pushFilter == other.pushFilter &&
        isCurrentDevice == other.isCurrentDevice;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jc(_$hash, platform.hashCode);
    _$hash = $jc(_$hash, registeredAt.hashCode);
    _$hash = $jc(_$hash, lastSeenAt.hashCode);
    _$hash = $jc(_$hash, pushEnabled.hashCode);
    _$hash = $jc(_$hash, pushFilter.hashCode);
    _$hash = $jc(_$hash, isCurrentDevice.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GSetDevicePushPrefsData_setDevicePushPrefs')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('displayName', displayName)
          ..add('platform', platform)
          ..add('registeredAt', registeredAt)
          ..add('lastSeenAt', lastSeenAt)
          ..add('pushEnabled', pushEnabled)
          ..add('pushFilter', pushFilter)
          ..add('isCurrentDevice', isCurrentDevice))
        .toString();
  }
}

class GSetDevicePushPrefsData_setDevicePushPrefsBuilder
    implements
        Builder<GSetDevicePushPrefsData_setDevicePushPrefs,
            GSetDevicePushPrefsData_setDevicePushPrefsBuilder> {
  _$GSetDevicePushPrefsData_setDevicePushPrefs? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _displayName;
  String? get displayName => _$this._displayName;
  set displayName(String? displayName) => _$this._displayName = displayName;

  _i2.GDevicePlatform? _platform;
  _i2.GDevicePlatform? get platform => _$this._platform;
  set platform(_i2.GDevicePlatform? platform) => _$this._platform = platform;

  _i2.GTimeBuilder? _registeredAt;
  _i2.GTimeBuilder get registeredAt =>
      _$this._registeredAt ??= _i2.GTimeBuilder();
  set registeredAt(_i2.GTimeBuilder? registeredAt) =>
      _$this._registeredAt = registeredAt;

  _i2.GTimeBuilder? _lastSeenAt;
  _i2.GTimeBuilder get lastSeenAt => _$this._lastSeenAt ??= _i2.GTimeBuilder();
  set lastSeenAt(_i2.GTimeBuilder? lastSeenAt) =>
      _$this._lastSeenAt = lastSeenAt;

  bool? _pushEnabled;
  bool? get pushEnabled => _$this._pushEnabled;
  set pushEnabled(bool? pushEnabled) => _$this._pushEnabled = pushEnabled;

  GSetDevicePushPrefsData_setDevicePushPrefs_pushFilterBuilder? _pushFilter;
  GSetDevicePushPrefsData_setDevicePushPrefs_pushFilterBuilder get pushFilter =>
      _$this._pushFilter ??=
          GSetDevicePushPrefsData_setDevicePushPrefs_pushFilterBuilder();
  set pushFilter(
          GSetDevicePushPrefsData_setDevicePushPrefs_pushFilterBuilder?
              pushFilter) =>
      _$this._pushFilter = pushFilter;

  bool? _isCurrentDevice;
  bool? get isCurrentDevice => _$this._isCurrentDevice;
  set isCurrentDevice(bool? isCurrentDevice) =>
      _$this._isCurrentDevice = isCurrentDevice;

  GSetDevicePushPrefsData_setDevicePushPrefsBuilder() {
    GSetDevicePushPrefsData_setDevicePushPrefs._initializeBuilder(this);
  }

  GSetDevicePushPrefsData_setDevicePushPrefsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _displayName = $v.displayName;
      _platform = $v.platform;
      _registeredAt = $v.registeredAt.toBuilder();
      _lastSeenAt = $v.lastSeenAt.toBuilder();
      _pushEnabled = $v.pushEnabled;
      _pushFilter = $v.pushFilter.toBuilder();
      _isCurrentDevice = $v.isCurrentDevice;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GSetDevicePushPrefsData_setDevicePushPrefs other) {
    _$v = other as _$GSetDevicePushPrefsData_setDevicePushPrefs;
  }

  @override
  void update(
      void Function(GSetDevicePushPrefsData_setDevicePushPrefsBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GSetDevicePushPrefsData_setDevicePushPrefs build() => _build();

  _$GSetDevicePushPrefsData_setDevicePushPrefs _build() {
    _$GSetDevicePushPrefsData_setDevicePushPrefs _$result;
    try {
      _$result = _$v ??
          _$GSetDevicePushPrefsData_setDevicePushPrefs._(
            G__typename: BuiltValueNullFieldError.checkNotNull(G__typename,
                r'GSetDevicePushPrefsData_setDevicePushPrefs', 'G__typename'),
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'GSetDevicePushPrefsData_setDevicePushPrefs', 'id'),
            displayName: displayName,
            platform: BuiltValueNullFieldError.checkNotNull(platform,
                r'GSetDevicePushPrefsData_setDevicePushPrefs', 'platform'),
            registeredAt: registeredAt.build(),
            lastSeenAt: lastSeenAt.build(),
            pushEnabled: BuiltValueNullFieldError.checkNotNull(pushEnabled,
                r'GSetDevicePushPrefsData_setDevicePushPrefs', 'pushEnabled'),
            pushFilter: pushFilter.build(),
            isCurrentDevice: BuiltValueNullFieldError.checkNotNull(
                isCurrentDevice,
                r'GSetDevicePushPrefsData_setDevicePushPrefs',
                'isCurrentDevice'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'registeredAt';
        registeredAt.build();
        _$failedField = 'lastSeenAt';
        lastSeenAt.build();

        _$failedField = 'pushFilter';
        pushFilter.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GSetDevicePushPrefsData_setDevicePushPrefs',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter
    extends GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter {
  @override
  final String G__typename;
  @override
  final bool assignment;
  @override
  final bool mention;
  @override
  final bool watcher;
  @override
  final bool tagSubscription;
  @override
  final bool dm;

  factory _$GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter(
          [void Function(
                  GSetDevicePushPrefsData_setDevicePushPrefs_pushFilterBuilder)?
              updates]) =>
      (GSetDevicePushPrefsData_setDevicePushPrefs_pushFilterBuilder()
            ..update(updates))
          ._build();

  _$GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter._(
      {required this.G__typename,
      required this.assignment,
      required this.mention,
      required this.watcher,
      required this.tagSubscription,
      required this.dm})
      : super._();
  @override
  GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter rebuild(
          void Function(
                  GSetDevicePushPrefsData_setDevicePushPrefs_pushFilterBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GSetDevicePushPrefsData_setDevicePushPrefs_pushFilterBuilder toBuilder() =>
      GSetDevicePushPrefsData_setDevicePushPrefs_pushFilterBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter &&
        G__typename == other.G__typename &&
        assignment == other.assignment &&
        mention == other.mention &&
        watcher == other.watcher &&
        tagSubscription == other.tagSubscription &&
        dm == other.dm;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, assignment.hashCode);
    _$hash = $jc(_$hash, mention.hashCode);
    _$hash = $jc(_$hash, watcher.hashCode);
    _$hash = $jc(_$hash, tagSubscription.hashCode);
    _$hash = $jc(_$hash, dm.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter')
          ..add('G__typename', G__typename)
          ..add('assignment', assignment)
          ..add('mention', mention)
          ..add('watcher', watcher)
          ..add('tagSubscription', tagSubscription)
          ..add('dm', dm))
        .toString();
  }
}

class GSetDevicePushPrefsData_setDevicePushPrefs_pushFilterBuilder
    implements
        Builder<GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter,
            GSetDevicePushPrefsData_setDevicePushPrefs_pushFilterBuilder> {
  _$GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  bool? _assignment;
  bool? get assignment => _$this._assignment;
  set assignment(bool? assignment) => _$this._assignment = assignment;

  bool? _mention;
  bool? get mention => _$this._mention;
  set mention(bool? mention) => _$this._mention = mention;

  bool? _watcher;
  bool? get watcher => _$this._watcher;
  set watcher(bool? watcher) => _$this._watcher = watcher;

  bool? _tagSubscription;
  bool? get tagSubscription => _$this._tagSubscription;
  set tagSubscription(bool? tagSubscription) =>
      _$this._tagSubscription = tagSubscription;

  bool? _dm;
  bool? get dm => _$this._dm;
  set dm(bool? dm) => _$this._dm = dm;

  GSetDevicePushPrefsData_setDevicePushPrefs_pushFilterBuilder() {
    GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter._initializeBuilder(
        this);
  }

  GSetDevicePushPrefsData_setDevicePushPrefs_pushFilterBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _assignment = $v.assignment;
      _mention = $v.mention;
      _watcher = $v.watcher;
      _tagSubscription = $v.tagSubscription;
      _dm = $v.dm;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter other) {
    _$v = other as _$GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter;
  }

  @override
  void update(
      void Function(
              GSetDevicePushPrefsData_setDevicePushPrefs_pushFilterBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter build() => _build();

  _$GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter _build() {
    final _$result = _$v ??
        _$GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter._(
          G__typename: BuiltValueNullFieldError.checkNotNull(
              G__typename,
              r'GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter',
              'G__typename'),
          assignment: BuiltValueNullFieldError.checkNotNull(
              assignment,
              r'GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter',
              'assignment'),
          mention: BuiltValueNullFieldError.checkNotNull(
              mention,
              r'GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter',
              'mention'),
          watcher: BuiltValueNullFieldError.checkNotNull(
              watcher,
              r'GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter',
              'watcher'),
          tagSubscription: BuiltValueNullFieldError.checkNotNull(
              tagSubscription,
              r'GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter',
              'tagSubscription'),
          dm: BuiltValueNullFieldError.checkNotNull(dm,
              r'GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter', 'dm'),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GUnregisterDeviceData extends GUnregisterDeviceData {
  @override
  final String G__typename;
  @override
  final bool unregisterDevice;

  factory _$GUnregisterDeviceData(
          [void Function(GUnregisterDeviceDataBuilder)? updates]) =>
      (GUnregisterDeviceDataBuilder()..update(updates))._build();

  _$GUnregisterDeviceData._(
      {required this.G__typename, required this.unregisterDevice})
      : super._();
  @override
  GUnregisterDeviceData rebuild(
          void Function(GUnregisterDeviceDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GUnregisterDeviceDataBuilder toBuilder() =>
      GUnregisterDeviceDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GUnregisterDeviceData &&
        G__typename == other.G__typename &&
        unregisterDevice == other.unregisterDevice;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, unregisterDevice.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GUnregisterDeviceData')
          ..add('G__typename', G__typename)
          ..add('unregisterDevice', unregisterDevice))
        .toString();
  }
}

class GUnregisterDeviceDataBuilder
    implements Builder<GUnregisterDeviceData, GUnregisterDeviceDataBuilder> {
  _$GUnregisterDeviceData? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  bool? _unregisterDevice;
  bool? get unregisterDevice => _$this._unregisterDevice;
  set unregisterDevice(bool? unregisterDevice) =>
      _$this._unregisterDevice = unregisterDevice;

  GUnregisterDeviceDataBuilder() {
    GUnregisterDeviceData._initializeBuilder(this);
  }

  GUnregisterDeviceDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _unregisterDevice = $v.unregisterDevice;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GUnregisterDeviceData other) {
    _$v = other as _$GUnregisterDeviceData;
  }

  @override
  void update(void Function(GUnregisterDeviceDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GUnregisterDeviceData build() => _build();

  _$GUnregisterDeviceData _build() {
    final _$result = _$v ??
        _$GUnregisterDeviceData._(
          G__typename: BuiltValueNullFieldError.checkNotNull(
              G__typename, r'GUnregisterDeviceData', 'G__typename'),
          unregisterDevice: BuiltValueNullFieldError.checkNotNull(
              unregisterDevice, r'GUnregisterDeviceData', 'unregisterDevice'),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GReasonPushFilterFieldsData extends GReasonPushFilterFieldsData {
  @override
  final String G__typename;
  @override
  final bool assignment;
  @override
  final bool mention;
  @override
  final bool watcher;
  @override
  final bool tagSubscription;
  @override
  final bool dm;

  factory _$GReasonPushFilterFieldsData(
          [void Function(GReasonPushFilterFieldsDataBuilder)? updates]) =>
      (GReasonPushFilterFieldsDataBuilder()..update(updates))._build();

  _$GReasonPushFilterFieldsData._(
      {required this.G__typename,
      required this.assignment,
      required this.mention,
      required this.watcher,
      required this.tagSubscription,
      required this.dm})
      : super._();
  @override
  GReasonPushFilterFieldsData rebuild(
          void Function(GReasonPushFilterFieldsDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GReasonPushFilterFieldsDataBuilder toBuilder() =>
      GReasonPushFilterFieldsDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GReasonPushFilterFieldsData &&
        G__typename == other.G__typename &&
        assignment == other.assignment &&
        mention == other.mention &&
        watcher == other.watcher &&
        tagSubscription == other.tagSubscription &&
        dm == other.dm;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, assignment.hashCode);
    _$hash = $jc(_$hash, mention.hashCode);
    _$hash = $jc(_$hash, watcher.hashCode);
    _$hash = $jc(_$hash, tagSubscription.hashCode);
    _$hash = $jc(_$hash, dm.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GReasonPushFilterFieldsData')
          ..add('G__typename', G__typename)
          ..add('assignment', assignment)
          ..add('mention', mention)
          ..add('watcher', watcher)
          ..add('tagSubscription', tagSubscription)
          ..add('dm', dm))
        .toString();
  }
}

class GReasonPushFilterFieldsDataBuilder
    implements
        Builder<GReasonPushFilterFieldsData,
            GReasonPushFilterFieldsDataBuilder> {
  _$GReasonPushFilterFieldsData? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  bool? _assignment;
  bool? get assignment => _$this._assignment;
  set assignment(bool? assignment) => _$this._assignment = assignment;

  bool? _mention;
  bool? get mention => _$this._mention;
  set mention(bool? mention) => _$this._mention = mention;

  bool? _watcher;
  bool? get watcher => _$this._watcher;
  set watcher(bool? watcher) => _$this._watcher = watcher;

  bool? _tagSubscription;
  bool? get tagSubscription => _$this._tagSubscription;
  set tagSubscription(bool? tagSubscription) =>
      _$this._tagSubscription = tagSubscription;

  bool? _dm;
  bool? get dm => _$this._dm;
  set dm(bool? dm) => _$this._dm = dm;

  GReasonPushFilterFieldsDataBuilder() {
    GReasonPushFilterFieldsData._initializeBuilder(this);
  }

  GReasonPushFilterFieldsDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _assignment = $v.assignment;
      _mention = $v.mention;
      _watcher = $v.watcher;
      _tagSubscription = $v.tagSubscription;
      _dm = $v.dm;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GReasonPushFilterFieldsData other) {
    _$v = other as _$GReasonPushFilterFieldsData;
  }

  @override
  void update(void Function(GReasonPushFilterFieldsDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GReasonPushFilterFieldsData build() => _build();

  _$GReasonPushFilterFieldsData _build() {
    final _$result = _$v ??
        _$GReasonPushFilterFieldsData._(
          G__typename: BuiltValueNullFieldError.checkNotNull(
              G__typename, r'GReasonPushFilterFieldsData', 'G__typename'),
          assignment: BuiltValueNullFieldError.checkNotNull(
              assignment, r'GReasonPushFilterFieldsData', 'assignment'),
          mention: BuiltValueNullFieldError.checkNotNull(
              mention, r'GReasonPushFilterFieldsData', 'mention'),
          watcher: BuiltValueNullFieldError.checkNotNull(
              watcher, r'GReasonPushFilterFieldsData', 'watcher'),
          tagSubscription: BuiltValueNullFieldError.checkNotNull(
              tagSubscription,
              r'GReasonPushFilterFieldsData',
              'tagSubscription'),
          dm: BuiltValueNullFieldError.checkNotNull(
              dm, r'GReasonPushFilterFieldsData', 'dm'),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GDeviceFieldsData extends GDeviceFieldsData {
  @override
  final String G__typename;
  @override
  final String id;
  @override
  final String? displayName;
  @override
  final _i2.GDevicePlatform platform;
  @override
  final _i2.GTime registeredAt;
  @override
  final _i2.GTime lastSeenAt;
  @override
  final bool pushEnabled;
  @override
  final GDeviceFieldsData_pushFilter pushFilter;
  @override
  final bool isCurrentDevice;

  factory _$GDeviceFieldsData(
          [void Function(GDeviceFieldsDataBuilder)? updates]) =>
      (GDeviceFieldsDataBuilder()..update(updates))._build();

  _$GDeviceFieldsData._(
      {required this.G__typename,
      required this.id,
      this.displayName,
      required this.platform,
      required this.registeredAt,
      required this.lastSeenAt,
      required this.pushEnabled,
      required this.pushFilter,
      required this.isCurrentDevice})
      : super._();
  @override
  GDeviceFieldsData rebuild(void Function(GDeviceFieldsDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GDeviceFieldsDataBuilder toBuilder() =>
      GDeviceFieldsDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GDeviceFieldsData &&
        G__typename == other.G__typename &&
        id == other.id &&
        displayName == other.displayName &&
        platform == other.platform &&
        registeredAt == other.registeredAt &&
        lastSeenAt == other.lastSeenAt &&
        pushEnabled == other.pushEnabled &&
        pushFilter == other.pushFilter &&
        isCurrentDevice == other.isCurrentDevice;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jc(_$hash, platform.hashCode);
    _$hash = $jc(_$hash, registeredAt.hashCode);
    _$hash = $jc(_$hash, lastSeenAt.hashCode);
    _$hash = $jc(_$hash, pushEnabled.hashCode);
    _$hash = $jc(_$hash, pushFilter.hashCode);
    _$hash = $jc(_$hash, isCurrentDevice.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GDeviceFieldsData')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('displayName', displayName)
          ..add('platform', platform)
          ..add('registeredAt', registeredAt)
          ..add('lastSeenAt', lastSeenAt)
          ..add('pushEnabled', pushEnabled)
          ..add('pushFilter', pushFilter)
          ..add('isCurrentDevice', isCurrentDevice))
        .toString();
  }
}

class GDeviceFieldsDataBuilder
    implements Builder<GDeviceFieldsData, GDeviceFieldsDataBuilder> {
  _$GDeviceFieldsData? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _displayName;
  String? get displayName => _$this._displayName;
  set displayName(String? displayName) => _$this._displayName = displayName;

  _i2.GDevicePlatform? _platform;
  _i2.GDevicePlatform? get platform => _$this._platform;
  set platform(_i2.GDevicePlatform? platform) => _$this._platform = platform;

  _i2.GTimeBuilder? _registeredAt;
  _i2.GTimeBuilder get registeredAt =>
      _$this._registeredAt ??= _i2.GTimeBuilder();
  set registeredAt(_i2.GTimeBuilder? registeredAt) =>
      _$this._registeredAt = registeredAt;

  _i2.GTimeBuilder? _lastSeenAt;
  _i2.GTimeBuilder get lastSeenAt => _$this._lastSeenAt ??= _i2.GTimeBuilder();
  set lastSeenAt(_i2.GTimeBuilder? lastSeenAt) =>
      _$this._lastSeenAt = lastSeenAt;

  bool? _pushEnabled;
  bool? get pushEnabled => _$this._pushEnabled;
  set pushEnabled(bool? pushEnabled) => _$this._pushEnabled = pushEnabled;

  GDeviceFieldsData_pushFilterBuilder? _pushFilter;
  GDeviceFieldsData_pushFilterBuilder get pushFilter =>
      _$this._pushFilter ??= GDeviceFieldsData_pushFilterBuilder();
  set pushFilter(GDeviceFieldsData_pushFilterBuilder? pushFilter) =>
      _$this._pushFilter = pushFilter;

  bool? _isCurrentDevice;
  bool? get isCurrentDevice => _$this._isCurrentDevice;
  set isCurrentDevice(bool? isCurrentDevice) =>
      _$this._isCurrentDevice = isCurrentDevice;

  GDeviceFieldsDataBuilder() {
    GDeviceFieldsData._initializeBuilder(this);
  }

  GDeviceFieldsDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _displayName = $v.displayName;
      _platform = $v.platform;
      _registeredAt = $v.registeredAt.toBuilder();
      _lastSeenAt = $v.lastSeenAt.toBuilder();
      _pushEnabled = $v.pushEnabled;
      _pushFilter = $v.pushFilter.toBuilder();
      _isCurrentDevice = $v.isCurrentDevice;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GDeviceFieldsData other) {
    _$v = other as _$GDeviceFieldsData;
  }

  @override
  void update(void Function(GDeviceFieldsDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GDeviceFieldsData build() => _build();

  _$GDeviceFieldsData _build() {
    _$GDeviceFieldsData _$result;
    try {
      _$result = _$v ??
          _$GDeviceFieldsData._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename, r'GDeviceFieldsData', 'G__typename'),
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'GDeviceFieldsData', 'id'),
            displayName: displayName,
            platform: BuiltValueNullFieldError.checkNotNull(
                platform, r'GDeviceFieldsData', 'platform'),
            registeredAt: registeredAt.build(),
            lastSeenAt: lastSeenAt.build(),
            pushEnabled: BuiltValueNullFieldError.checkNotNull(
                pushEnabled, r'GDeviceFieldsData', 'pushEnabled'),
            pushFilter: pushFilter.build(),
            isCurrentDevice: BuiltValueNullFieldError.checkNotNull(
                isCurrentDevice, r'GDeviceFieldsData', 'isCurrentDevice'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'registeredAt';
        registeredAt.build();
        _$failedField = 'lastSeenAt';
        lastSeenAt.build();

        _$failedField = 'pushFilter';
        pushFilter.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GDeviceFieldsData', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GDeviceFieldsData_pushFilter extends GDeviceFieldsData_pushFilter {
  @override
  final String G__typename;
  @override
  final bool assignment;
  @override
  final bool mention;
  @override
  final bool watcher;
  @override
  final bool tagSubscription;
  @override
  final bool dm;

  factory _$GDeviceFieldsData_pushFilter(
          [void Function(GDeviceFieldsData_pushFilterBuilder)? updates]) =>
      (GDeviceFieldsData_pushFilterBuilder()..update(updates))._build();

  _$GDeviceFieldsData_pushFilter._(
      {required this.G__typename,
      required this.assignment,
      required this.mention,
      required this.watcher,
      required this.tagSubscription,
      required this.dm})
      : super._();
  @override
  GDeviceFieldsData_pushFilter rebuild(
          void Function(GDeviceFieldsData_pushFilterBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GDeviceFieldsData_pushFilterBuilder toBuilder() =>
      GDeviceFieldsData_pushFilterBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GDeviceFieldsData_pushFilter &&
        G__typename == other.G__typename &&
        assignment == other.assignment &&
        mention == other.mention &&
        watcher == other.watcher &&
        tagSubscription == other.tagSubscription &&
        dm == other.dm;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, assignment.hashCode);
    _$hash = $jc(_$hash, mention.hashCode);
    _$hash = $jc(_$hash, watcher.hashCode);
    _$hash = $jc(_$hash, tagSubscription.hashCode);
    _$hash = $jc(_$hash, dm.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GDeviceFieldsData_pushFilter')
          ..add('G__typename', G__typename)
          ..add('assignment', assignment)
          ..add('mention', mention)
          ..add('watcher', watcher)
          ..add('tagSubscription', tagSubscription)
          ..add('dm', dm))
        .toString();
  }
}

class GDeviceFieldsData_pushFilterBuilder
    implements
        Builder<GDeviceFieldsData_pushFilter,
            GDeviceFieldsData_pushFilterBuilder> {
  _$GDeviceFieldsData_pushFilter? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  bool? _assignment;
  bool? get assignment => _$this._assignment;
  set assignment(bool? assignment) => _$this._assignment = assignment;

  bool? _mention;
  bool? get mention => _$this._mention;
  set mention(bool? mention) => _$this._mention = mention;

  bool? _watcher;
  bool? get watcher => _$this._watcher;
  set watcher(bool? watcher) => _$this._watcher = watcher;

  bool? _tagSubscription;
  bool? get tagSubscription => _$this._tagSubscription;
  set tagSubscription(bool? tagSubscription) =>
      _$this._tagSubscription = tagSubscription;

  bool? _dm;
  bool? get dm => _$this._dm;
  set dm(bool? dm) => _$this._dm = dm;

  GDeviceFieldsData_pushFilterBuilder() {
    GDeviceFieldsData_pushFilter._initializeBuilder(this);
  }

  GDeviceFieldsData_pushFilterBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _assignment = $v.assignment;
      _mention = $v.mention;
      _watcher = $v.watcher;
      _tagSubscription = $v.tagSubscription;
      _dm = $v.dm;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GDeviceFieldsData_pushFilter other) {
    _$v = other as _$GDeviceFieldsData_pushFilter;
  }

  @override
  void update(void Function(GDeviceFieldsData_pushFilterBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GDeviceFieldsData_pushFilter build() => _build();

  _$GDeviceFieldsData_pushFilter _build() {
    final _$result = _$v ??
        _$GDeviceFieldsData_pushFilter._(
          G__typename: BuiltValueNullFieldError.checkNotNull(
              G__typename, r'GDeviceFieldsData_pushFilter', 'G__typename'),
          assignment: BuiltValueNullFieldError.checkNotNull(
              assignment, r'GDeviceFieldsData_pushFilter', 'assignment'),
          mention: BuiltValueNullFieldError.checkNotNull(
              mention, r'GDeviceFieldsData_pushFilter', 'mention'),
          watcher: BuiltValueNullFieldError.checkNotNull(
              watcher, r'GDeviceFieldsData_pushFilter', 'watcher'),
          tagSubscription: BuiltValueNullFieldError.checkNotNull(
              tagSubscription,
              r'GDeviceFieldsData_pushFilter',
              'tagSubscription'),
          dm: BuiltValueNullFieldError.checkNotNull(
              dm, r'GDeviceFieldsData_pushFilter', 'dm'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
