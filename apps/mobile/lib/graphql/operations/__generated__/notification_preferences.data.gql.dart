// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:pulse/graphql/__generated__/schema.schema.gql.dart' as _i2;
import 'package:pulse/graphql/__generated__/serializers.gql.dart' as _i1;

part 'notification_preferences.data.gql.g.dart';

abstract class GMyNotificationPreferencesData
    implements
        Built<GMyNotificationPreferencesData,
            GMyNotificationPreferencesDataBuilder> {
  GMyNotificationPreferencesData._();

  factory GMyNotificationPreferencesData(
          [void Function(GMyNotificationPreferencesDataBuilder b) updates]) =
      _$GMyNotificationPreferencesData;

  static void _initializeBuilder(GMyNotificationPreferencesDataBuilder b) =>
      b..G__typename = 'Query';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GMyNotificationPreferencesData_myNotificationPreferences
      get myNotificationPreferences;
  static Serializer<GMyNotificationPreferencesData> get serializer =>
      _$gMyNotificationPreferencesDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyNotificationPreferencesData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyNotificationPreferencesData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMyNotificationPreferencesData.serializer,
        json,
      );
}

abstract class GMyNotificationPreferencesData_myNotificationPreferences
    implements
        Built<GMyNotificationPreferencesData_myNotificationPreferences,
            GMyNotificationPreferencesData_myNotificationPreferencesBuilder>,
        GNotificationPreferencesFields {
  GMyNotificationPreferencesData_myNotificationPreferences._();

  factory GMyNotificationPreferencesData_myNotificationPreferences(
      [void Function(
              GMyNotificationPreferencesData_myNotificationPreferencesBuilder b)
          updates]) = _$GMyNotificationPreferencesData_myNotificationPreferences;

  static void _initializeBuilder(
          GMyNotificationPreferencesData_myNotificationPreferencesBuilder b) =>
      b..G__typename = 'NotificationPreferences';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  GMyNotificationPreferencesData_myNotificationPreferences_reasons get reasons;
  @override
  GMyNotificationPreferencesData_myNotificationPreferences_quietHours?
      get quietHours;
  @override
  _i2.GTime? get snoozedUntil;
  static Serializer<GMyNotificationPreferencesData_myNotificationPreferences>
      get serializer =>
          _$gMyNotificationPreferencesDataMyNotificationPreferencesSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyNotificationPreferencesData_myNotificationPreferences.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyNotificationPreferencesData_myNotificationPreferences? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMyNotificationPreferencesData_myNotificationPreferences.serializer,
        json,
      );
}

abstract class GMyNotificationPreferencesData_myNotificationPreferences_reasons
    implements
        Built<GMyNotificationPreferencesData_myNotificationPreferences_reasons,
            GMyNotificationPreferencesData_myNotificationPreferences_reasonsBuilder>,
        GNotificationPreferencesFields_reasons,
        GReasonChannelMatrixFields {
  GMyNotificationPreferencesData_myNotificationPreferences_reasons._();

  factory GMyNotificationPreferencesData_myNotificationPreferences_reasons(
          [void Function(
                  GMyNotificationPreferencesData_myNotificationPreferences_reasonsBuilder
                      b)
              updates]) =
      _$GMyNotificationPreferencesData_myNotificationPreferences_reasons;

  static void _initializeBuilder(
          GMyNotificationPreferencesData_myNotificationPreferences_reasonsBuilder
              b) =>
      b..G__typename = 'ReasonChannelMatrix';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  GMyNotificationPreferencesData_myNotificationPreferences_reasons_assignment
      get assignment;
  @override
  GMyNotificationPreferencesData_myNotificationPreferences_reasons_mention
      get mention;
  @override
  GMyNotificationPreferencesData_myNotificationPreferences_reasons_watcher
      get watcher;
  @override
  GMyNotificationPreferencesData_myNotificationPreferences_reasons_tagSubscription
      get tagSubscription;
  @override
  GMyNotificationPreferencesData_myNotificationPreferences_reasons_dm get dm;
  static Serializer<
          GMyNotificationPreferencesData_myNotificationPreferences_reasons>
      get serializer =>
          _$gMyNotificationPreferencesDataMyNotificationPreferencesReasonsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyNotificationPreferencesData_myNotificationPreferences_reasons
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyNotificationPreferencesData_myNotificationPreferences_reasons?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GMyNotificationPreferencesData_myNotificationPreferences_reasons
                .serializer,
            json,
          );
}

abstract class GMyNotificationPreferencesData_myNotificationPreferences_reasons_assignment
    implements
        Built<
            GMyNotificationPreferencesData_myNotificationPreferences_reasons_assignment,
            GMyNotificationPreferencesData_myNotificationPreferences_reasons_assignmentBuilder>,
        GNotificationPreferencesFields_reasons_assignment,
        GReasonChannelMatrixFields_assignment,
        GChannelPrefsFields {
  GMyNotificationPreferencesData_myNotificationPreferences_reasons_assignment._();

  factory GMyNotificationPreferencesData_myNotificationPreferences_reasons_assignment(
          [void Function(
                  GMyNotificationPreferencesData_myNotificationPreferences_reasons_assignmentBuilder
                      b)
              updates]) =
      _$GMyNotificationPreferencesData_myNotificationPreferences_reasons_assignment;

  static void _initializeBuilder(
          GMyNotificationPreferencesData_myNotificationPreferences_reasons_assignmentBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<
          GMyNotificationPreferencesData_myNotificationPreferences_reasons_assignment>
      get serializer =>
          _$gMyNotificationPreferencesDataMyNotificationPreferencesReasonsAssignmentSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyNotificationPreferencesData_myNotificationPreferences_reasons_assignment
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyNotificationPreferencesData_myNotificationPreferences_reasons_assignment?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GMyNotificationPreferencesData_myNotificationPreferences_reasons_assignment
                .serializer,
            json,
          );
}

abstract class GMyNotificationPreferencesData_myNotificationPreferences_reasons_mention
    implements
        Built<
            GMyNotificationPreferencesData_myNotificationPreferences_reasons_mention,
            GMyNotificationPreferencesData_myNotificationPreferences_reasons_mentionBuilder>,
        GNotificationPreferencesFields_reasons_mention,
        GReasonChannelMatrixFields_mention,
        GChannelPrefsFields {
  GMyNotificationPreferencesData_myNotificationPreferences_reasons_mention._();

  factory GMyNotificationPreferencesData_myNotificationPreferences_reasons_mention(
          [void Function(
                  GMyNotificationPreferencesData_myNotificationPreferences_reasons_mentionBuilder
                      b)
              updates]) =
      _$GMyNotificationPreferencesData_myNotificationPreferences_reasons_mention;

  static void _initializeBuilder(
          GMyNotificationPreferencesData_myNotificationPreferences_reasons_mentionBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<
          GMyNotificationPreferencesData_myNotificationPreferences_reasons_mention>
      get serializer =>
          _$gMyNotificationPreferencesDataMyNotificationPreferencesReasonsMentionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyNotificationPreferencesData_myNotificationPreferences_reasons_mention
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyNotificationPreferencesData_myNotificationPreferences_reasons_mention?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GMyNotificationPreferencesData_myNotificationPreferences_reasons_mention
                .serializer,
            json,
          );
}

abstract class GMyNotificationPreferencesData_myNotificationPreferences_reasons_watcher
    implements
        Built<
            GMyNotificationPreferencesData_myNotificationPreferences_reasons_watcher,
            GMyNotificationPreferencesData_myNotificationPreferences_reasons_watcherBuilder>,
        GNotificationPreferencesFields_reasons_watcher,
        GReasonChannelMatrixFields_watcher,
        GChannelPrefsFields {
  GMyNotificationPreferencesData_myNotificationPreferences_reasons_watcher._();

  factory GMyNotificationPreferencesData_myNotificationPreferences_reasons_watcher(
          [void Function(
                  GMyNotificationPreferencesData_myNotificationPreferences_reasons_watcherBuilder
                      b)
              updates]) =
      _$GMyNotificationPreferencesData_myNotificationPreferences_reasons_watcher;

  static void _initializeBuilder(
          GMyNotificationPreferencesData_myNotificationPreferences_reasons_watcherBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<
          GMyNotificationPreferencesData_myNotificationPreferences_reasons_watcher>
      get serializer =>
          _$gMyNotificationPreferencesDataMyNotificationPreferencesReasonsWatcherSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyNotificationPreferencesData_myNotificationPreferences_reasons_watcher
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyNotificationPreferencesData_myNotificationPreferences_reasons_watcher?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GMyNotificationPreferencesData_myNotificationPreferences_reasons_watcher
                .serializer,
            json,
          );
}

abstract class GMyNotificationPreferencesData_myNotificationPreferences_reasons_tagSubscription
    implements
        Built<
            GMyNotificationPreferencesData_myNotificationPreferences_reasons_tagSubscription,
            GMyNotificationPreferencesData_myNotificationPreferences_reasons_tagSubscriptionBuilder>,
        GNotificationPreferencesFields_reasons_tagSubscription,
        GReasonChannelMatrixFields_tagSubscription,
        GChannelPrefsFields {
  GMyNotificationPreferencesData_myNotificationPreferences_reasons_tagSubscription._();

  factory GMyNotificationPreferencesData_myNotificationPreferences_reasons_tagSubscription(
          [void Function(
                  GMyNotificationPreferencesData_myNotificationPreferences_reasons_tagSubscriptionBuilder
                      b)
              updates]) =
      _$GMyNotificationPreferencesData_myNotificationPreferences_reasons_tagSubscription;

  static void _initializeBuilder(
          GMyNotificationPreferencesData_myNotificationPreferences_reasons_tagSubscriptionBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<
          GMyNotificationPreferencesData_myNotificationPreferences_reasons_tagSubscription>
      get serializer =>
          _$gMyNotificationPreferencesDataMyNotificationPreferencesReasonsTagSubscriptionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyNotificationPreferencesData_myNotificationPreferences_reasons_tagSubscription
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyNotificationPreferencesData_myNotificationPreferences_reasons_tagSubscription?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GMyNotificationPreferencesData_myNotificationPreferences_reasons_tagSubscription
                .serializer,
            json,
          );
}

abstract class GMyNotificationPreferencesData_myNotificationPreferences_reasons_dm
    implements
        Built<
            GMyNotificationPreferencesData_myNotificationPreferences_reasons_dm,
            GMyNotificationPreferencesData_myNotificationPreferences_reasons_dmBuilder>,
        GNotificationPreferencesFields_reasons_dm,
        GReasonChannelMatrixFields_dm,
        GChannelPrefsFields {
  GMyNotificationPreferencesData_myNotificationPreferences_reasons_dm._();

  factory GMyNotificationPreferencesData_myNotificationPreferences_reasons_dm(
          [void Function(
                  GMyNotificationPreferencesData_myNotificationPreferences_reasons_dmBuilder
                      b)
              updates]) =
      _$GMyNotificationPreferencesData_myNotificationPreferences_reasons_dm;

  static void _initializeBuilder(
          GMyNotificationPreferencesData_myNotificationPreferences_reasons_dmBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<
          GMyNotificationPreferencesData_myNotificationPreferences_reasons_dm>
      get serializer =>
          _$gMyNotificationPreferencesDataMyNotificationPreferencesReasonsDmSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyNotificationPreferencesData_myNotificationPreferences_reasons_dm
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyNotificationPreferencesData_myNotificationPreferences_reasons_dm?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GMyNotificationPreferencesData_myNotificationPreferences_reasons_dm
                .serializer,
            json,
          );
}

abstract class GMyNotificationPreferencesData_myNotificationPreferences_quietHours
    implements
        Built<
            GMyNotificationPreferencesData_myNotificationPreferences_quietHours,
            GMyNotificationPreferencesData_myNotificationPreferences_quietHoursBuilder>,
        GNotificationPreferencesFields_quietHours,
        GQuietHoursFields {
  GMyNotificationPreferencesData_myNotificationPreferences_quietHours._();

  factory GMyNotificationPreferencesData_myNotificationPreferences_quietHours(
          [void Function(
                  GMyNotificationPreferencesData_myNotificationPreferences_quietHoursBuilder
                      b)
              updates]) =
      _$GMyNotificationPreferencesData_myNotificationPreferences_quietHours;

  static void _initializeBuilder(
          GMyNotificationPreferencesData_myNotificationPreferences_quietHoursBuilder
              b) =>
      b..G__typename = 'QuietHours';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int get startMinuteOfDay;
  @override
  int get endMinuteOfDay;
  @override
  String get timezone;
  @override
  _i2.GQuietHoursMode get mode;
  static Serializer<
          GMyNotificationPreferencesData_myNotificationPreferences_quietHours>
      get serializer =>
          _$gMyNotificationPreferencesDataMyNotificationPreferencesQuietHoursSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyNotificationPreferencesData_myNotificationPreferences_quietHours
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyNotificationPreferencesData_myNotificationPreferences_quietHours?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GMyNotificationPreferencesData_myNotificationPreferences_quietHours
                .serializer,
            json,
          );
}

abstract class GMyTagNotificationOverridesData
    implements
        Built<GMyTagNotificationOverridesData,
            GMyTagNotificationOverridesDataBuilder> {
  GMyTagNotificationOverridesData._();

  factory GMyTagNotificationOverridesData(
          [void Function(GMyTagNotificationOverridesDataBuilder b) updates]) =
      _$GMyTagNotificationOverridesData;

  static void _initializeBuilder(GMyTagNotificationOverridesDataBuilder b) =>
      b..G__typename = 'Query';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  BuiltList<GMyTagNotificationOverridesData_myTagNotificationOverrides>
      get myTagNotificationOverrides;
  static Serializer<GMyTagNotificationOverridesData> get serializer =>
      _$gMyTagNotificationOverridesDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyTagNotificationOverridesData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyTagNotificationOverridesData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMyTagNotificationOverridesData.serializer,
        json,
      );
}

abstract class GMyTagNotificationOverridesData_myTagNotificationOverrides
    implements
        Built<GMyTagNotificationOverridesData_myTagNotificationOverrides,
            GMyTagNotificationOverridesData_myTagNotificationOverridesBuilder>,
        GTagNotificationOverrideFields {
  GMyTagNotificationOverridesData_myTagNotificationOverrides._();

  factory GMyTagNotificationOverridesData_myTagNotificationOverrides(
      [void Function(
              GMyTagNotificationOverridesData_myTagNotificationOverridesBuilder
                  b)
          updates]) = _$GMyTagNotificationOverridesData_myTagNotificationOverrides;

  static void _initializeBuilder(
          GMyTagNotificationOverridesData_myTagNotificationOverridesBuilder
              b) =>
      b..G__typename = 'TagNotificationOverride';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  GMyTagNotificationOverridesData_myTagNotificationOverrides_tag get tag;
  @override
  GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons
      get reasons;
  @override
  bool get cascade;
  @override
  bool get forceMute;
  @override
  bool get bypassDnd;
  static Serializer<GMyTagNotificationOverridesData_myTagNotificationOverrides>
      get serializer =>
          _$gMyTagNotificationOverridesDataMyTagNotificationOverridesSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyTagNotificationOverridesData_myTagNotificationOverrides.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyTagNotificationOverridesData_myTagNotificationOverrides? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMyTagNotificationOverridesData_myTagNotificationOverrides.serializer,
        json,
      );
}

abstract class GMyTagNotificationOverridesData_myTagNotificationOverrides_tag
    implements
        Built<GMyTagNotificationOverridesData_myTagNotificationOverrides_tag,
            GMyTagNotificationOverridesData_myTagNotificationOverrides_tagBuilder>,
        GTagNotificationOverrideFields_tag {
  GMyTagNotificationOverridesData_myTagNotificationOverrides_tag._();

  factory GMyTagNotificationOverridesData_myTagNotificationOverrides_tag(
          [void Function(
                  GMyTagNotificationOverridesData_myTagNotificationOverrides_tagBuilder
                      b)
              updates]) =
      _$GMyTagNotificationOverridesData_myTagNotificationOverrides_tag;

  static void _initializeBuilder(
          GMyTagNotificationOverridesData_myTagNotificationOverrides_tagBuilder
              b) =>
      b..G__typename = 'Tag';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get slug;
  @override
  String get displayName;
  @override
  String get path;
  static Serializer<
          GMyTagNotificationOverridesData_myTagNotificationOverrides_tag>
      get serializer =>
          _$gMyTagNotificationOverridesDataMyTagNotificationOverridesTagSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyTagNotificationOverridesData_myTagNotificationOverrides_tag
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyTagNotificationOverridesData_myTagNotificationOverrides_tag?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GMyTagNotificationOverridesData_myTagNotificationOverrides_tag
                .serializer,
            json,
          );
}

abstract class GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons
    implements
        Built<
            GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons,
            GMyTagNotificationOverridesData_myTagNotificationOverrides_reasonsBuilder>,
        GTagNotificationOverrideFields_reasons,
        GReasonChannelMatrixFields {
  GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons._();

  factory GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons(
          [void Function(
                  GMyTagNotificationOverridesData_myTagNotificationOverrides_reasonsBuilder
                      b)
              updates]) =
      _$GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons;

  static void _initializeBuilder(
          GMyTagNotificationOverridesData_myTagNotificationOverrides_reasonsBuilder
              b) =>
      b..G__typename = 'ReasonChannelMatrix';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_assignment
      get assignment;
  @override
  GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_mention
      get mention;
  @override
  GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_watcher
      get watcher;
  @override
  GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_tagSubscription
      get tagSubscription;
  @override
  GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_dm get dm;
  static Serializer<
          GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons>
      get serializer =>
          _$gMyTagNotificationOverridesDataMyTagNotificationOverridesReasonsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons
                .serializer,
            json,
          );
}

abstract class GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_assignment
    implements
        Built<
            GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_assignment,
            GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_assignmentBuilder>,
        GTagNotificationOverrideFields_reasons_assignment,
        GReasonChannelMatrixFields_assignment,
        GChannelPrefsFields {
  GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_assignment._();

  factory GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_assignment(
          [void Function(
                  GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_assignmentBuilder
                      b)
              updates]) =
      _$GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_assignment;

  static void _initializeBuilder(
          GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_assignmentBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<
          GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_assignment>
      get serializer =>
          _$gMyTagNotificationOverridesDataMyTagNotificationOverridesReasonsAssignmentSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_assignment
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_assignment?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_assignment
                .serializer,
            json,
          );
}

abstract class GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_mention
    implements
        Built<
            GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_mention,
            GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_mentionBuilder>,
        GTagNotificationOverrideFields_reasons_mention,
        GReasonChannelMatrixFields_mention,
        GChannelPrefsFields {
  GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_mention._();

  factory GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_mention(
          [void Function(
                  GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_mentionBuilder
                      b)
              updates]) =
      _$GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_mention;

  static void _initializeBuilder(
          GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_mentionBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<
          GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_mention>
      get serializer =>
          _$gMyTagNotificationOverridesDataMyTagNotificationOverridesReasonsMentionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_mention
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_mention?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_mention
                .serializer,
            json,
          );
}

abstract class GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_watcher
    implements
        Built<
            GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_watcher,
            GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_watcherBuilder>,
        GTagNotificationOverrideFields_reasons_watcher,
        GReasonChannelMatrixFields_watcher,
        GChannelPrefsFields {
  GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_watcher._();

  factory GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_watcher(
          [void Function(
                  GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_watcherBuilder
                      b)
              updates]) =
      _$GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_watcher;

  static void _initializeBuilder(
          GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_watcherBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<
          GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_watcher>
      get serializer =>
          _$gMyTagNotificationOverridesDataMyTagNotificationOverridesReasonsWatcherSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_watcher
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_watcher?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_watcher
                .serializer,
            json,
          );
}

abstract class GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_tagSubscription
    implements
        Built<
            GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_tagSubscription,
            GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_tagSubscriptionBuilder>,
        GTagNotificationOverrideFields_reasons_tagSubscription,
        GReasonChannelMatrixFields_tagSubscription,
        GChannelPrefsFields {
  GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_tagSubscription._();

  factory GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_tagSubscription(
          [void Function(
                  GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_tagSubscriptionBuilder
                      b)
              updates]) =
      _$GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_tagSubscription;

  static void _initializeBuilder(
          GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_tagSubscriptionBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<
          GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_tagSubscription>
      get serializer =>
          _$gMyTagNotificationOverridesDataMyTagNotificationOverridesReasonsTagSubscriptionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_tagSubscription
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_tagSubscription?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_tagSubscription
                .serializer,
            json,
          );
}

abstract class GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_dm
    implements
        Built<
            GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_dm,
            GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_dmBuilder>,
        GTagNotificationOverrideFields_reasons_dm,
        GReasonChannelMatrixFields_dm,
        GChannelPrefsFields {
  GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_dm._();

  factory GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_dm(
          [void Function(
                  GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_dmBuilder
                      b)
              updates]) =
      _$GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_dm;

  static void _initializeBuilder(
          GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_dmBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<
          GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_dm>
      get serializer =>
          _$gMyTagNotificationOverridesDataMyTagNotificationOverridesReasonsDmSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_dm
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_dm?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_dm
                .serializer,
            json,
          );
}

abstract class GMyTagNotificationOverrideData
    implements
        Built<GMyTagNotificationOverrideData,
            GMyTagNotificationOverrideDataBuilder> {
  GMyTagNotificationOverrideData._();

  factory GMyTagNotificationOverrideData(
          [void Function(GMyTagNotificationOverrideDataBuilder b) updates]) =
      _$GMyTagNotificationOverrideData;

  static void _initializeBuilder(GMyTagNotificationOverrideDataBuilder b) =>
      b..G__typename = 'Query';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GMyTagNotificationOverrideData_myTagNotificationOverride?
      get myTagNotificationOverride;
  static Serializer<GMyTagNotificationOverrideData> get serializer =>
      _$gMyTagNotificationOverrideDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyTagNotificationOverrideData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyTagNotificationOverrideData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMyTagNotificationOverrideData.serializer,
        json,
      );
}

abstract class GMyTagNotificationOverrideData_myTagNotificationOverride
    implements
        Built<GMyTagNotificationOverrideData_myTagNotificationOverride,
            GMyTagNotificationOverrideData_myTagNotificationOverrideBuilder>,
        GTagNotificationOverrideFields {
  GMyTagNotificationOverrideData_myTagNotificationOverride._();

  factory GMyTagNotificationOverrideData_myTagNotificationOverride(
      [void Function(
              GMyTagNotificationOverrideData_myTagNotificationOverrideBuilder b)
          updates]) = _$GMyTagNotificationOverrideData_myTagNotificationOverride;

  static void _initializeBuilder(
          GMyTagNotificationOverrideData_myTagNotificationOverrideBuilder b) =>
      b..G__typename = 'TagNotificationOverride';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  GMyTagNotificationOverrideData_myTagNotificationOverride_tag get tag;
  @override
  GMyTagNotificationOverrideData_myTagNotificationOverride_reasons get reasons;
  @override
  bool get cascade;
  @override
  bool get forceMute;
  @override
  bool get bypassDnd;
  static Serializer<GMyTagNotificationOverrideData_myTagNotificationOverride>
      get serializer =>
          _$gMyTagNotificationOverrideDataMyTagNotificationOverrideSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyTagNotificationOverrideData_myTagNotificationOverride.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyTagNotificationOverrideData_myTagNotificationOverride? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMyTagNotificationOverrideData_myTagNotificationOverride.serializer,
        json,
      );
}

abstract class GMyTagNotificationOverrideData_myTagNotificationOverride_tag
    implements
        Built<GMyTagNotificationOverrideData_myTagNotificationOverride_tag,
            GMyTagNotificationOverrideData_myTagNotificationOverride_tagBuilder>,
        GTagNotificationOverrideFields_tag {
  GMyTagNotificationOverrideData_myTagNotificationOverride_tag._();

  factory GMyTagNotificationOverrideData_myTagNotificationOverride_tag(
          [void Function(
                  GMyTagNotificationOverrideData_myTagNotificationOverride_tagBuilder
                      b)
              updates]) =
      _$GMyTagNotificationOverrideData_myTagNotificationOverride_tag;

  static void _initializeBuilder(
          GMyTagNotificationOverrideData_myTagNotificationOverride_tagBuilder
              b) =>
      b..G__typename = 'Tag';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get slug;
  @override
  String get displayName;
  @override
  String get path;
  static Serializer<
          GMyTagNotificationOverrideData_myTagNotificationOverride_tag>
      get serializer =>
          _$gMyTagNotificationOverrideDataMyTagNotificationOverrideTagSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyTagNotificationOverrideData_myTagNotificationOverride_tag.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyTagNotificationOverrideData_myTagNotificationOverride_tag? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMyTagNotificationOverrideData_myTagNotificationOverride_tag.serializer,
        json,
      );
}

abstract class GMyTagNotificationOverrideData_myTagNotificationOverride_reasons
    implements
        Built<GMyTagNotificationOverrideData_myTagNotificationOverride_reasons,
            GMyTagNotificationOverrideData_myTagNotificationOverride_reasonsBuilder>,
        GTagNotificationOverrideFields_reasons,
        GReasonChannelMatrixFields {
  GMyTagNotificationOverrideData_myTagNotificationOverride_reasons._();

  factory GMyTagNotificationOverrideData_myTagNotificationOverride_reasons(
          [void Function(
                  GMyTagNotificationOverrideData_myTagNotificationOverride_reasonsBuilder
                      b)
              updates]) =
      _$GMyTagNotificationOverrideData_myTagNotificationOverride_reasons;

  static void _initializeBuilder(
          GMyTagNotificationOverrideData_myTagNotificationOverride_reasonsBuilder
              b) =>
      b..G__typename = 'ReasonChannelMatrix';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_assignment
      get assignment;
  @override
  GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_mention
      get mention;
  @override
  GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_watcher
      get watcher;
  @override
  GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_tagSubscription
      get tagSubscription;
  @override
  GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_dm get dm;
  static Serializer<
          GMyTagNotificationOverrideData_myTagNotificationOverride_reasons>
      get serializer =>
          _$gMyTagNotificationOverrideDataMyTagNotificationOverrideReasonsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyTagNotificationOverrideData_myTagNotificationOverride_reasons
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyTagNotificationOverrideData_myTagNotificationOverride_reasons?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GMyTagNotificationOverrideData_myTagNotificationOverride_reasons
                .serializer,
            json,
          );
}

abstract class GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_assignment
    implements
        Built<
            GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_assignment,
            GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_assignmentBuilder>,
        GTagNotificationOverrideFields_reasons_assignment,
        GReasonChannelMatrixFields_assignment,
        GChannelPrefsFields {
  GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_assignment._();

  factory GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_assignment(
          [void Function(
                  GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_assignmentBuilder
                      b)
              updates]) =
      _$GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_assignment;

  static void _initializeBuilder(
          GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_assignmentBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<
          GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_assignment>
      get serializer =>
          _$gMyTagNotificationOverrideDataMyTagNotificationOverrideReasonsAssignmentSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_assignment
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_assignment?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_assignment
                .serializer,
            json,
          );
}

abstract class GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_mention
    implements
        Built<
            GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_mention,
            GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_mentionBuilder>,
        GTagNotificationOverrideFields_reasons_mention,
        GReasonChannelMatrixFields_mention,
        GChannelPrefsFields {
  GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_mention._();

  factory GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_mention(
          [void Function(
                  GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_mentionBuilder
                      b)
              updates]) =
      _$GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_mention;

  static void _initializeBuilder(
          GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_mentionBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<
          GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_mention>
      get serializer =>
          _$gMyTagNotificationOverrideDataMyTagNotificationOverrideReasonsMentionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_mention
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_mention?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_mention
                .serializer,
            json,
          );
}

abstract class GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_watcher
    implements
        Built<
            GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_watcher,
            GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_watcherBuilder>,
        GTagNotificationOverrideFields_reasons_watcher,
        GReasonChannelMatrixFields_watcher,
        GChannelPrefsFields {
  GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_watcher._();

  factory GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_watcher(
          [void Function(
                  GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_watcherBuilder
                      b)
              updates]) =
      _$GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_watcher;

  static void _initializeBuilder(
          GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_watcherBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<
          GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_watcher>
      get serializer =>
          _$gMyTagNotificationOverrideDataMyTagNotificationOverrideReasonsWatcherSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_watcher
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_watcher?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_watcher
                .serializer,
            json,
          );
}

abstract class GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_tagSubscription
    implements
        Built<
            GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_tagSubscription,
            GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_tagSubscriptionBuilder>,
        GTagNotificationOverrideFields_reasons_tagSubscription,
        GReasonChannelMatrixFields_tagSubscription,
        GChannelPrefsFields {
  GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_tagSubscription._();

  factory GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_tagSubscription(
          [void Function(
                  GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_tagSubscriptionBuilder
                      b)
              updates]) =
      _$GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_tagSubscription;

  static void _initializeBuilder(
          GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_tagSubscriptionBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<
          GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_tagSubscription>
      get serializer =>
          _$gMyTagNotificationOverrideDataMyTagNotificationOverrideReasonsTagSubscriptionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_tagSubscription
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_tagSubscription?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_tagSubscription
                .serializer,
            json,
          );
}

abstract class GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_dm
    implements
        Built<
            GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_dm,
            GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_dmBuilder>,
        GTagNotificationOverrideFields_reasons_dm,
        GReasonChannelMatrixFields_dm,
        GChannelPrefsFields {
  GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_dm._();

  factory GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_dm(
          [void Function(
                  GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_dmBuilder
                      b)
              updates]) =
      _$GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_dm;

  static void _initializeBuilder(
          GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_dmBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<
          GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_dm>
      get serializer =>
          _$gMyTagNotificationOverrideDataMyTagNotificationOverrideReasonsDmSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_dm
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_dm?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_dm
                .serializer,
            json,
          );
}

abstract class GSetNotificationPreferencesData
    implements
        Built<GSetNotificationPreferencesData,
            GSetNotificationPreferencesDataBuilder> {
  GSetNotificationPreferencesData._();

  factory GSetNotificationPreferencesData(
          [void Function(GSetNotificationPreferencesDataBuilder b) updates]) =
      _$GSetNotificationPreferencesData;

  static void _initializeBuilder(GSetNotificationPreferencesDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GSetNotificationPreferencesData_setNotificationPreferences
      get setNotificationPreferences;
  static Serializer<GSetNotificationPreferencesData> get serializer =>
      _$gSetNotificationPreferencesDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSetNotificationPreferencesData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSetNotificationPreferencesData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GSetNotificationPreferencesData.serializer,
        json,
      );
}

abstract class GSetNotificationPreferencesData_setNotificationPreferences
    implements
        Built<GSetNotificationPreferencesData_setNotificationPreferences,
            GSetNotificationPreferencesData_setNotificationPreferencesBuilder>,
        GNotificationPreferencesFields {
  GSetNotificationPreferencesData_setNotificationPreferences._();

  factory GSetNotificationPreferencesData_setNotificationPreferences(
      [void Function(
              GSetNotificationPreferencesData_setNotificationPreferencesBuilder
                  b)
          updates]) = _$GSetNotificationPreferencesData_setNotificationPreferences;

  static void _initializeBuilder(
          GSetNotificationPreferencesData_setNotificationPreferencesBuilder
              b) =>
      b..G__typename = 'NotificationPreferences';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  GSetNotificationPreferencesData_setNotificationPreferences_reasons
      get reasons;
  @override
  GSetNotificationPreferencesData_setNotificationPreferences_quietHours?
      get quietHours;
  @override
  _i2.GTime? get snoozedUntil;
  static Serializer<GSetNotificationPreferencesData_setNotificationPreferences>
      get serializer =>
          _$gSetNotificationPreferencesDataSetNotificationPreferencesSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSetNotificationPreferencesData_setNotificationPreferences.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSetNotificationPreferencesData_setNotificationPreferences? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GSetNotificationPreferencesData_setNotificationPreferences.serializer,
        json,
      );
}

abstract class GSetNotificationPreferencesData_setNotificationPreferences_reasons
    implements
        Built<
            GSetNotificationPreferencesData_setNotificationPreferences_reasons,
            GSetNotificationPreferencesData_setNotificationPreferences_reasonsBuilder>,
        GNotificationPreferencesFields_reasons,
        GReasonChannelMatrixFields {
  GSetNotificationPreferencesData_setNotificationPreferences_reasons._();

  factory GSetNotificationPreferencesData_setNotificationPreferences_reasons(
          [void Function(
                  GSetNotificationPreferencesData_setNotificationPreferences_reasonsBuilder
                      b)
              updates]) =
      _$GSetNotificationPreferencesData_setNotificationPreferences_reasons;

  static void _initializeBuilder(
          GSetNotificationPreferencesData_setNotificationPreferences_reasonsBuilder
              b) =>
      b..G__typename = 'ReasonChannelMatrix';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  GSetNotificationPreferencesData_setNotificationPreferences_reasons_assignment
      get assignment;
  @override
  GSetNotificationPreferencesData_setNotificationPreferences_reasons_mention
      get mention;
  @override
  GSetNotificationPreferencesData_setNotificationPreferences_reasons_watcher
      get watcher;
  @override
  GSetNotificationPreferencesData_setNotificationPreferences_reasons_tagSubscription
      get tagSubscription;
  @override
  GSetNotificationPreferencesData_setNotificationPreferences_reasons_dm get dm;
  static Serializer<
          GSetNotificationPreferencesData_setNotificationPreferences_reasons>
      get serializer =>
          _$gSetNotificationPreferencesDataSetNotificationPreferencesReasonsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSetNotificationPreferencesData_setNotificationPreferences_reasons
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GSetNotificationPreferencesData_setNotificationPreferences_reasons?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GSetNotificationPreferencesData_setNotificationPreferences_reasons
                .serializer,
            json,
          );
}

abstract class GSetNotificationPreferencesData_setNotificationPreferences_reasons_assignment
    implements
        Built<
            GSetNotificationPreferencesData_setNotificationPreferences_reasons_assignment,
            GSetNotificationPreferencesData_setNotificationPreferences_reasons_assignmentBuilder>,
        GNotificationPreferencesFields_reasons_assignment,
        GReasonChannelMatrixFields_assignment,
        GChannelPrefsFields {
  GSetNotificationPreferencesData_setNotificationPreferences_reasons_assignment._();

  factory GSetNotificationPreferencesData_setNotificationPreferences_reasons_assignment(
          [void Function(
                  GSetNotificationPreferencesData_setNotificationPreferences_reasons_assignmentBuilder
                      b)
              updates]) =
      _$GSetNotificationPreferencesData_setNotificationPreferences_reasons_assignment;

  static void _initializeBuilder(
          GSetNotificationPreferencesData_setNotificationPreferences_reasons_assignmentBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<
          GSetNotificationPreferencesData_setNotificationPreferences_reasons_assignment>
      get serializer =>
          _$gSetNotificationPreferencesDataSetNotificationPreferencesReasonsAssignmentSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSetNotificationPreferencesData_setNotificationPreferences_reasons_assignment
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GSetNotificationPreferencesData_setNotificationPreferences_reasons_assignment?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GSetNotificationPreferencesData_setNotificationPreferences_reasons_assignment
                .serializer,
            json,
          );
}

abstract class GSetNotificationPreferencesData_setNotificationPreferences_reasons_mention
    implements
        Built<
            GSetNotificationPreferencesData_setNotificationPreferences_reasons_mention,
            GSetNotificationPreferencesData_setNotificationPreferences_reasons_mentionBuilder>,
        GNotificationPreferencesFields_reasons_mention,
        GReasonChannelMatrixFields_mention,
        GChannelPrefsFields {
  GSetNotificationPreferencesData_setNotificationPreferences_reasons_mention._();

  factory GSetNotificationPreferencesData_setNotificationPreferences_reasons_mention(
          [void Function(
                  GSetNotificationPreferencesData_setNotificationPreferences_reasons_mentionBuilder
                      b)
              updates]) =
      _$GSetNotificationPreferencesData_setNotificationPreferences_reasons_mention;

  static void _initializeBuilder(
          GSetNotificationPreferencesData_setNotificationPreferences_reasons_mentionBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<
          GSetNotificationPreferencesData_setNotificationPreferences_reasons_mention>
      get serializer =>
          _$gSetNotificationPreferencesDataSetNotificationPreferencesReasonsMentionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSetNotificationPreferencesData_setNotificationPreferences_reasons_mention
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GSetNotificationPreferencesData_setNotificationPreferences_reasons_mention?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GSetNotificationPreferencesData_setNotificationPreferences_reasons_mention
                .serializer,
            json,
          );
}

abstract class GSetNotificationPreferencesData_setNotificationPreferences_reasons_watcher
    implements
        Built<
            GSetNotificationPreferencesData_setNotificationPreferences_reasons_watcher,
            GSetNotificationPreferencesData_setNotificationPreferences_reasons_watcherBuilder>,
        GNotificationPreferencesFields_reasons_watcher,
        GReasonChannelMatrixFields_watcher,
        GChannelPrefsFields {
  GSetNotificationPreferencesData_setNotificationPreferences_reasons_watcher._();

  factory GSetNotificationPreferencesData_setNotificationPreferences_reasons_watcher(
          [void Function(
                  GSetNotificationPreferencesData_setNotificationPreferences_reasons_watcherBuilder
                      b)
              updates]) =
      _$GSetNotificationPreferencesData_setNotificationPreferences_reasons_watcher;

  static void _initializeBuilder(
          GSetNotificationPreferencesData_setNotificationPreferences_reasons_watcherBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<
          GSetNotificationPreferencesData_setNotificationPreferences_reasons_watcher>
      get serializer =>
          _$gSetNotificationPreferencesDataSetNotificationPreferencesReasonsWatcherSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSetNotificationPreferencesData_setNotificationPreferences_reasons_watcher
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GSetNotificationPreferencesData_setNotificationPreferences_reasons_watcher?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GSetNotificationPreferencesData_setNotificationPreferences_reasons_watcher
                .serializer,
            json,
          );
}

abstract class GSetNotificationPreferencesData_setNotificationPreferences_reasons_tagSubscription
    implements
        Built<
            GSetNotificationPreferencesData_setNotificationPreferences_reasons_tagSubscription,
            GSetNotificationPreferencesData_setNotificationPreferences_reasons_tagSubscriptionBuilder>,
        GNotificationPreferencesFields_reasons_tagSubscription,
        GReasonChannelMatrixFields_tagSubscription,
        GChannelPrefsFields {
  GSetNotificationPreferencesData_setNotificationPreferences_reasons_tagSubscription._();

  factory GSetNotificationPreferencesData_setNotificationPreferences_reasons_tagSubscription(
          [void Function(
                  GSetNotificationPreferencesData_setNotificationPreferences_reasons_tagSubscriptionBuilder
                      b)
              updates]) =
      _$GSetNotificationPreferencesData_setNotificationPreferences_reasons_tagSubscription;

  static void _initializeBuilder(
          GSetNotificationPreferencesData_setNotificationPreferences_reasons_tagSubscriptionBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<
          GSetNotificationPreferencesData_setNotificationPreferences_reasons_tagSubscription>
      get serializer =>
          _$gSetNotificationPreferencesDataSetNotificationPreferencesReasonsTagSubscriptionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSetNotificationPreferencesData_setNotificationPreferences_reasons_tagSubscription
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GSetNotificationPreferencesData_setNotificationPreferences_reasons_tagSubscription?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GSetNotificationPreferencesData_setNotificationPreferences_reasons_tagSubscription
                .serializer,
            json,
          );
}

abstract class GSetNotificationPreferencesData_setNotificationPreferences_reasons_dm
    implements
        Built<
            GSetNotificationPreferencesData_setNotificationPreferences_reasons_dm,
            GSetNotificationPreferencesData_setNotificationPreferences_reasons_dmBuilder>,
        GNotificationPreferencesFields_reasons_dm,
        GReasonChannelMatrixFields_dm,
        GChannelPrefsFields {
  GSetNotificationPreferencesData_setNotificationPreferences_reasons_dm._();

  factory GSetNotificationPreferencesData_setNotificationPreferences_reasons_dm(
          [void Function(
                  GSetNotificationPreferencesData_setNotificationPreferences_reasons_dmBuilder
                      b)
              updates]) =
      _$GSetNotificationPreferencesData_setNotificationPreferences_reasons_dm;

  static void _initializeBuilder(
          GSetNotificationPreferencesData_setNotificationPreferences_reasons_dmBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<
          GSetNotificationPreferencesData_setNotificationPreferences_reasons_dm>
      get serializer =>
          _$gSetNotificationPreferencesDataSetNotificationPreferencesReasonsDmSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSetNotificationPreferencesData_setNotificationPreferences_reasons_dm
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GSetNotificationPreferencesData_setNotificationPreferences_reasons_dm?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GSetNotificationPreferencesData_setNotificationPreferences_reasons_dm
                .serializer,
            json,
          );
}

abstract class GSetNotificationPreferencesData_setNotificationPreferences_quietHours
    implements
        Built<
            GSetNotificationPreferencesData_setNotificationPreferences_quietHours,
            GSetNotificationPreferencesData_setNotificationPreferences_quietHoursBuilder>,
        GNotificationPreferencesFields_quietHours,
        GQuietHoursFields {
  GSetNotificationPreferencesData_setNotificationPreferences_quietHours._();

  factory GSetNotificationPreferencesData_setNotificationPreferences_quietHours(
          [void Function(
                  GSetNotificationPreferencesData_setNotificationPreferences_quietHoursBuilder
                      b)
              updates]) =
      _$GSetNotificationPreferencesData_setNotificationPreferences_quietHours;

  static void _initializeBuilder(
          GSetNotificationPreferencesData_setNotificationPreferences_quietHoursBuilder
              b) =>
      b..G__typename = 'QuietHours';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int get startMinuteOfDay;
  @override
  int get endMinuteOfDay;
  @override
  String get timezone;
  @override
  _i2.GQuietHoursMode get mode;
  static Serializer<
          GSetNotificationPreferencesData_setNotificationPreferences_quietHours>
      get serializer =>
          _$gSetNotificationPreferencesDataSetNotificationPreferencesQuietHoursSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSetNotificationPreferencesData_setNotificationPreferences_quietHours
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GSetNotificationPreferencesData_setNotificationPreferences_quietHours?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GSetNotificationPreferencesData_setNotificationPreferences_quietHours
                .serializer,
            json,
          );
}

abstract class GSetTagNotificationOverrideData
    implements
        Built<GSetTagNotificationOverrideData,
            GSetTagNotificationOverrideDataBuilder> {
  GSetTagNotificationOverrideData._();

  factory GSetTagNotificationOverrideData(
          [void Function(GSetTagNotificationOverrideDataBuilder b) updates]) =
      _$GSetTagNotificationOverrideData;

  static void _initializeBuilder(GSetTagNotificationOverrideDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GSetTagNotificationOverrideData_setTagNotificationOverride
      get setTagNotificationOverride;
  static Serializer<GSetTagNotificationOverrideData> get serializer =>
      _$gSetTagNotificationOverrideDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSetTagNotificationOverrideData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSetTagNotificationOverrideData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GSetTagNotificationOverrideData.serializer,
        json,
      );
}

abstract class GSetTagNotificationOverrideData_setTagNotificationOverride
    implements
        Built<GSetTagNotificationOverrideData_setTagNotificationOverride,
            GSetTagNotificationOverrideData_setTagNotificationOverrideBuilder>,
        GTagNotificationOverrideFields {
  GSetTagNotificationOverrideData_setTagNotificationOverride._();

  factory GSetTagNotificationOverrideData_setTagNotificationOverride(
      [void Function(
              GSetTagNotificationOverrideData_setTagNotificationOverrideBuilder
                  b)
          updates]) = _$GSetTagNotificationOverrideData_setTagNotificationOverride;

  static void _initializeBuilder(
          GSetTagNotificationOverrideData_setTagNotificationOverrideBuilder
              b) =>
      b..G__typename = 'TagNotificationOverride';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  GSetTagNotificationOverrideData_setTagNotificationOverride_tag get tag;
  @override
  GSetTagNotificationOverrideData_setTagNotificationOverride_reasons
      get reasons;
  @override
  bool get cascade;
  @override
  bool get forceMute;
  @override
  bool get bypassDnd;
  static Serializer<GSetTagNotificationOverrideData_setTagNotificationOverride>
      get serializer =>
          _$gSetTagNotificationOverrideDataSetTagNotificationOverrideSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSetTagNotificationOverrideData_setTagNotificationOverride.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSetTagNotificationOverrideData_setTagNotificationOverride? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GSetTagNotificationOverrideData_setTagNotificationOverride.serializer,
        json,
      );
}

abstract class GSetTagNotificationOverrideData_setTagNotificationOverride_tag
    implements
        Built<GSetTagNotificationOverrideData_setTagNotificationOverride_tag,
            GSetTagNotificationOverrideData_setTagNotificationOverride_tagBuilder>,
        GTagNotificationOverrideFields_tag {
  GSetTagNotificationOverrideData_setTagNotificationOverride_tag._();

  factory GSetTagNotificationOverrideData_setTagNotificationOverride_tag(
          [void Function(
                  GSetTagNotificationOverrideData_setTagNotificationOverride_tagBuilder
                      b)
              updates]) =
      _$GSetTagNotificationOverrideData_setTagNotificationOverride_tag;

  static void _initializeBuilder(
          GSetTagNotificationOverrideData_setTagNotificationOverride_tagBuilder
              b) =>
      b..G__typename = 'Tag';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get slug;
  @override
  String get displayName;
  @override
  String get path;
  static Serializer<
          GSetTagNotificationOverrideData_setTagNotificationOverride_tag>
      get serializer =>
          _$gSetTagNotificationOverrideDataSetTagNotificationOverrideTagSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSetTagNotificationOverrideData_setTagNotificationOverride_tag
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GSetTagNotificationOverrideData_setTagNotificationOverride_tag?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GSetTagNotificationOverrideData_setTagNotificationOverride_tag
                .serializer,
            json,
          );
}

abstract class GSetTagNotificationOverrideData_setTagNotificationOverride_reasons
    implements
        Built<
            GSetTagNotificationOverrideData_setTagNotificationOverride_reasons,
            GSetTagNotificationOverrideData_setTagNotificationOverride_reasonsBuilder>,
        GTagNotificationOverrideFields_reasons,
        GReasonChannelMatrixFields {
  GSetTagNotificationOverrideData_setTagNotificationOverride_reasons._();

  factory GSetTagNotificationOverrideData_setTagNotificationOverride_reasons(
          [void Function(
                  GSetTagNotificationOverrideData_setTagNotificationOverride_reasonsBuilder
                      b)
              updates]) =
      _$GSetTagNotificationOverrideData_setTagNotificationOverride_reasons;

  static void _initializeBuilder(
          GSetTagNotificationOverrideData_setTagNotificationOverride_reasonsBuilder
              b) =>
      b..G__typename = 'ReasonChannelMatrix';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_assignment
      get assignment;
  @override
  GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_mention
      get mention;
  @override
  GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_watcher
      get watcher;
  @override
  GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_tagSubscription
      get tagSubscription;
  @override
  GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_dm get dm;
  static Serializer<
          GSetTagNotificationOverrideData_setTagNotificationOverride_reasons>
      get serializer =>
          _$gSetTagNotificationOverrideDataSetTagNotificationOverrideReasonsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSetTagNotificationOverrideData_setTagNotificationOverride_reasons
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GSetTagNotificationOverrideData_setTagNotificationOverride_reasons?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GSetTagNotificationOverrideData_setTagNotificationOverride_reasons
                .serializer,
            json,
          );
}

abstract class GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_assignment
    implements
        Built<
            GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_assignment,
            GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_assignmentBuilder>,
        GTagNotificationOverrideFields_reasons_assignment,
        GReasonChannelMatrixFields_assignment,
        GChannelPrefsFields {
  GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_assignment._();

  factory GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_assignment(
          [void Function(
                  GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_assignmentBuilder
                      b)
              updates]) =
      _$GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_assignment;

  static void _initializeBuilder(
          GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_assignmentBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<
          GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_assignment>
      get serializer =>
          _$gSetTagNotificationOverrideDataSetTagNotificationOverrideReasonsAssignmentSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_assignment
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_assignment?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_assignment
                .serializer,
            json,
          );
}

abstract class GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_mention
    implements
        Built<
            GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_mention,
            GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_mentionBuilder>,
        GTagNotificationOverrideFields_reasons_mention,
        GReasonChannelMatrixFields_mention,
        GChannelPrefsFields {
  GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_mention._();

  factory GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_mention(
          [void Function(
                  GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_mentionBuilder
                      b)
              updates]) =
      _$GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_mention;

  static void _initializeBuilder(
          GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_mentionBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<
          GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_mention>
      get serializer =>
          _$gSetTagNotificationOverrideDataSetTagNotificationOverrideReasonsMentionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_mention
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_mention?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_mention
                .serializer,
            json,
          );
}

abstract class GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_watcher
    implements
        Built<
            GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_watcher,
            GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_watcherBuilder>,
        GTagNotificationOverrideFields_reasons_watcher,
        GReasonChannelMatrixFields_watcher,
        GChannelPrefsFields {
  GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_watcher._();

  factory GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_watcher(
          [void Function(
                  GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_watcherBuilder
                      b)
              updates]) =
      _$GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_watcher;

  static void _initializeBuilder(
          GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_watcherBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<
          GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_watcher>
      get serializer =>
          _$gSetTagNotificationOverrideDataSetTagNotificationOverrideReasonsWatcherSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_watcher
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_watcher?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_watcher
                .serializer,
            json,
          );
}

abstract class GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_tagSubscription
    implements
        Built<
            GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_tagSubscription,
            GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_tagSubscriptionBuilder>,
        GTagNotificationOverrideFields_reasons_tagSubscription,
        GReasonChannelMatrixFields_tagSubscription,
        GChannelPrefsFields {
  GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_tagSubscription._();

  factory GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_tagSubscription(
          [void Function(
                  GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_tagSubscriptionBuilder
                      b)
              updates]) =
      _$GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_tagSubscription;

  static void _initializeBuilder(
          GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_tagSubscriptionBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<
          GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_tagSubscription>
      get serializer =>
          _$gSetTagNotificationOverrideDataSetTagNotificationOverrideReasonsTagSubscriptionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_tagSubscription
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_tagSubscription?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_tagSubscription
                .serializer,
            json,
          );
}

abstract class GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_dm
    implements
        Built<
            GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_dm,
            GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_dmBuilder>,
        GTagNotificationOverrideFields_reasons_dm,
        GReasonChannelMatrixFields_dm,
        GChannelPrefsFields {
  GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_dm._();

  factory GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_dm(
          [void Function(
                  GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_dmBuilder
                      b)
              updates]) =
      _$GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_dm;

  static void _initializeBuilder(
          GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_dmBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<
          GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_dm>
      get serializer =>
          _$gSetTagNotificationOverrideDataSetTagNotificationOverrideReasonsDmSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_dm
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_dm?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_dm
                .serializer,
            json,
          );
}

abstract class GClearTagNotificationOverrideData
    implements
        Built<GClearTagNotificationOverrideData,
            GClearTagNotificationOverrideDataBuilder> {
  GClearTagNotificationOverrideData._();

  factory GClearTagNotificationOverrideData(
          [void Function(GClearTagNotificationOverrideDataBuilder b) updates]) =
      _$GClearTagNotificationOverrideData;

  static void _initializeBuilder(GClearTagNotificationOverrideDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  bool get clearTagNotificationOverride;
  static Serializer<GClearTagNotificationOverrideData> get serializer =>
      _$gClearTagNotificationOverrideDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GClearTagNotificationOverrideData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GClearTagNotificationOverrideData? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GClearTagNotificationOverrideData.serializer,
        json,
      );
}

abstract class GSnoozeNotificationsData
    implements
        Built<GSnoozeNotificationsData, GSnoozeNotificationsDataBuilder> {
  GSnoozeNotificationsData._();

  factory GSnoozeNotificationsData(
          [void Function(GSnoozeNotificationsDataBuilder b) updates]) =
      _$GSnoozeNotificationsData;

  static void _initializeBuilder(GSnoozeNotificationsDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GSnoozeNotificationsData_snoozeNotifications get snoozeNotifications;
  static Serializer<GSnoozeNotificationsData> get serializer =>
      _$gSnoozeNotificationsDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSnoozeNotificationsData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSnoozeNotificationsData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GSnoozeNotificationsData.serializer,
        json,
      );
}

abstract class GSnoozeNotificationsData_snoozeNotifications
    implements
        Built<GSnoozeNotificationsData_snoozeNotifications,
            GSnoozeNotificationsData_snoozeNotificationsBuilder>,
        GNotificationPreferencesFields {
  GSnoozeNotificationsData_snoozeNotifications._();

  factory GSnoozeNotificationsData_snoozeNotifications(
      [void Function(GSnoozeNotificationsData_snoozeNotificationsBuilder b)
          updates]) = _$GSnoozeNotificationsData_snoozeNotifications;

  static void _initializeBuilder(
          GSnoozeNotificationsData_snoozeNotificationsBuilder b) =>
      b..G__typename = 'NotificationPreferences';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  GSnoozeNotificationsData_snoozeNotifications_reasons get reasons;
  @override
  GSnoozeNotificationsData_snoozeNotifications_quietHours? get quietHours;
  @override
  _i2.GTime? get snoozedUntil;
  static Serializer<GSnoozeNotificationsData_snoozeNotifications>
      get serializer => _$gSnoozeNotificationsDataSnoozeNotificationsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSnoozeNotificationsData_snoozeNotifications.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSnoozeNotificationsData_snoozeNotifications? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GSnoozeNotificationsData_snoozeNotifications.serializer,
        json,
      );
}

abstract class GSnoozeNotificationsData_snoozeNotifications_reasons
    implements
        Built<GSnoozeNotificationsData_snoozeNotifications_reasons,
            GSnoozeNotificationsData_snoozeNotifications_reasonsBuilder>,
        GNotificationPreferencesFields_reasons,
        GReasonChannelMatrixFields {
  GSnoozeNotificationsData_snoozeNotifications_reasons._();

  factory GSnoozeNotificationsData_snoozeNotifications_reasons(
      [void Function(
              GSnoozeNotificationsData_snoozeNotifications_reasonsBuilder b)
          updates]) = _$GSnoozeNotificationsData_snoozeNotifications_reasons;

  static void _initializeBuilder(
          GSnoozeNotificationsData_snoozeNotifications_reasonsBuilder b) =>
      b..G__typename = 'ReasonChannelMatrix';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  GSnoozeNotificationsData_snoozeNotifications_reasons_assignment
      get assignment;
  @override
  GSnoozeNotificationsData_snoozeNotifications_reasons_mention get mention;
  @override
  GSnoozeNotificationsData_snoozeNotifications_reasons_watcher get watcher;
  @override
  GSnoozeNotificationsData_snoozeNotifications_reasons_tagSubscription
      get tagSubscription;
  @override
  GSnoozeNotificationsData_snoozeNotifications_reasons_dm get dm;
  static Serializer<GSnoozeNotificationsData_snoozeNotifications_reasons>
      get serializer =>
          _$gSnoozeNotificationsDataSnoozeNotificationsReasonsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSnoozeNotificationsData_snoozeNotifications_reasons.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSnoozeNotificationsData_snoozeNotifications_reasons? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GSnoozeNotificationsData_snoozeNotifications_reasons.serializer,
        json,
      );
}

abstract class GSnoozeNotificationsData_snoozeNotifications_reasons_assignment
    implements
        Built<GSnoozeNotificationsData_snoozeNotifications_reasons_assignment,
            GSnoozeNotificationsData_snoozeNotifications_reasons_assignmentBuilder>,
        GNotificationPreferencesFields_reasons_assignment,
        GReasonChannelMatrixFields_assignment,
        GChannelPrefsFields {
  GSnoozeNotificationsData_snoozeNotifications_reasons_assignment._();

  factory GSnoozeNotificationsData_snoozeNotifications_reasons_assignment(
          [void Function(
                  GSnoozeNotificationsData_snoozeNotifications_reasons_assignmentBuilder
                      b)
              updates]) =
      _$GSnoozeNotificationsData_snoozeNotifications_reasons_assignment;

  static void _initializeBuilder(
          GSnoozeNotificationsData_snoozeNotifications_reasons_assignmentBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<
          GSnoozeNotificationsData_snoozeNotifications_reasons_assignment>
      get serializer =>
          _$gSnoozeNotificationsDataSnoozeNotificationsReasonsAssignmentSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSnoozeNotificationsData_snoozeNotifications_reasons_assignment
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GSnoozeNotificationsData_snoozeNotifications_reasons_assignment?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GSnoozeNotificationsData_snoozeNotifications_reasons_assignment
                .serializer,
            json,
          );
}

abstract class GSnoozeNotificationsData_snoozeNotifications_reasons_mention
    implements
        Built<GSnoozeNotificationsData_snoozeNotifications_reasons_mention,
            GSnoozeNotificationsData_snoozeNotifications_reasons_mentionBuilder>,
        GNotificationPreferencesFields_reasons_mention,
        GReasonChannelMatrixFields_mention,
        GChannelPrefsFields {
  GSnoozeNotificationsData_snoozeNotifications_reasons_mention._();

  factory GSnoozeNotificationsData_snoozeNotifications_reasons_mention(
          [void Function(
                  GSnoozeNotificationsData_snoozeNotifications_reasons_mentionBuilder
                      b)
              updates]) =
      _$GSnoozeNotificationsData_snoozeNotifications_reasons_mention;

  static void _initializeBuilder(
          GSnoozeNotificationsData_snoozeNotifications_reasons_mentionBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<
          GSnoozeNotificationsData_snoozeNotifications_reasons_mention>
      get serializer =>
          _$gSnoozeNotificationsDataSnoozeNotificationsReasonsMentionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSnoozeNotificationsData_snoozeNotifications_reasons_mention.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSnoozeNotificationsData_snoozeNotifications_reasons_mention? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GSnoozeNotificationsData_snoozeNotifications_reasons_mention.serializer,
        json,
      );
}

abstract class GSnoozeNotificationsData_snoozeNotifications_reasons_watcher
    implements
        Built<GSnoozeNotificationsData_snoozeNotifications_reasons_watcher,
            GSnoozeNotificationsData_snoozeNotifications_reasons_watcherBuilder>,
        GNotificationPreferencesFields_reasons_watcher,
        GReasonChannelMatrixFields_watcher,
        GChannelPrefsFields {
  GSnoozeNotificationsData_snoozeNotifications_reasons_watcher._();

  factory GSnoozeNotificationsData_snoozeNotifications_reasons_watcher(
          [void Function(
                  GSnoozeNotificationsData_snoozeNotifications_reasons_watcherBuilder
                      b)
              updates]) =
      _$GSnoozeNotificationsData_snoozeNotifications_reasons_watcher;

  static void _initializeBuilder(
          GSnoozeNotificationsData_snoozeNotifications_reasons_watcherBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<
          GSnoozeNotificationsData_snoozeNotifications_reasons_watcher>
      get serializer =>
          _$gSnoozeNotificationsDataSnoozeNotificationsReasonsWatcherSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSnoozeNotificationsData_snoozeNotifications_reasons_watcher.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSnoozeNotificationsData_snoozeNotifications_reasons_watcher? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GSnoozeNotificationsData_snoozeNotifications_reasons_watcher.serializer,
        json,
      );
}

abstract class GSnoozeNotificationsData_snoozeNotifications_reasons_tagSubscription
    implements
        Built<
            GSnoozeNotificationsData_snoozeNotifications_reasons_tagSubscription,
            GSnoozeNotificationsData_snoozeNotifications_reasons_tagSubscriptionBuilder>,
        GNotificationPreferencesFields_reasons_tagSubscription,
        GReasonChannelMatrixFields_tagSubscription,
        GChannelPrefsFields {
  GSnoozeNotificationsData_snoozeNotifications_reasons_tagSubscription._();

  factory GSnoozeNotificationsData_snoozeNotifications_reasons_tagSubscription(
          [void Function(
                  GSnoozeNotificationsData_snoozeNotifications_reasons_tagSubscriptionBuilder
                      b)
              updates]) =
      _$GSnoozeNotificationsData_snoozeNotifications_reasons_tagSubscription;

  static void _initializeBuilder(
          GSnoozeNotificationsData_snoozeNotifications_reasons_tagSubscriptionBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<
          GSnoozeNotificationsData_snoozeNotifications_reasons_tagSubscription>
      get serializer =>
          _$gSnoozeNotificationsDataSnoozeNotificationsReasonsTagSubscriptionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSnoozeNotificationsData_snoozeNotifications_reasons_tagSubscription
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GSnoozeNotificationsData_snoozeNotifications_reasons_tagSubscription?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GSnoozeNotificationsData_snoozeNotifications_reasons_tagSubscription
                .serializer,
            json,
          );
}

abstract class GSnoozeNotificationsData_snoozeNotifications_reasons_dm
    implements
        Built<GSnoozeNotificationsData_snoozeNotifications_reasons_dm,
            GSnoozeNotificationsData_snoozeNotifications_reasons_dmBuilder>,
        GNotificationPreferencesFields_reasons_dm,
        GReasonChannelMatrixFields_dm,
        GChannelPrefsFields {
  GSnoozeNotificationsData_snoozeNotifications_reasons_dm._();

  factory GSnoozeNotificationsData_snoozeNotifications_reasons_dm(
      [void Function(
              GSnoozeNotificationsData_snoozeNotifications_reasons_dmBuilder b)
          updates]) = _$GSnoozeNotificationsData_snoozeNotifications_reasons_dm;

  static void _initializeBuilder(
          GSnoozeNotificationsData_snoozeNotifications_reasons_dmBuilder b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<GSnoozeNotificationsData_snoozeNotifications_reasons_dm>
      get serializer =>
          _$gSnoozeNotificationsDataSnoozeNotificationsReasonsDmSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSnoozeNotificationsData_snoozeNotifications_reasons_dm.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSnoozeNotificationsData_snoozeNotifications_reasons_dm? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GSnoozeNotificationsData_snoozeNotifications_reasons_dm.serializer,
        json,
      );
}

abstract class GSnoozeNotificationsData_snoozeNotifications_quietHours
    implements
        Built<GSnoozeNotificationsData_snoozeNotifications_quietHours,
            GSnoozeNotificationsData_snoozeNotifications_quietHoursBuilder>,
        GNotificationPreferencesFields_quietHours,
        GQuietHoursFields {
  GSnoozeNotificationsData_snoozeNotifications_quietHours._();

  factory GSnoozeNotificationsData_snoozeNotifications_quietHours(
      [void Function(
              GSnoozeNotificationsData_snoozeNotifications_quietHoursBuilder b)
          updates]) = _$GSnoozeNotificationsData_snoozeNotifications_quietHours;

  static void _initializeBuilder(
          GSnoozeNotificationsData_snoozeNotifications_quietHoursBuilder b) =>
      b..G__typename = 'QuietHours';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int get startMinuteOfDay;
  @override
  int get endMinuteOfDay;
  @override
  String get timezone;
  @override
  _i2.GQuietHoursMode get mode;
  static Serializer<GSnoozeNotificationsData_snoozeNotifications_quietHours>
      get serializer =>
          _$gSnoozeNotificationsDataSnoozeNotificationsQuietHoursSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSnoozeNotificationsData_snoozeNotifications_quietHours.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSnoozeNotificationsData_snoozeNotifications_quietHours? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GSnoozeNotificationsData_snoozeNotifications_quietHours.serializer,
        json,
      );
}

abstract class GCancelSnoozeData
    implements Built<GCancelSnoozeData, GCancelSnoozeDataBuilder> {
  GCancelSnoozeData._();

  factory GCancelSnoozeData(
          [void Function(GCancelSnoozeDataBuilder b) updates]) =
      _$GCancelSnoozeData;

  static void _initializeBuilder(GCancelSnoozeDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GCancelSnoozeData_cancelSnooze get cancelSnooze;
  static Serializer<GCancelSnoozeData> get serializer =>
      _$gCancelSnoozeDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GCancelSnoozeData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GCancelSnoozeData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GCancelSnoozeData.serializer,
        json,
      );
}

abstract class GCancelSnoozeData_cancelSnooze
    implements
        Built<GCancelSnoozeData_cancelSnooze,
            GCancelSnoozeData_cancelSnoozeBuilder>,
        GNotificationPreferencesFields {
  GCancelSnoozeData_cancelSnooze._();

  factory GCancelSnoozeData_cancelSnooze(
          [void Function(GCancelSnoozeData_cancelSnoozeBuilder b) updates]) =
      _$GCancelSnoozeData_cancelSnooze;

  static void _initializeBuilder(GCancelSnoozeData_cancelSnoozeBuilder b) =>
      b..G__typename = 'NotificationPreferences';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  GCancelSnoozeData_cancelSnooze_reasons get reasons;
  @override
  GCancelSnoozeData_cancelSnooze_quietHours? get quietHours;
  @override
  _i2.GTime? get snoozedUntil;
  static Serializer<GCancelSnoozeData_cancelSnooze> get serializer =>
      _$gCancelSnoozeDataCancelSnoozeSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GCancelSnoozeData_cancelSnooze.serializer,
        this,
      ) as Map<String, dynamic>);

  static GCancelSnoozeData_cancelSnooze? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GCancelSnoozeData_cancelSnooze.serializer,
        json,
      );
}

abstract class GCancelSnoozeData_cancelSnooze_reasons
    implements
        Built<GCancelSnoozeData_cancelSnooze_reasons,
            GCancelSnoozeData_cancelSnooze_reasonsBuilder>,
        GNotificationPreferencesFields_reasons,
        GReasonChannelMatrixFields {
  GCancelSnoozeData_cancelSnooze_reasons._();

  factory GCancelSnoozeData_cancelSnooze_reasons(
      [void Function(GCancelSnoozeData_cancelSnooze_reasonsBuilder b)
          updates]) = _$GCancelSnoozeData_cancelSnooze_reasons;

  static void _initializeBuilder(
          GCancelSnoozeData_cancelSnooze_reasonsBuilder b) =>
      b..G__typename = 'ReasonChannelMatrix';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  GCancelSnoozeData_cancelSnooze_reasons_assignment get assignment;
  @override
  GCancelSnoozeData_cancelSnooze_reasons_mention get mention;
  @override
  GCancelSnoozeData_cancelSnooze_reasons_watcher get watcher;
  @override
  GCancelSnoozeData_cancelSnooze_reasons_tagSubscription get tagSubscription;
  @override
  GCancelSnoozeData_cancelSnooze_reasons_dm get dm;
  static Serializer<GCancelSnoozeData_cancelSnooze_reasons> get serializer =>
      _$gCancelSnoozeDataCancelSnoozeReasonsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GCancelSnoozeData_cancelSnooze_reasons.serializer,
        this,
      ) as Map<String, dynamic>);

  static GCancelSnoozeData_cancelSnooze_reasons? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GCancelSnoozeData_cancelSnooze_reasons.serializer,
        json,
      );
}

abstract class GCancelSnoozeData_cancelSnooze_reasons_assignment
    implements
        Built<GCancelSnoozeData_cancelSnooze_reasons_assignment,
            GCancelSnoozeData_cancelSnooze_reasons_assignmentBuilder>,
        GNotificationPreferencesFields_reasons_assignment,
        GReasonChannelMatrixFields_assignment,
        GChannelPrefsFields {
  GCancelSnoozeData_cancelSnooze_reasons_assignment._();

  factory GCancelSnoozeData_cancelSnooze_reasons_assignment(
      [void Function(GCancelSnoozeData_cancelSnooze_reasons_assignmentBuilder b)
          updates]) = _$GCancelSnoozeData_cancelSnooze_reasons_assignment;

  static void _initializeBuilder(
          GCancelSnoozeData_cancelSnooze_reasons_assignmentBuilder b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<GCancelSnoozeData_cancelSnooze_reasons_assignment>
      get serializer =>
          _$gCancelSnoozeDataCancelSnoozeReasonsAssignmentSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GCancelSnoozeData_cancelSnooze_reasons_assignment.serializer,
        this,
      ) as Map<String, dynamic>);

  static GCancelSnoozeData_cancelSnooze_reasons_assignment? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GCancelSnoozeData_cancelSnooze_reasons_assignment.serializer,
        json,
      );
}

abstract class GCancelSnoozeData_cancelSnooze_reasons_mention
    implements
        Built<GCancelSnoozeData_cancelSnooze_reasons_mention,
            GCancelSnoozeData_cancelSnooze_reasons_mentionBuilder>,
        GNotificationPreferencesFields_reasons_mention,
        GReasonChannelMatrixFields_mention,
        GChannelPrefsFields {
  GCancelSnoozeData_cancelSnooze_reasons_mention._();

  factory GCancelSnoozeData_cancelSnooze_reasons_mention(
      [void Function(GCancelSnoozeData_cancelSnooze_reasons_mentionBuilder b)
          updates]) = _$GCancelSnoozeData_cancelSnooze_reasons_mention;

  static void _initializeBuilder(
          GCancelSnoozeData_cancelSnooze_reasons_mentionBuilder b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<GCancelSnoozeData_cancelSnooze_reasons_mention>
      get serializer => _$gCancelSnoozeDataCancelSnoozeReasonsMentionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GCancelSnoozeData_cancelSnooze_reasons_mention.serializer,
        this,
      ) as Map<String, dynamic>);

  static GCancelSnoozeData_cancelSnooze_reasons_mention? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GCancelSnoozeData_cancelSnooze_reasons_mention.serializer,
        json,
      );
}

abstract class GCancelSnoozeData_cancelSnooze_reasons_watcher
    implements
        Built<GCancelSnoozeData_cancelSnooze_reasons_watcher,
            GCancelSnoozeData_cancelSnooze_reasons_watcherBuilder>,
        GNotificationPreferencesFields_reasons_watcher,
        GReasonChannelMatrixFields_watcher,
        GChannelPrefsFields {
  GCancelSnoozeData_cancelSnooze_reasons_watcher._();

  factory GCancelSnoozeData_cancelSnooze_reasons_watcher(
      [void Function(GCancelSnoozeData_cancelSnooze_reasons_watcherBuilder b)
          updates]) = _$GCancelSnoozeData_cancelSnooze_reasons_watcher;

  static void _initializeBuilder(
          GCancelSnoozeData_cancelSnooze_reasons_watcherBuilder b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<GCancelSnoozeData_cancelSnooze_reasons_watcher>
      get serializer => _$gCancelSnoozeDataCancelSnoozeReasonsWatcherSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GCancelSnoozeData_cancelSnooze_reasons_watcher.serializer,
        this,
      ) as Map<String, dynamic>);

  static GCancelSnoozeData_cancelSnooze_reasons_watcher? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GCancelSnoozeData_cancelSnooze_reasons_watcher.serializer,
        json,
      );
}

abstract class GCancelSnoozeData_cancelSnooze_reasons_tagSubscription
    implements
        Built<GCancelSnoozeData_cancelSnooze_reasons_tagSubscription,
            GCancelSnoozeData_cancelSnooze_reasons_tagSubscriptionBuilder>,
        GNotificationPreferencesFields_reasons_tagSubscription,
        GReasonChannelMatrixFields_tagSubscription,
        GChannelPrefsFields {
  GCancelSnoozeData_cancelSnooze_reasons_tagSubscription._();

  factory GCancelSnoozeData_cancelSnooze_reasons_tagSubscription(
      [void Function(
              GCancelSnoozeData_cancelSnooze_reasons_tagSubscriptionBuilder b)
          updates]) = _$GCancelSnoozeData_cancelSnooze_reasons_tagSubscription;

  static void _initializeBuilder(
          GCancelSnoozeData_cancelSnooze_reasons_tagSubscriptionBuilder b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<GCancelSnoozeData_cancelSnooze_reasons_tagSubscription>
      get serializer =>
          _$gCancelSnoozeDataCancelSnoozeReasonsTagSubscriptionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GCancelSnoozeData_cancelSnooze_reasons_tagSubscription.serializer,
        this,
      ) as Map<String, dynamic>);

  static GCancelSnoozeData_cancelSnooze_reasons_tagSubscription? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GCancelSnoozeData_cancelSnooze_reasons_tagSubscription.serializer,
        json,
      );
}

abstract class GCancelSnoozeData_cancelSnooze_reasons_dm
    implements
        Built<GCancelSnoozeData_cancelSnooze_reasons_dm,
            GCancelSnoozeData_cancelSnooze_reasons_dmBuilder>,
        GNotificationPreferencesFields_reasons_dm,
        GReasonChannelMatrixFields_dm,
        GChannelPrefsFields {
  GCancelSnoozeData_cancelSnooze_reasons_dm._();

  factory GCancelSnoozeData_cancelSnooze_reasons_dm(
      [void Function(GCancelSnoozeData_cancelSnooze_reasons_dmBuilder b)
          updates]) = _$GCancelSnoozeData_cancelSnooze_reasons_dm;

  static void _initializeBuilder(
          GCancelSnoozeData_cancelSnooze_reasons_dmBuilder b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<GCancelSnoozeData_cancelSnooze_reasons_dm> get serializer =>
      _$gCancelSnoozeDataCancelSnoozeReasonsDmSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GCancelSnoozeData_cancelSnooze_reasons_dm.serializer,
        this,
      ) as Map<String, dynamic>);

  static GCancelSnoozeData_cancelSnooze_reasons_dm? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GCancelSnoozeData_cancelSnooze_reasons_dm.serializer,
        json,
      );
}

abstract class GCancelSnoozeData_cancelSnooze_quietHours
    implements
        Built<GCancelSnoozeData_cancelSnooze_quietHours,
            GCancelSnoozeData_cancelSnooze_quietHoursBuilder>,
        GNotificationPreferencesFields_quietHours,
        GQuietHoursFields {
  GCancelSnoozeData_cancelSnooze_quietHours._();

  factory GCancelSnoozeData_cancelSnooze_quietHours(
      [void Function(GCancelSnoozeData_cancelSnooze_quietHoursBuilder b)
          updates]) = _$GCancelSnoozeData_cancelSnooze_quietHours;

  static void _initializeBuilder(
          GCancelSnoozeData_cancelSnooze_quietHoursBuilder b) =>
      b..G__typename = 'QuietHours';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int get startMinuteOfDay;
  @override
  int get endMinuteOfDay;
  @override
  String get timezone;
  @override
  _i2.GQuietHoursMode get mode;
  static Serializer<GCancelSnoozeData_cancelSnooze_quietHours> get serializer =>
      _$gCancelSnoozeDataCancelSnoozeQuietHoursSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GCancelSnoozeData_cancelSnooze_quietHours.serializer,
        this,
      ) as Map<String, dynamic>);

  static GCancelSnoozeData_cancelSnooze_quietHours? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GCancelSnoozeData_cancelSnooze_quietHours.serializer,
        json,
      );
}

abstract class GChannelPrefsFields {
  String get G__typename;
  bool get inbox;
  bool get realtime;
  bool get push;
  bool get email;
  Map<String, dynamic> toJson();
}

abstract class GChannelPrefsFieldsData
    implements
        Built<GChannelPrefsFieldsData, GChannelPrefsFieldsDataBuilder>,
        GChannelPrefsFields {
  GChannelPrefsFieldsData._();

  factory GChannelPrefsFieldsData(
          [void Function(GChannelPrefsFieldsDataBuilder b) updates]) =
      _$GChannelPrefsFieldsData;

  static void _initializeBuilder(GChannelPrefsFieldsDataBuilder b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<GChannelPrefsFieldsData> get serializer =>
      _$gChannelPrefsFieldsDataSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GChannelPrefsFieldsData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GChannelPrefsFieldsData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GChannelPrefsFieldsData.serializer,
        json,
      );
}

abstract class GReasonChannelMatrixFields {
  String get G__typename;
  GReasonChannelMatrixFields_assignment get assignment;
  GReasonChannelMatrixFields_mention get mention;
  GReasonChannelMatrixFields_watcher get watcher;
  GReasonChannelMatrixFields_tagSubscription get tagSubscription;
  GReasonChannelMatrixFields_dm get dm;
  Map<String, dynamic> toJson();
}

abstract class GReasonChannelMatrixFields_assignment
    implements GChannelPrefsFields {
  @override
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  @override
  Map<String, dynamic> toJson();
}

abstract class GReasonChannelMatrixFields_mention
    implements GChannelPrefsFields {
  @override
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  @override
  Map<String, dynamic> toJson();
}

abstract class GReasonChannelMatrixFields_watcher
    implements GChannelPrefsFields {
  @override
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  @override
  Map<String, dynamic> toJson();
}

abstract class GReasonChannelMatrixFields_tagSubscription
    implements GChannelPrefsFields {
  @override
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  @override
  Map<String, dynamic> toJson();
}

abstract class GReasonChannelMatrixFields_dm implements GChannelPrefsFields {
  @override
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  @override
  Map<String, dynamic> toJson();
}

abstract class GReasonChannelMatrixFieldsData
    implements
        Built<GReasonChannelMatrixFieldsData,
            GReasonChannelMatrixFieldsDataBuilder>,
        GReasonChannelMatrixFields {
  GReasonChannelMatrixFieldsData._();

  factory GReasonChannelMatrixFieldsData(
          [void Function(GReasonChannelMatrixFieldsDataBuilder b) updates]) =
      _$GReasonChannelMatrixFieldsData;

  static void _initializeBuilder(GReasonChannelMatrixFieldsDataBuilder b) =>
      b..G__typename = 'ReasonChannelMatrix';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  GReasonChannelMatrixFieldsData_assignment get assignment;
  @override
  GReasonChannelMatrixFieldsData_mention get mention;
  @override
  GReasonChannelMatrixFieldsData_watcher get watcher;
  @override
  GReasonChannelMatrixFieldsData_tagSubscription get tagSubscription;
  @override
  GReasonChannelMatrixFieldsData_dm get dm;
  static Serializer<GReasonChannelMatrixFieldsData> get serializer =>
      _$gReasonChannelMatrixFieldsDataSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GReasonChannelMatrixFieldsData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GReasonChannelMatrixFieldsData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GReasonChannelMatrixFieldsData.serializer,
        json,
      );
}

abstract class GReasonChannelMatrixFieldsData_assignment
    implements
        Built<GReasonChannelMatrixFieldsData_assignment,
            GReasonChannelMatrixFieldsData_assignmentBuilder>,
        GReasonChannelMatrixFields_assignment,
        GChannelPrefsFields {
  GReasonChannelMatrixFieldsData_assignment._();

  factory GReasonChannelMatrixFieldsData_assignment(
      [void Function(GReasonChannelMatrixFieldsData_assignmentBuilder b)
          updates]) = _$GReasonChannelMatrixFieldsData_assignment;

  static void _initializeBuilder(
          GReasonChannelMatrixFieldsData_assignmentBuilder b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<GReasonChannelMatrixFieldsData_assignment> get serializer =>
      _$gReasonChannelMatrixFieldsDataAssignmentSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GReasonChannelMatrixFieldsData_assignment.serializer,
        this,
      ) as Map<String, dynamic>);

  static GReasonChannelMatrixFieldsData_assignment? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GReasonChannelMatrixFieldsData_assignment.serializer,
        json,
      );
}

abstract class GReasonChannelMatrixFieldsData_mention
    implements
        Built<GReasonChannelMatrixFieldsData_mention,
            GReasonChannelMatrixFieldsData_mentionBuilder>,
        GReasonChannelMatrixFields_mention,
        GChannelPrefsFields {
  GReasonChannelMatrixFieldsData_mention._();

  factory GReasonChannelMatrixFieldsData_mention(
      [void Function(GReasonChannelMatrixFieldsData_mentionBuilder b)
          updates]) = _$GReasonChannelMatrixFieldsData_mention;

  static void _initializeBuilder(
          GReasonChannelMatrixFieldsData_mentionBuilder b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<GReasonChannelMatrixFieldsData_mention> get serializer =>
      _$gReasonChannelMatrixFieldsDataMentionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GReasonChannelMatrixFieldsData_mention.serializer,
        this,
      ) as Map<String, dynamic>);

  static GReasonChannelMatrixFieldsData_mention? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GReasonChannelMatrixFieldsData_mention.serializer,
        json,
      );
}

abstract class GReasonChannelMatrixFieldsData_watcher
    implements
        Built<GReasonChannelMatrixFieldsData_watcher,
            GReasonChannelMatrixFieldsData_watcherBuilder>,
        GReasonChannelMatrixFields_watcher,
        GChannelPrefsFields {
  GReasonChannelMatrixFieldsData_watcher._();

  factory GReasonChannelMatrixFieldsData_watcher(
      [void Function(GReasonChannelMatrixFieldsData_watcherBuilder b)
          updates]) = _$GReasonChannelMatrixFieldsData_watcher;

  static void _initializeBuilder(
          GReasonChannelMatrixFieldsData_watcherBuilder b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<GReasonChannelMatrixFieldsData_watcher> get serializer =>
      _$gReasonChannelMatrixFieldsDataWatcherSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GReasonChannelMatrixFieldsData_watcher.serializer,
        this,
      ) as Map<String, dynamic>);

  static GReasonChannelMatrixFieldsData_watcher? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GReasonChannelMatrixFieldsData_watcher.serializer,
        json,
      );
}

abstract class GReasonChannelMatrixFieldsData_tagSubscription
    implements
        Built<GReasonChannelMatrixFieldsData_tagSubscription,
            GReasonChannelMatrixFieldsData_tagSubscriptionBuilder>,
        GReasonChannelMatrixFields_tagSubscription,
        GChannelPrefsFields {
  GReasonChannelMatrixFieldsData_tagSubscription._();

  factory GReasonChannelMatrixFieldsData_tagSubscription(
      [void Function(GReasonChannelMatrixFieldsData_tagSubscriptionBuilder b)
          updates]) = _$GReasonChannelMatrixFieldsData_tagSubscription;

  static void _initializeBuilder(
          GReasonChannelMatrixFieldsData_tagSubscriptionBuilder b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<GReasonChannelMatrixFieldsData_tagSubscription>
      get serializer =>
          _$gReasonChannelMatrixFieldsDataTagSubscriptionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GReasonChannelMatrixFieldsData_tagSubscription.serializer,
        this,
      ) as Map<String, dynamic>);

  static GReasonChannelMatrixFieldsData_tagSubscription? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GReasonChannelMatrixFieldsData_tagSubscription.serializer,
        json,
      );
}

abstract class GReasonChannelMatrixFieldsData_dm
    implements
        Built<GReasonChannelMatrixFieldsData_dm,
            GReasonChannelMatrixFieldsData_dmBuilder>,
        GReasonChannelMatrixFields_dm,
        GChannelPrefsFields {
  GReasonChannelMatrixFieldsData_dm._();

  factory GReasonChannelMatrixFieldsData_dm(
          [void Function(GReasonChannelMatrixFieldsData_dmBuilder b) updates]) =
      _$GReasonChannelMatrixFieldsData_dm;

  static void _initializeBuilder(GReasonChannelMatrixFieldsData_dmBuilder b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<GReasonChannelMatrixFieldsData_dm> get serializer =>
      _$gReasonChannelMatrixFieldsDataDmSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GReasonChannelMatrixFieldsData_dm.serializer,
        this,
      ) as Map<String, dynamic>);

  static GReasonChannelMatrixFieldsData_dm? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GReasonChannelMatrixFieldsData_dm.serializer,
        json,
      );
}

abstract class GQuietHoursFields {
  String get G__typename;
  int get startMinuteOfDay;
  int get endMinuteOfDay;
  String get timezone;
  _i2.GQuietHoursMode get mode;
  Map<String, dynamic> toJson();
}

abstract class GQuietHoursFieldsData
    implements
        Built<GQuietHoursFieldsData, GQuietHoursFieldsDataBuilder>,
        GQuietHoursFields {
  GQuietHoursFieldsData._();

  factory GQuietHoursFieldsData(
          [void Function(GQuietHoursFieldsDataBuilder b) updates]) =
      _$GQuietHoursFieldsData;

  static void _initializeBuilder(GQuietHoursFieldsDataBuilder b) =>
      b..G__typename = 'QuietHours';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int get startMinuteOfDay;
  @override
  int get endMinuteOfDay;
  @override
  String get timezone;
  @override
  _i2.GQuietHoursMode get mode;
  static Serializer<GQuietHoursFieldsData> get serializer =>
      _$gQuietHoursFieldsDataSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GQuietHoursFieldsData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GQuietHoursFieldsData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GQuietHoursFieldsData.serializer,
        json,
      );
}

abstract class GNotificationPreferencesFields {
  String get G__typename;
  GNotificationPreferencesFields_reasons get reasons;
  GNotificationPreferencesFields_quietHours? get quietHours;
  _i2.GTime? get snoozedUntil;
  Map<String, dynamic> toJson();
}

abstract class GNotificationPreferencesFields_reasons
    implements GReasonChannelMatrixFields {
  @override
  String get G__typename;
  @override
  GNotificationPreferencesFields_reasons_assignment get assignment;
  @override
  GNotificationPreferencesFields_reasons_mention get mention;
  @override
  GNotificationPreferencesFields_reasons_watcher get watcher;
  @override
  GNotificationPreferencesFields_reasons_tagSubscription get tagSubscription;
  @override
  GNotificationPreferencesFields_reasons_dm get dm;
  @override
  Map<String, dynamic> toJson();
}

abstract class GNotificationPreferencesFields_reasons_assignment
    implements GReasonChannelMatrixFields_assignment, GChannelPrefsFields {
  @override
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  @override
  Map<String, dynamic> toJson();
}

abstract class GNotificationPreferencesFields_reasons_mention
    implements GReasonChannelMatrixFields_mention, GChannelPrefsFields {
  @override
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  @override
  Map<String, dynamic> toJson();
}

abstract class GNotificationPreferencesFields_reasons_watcher
    implements GReasonChannelMatrixFields_watcher, GChannelPrefsFields {
  @override
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  @override
  Map<String, dynamic> toJson();
}

abstract class GNotificationPreferencesFields_reasons_tagSubscription
    implements GReasonChannelMatrixFields_tagSubscription, GChannelPrefsFields {
  @override
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  @override
  Map<String, dynamic> toJson();
}

abstract class GNotificationPreferencesFields_reasons_dm
    implements GReasonChannelMatrixFields_dm, GChannelPrefsFields {
  @override
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  @override
  Map<String, dynamic> toJson();
}

abstract class GNotificationPreferencesFields_quietHours
    implements GQuietHoursFields {
  @override
  String get G__typename;
  @override
  int get startMinuteOfDay;
  @override
  int get endMinuteOfDay;
  @override
  String get timezone;
  @override
  _i2.GQuietHoursMode get mode;
  @override
  Map<String, dynamic> toJson();
}

abstract class GNotificationPreferencesFieldsData
    implements
        Built<GNotificationPreferencesFieldsData,
            GNotificationPreferencesFieldsDataBuilder>,
        GNotificationPreferencesFields {
  GNotificationPreferencesFieldsData._();

  factory GNotificationPreferencesFieldsData(
      [void Function(GNotificationPreferencesFieldsDataBuilder b)
          updates]) = _$GNotificationPreferencesFieldsData;

  static void _initializeBuilder(GNotificationPreferencesFieldsDataBuilder b) =>
      b..G__typename = 'NotificationPreferences';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  GNotificationPreferencesFieldsData_reasons get reasons;
  @override
  GNotificationPreferencesFieldsData_quietHours? get quietHours;
  @override
  _i2.GTime? get snoozedUntil;
  static Serializer<GNotificationPreferencesFieldsData> get serializer =>
      _$gNotificationPreferencesFieldsDataSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GNotificationPreferencesFieldsData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GNotificationPreferencesFieldsData? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GNotificationPreferencesFieldsData.serializer,
        json,
      );
}

abstract class GNotificationPreferencesFieldsData_reasons
    implements
        Built<GNotificationPreferencesFieldsData_reasons,
            GNotificationPreferencesFieldsData_reasonsBuilder>,
        GNotificationPreferencesFields_reasons,
        GReasonChannelMatrixFields {
  GNotificationPreferencesFieldsData_reasons._();

  factory GNotificationPreferencesFieldsData_reasons(
      [void Function(GNotificationPreferencesFieldsData_reasonsBuilder b)
          updates]) = _$GNotificationPreferencesFieldsData_reasons;

  static void _initializeBuilder(
          GNotificationPreferencesFieldsData_reasonsBuilder b) =>
      b..G__typename = 'ReasonChannelMatrix';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  GNotificationPreferencesFieldsData_reasons_assignment get assignment;
  @override
  GNotificationPreferencesFieldsData_reasons_mention get mention;
  @override
  GNotificationPreferencesFieldsData_reasons_watcher get watcher;
  @override
  GNotificationPreferencesFieldsData_reasons_tagSubscription
      get tagSubscription;
  @override
  GNotificationPreferencesFieldsData_reasons_dm get dm;
  static Serializer<GNotificationPreferencesFieldsData_reasons>
      get serializer => _$gNotificationPreferencesFieldsDataReasonsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GNotificationPreferencesFieldsData_reasons.serializer,
        this,
      ) as Map<String, dynamic>);

  static GNotificationPreferencesFieldsData_reasons? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GNotificationPreferencesFieldsData_reasons.serializer,
        json,
      );
}

abstract class GNotificationPreferencesFieldsData_reasons_assignment
    implements
        Built<GNotificationPreferencesFieldsData_reasons_assignment,
            GNotificationPreferencesFieldsData_reasons_assignmentBuilder>,
        GNotificationPreferencesFields_reasons_assignment,
        GReasonChannelMatrixFields_assignment,
        GChannelPrefsFields {
  GNotificationPreferencesFieldsData_reasons_assignment._();

  factory GNotificationPreferencesFieldsData_reasons_assignment(
      [void Function(
              GNotificationPreferencesFieldsData_reasons_assignmentBuilder b)
          updates]) = _$GNotificationPreferencesFieldsData_reasons_assignment;

  static void _initializeBuilder(
          GNotificationPreferencesFieldsData_reasons_assignmentBuilder b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<GNotificationPreferencesFieldsData_reasons_assignment>
      get serializer =>
          _$gNotificationPreferencesFieldsDataReasonsAssignmentSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GNotificationPreferencesFieldsData_reasons_assignment.serializer,
        this,
      ) as Map<String, dynamic>);

  static GNotificationPreferencesFieldsData_reasons_assignment? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GNotificationPreferencesFieldsData_reasons_assignment.serializer,
        json,
      );
}

abstract class GNotificationPreferencesFieldsData_reasons_mention
    implements
        Built<GNotificationPreferencesFieldsData_reasons_mention,
            GNotificationPreferencesFieldsData_reasons_mentionBuilder>,
        GNotificationPreferencesFields_reasons_mention,
        GReasonChannelMatrixFields_mention,
        GChannelPrefsFields {
  GNotificationPreferencesFieldsData_reasons_mention._();

  factory GNotificationPreferencesFieldsData_reasons_mention(
      [void Function(
              GNotificationPreferencesFieldsData_reasons_mentionBuilder b)
          updates]) = _$GNotificationPreferencesFieldsData_reasons_mention;

  static void _initializeBuilder(
          GNotificationPreferencesFieldsData_reasons_mentionBuilder b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<GNotificationPreferencesFieldsData_reasons_mention>
      get serializer =>
          _$gNotificationPreferencesFieldsDataReasonsMentionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GNotificationPreferencesFieldsData_reasons_mention.serializer,
        this,
      ) as Map<String, dynamic>);

  static GNotificationPreferencesFieldsData_reasons_mention? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GNotificationPreferencesFieldsData_reasons_mention.serializer,
        json,
      );
}

abstract class GNotificationPreferencesFieldsData_reasons_watcher
    implements
        Built<GNotificationPreferencesFieldsData_reasons_watcher,
            GNotificationPreferencesFieldsData_reasons_watcherBuilder>,
        GNotificationPreferencesFields_reasons_watcher,
        GReasonChannelMatrixFields_watcher,
        GChannelPrefsFields {
  GNotificationPreferencesFieldsData_reasons_watcher._();

  factory GNotificationPreferencesFieldsData_reasons_watcher(
      [void Function(
              GNotificationPreferencesFieldsData_reasons_watcherBuilder b)
          updates]) = _$GNotificationPreferencesFieldsData_reasons_watcher;

  static void _initializeBuilder(
          GNotificationPreferencesFieldsData_reasons_watcherBuilder b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<GNotificationPreferencesFieldsData_reasons_watcher>
      get serializer =>
          _$gNotificationPreferencesFieldsDataReasonsWatcherSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GNotificationPreferencesFieldsData_reasons_watcher.serializer,
        this,
      ) as Map<String, dynamic>);

  static GNotificationPreferencesFieldsData_reasons_watcher? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GNotificationPreferencesFieldsData_reasons_watcher.serializer,
        json,
      );
}

abstract class GNotificationPreferencesFieldsData_reasons_tagSubscription
    implements
        Built<GNotificationPreferencesFieldsData_reasons_tagSubscription,
            GNotificationPreferencesFieldsData_reasons_tagSubscriptionBuilder>,
        GNotificationPreferencesFields_reasons_tagSubscription,
        GReasonChannelMatrixFields_tagSubscription,
        GChannelPrefsFields {
  GNotificationPreferencesFieldsData_reasons_tagSubscription._();

  factory GNotificationPreferencesFieldsData_reasons_tagSubscription(
      [void Function(
              GNotificationPreferencesFieldsData_reasons_tagSubscriptionBuilder
                  b)
          updates]) = _$GNotificationPreferencesFieldsData_reasons_tagSubscription;

  static void _initializeBuilder(
          GNotificationPreferencesFieldsData_reasons_tagSubscriptionBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<GNotificationPreferencesFieldsData_reasons_tagSubscription>
      get serializer =>
          _$gNotificationPreferencesFieldsDataReasonsTagSubscriptionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GNotificationPreferencesFieldsData_reasons_tagSubscription.serializer,
        this,
      ) as Map<String, dynamic>);

  static GNotificationPreferencesFieldsData_reasons_tagSubscription? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GNotificationPreferencesFieldsData_reasons_tagSubscription.serializer,
        json,
      );
}

abstract class GNotificationPreferencesFieldsData_reasons_dm
    implements
        Built<GNotificationPreferencesFieldsData_reasons_dm,
            GNotificationPreferencesFieldsData_reasons_dmBuilder>,
        GNotificationPreferencesFields_reasons_dm,
        GReasonChannelMatrixFields_dm,
        GChannelPrefsFields {
  GNotificationPreferencesFieldsData_reasons_dm._();

  factory GNotificationPreferencesFieldsData_reasons_dm(
      [void Function(GNotificationPreferencesFieldsData_reasons_dmBuilder b)
          updates]) = _$GNotificationPreferencesFieldsData_reasons_dm;

  static void _initializeBuilder(
          GNotificationPreferencesFieldsData_reasons_dmBuilder b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<GNotificationPreferencesFieldsData_reasons_dm>
      get serializer => _$gNotificationPreferencesFieldsDataReasonsDmSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GNotificationPreferencesFieldsData_reasons_dm.serializer,
        this,
      ) as Map<String, dynamic>);

  static GNotificationPreferencesFieldsData_reasons_dm? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GNotificationPreferencesFieldsData_reasons_dm.serializer,
        json,
      );
}

abstract class GNotificationPreferencesFieldsData_quietHours
    implements
        Built<GNotificationPreferencesFieldsData_quietHours,
            GNotificationPreferencesFieldsData_quietHoursBuilder>,
        GNotificationPreferencesFields_quietHours,
        GQuietHoursFields {
  GNotificationPreferencesFieldsData_quietHours._();

  factory GNotificationPreferencesFieldsData_quietHours(
      [void Function(GNotificationPreferencesFieldsData_quietHoursBuilder b)
          updates]) = _$GNotificationPreferencesFieldsData_quietHours;

  static void _initializeBuilder(
          GNotificationPreferencesFieldsData_quietHoursBuilder b) =>
      b..G__typename = 'QuietHours';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int get startMinuteOfDay;
  @override
  int get endMinuteOfDay;
  @override
  String get timezone;
  @override
  _i2.GQuietHoursMode get mode;
  static Serializer<GNotificationPreferencesFieldsData_quietHours>
      get serializer =>
          _$gNotificationPreferencesFieldsDataQuietHoursSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GNotificationPreferencesFieldsData_quietHours.serializer,
        this,
      ) as Map<String, dynamic>);

  static GNotificationPreferencesFieldsData_quietHours? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GNotificationPreferencesFieldsData_quietHours.serializer,
        json,
      );
}

abstract class GTagNotificationOverrideFields {
  String get G__typename;
  GTagNotificationOverrideFields_tag get tag;
  GTagNotificationOverrideFields_reasons get reasons;
  bool get cascade;
  bool get forceMute;
  bool get bypassDnd;
  Map<String, dynamic> toJson();
}

abstract class GTagNotificationOverrideFields_tag {
  String get G__typename;
  String get id;
  String get slug;
  String get displayName;
  String get path;
  Map<String, dynamic> toJson();
}

abstract class GTagNotificationOverrideFields_reasons
    implements GReasonChannelMatrixFields {
  @override
  String get G__typename;
  @override
  GTagNotificationOverrideFields_reasons_assignment get assignment;
  @override
  GTagNotificationOverrideFields_reasons_mention get mention;
  @override
  GTagNotificationOverrideFields_reasons_watcher get watcher;
  @override
  GTagNotificationOverrideFields_reasons_tagSubscription get tagSubscription;
  @override
  GTagNotificationOverrideFields_reasons_dm get dm;
  @override
  Map<String, dynamic> toJson();
}

abstract class GTagNotificationOverrideFields_reasons_assignment
    implements GReasonChannelMatrixFields_assignment, GChannelPrefsFields {
  @override
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  @override
  Map<String, dynamic> toJson();
}

abstract class GTagNotificationOverrideFields_reasons_mention
    implements GReasonChannelMatrixFields_mention, GChannelPrefsFields {
  @override
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  @override
  Map<String, dynamic> toJson();
}

abstract class GTagNotificationOverrideFields_reasons_watcher
    implements GReasonChannelMatrixFields_watcher, GChannelPrefsFields {
  @override
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  @override
  Map<String, dynamic> toJson();
}

abstract class GTagNotificationOverrideFields_reasons_tagSubscription
    implements GReasonChannelMatrixFields_tagSubscription, GChannelPrefsFields {
  @override
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  @override
  Map<String, dynamic> toJson();
}

abstract class GTagNotificationOverrideFields_reasons_dm
    implements GReasonChannelMatrixFields_dm, GChannelPrefsFields {
  @override
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  @override
  Map<String, dynamic> toJson();
}

abstract class GTagNotificationOverrideFieldsData
    implements
        Built<GTagNotificationOverrideFieldsData,
            GTagNotificationOverrideFieldsDataBuilder>,
        GTagNotificationOverrideFields {
  GTagNotificationOverrideFieldsData._();

  factory GTagNotificationOverrideFieldsData(
      [void Function(GTagNotificationOverrideFieldsDataBuilder b)
          updates]) = _$GTagNotificationOverrideFieldsData;

  static void _initializeBuilder(GTagNotificationOverrideFieldsDataBuilder b) =>
      b..G__typename = 'TagNotificationOverride';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  GTagNotificationOverrideFieldsData_tag get tag;
  @override
  GTagNotificationOverrideFieldsData_reasons get reasons;
  @override
  bool get cascade;
  @override
  bool get forceMute;
  @override
  bool get bypassDnd;
  static Serializer<GTagNotificationOverrideFieldsData> get serializer =>
      _$gTagNotificationOverrideFieldsDataSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GTagNotificationOverrideFieldsData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GTagNotificationOverrideFieldsData? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GTagNotificationOverrideFieldsData.serializer,
        json,
      );
}

abstract class GTagNotificationOverrideFieldsData_tag
    implements
        Built<GTagNotificationOverrideFieldsData_tag,
            GTagNotificationOverrideFieldsData_tagBuilder>,
        GTagNotificationOverrideFields_tag {
  GTagNotificationOverrideFieldsData_tag._();

  factory GTagNotificationOverrideFieldsData_tag(
      [void Function(GTagNotificationOverrideFieldsData_tagBuilder b)
          updates]) = _$GTagNotificationOverrideFieldsData_tag;

  static void _initializeBuilder(
          GTagNotificationOverrideFieldsData_tagBuilder b) =>
      b..G__typename = 'Tag';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get slug;
  @override
  String get displayName;
  @override
  String get path;
  static Serializer<GTagNotificationOverrideFieldsData_tag> get serializer =>
      _$gTagNotificationOverrideFieldsDataTagSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GTagNotificationOverrideFieldsData_tag.serializer,
        this,
      ) as Map<String, dynamic>);

  static GTagNotificationOverrideFieldsData_tag? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GTagNotificationOverrideFieldsData_tag.serializer,
        json,
      );
}

abstract class GTagNotificationOverrideFieldsData_reasons
    implements
        Built<GTagNotificationOverrideFieldsData_reasons,
            GTagNotificationOverrideFieldsData_reasonsBuilder>,
        GTagNotificationOverrideFields_reasons,
        GReasonChannelMatrixFields {
  GTagNotificationOverrideFieldsData_reasons._();

  factory GTagNotificationOverrideFieldsData_reasons(
      [void Function(GTagNotificationOverrideFieldsData_reasonsBuilder b)
          updates]) = _$GTagNotificationOverrideFieldsData_reasons;

  static void _initializeBuilder(
          GTagNotificationOverrideFieldsData_reasonsBuilder b) =>
      b..G__typename = 'ReasonChannelMatrix';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  GTagNotificationOverrideFieldsData_reasons_assignment get assignment;
  @override
  GTagNotificationOverrideFieldsData_reasons_mention get mention;
  @override
  GTagNotificationOverrideFieldsData_reasons_watcher get watcher;
  @override
  GTagNotificationOverrideFieldsData_reasons_tagSubscription
      get tagSubscription;
  @override
  GTagNotificationOverrideFieldsData_reasons_dm get dm;
  static Serializer<GTagNotificationOverrideFieldsData_reasons>
      get serializer => _$gTagNotificationOverrideFieldsDataReasonsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GTagNotificationOverrideFieldsData_reasons.serializer,
        this,
      ) as Map<String, dynamic>);

  static GTagNotificationOverrideFieldsData_reasons? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GTagNotificationOverrideFieldsData_reasons.serializer,
        json,
      );
}

abstract class GTagNotificationOverrideFieldsData_reasons_assignment
    implements
        Built<GTagNotificationOverrideFieldsData_reasons_assignment,
            GTagNotificationOverrideFieldsData_reasons_assignmentBuilder>,
        GTagNotificationOverrideFields_reasons_assignment,
        GReasonChannelMatrixFields_assignment,
        GChannelPrefsFields {
  GTagNotificationOverrideFieldsData_reasons_assignment._();

  factory GTagNotificationOverrideFieldsData_reasons_assignment(
      [void Function(
              GTagNotificationOverrideFieldsData_reasons_assignmentBuilder b)
          updates]) = _$GTagNotificationOverrideFieldsData_reasons_assignment;

  static void _initializeBuilder(
          GTagNotificationOverrideFieldsData_reasons_assignmentBuilder b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<GTagNotificationOverrideFieldsData_reasons_assignment>
      get serializer =>
          _$gTagNotificationOverrideFieldsDataReasonsAssignmentSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GTagNotificationOverrideFieldsData_reasons_assignment.serializer,
        this,
      ) as Map<String, dynamic>);

  static GTagNotificationOverrideFieldsData_reasons_assignment? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GTagNotificationOverrideFieldsData_reasons_assignment.serializer,
        json,
      );
}

abstract class GTagNotificationOverrideFieldsData_reasons_mention
    implements
        Built<GTagNotificationOverrideFieldsData_reasons_mention,
            GTagNotificationOverrideFieldsData_reasons_mentionBuilder>,
        GTagNotificationOverrideFields_reasons_mention,
        GReasonChannelMatrixFields_mention,
        GChannelPrefsFields {
  GTagNotificationOverrideFieldsData_reasons_mention._();

  factory GTagNotificationOverrideFieldsData_reasons_mention(
      [void Function(
              GTagNotificationOverrideFieldsData_reasons_mentionBuilder b)
          updates]) = _$GTagNotificationOverrideFieldsData_reasons_mention;

  static void _initializeBuilder(
          GTagNotificationOverrideFieldsData_reasons_mentionBuilder b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<GTagNotificationOverrideFieldsData_reasons_mention>
      get serializer =>
          _$gTagNotificationOverrideFieldsDataReasonsMentionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GTagNotificationOverrideFieldsData_reasons_mention.serializer,
        this,
      ) as Map<String, dynamic>);

  static GTagNotificationOverrideFieldsData_reasons_mention? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GTagNotificationOverrideFieldsData_reasons_mention.serializer,
        json,
      );
}

abstract class GTagNotificationOverrideFieldsData_reasons_watcher
    implements
        Built<GTagNotificationOverrideFieldsData_reasons_watcher,
            GTagNotificationOverrideFieldsData_reasons_watcherBuilder>,
        GTagNotificationOverrideFields_reasons_watcher,
        GReasonChannelMatrixFields_watcher,
        GChannelPrefsFields {
  GTagNotificationOverrideFieldsData_reasons_watcher._();

  factory GTagNotificationOverrideFieldsData_reasons_watcher(
      [void Function(
              GTagNotificationOverrideFieldsData_reasons_watcherBuilder b)
          updates]) = _$GTagNotificationOverrideFieldsData_reasons_watcher;

  static void _initializeBuilder(
          GTagNotificationOverrideFieldsData_reasons_watcherBuilder b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<GTagNotificationOverrideFieldsData_reasons_watcher>
      get serializer =>
          _$gTagNotificationOverrideFieldsDataReasonsWatcherSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GTagNotificationOverrideFieldsData_reasons_watcher.serializer,
        this,
      ) as Map<String, dynamic>);

  static GTagNotificationOverrideFieldsData_reasons_watcher? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GTagNotificationOverrideFieldsData_reasons_watcher.serializer,
        json,
      );
}

abstract class GTagNotificationOverrideFieldsData_reasons_tagSubscription
    implements
        Built<GTagNotificationOverrideFieldsData_reasons_tagSubscription,
            GTagNotificationOverrideFieldsData_reasons_tagSubscriptionBuilder>,
        GTagNotificationOverrideFields_reasons_tagSubscription,
        GReasonChannelMatrixFields_tagSubscription,
        GChannelPrefsFields {
  GTagNotificationOverrideFieldsData_reasons_tagSubscription._();

  factory GTagNotificationOverrideFieldsData_reasons_tagSubscription(
      [void Function(
              GTagNotificationOverrideFieldsData_reasons_tagSubscriptionBuilder
                  b)
          updates]) = _$GTagNotificationOverrideFieldsData_reasons_tagSubscription;

  static void _initializeBuilder(
          GTagNotificationOverrideFieldsData_reasons_tagSubscriptionBuilder
              b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<GTagNotificationOverrideFieldsData_reasons_tagSubscription>
      get serializer =>
          _$gTagNotificationOverrideFieldsDataReasonsTagSubscriptionSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GTagNotificationOverrideFieldsData_reasons_tagSubscription.serializer,
        this,
      ) as Map<String, dynamic>);

  static GTagNotificationOverrideFieldsData_reasons_tagSubscription? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GTagNotificationOverrideFieldsData_reasons_tagSubscription.serializer,
        json,
      );
}

abstract class GTagNotificationOverrideFieldsData_reasons_dm
    implements
        Built<GTagNotificationOverrideFieldsData_reasons_dm,
            GTagNotificationOverrideFieldsData_reasons_dmBuilder>,
        GTagNotificationOverrideFields_reasons_dm,
        GReasonChannelMatrixFields_dm,
        GChannelPrefsFields {
  GTagNotificationOverrideFieldsData_reasons_dm._();

  factory GTagNotificationOverrideFieldsData_reasons_dm(
      [void Function(GTagNotificationOverrideFieldsData_reasons_dmBuilder b)
          updates]) = _$GTagNotificationOverrideFieldsData_reasons_dm;

  static void _initializeBuilder(
          GTagNotificationOverrideFieldsData_reasons_dmBuilder b) =>
      b..G__typename = 'ChannelPrefs';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get inbox;
  @override
  bool get realtime;
  @override
  bool get push;
  @override
  bool get email;
  static Serializer<GTagNotificationOverrideFieldsData_reasons_dm>
      get serializer => _$gTagNotificationOverrideFieldsDataReasonsDmSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GTagNotificationOverrideFieldsData_reasons_dm.serializer,
        this,
      ) as Map<String, dynamic>);

  static GTagNotificationOverrideFieldsData_reasons_dm? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GTagNotificationOverrideFieldsData_reasons_dm.serializer,
        json,
      );
}
