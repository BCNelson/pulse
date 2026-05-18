// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:pulse/graphql/__generated__/schema.schema.gql.dart' as _i2;
import 'package:pulse/graphql/__generated__/serializers.gql.dart' as _i1;

part 'devices.var.gql.g.dart';

abstract class GMyDevicesVars
    implements Built<GMyDevicesVars, GMyDevicesVarsBuilder> {
  GMyDevicesVars._();

  factory GMyDevicesVars([void Function(GMyDevicesVarsBuilder b) updates]) =
      _$GMyDevicesVars;

  static Serializer<GMyDevicesVars> get serializer =>
      _$gMyDevicesVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyDevicesVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyDevicesVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMyDevicesVars.serializer,
        json,
      );
}

abstract class GRenameDeviceVars
    implements Built<GRenameDeviceVars, GRenameDeviceVarsBuilder> {
  GRenameDeviceVars._();

  factory GRenameDeviceVars(
          [void Function(GRenameDeviceVarsBuilder b) updates]) =
      _$GRenameDeviceVars;

  String get deviceId;
  String get displayName;
  static Serializer<GRenameDeviceVars> get serializer =>
      _$gRenameDeviceVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GRenameDeviceVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GRenameDeviceVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GRenameDeviceVars.serializer,
        json,
      );
}

abstract class GSetDevicePushPrefsVars
    implements Built<GSetDevicePushPrefsVars, GSetDevicePushPrefsVarsBuilder> {
  GSetDevicePushPrefsVars._();

  factory GSetDevicePushPrefsVars(
          [void Function(GSetDevicePushPrefsVarsBuilder b) updates]) =
      _$GSetDevicePushPrefsVars;

  _i2.GSetDevicePushPrefsInput get input;
  static Serializer<GSetDevicePushPrefsVars> get serializer =>
      _$gSetDevicePushPrefsVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSetDevicePushPrefsVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSetDevicePushPrefsVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GSetDevicePushPrefsVars.serializer,
        json,
      );
}

abstract class GUnregisterDeviceVars
    implements Built<GUnregisterDeviceVars, GUnregisterDeviceVarsBuilder> {
  GUnregisterDeviceVars._();

  factory GUnregisterDeviceVars(
          [void Function(GUnregisterDeviceVarsBuilder b) updates]) =
      _$GUnregisterDeviceVars;

  String get deviceId;
  static Serializer<GUnregisterDeviceVars> get serializer =>
      _$gUnregisterDeviceVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GUnregisterDeviceVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GUnregisterDeviceVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GUnregisterDeviceVars.serializer,
        json,
      );
}

abstract class GReasonPushFilterFieldsVars
    implements
        Built<GReasonPushFilterFieldsVars, GReasonPushFilterFieldsVarsBuilder> {
  GReasonPushFilterFieldsVars._();

  factory GReasonPushFilterFieldsVars(
          [void Function(GReasonPushFilterFieldsVarsBuilder b) updates]) =
      _$GReasonPushFilterFieldsVars;

  static Serializer<GReasonPushFilterFieldsVars> get serializer =>
      _$gReasonPushFilterFieldsVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GReasonPushFilterFieldsVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GReasonPushFilterFieldsVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GReasonPushFilterFieldsVars.serializer,
        json,
      );
}

abstract class GDeviceFieldsVars
    implements Built<GDeviceFieldsVars, GDeviceFieldsVarsBuilder> {
  GDeviceFieldsVars._();

  factory GDeviceFieldsVars(
          [void Function(GDeviceFieldsVarsBuilder b) updates]) =
      _$GDeviceFieldsVars;

  static Serializer<GDeviceFieldsVars> get serializer =>
      _$gDeviceFieldsVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GDeviceFieldsVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GDeviceFieldsVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GDeviceFieldsVars.serializer,
        json,
      );
}
