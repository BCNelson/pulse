// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:pulse/graphql/__generated__/schema.schema.gql.dart' as _i2;
import 'package:pulse/graphql/__generated__/serializers.gql.dart' as _i1;

part 'notification_preferences.var.gql.g.dart';

abstract class GMyNotificationPreferencesVars
    implements
        Built<GMyNotificationPreferencesVars,
            GMyNotificationPreferencesVarsBuilder> {
  GMyNotificationPreferencesVars._();

  factory GMyNotificationPreferencesVars(
          [void Function(GMyNotificationPreferencesVarsBuilder b) updates]) =
      _$GMyNotificationPreferencesVars;

  static Serializer<GMyNotificationPreferencesVars> get serializer =>
      _$gMyNotificationPreferencesVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyNotificationPreferencesVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyNotificationPreferencesVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMyNotificationPreferencesVars.serializer,
        json,
      );
}

abstract class GMyTagNotificationOverridesVars
    implements
        Built<GMyTagNotificationOverridesVars,
            GMyTagNotificationOverridesVarsBuilder> {
  GMyTagNotificationOverridesVars._();

  factory GMyTagNotificationOverridesVars(
          [void Function(GMyTagNotificationOverridesVarsBuilder b) updates]) =
      _$GMyTagNotificationOverridesVars;

  static Serializer<GMyTagNotificationOverridesVars> get serializer =>
      _$gMyTagNotificationOverridesVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyTagNotificationOverridesVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyTagNotificationOverridesVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMyTagNotificationOverridesVars.serializer,
        json,
      );
}

abstract class GMyTagNotificationOverrideVars
    implements
        Built<GMyTagNotificationOverrideVars,
            GMyTagNotificationOverrideVarsBuilder> {
  GMyTagNotificationOverrideVars._();

  factory GMyTagNotificationOverrideVars(
          [void Function(GMyTagNotificationOverrideVarsBuilder b) updates]) =
      _$GMyTagNotificationOverrideVars;

  String get tagId;
  static Serializer<GMyTagNotificationOverrideVars> get serializer =>
      _$gMyTagNotificationOverrideVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyTagNotificationOverrideVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyTagNotificationOverrideVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMyTagNotificationOverrideVars.serializer,
        json,
      );
}

abstract class GSetNotificationPreferencesVars
    implements
        Built<GSetNotificationPreferencesVars,
            GSetNotificationPreferencesVarsBuilder> {
  GSetNotificationPreferencesVars._();

  factory GSetNotificationPreferencesVars(
          [void Function(GSetNotificationPreferencesVarsBuilder b) updates]) =
      _$GSetNotificationPreferencesVars;

  _i2.GSetNotificationPreferencesInput get input;
  static Serializer<GSetNotificationPreferencesVars> get serializer =>
      _$gSetNotificationPreferencesVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSetNotificationPreferencesVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSetNotificationPreferencesVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GSetNotificationPreferencesVars.serializer,
        json,
      );
}

abstract class GSetTagNotificationOverrideVars
    implements
        Built<GSetTagNotificationOverrideVars,
            GSetTagNotificationOverrideVarsBuilder> {
  GSetTagNotificationOverrideVars._();

  factory GSetTagNotificationOverrideVars(
          [void Function(GSetTagNotificationOverrideVarsBuilder b) updates]) =
      _$GSetTagNotificationOverrideVars;

  _i2.GSetTagNotificationOverrideInput get input;
  static Serializer<GSetTagNotificationOverrideVars> get serializer =>
      _$gSetTagNotificationOverrideVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSetTagNotificationOverrideVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSetTagNotificationOverrideVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GSetTagNotificationOverrideVars.serializer,
        json,
      );
}

abstract class GClearTagNotificationOverrideVars
    implements
        Built<GClearTagNotificationOverrideVars,
            GClearTagNotificationOverrideVarsBuilder> {
  GClearTagNotificationOverrideVars._();

  factory GClearTagNotificationOverrideVars(
          [void Function(GClearTagNotificationOverrideVarsBuilder b) updates]) =
      _$GClearTagNotificationOverrideVars;

  String get tagId;
  static Serializer<GClearTagNotificationOverrideVars> get serializer =>
      _$gClearTagNotificationOverrideVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GClearTagNotificationOverrideVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GClearTagNotificationOverrideVars? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GClearTagNotificationOverrideVars.serializer,
        json,
      );
}

abstract class GSnoozeNotificationsVars
    implements
        Built<GSnoozeNotificationsVars, GSnoozeNotificationsVarsBuilder> {
  GSnoozeNotificationsVars._();

  factory GSnoozeNotificationsVars(
          [void Function(GSnoozeNotificationsVarsBuilder b) updates]) =
      _$GSnoozeNotificationsVars;

  _i2.GTime get until;
  static Serializer<GSnoozeNotificationsVars> get serializer =>
      _$gSnoozeNotificationsVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSnoozeNotificationsVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSnoozeNotificationsVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GSnoozeNotificationsVars.serializer,
        json,
      );
}

abstract class GCancelSnoozeVars
    implements Built<GCancelSnoozeVars, GCancelSnoozeVarsBuilder> {
  GCancelSnoozeVars._();

  factory GCancelSnoozeVars(
          [void Function(GCancelSnoozeVarsBuilder b) updates]) =
      _$GCancelSnoozeVars;

  static Serializer<GCancelSnoozeVars> get serializer =>
      _$gCancelSnoozeVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GCancelSnoozeVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GCancelSnoozeVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GCancelSnoozeVars.serializer,
        json,
      );
}

abstract class GChannelPrefsFieldsVars
    implements Built<GChannelPrefsFieldsVars, GChannelPrefsFieldsVarsBuilder> {
  GChannelPrefsFieldsVars._();

  factory GChannelPrefsFieldsVars(
          [void Function(GChannelPrefsFieldsVarsBuilder b) updates]) =
      _$GChannelPrefsFieldsVars;

  static Serializer<GChannelPrefsFieldsVars> get serializer =>
      _$gChannelPrefsFieldsVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GChannelPrefsFieldsVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GChannelPrefsFieldsVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GChannelPrefsFieldsVars.serializer,
        json,
      );
}

abstract class GReasonChannelMatrixFieldsVars
    implements
        Built<GReasonChannelMatrixFieldsVars,
            GReasonChannelMatrixFieldsVarsBuilder> {
  GReasonChannelMatrixFieldsVars._();

  factory GReasonChannelMatrixFieldsVars(
          [void Function(GReasonChannelMatrixFieldsVarsBuilder b) updates]) =
      _$GReasonChannelMatrixFieldsVars;

  static Serializer<GReasonChannelMatrixFieldsVars> get serializer =>
      _$gReasonChannelMatrixFieldsVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GReasonChannelMatrixFieldsVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GReasonChannelMatrixFieldsVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GReasonChannelMatrixFieldsVars.serializer,
        json,
      );
}

abstract class GQuietHoursFieldsVars
    implements Built<GQuietHoursFieldsVars, GQuietHoursFieldsVarsBuilder> {
  GQuietHoursFieldsVars._();

  factory GQuietHoursFieldsVars(
          [void Function(GQuietHoursFieldsVarsBuilder b) updates]) =
      _$GQuietHoursFieldsVars;

  static Serializer<GQuietHoursFieldsVars> get serializer =>
      _$gQuietHoursFieldsVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GQuietHoursFieldsVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GQuietHoursFieldsVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GQuietHoursFieldsVars.serializer,
        json,
      );
}

abstract class GNotificationPreferencesFieldsVars
    implements
        Built<GNotificationPreferencesFieldsVars,
            GNotificationPreferencesFieldsVarsBuilder> {
  GNotificationPreferencesFieldsVars._();

  factory GNotificationPreferencesFieldsVars(
      [void Function(GNotificationPreferencesFieldsVarsBuilder b)
          updates]) = _$GNotificationPreferencesFieldsVars;

  static Serializer<GNotificationPreferencesFieldsVars> get serializer =>
      _$gNotificationPreferencesFieldsVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GNotificationPreferencesFieldsVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GNotificationPreferencesFieldsVars? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GNotificationPreferencesFieldsVars.serializer,
        json,
      );
}

abstract class GTagNotificationOverrideFieldsVars
    implements
        Built<GTagNotificationOverrideFieldsVars,
            GTagNotificationOverrideFieldsVarsBuilder> {
  GTagNotificationOverrideFieldsVars._();

  factory GTagNotificationOverrideFieldsVars(
      [void Function(GTagNotificationOverrideFieldsVarsBuilder b)
          updates]) = _$GTagNotificationOverrideFieldsVars;

  static Serializer<GTagNotificationOverrideFieldsVars> get serializer =>
      _$gTagNotificationOverrideFieldsVarsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GTagNotificationOverrideFieldsVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GTagNotificationOverrideFieldsVars? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GTagNotificationOverrideFieldsVars.serializer,
        json,
      );
}
