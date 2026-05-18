// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:pulse/graphql/__generated__/schema.schema.gql.dart' as _i2;
import 'package:pulse/graphql/__generated__/serializers.gql.dart' as _i1;

part 'devices.data.gql.g.dart';

abstract class GMyDevicesData
    implements Built<GMyDevicesData, GMyDevicesDataBuilder> {
  GMyDevicesData._();

  factory GMyDevicesData([void Function(GMyDevicesDataBuilder b) updates]) =
      _$GMyDevicesData;

  static void _initializeBuilder(GMyDevicesDataBuilder b) =>
      b..G__typename = 'Query';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  BuiltList<GMyDevicesData_myDevices> get myDevices;
  static Serializer<GMyDevicesData> get serializer =>
      _$gMyDevicesDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyDevicesData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyDevicesData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMyDevicesData.serializer,
        json,
      );
}

abstract class GMyDevicesData_myDevices
    implements
        Built<GMyDevicesData_myDevices, GMyDevicesData_myDevicesBuilder>,
        GDeviceFields {
  GMyDevicesData_myDevices._();

  factory GMyDevicesData_myDevices(
          [void Function(GMyDevicesData_myDevicesBuilder b) updates]) =
      _$GMyDevicesData_myDevices;

  static void _initializeBuilder(GMyDevicesData_myDevicesBuilder b) =>
      b..G__typename = 'Device';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String? get displayName;
  @override
  _i2.GDevicePlatform get platform;
  @override
  _i2.GTime get registeredAt;
  @override
  _i2.GTime get lastSeenAt;
  @override
  bool get pushEnabled;
  @override
  GMyDevicesData_myDevices_pushFilter get pushFilter;
  @override
  bool get isCurrentDevice;
  static Serializer<GMyDevicesData_myDevices> get serializer =>
      _$gMyDevicesDataMyDevicesSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyDevicesData_myDevices.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyDevicesData_myDevices? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMyDevicesData_myDevices.serializer,
        json,
      );
}

abstract class GMyDevicesData_myDevices_pushFilter
    implements
        Built<GMyDevicesData_myDevices_pushFilter,
            GMyDevicesData_myDevices_pushFilterBuilder>,
        GDeviceFields_pushFilter,
        GReasonPushFilterFields {
  GMyDevicesData_myDevices_pushFilter._();

  factory GMyDevicesData_myDevices_pushFilter(
      [void Function(GMyDevicesData_myDevices_pushFilterBuilder b)
          updates]) = _$GMyDevicesData_myDevices_pushFilter;

  static void _initializeBuilder(
          GMyDevicesData_myDevices_pushFilterBuilder b) =>
      b..G__typename = 'ReasonPushFilter';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get assignment;
  @override
  bool get mention;
  @override
  bool get watcher;
  @override
  bool get tagSubscription;
  @override
  bool get dm;
  static Serializer<GMyDevicesData_myDevices_pushFilter> get serializer =>
      _$gMyDevicesDataMyDevicesPushFilterSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyDevicesData_myDevices_pushFilter.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyDevicesData_myDevices_pushFilter? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMyDevicesData_myDevices_pushFilter.serializer,
        json,
      );
}

abstract class GRenameDeviceData
    implements Built<GRenameDeviceData, GRenameDeviceDataBuilder> {
  GRenameDeviceData._();

  factory GRenameDeviceData(
          [void Function(GRenameDeviceDataBuilder b) updates]) =
      _$GRenameDeviceData;

  static void _initializeBuilder(GRenameDeviceDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GRenameDeviceData_renameDevice get renameDevice;
  static Serializer<GRenameDeviceData> get serializer =>
      _$gRenameDeviceDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GRenameDeviceData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GRenameDeviceData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GRenameDeviceData.serializer,
        json,
      );
}

abstract class GRenameDeviceData_renameDevice
    implements
        Built<GRenameDeviceData_renameDevice,
            GRenameDeviceData_renameDeviceBuilder>,
        GDeviceFields {
  GRenameDeviceData_renameDevice._();

  factory GRenameDeviceData_renameDevice(
          [void Function(GRenameDeviceData_renameDeviceBuilder b) updates]) =
      _$GRenameDeviceData_renameDevice;

  static void _initializeBuilder(GRenameDeviceData_renameDeviceBuilder b) =>
      b..G__typename = 'Device';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String? get displayName;
  @override
  _i2.GDevicePlatform get platform;
  @override
  _i2.GTime get registeredAt;
  @override
  _i2.GTime get lastSeenAt;
  @override
  bool get pushEnabled;
  @override
  GRenameDeviceData_renameDevice_pushFilter get pushFilter;
  @override
  bool get isCurrentDevice;
  static Serializer<GRenameDeviceData_renameDevice> get serializer =>
      _$gRenameDeviceDataRenameDeviceSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GRenameDeviceData_renameDevice.serializer,
        this,
      ) as Map<String, dynamic>);

  static GRenameDeviceData_renameDevice? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GRenameDeviceData_renameDevice.serializer,
        json,
      );
}

abstract class GRenameDeviceData_renameDevice_pushFilter
    implements
        Built<GRenameDeviceData_renameDevice_pushFilter,
            GRenameDeviceData_renameDevice_pushFilterBuilder>,
        GDeviceFields_pushFilter,
        GReasonPushFilterFields {
  GRenameDeviceData_renameDevice_pushFilter._();

  factory GRenameDeviceData_renameDevice_pushFilter(
      [void Function(GRenameDeviceData_renameDevice_pushFilterBuilder b)
          updates]) = _$GRenameDeviceData_renameDevice_pushFilter;

  static void _initializeBuilder(
          GRenameDeviceData_renameDevice_pushFilterBuilder b) =>
      b..G__typename = 'ReasonPushFilter';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get assignment;
  @override
  bool get mention;
  @override
  bool get watcher;
  @override
  bool get tagSubscription;
  @override
  bool get dm;
  static Serializer<GRenameDeviceData_renameDevice_pushFilter> get serializer =>
      _$gRenameDeviceDataRenameDevicePushFilterSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GRenameDeviceData_renameDevice_pushFilter.serializer,
        this,
      ) as Map<String, dynamic>);

  static GRenameDeviceData_renameDevice_pushFilter? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GRenameDeviceData_renameDevice_pushFilter.serializer,
        json,
      );
}

abstract class GSetDevicePushPrefsData
    implements Built<GSetDevicePushPrefsData, GSetDevicePushPrefsDataBuilder> {
  GSetDevicePushPrefsData._();

  factory GSetDevicePushPrefsData(
          [void Function(GSetDevicePushPrefsDataBuilder b) updates]) =
      _$GSetDevicePushPrefsData;

  static void _initializeBuilder(GSetDevicePushPrefsDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GSetDevicePushPrefsData_setDevicePushPrefs get setDevicePushPrefs;
  static Serializer<GSetDevicePushPrefsData> get serializer =>
      _$gSetDevicePushPrefsDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSetDevicePushPrefsData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSetDevicePushPrefsData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GSetDevicePushPrefsData.serializer,
        json,
      );
}

abstract class GSetDevicePushPrefsData_setDevicePushPrefs
    implements
        Built<GSetDevicePushPrefsData_setDevicePushPrefs,
            GSetDevicePushPrefsData_setDevicePushPrefsBuilder>,
        GDeviceFields {
  GSetDevicePushPrefsData_setDevicePushPrefs._();

  factory GSetDevicePushPrefsData_setDevicePushPrefs(
      [void Function(GSetDevicePushPrefsData_setDevicePushPrefsBuilder b)
          updates]) = _$GSetDevicePushPrefsData_setDevicePushPrefs;

  static void _initializeBuilder(
          GSetDevicePushPrefsData_setDevicePushPrefsBuilder b) =>
      b..G__typename = 'Device';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String? get displayName;
  @override
  _i2.GDevicePlatform get platform;
  @override
  _i2.GTime get registeredAt;
  @override
  _i2.GTime get lastSeenAt;
  @override
  bool get pushEnabled;
  @override
  GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter get pushFilter;
  @override
  bool get isCurrentDevice;
  static Serializer<GSetDevicePushPrefsData_setDevicePushPrefs>
      get serializer => _$gSetDevicePushPrefsDataSetDevicePushPrefsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSetDevicePushPrefsData_setDevicePushPrefs.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSetDevicePushPrefsData_setDevicePushPrefs? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GSetDevicePushPrefsData_setDevicePushPrefs.serializer,
        json,
      );
}

abstract class GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter
    implements
        Built<GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter,
            GSetDevicePushPrefsData_setDevicePushPrefs_pushFilterBuilder>,
        GDeviceFields_pushFilter,
        GReasonPushFilterFields {
  GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter._();

  factory GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter(
      [void Function(
              GSetDevicePushPrefsData_setDevicePushPrefs_pushFilterBuilder b)
          updates]) = _$GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter;

  static void _initializeBuilder(
          GSetDevicePushPrefsData_setDevicePushPrefs_pushFilterBuilder b) =>
      b..G__typename = 'ReasonPushFilter';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get assignment;
  @override
  bool get mention;
  @override
  bool get watcher;
  @override
  bool get tagSubscription;
  @override
  bool get dm;
  static Serializer<GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter>
      get serializer =>
          _$gSetDevicePushPrefsDataSetDevicePushPrefsPushFilterSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter.serializer,
        json,
      );
}

abstract class GUnregisterDeviceData
    implements Built<GUnregisterDeviceData, GUnregisterDeviceDataBuilder> {
  GUnregisterDeviceData._();

  factory GUnregisterDeviceData(
          [void Function(GUnregisterDeviceDataBuilder b) updates]) =
      _$GUnregisterDeviceData;

  static void _initializeBuilder(GUnregisterDeviceDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  bool get unregisterDevice;
  static Serializer<GUnregisterDeviceData> get serializer =>
      _$gUnregisterDeviceDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GUnregisterDeviceData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GUnregisterDeviceData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GUnregisterDeviceData.serializer,
        json,
      );
}

abstract class GReasonPushFilterFields {
  String get G__typename;
  bool get assignment;
  bool get mention;
  bool get watcher;
  bool get tagSubscription;
  bool get dm;
  Map<String, dynamic> toJson();
}

abstract class GReasonPushFilterFieldsData
    implements
        Built<GReasonPushFilterFieldsData, GReasonPushFilterFieldsDataBuilder>,
        GReasonPushFilterFields {
  GReasonPushFilterFieldsData._();

  factory GReasonPushFilterFieldsData(
          [void Function(GReasonPushFilterFieldsDataBuilder b) updates]) =
      _$GReasonPushFilterFieldsData;

  static void _initializeBuilder(GReasonPushFilterFieldsDataBuilder b) =>
      b..G__typename = 'ReasonPushFilter';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get assignment;
  @override
  bool get mention;
  @override
  bool get watcher;
  @override
  bool get tagSubscription;
  @override
  bool get dm;
  static Serializer<GReasonPushFilterFieldsData> get serializer =>
      _$gReasonPushFilterFieldsDataSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GReasonPushFilterFieldsData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GReasonPushFilterFieldsData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GReasonPushFilterFieldsData.serializer,
        json,
      );
}

abstract class GDeviceFields {
  String get G__typename;
  String get id;
  String? get displayName;
  _i2.GDevicePlatform get platform;
  _i2.GTime get registeredAt;
  _i2.GTime get lastSeenAt;
  bool get pushEnabled;
  GDeviceFields_pushFilter get pushFilter;
  bool get isCurrentDevice;
  Map<String, dynamic> toJson();
}

abstract class GDeviceFields_pushFilter implements GReasonPushFilterFields {
  @override
  String get G__typename;
  @override
  bool get assignment;
  @override
  bool get mention;
  @override
  bool get watcher;
  @override
  bool get tagSubscription;
  @override
  bool get dm;
  @override
  Map<String, dynamic> toJson();
}

abstract class GDeviceFieldsData
    implements
        Built<GDeviceFieldsData, GDeviceFieldsDataBuilder>,
        GDeviceFields {
  GDeviceFieldsData._();

  factory GDeviceFieldsData(
          [void Function(GDeviceFieldsDataBuilder b) updates]) =
      _$GDeviceFieldsData;

  static void _initializeBuilder(GDeviceFieldsDataBuilder b) =>
      b..G__typename = 'Device';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String? get displayName;
  @override
  _i2.GDevicePlatform get platform;
  @override
  _i2.GTime get registeredAt;
  @override
  _i2.GTime get lastSeenAt;
  @override
  bool get pushEnabled;
  @override
  GDeviceFieldsData_pushFilter get pushFilter;
  @override
  bool get isCurrentDevice;
  static Serializer<GDeviceFieldsData> get serializer =>
      _$gDeviceFieldsDataSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GDeviceFieldsData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GDeviceFieldsData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GDeviceFieldsData.serializer,
        json,
      );
}

abstract class GDeviceFieldsData_pushFilter
    implements
        Built<GDeviceFieldsData_pushFilter,
            GDeviceFieldsData_pushFilterBuilder>,
        GDeviceFields_pushFilter,
        GReasonPushFilterFields {
  GDeviceFieldsData_pushFilter._();

  factory GDeviceFieldsData_pushFilter(
          [void Function(GDeviceFieldsData_pushFilterBuilder b) updates]) =
      _$GDeviceFieldsData_pushFilter;

  static void _initializeBuilder(GDeviceFieldsData_pushFilterBuilder b) =>
      b..G__typename = 'ReasonPushFilter';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get assignment;
  @override
  bool get mention;
  @override
  bool get watcher;
  @override
  bool get tagSubscription;
  @override
  bool get dm;
  static Serializer<GDeviceFieldsData_pushFilter> get serializer =>
      _$gDeviceFieldsDataPushFilterSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GDeviceFieldsData_pushFilter.serializer,
        this,
      ) as Map<String, dynamic>);

  static GDeviceFieldsData_pushFilter? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GDeviceFieldsData_pushFilter.serializer,
        json,
      );
}
