// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schema.schema.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const GTagRootKind _$gTagRootKindWORKSPACE = const GTagRootKind._('WORKSPACE');
const GTagRootKind _$gTagRootKindUSER = const GTagRootKind._('USER');

GTagRootKind _$gTagRootKindValueOf(String name) {
  switch (name) {
    case 'WORKSPACE':
      return _$gTagRootKindWORKSPACE;
    case 'USER':
      return _$gTagRootKindUSER;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<GTagRootKind> _$gTagRootKindValues =
    BuiltSet<GTagRootKind>(const <GTagRootKind>[
  _$gTagRootKindWORKSPACE,
  _$gTagRootKindUSER,
]);

const GPermissionBundle _$gPermissionBundleVIEWER =
    const GPermissionBundle._('VIEWER');
const GPermissionBundle _$gPermissionBundleCONTRIBUTOR =
    const GPermissionBundle._('CONTRIBUTOR');
const GPermissionBundle _$gPermissionBundleMODERATOR =
    const GPermissionBundle._('MODERATOR');
const GPermissionBundle _$gPermissionBundleOWNER =
    const GPermissionBundle._('OWNER');

GPermissionBundle _$gPermissionBundleValueOf(String name) {
  switch (name) {
    case 'VIEWER':
      return _$gPermissionBundleVIEWER;
    case 'CONTRIBUTOR':
      return _$gPermissionBundleCONTRIBUTOR;
    case 'MODERATOR':
      return _$gPermissionBundleMODERATOR;
    case 'OWNER':
      return _$gPermissionBundleOWNER;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<GPermissionBundle> _$gPermissionBundleValues =
    BuiltSet<GPermissionBundle>(const <GPermissionBundle>[
  _$gPermissionBundleVIEWER,
  _$gPermissionBundleCONTRIBUTOR,
  _$gPermissionBundleMODERATOR,
  _$gPermissionBundleOWNER,
]);

const GSubscriptionUrgency _$gSubscriptionUrgencyHIGH =
    const GSubscriptionUrgency._('HIGH');
const GSubscriptionUrgency _$gSubscriptionUrgencyNORMAL =
    const GSubscriptionUrgency._('NORMAL');
const GSubscriptionUrgency _$gSubscriptionUrgencyLOW =
    const GSubscriptionUrgency._('LOW');

GSubscriptionUrgency _$gSubscriptionUrgencyValueOf(String name) {
  switch (name) {
    case 'HIGH':
      return _$gSubscriptionUrgencyHIGH;
    case 'NORMAL':
      return _$gSubscriptionUrgencyNORMAL;
    case 'LOW':
      return _$gSubscriptionUrgencyLOW;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<GSubscriptionUrgency> _$gSubscriptionUrgencyValues =
    BuiltSet<GSubscriptionUrgency>(const <GSubscriptionUrgency>[
  _$gSubscriptionUrgencyHIGH,
  _$gSubscriptionUrgencyNORMAL,
  _$gSubscriptionUrgencyLOW,
]);

const GPrincipalKind _$gPrincipalKindUSER = const GPrincipalKind._('USER');
const GPrincipalKind _$gPrincipalKindBOT = const GPrincipalKind._('BOT');

GPrincipalKind _$gPrincipalKindValueOf(String name) {
  switch (name) {
    case 'USER':
      return _$gPrincipalKindUSER;
    case 'BOT':
      return _$gPrincipalKindBOT;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<GPrincipalKind> _$gPrincipalKindValues =
    BuiltSet<GPrincipalKind>(const <GPrincipalKind>[
  _$gPrincipalKindUSER,
  _$gPrincipalKindBOT,
]);

const GPrincipalStatus _$gPrincipalStatusACTIVE =
    const GPrincipalStatus._('ACTIVE');
const GPrincipalStatus _$gPrincipalStatusTOMBSTONED =
    const GPrincipalStatus._('TOMBSTONED');

GPrincipalStatus _$gPrincipalStatusValueOf(String name) {
  switch (name) {
    case 'ACTIVE':
      return _$gPrincipalStatusACTIVE;
    case 'TOMBSTONED':
      return _$gPrincipalStatusTOMBSTONED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<GPrincipalStatus> _$gPrincipalStatusValues =
    BuiltSet<GPrincipalStatus>(const <GPrincipalStatus>[
  _$gPrincipalStatusACTIVE,
  _$gPrincipalStatusTOMBSTONED,
]);

const GDecisionStatus _$gDecisionStatusDECISION =
    const GDecisionStatus._('DECISION');
const GDecisionStatus _$gDecisionStatusANSWER =
    const GDecisionStatus._('ANSWER');

GDecisionStatus _$gDecisionStatusValueOf(String name) {
  switch (name) {
    case 'DECISION':
      return _$gDecisionStatusDECISION;
    case 'ANSWER':
      return _$gDecisionStatusANSWER;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<GDecisionStatus> _$gDecisionStatusValues =
    BuiltSet<GDecisionStatus>(const <GDecisionStatus>[
  _$gDecisionStatusDECISION,
  _$gDecisionStatusANSWER,
]);

const GSearchKind _$gSearchKindPOST = const GSearchKind._('POST');
const GSearchKind _$gSearchKindCOMMENT = const GSearchKind._('COMMENT');
const GSearchKind _$gSearchKindTASK = const GSearchKind._('TASK');
const GSearchKind _$gSearchKindMESSAGE = const GSearchKind._('MESSAGE');

GSearchKind _$gSearchKindValueOf(String name) {
  switch (name) {
    case 'POST':
      return _$gSearchKindPOST;
    case 'COMMENT':
      return _$gSearchKindCOMMENT;
    case 'TASK':
      return _$gSearchKindTASK;
    case 'MESSAGE':
      return _$gSearchKindMESSAGE;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<GSearchKind> _$gSearchKindValues =
    BuiltSet<GSearchKind>(const <GSearchKind>[
  _$gSearchKindPOST,
  _$gSearchKindCOMMENT,
  _$gSearchKindTASK,
  _$gSearchKindMESSAGE,
]);

const GTaskStatus _$gTaskStatusOPEN = const GTaskStatus._('OPEN');
const GTaskStatus _$gTaskStatusIN_PROGRESS = const GTaskStatus._('IN_PROGRESS');
const GTaskStatus _$gTaskStatusBLOCKED = const GTaskStatus._('BLOCKED');
const GTaskStatus _$gTaskStatusDONE = const GTaskStatus._('DONE');
const GTaskStatus _$gTaskStatusCANCELLED = const GTaskStatus._('CANCELLED');

GTaskStatus _$gTaskStatusValueOf(String name) {
  switch (name) {
    case 'OPEN':
      return _$gTaskStatusOPEN;
    case 'IN_PROGRESS':
      return _$gTaskStatusIN_PROGRESS;
    case 'BLOCKED':
      return _$gTaskStatusBLOCKED;
    case 'DONE':
      return _$gTaskStatusDONE;
    case 'CANCELLED':
      return _$gTaskStatusCANCELLED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<GTaskStatus> _$gTaskStatusValues =
    BuiltSet<GTaskStatus>(const <GTaskStatus>[
  _$gTaskStatusOPEN,
  _$gTaskStatusIN_PROGRESS,
  _$gTaskStatusBLOCKED,
  _$gTaskStatusDONE,
  _$gTaskStatusCANCELLED,
]);

const GNotificationReason _$gNotificationReasonASSIGNMENT =
    const GNotificationReason._('ASSIGNMENT');
const GNotificationReason _$gNotificationReasonMENTION =
    const GNotificationReason._('MENTION');
const GNotificationReason _$gNotificationReasonWATCHER =
    const GNotificationReason._('WATCHER');
const GNotificationReason _$gNotificationReasonTAG_SUBSCRIPTION =
    const GNotificationReason._('TAG_SUBSCRIPTION');
const GNotificationReason _$gNotificationReasonDM =
    const GNotificationReason._('DM');

GNotificationReason _$gNotificationReasonValueOf(String name) {
  switch (name) {
    case 'ASSIGNMENT':
      return _$gNotificationReasonASSIGNMENT;
    case 'MENTION':
      return _$gNotificationReasonMENTION;
    case 'WATCHER':
      return _$gNotificationReasonWATCHER;
    case 'TAG_SUBSCRIPTION':
      return _$gNotificationReasonTAG_SUBSCRIPTION;
    case 'DM':
      return _$gNotificationReasonDM;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<GNotificationReason> _$gNotificationReasonValues =
    BuiltSet<GNotificationReason>(const <GNotificationReason>[
  _$gNotificationReasonASSIGNMENT,
  _$gNotificationReasonMENTION,
  _$gNotificationReasonWATCHER,
  _$gNotificationReasonTAG_SUBSCRIPTION,
  _$gNotificationReasonDM,
]);

const GNotificationUrgency _$gNotificationUrgencyHIGH =
    const GNotificationUrgency._('HIGH');
const GNotificationUrgency _$gNotificationUrgencyNORMAL =
    const GNotificationUrgency._('NORMAL');
const GNotificationUrgency _$gNotificationUrgencyLOW =
    const GNotificationUrgency._('LOW');

GNotificationUrgency _$gNotificationUrgencyValueOf(String name) {
  switch (name) {
    case 'HIGH':
      return _$gNotificationUrgencyHIGH;
    case 'NORMAL':
      return _$gNotificationUrgencyNORMAL;
    case 'LOW':
      return _$gNotificationUrgencyLOW;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<GNotificationUrgency> _$gNotificationUrgencyValues =
    BuiltSet<GNotificationUrgency>(const <GNotificationUrgency>[
  _$gNotificationUrgencyHIGH,
  _$gNotificationUrgencyNORMAL,
  _$gNotificationUrgencyLOW,
]);

const GDevicePlatform _$gDevicePlatformIOS = const GDevicePlatform._('IOS');
const GDevicePlatform _$gDevicePlatformANDROID =
    const GDevicePlatform._('ANDROID');
const GDevicePlatform _$gDevicePlatformWEB = const GDevicePlatform._('WEB');

GDevicePlatform _$gDevicePlatformValueOf(String name) {
  switch (name) {
    case 'IOS':
      return _$gDevicePlatformIOS;
    case 'ANDROID':
      return _$gDevicePlatformANDROID;
    case 'WEB':
      return _$gDevicePlatformWEB;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<GDevicePlatform> _$gDevicePlatformValues =
    BuiltSet<GDevicePlatform>(const <GDevicePlatform>[
  _$gDevicePlatformIOS,
  _$gDevicePlatformANDROID,
  _$gDevicePlatformWEB,
]);

const GAttachmentOwnerKind _$gAttachmentOwnerKindPOST =
    const GAttachmentOwnerKind._('POST');
const GAttachmentOwnerKind _$gAttachmentOwnerKindCOMMENT =
    const GAttachmentOwnerKind._('COMMENT');
const GAttachmentOwnerKind _$gAttachmentOwnerKindMESSAGE =
    const GAttachmentOwnerKind._('MESSAGE');

GAttachmentOwnerKind _$gAttachmentOwnerKindValueOf(String name) {
  switch (name) {
    case 'POST':
      return _$gAttachmentOwnerKindPOST;
    case 'COMMENT':
      return _$gAttachmentOwnerKindCOMMENT;
    case 'MESSAGE':
      return _$gAttachmentOwnerKindMESSAGE;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<GAttachmentOwnerKind> _$gAttachmentOwnerKindValues =
    BuiltSet<GAttachmentOwnerKind>(const <GAttachmentOwnerKind>[
  _$gAttachmentOwnerKindPOST,
  _$gAttachmentOwnerKindCOMMENT,
  _$gAttachmentOwnerKindMESSAGE,
]);

const GPostSort _$gPostSortRECENT = const GPostSort._('RECENT');
const GPostSort _$gPostSortACTIVE = const GPostSort._('ACTIVE');

GPostSort _$gPostSortValueOf(String name) {
  switch (name) {
    case 'RECENT':
      return _$gPostSortRECENT;
    case 'ACTIVE':
      return _$gPostSortACTIVE;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<GPostSort> _$gPostSortValues =
    BuiltSet<GPostSort>(const <GPostSort>[
  _$gPostSortRECENT,
  _$gPostSortACTIVE,
]);

const GNotificationChannel _$gNotificationChannelINBOX =
    const GNotificationChannel._('INBOX');
const GNotificationChannel _$gNotificationChannelREALTIME =
    const GNotificationChannel._('REALTIME');
const GNotificationChannel _$gNotificationChannelPUSH =
    const GNotificationChannel._('PUSH');
const GNotificationChannel _$gNotificationChannelEMAIL =
    const GNotificationChannel._('EMAIL');

GNotificationChannel _$gNotificationChannelValueOf(String name) {
  switch (name) {
    case 'INBOX':
      return _$gNotificationChannelINBOX;
    case 'REALTIME':
      return _$gNotificationChannelREALTIME;
    case 'PUSH':
      return _$gNotificationChannelPUSH;
    case 'EMAIL':
      return _$gNotificationChannelEMAIL;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<GNotificationChannel> _$gNotificationChannelValues =
    BuiltSet<GNotificationChannel>(const <GNotificationChannel>[
  _$gNotificationChannelINBOX,
  _$gNotificationChannelREALTIME,
  _$gNotificationChannelPUSH,
  _$gNotificationChannelEMAIL,
]);

const GQuietHoursMode _$gQuietHoursModeSUPPRESS =
    const GQuietHoursMode._('SUPPRESS');
const GQuietHoursMode _$gQuietHoursModeDEFER = const GQuietHoursMode._('DEFER');

GQuietHoursMode _$gQuietHoursModeValueOf(String name) {
  switch (name) {
    case 'SUPPRESS':
      return _$gQuietHoursModeSUPPRESS;
    case 'DEFER':
      return _$gQuietHoursModeDEFER;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<GQuietHoursMode> _$gQuietHoursModeValues =
    BuiltSet<GQuietHoursMode>(const <GQuietHoursMode>[
  _$gQuietHoursModeSUPPRESS,
  _$gQuietHoursModeDEFER,
]);

const GChatRoomChangeKind _$gChatRoomChangeKindROOM_CREATED =
    const GChatRoomChangeKind._('ROOM_CREATED');
const GChatRoomChangeKind _$gChatRoomChangeKindMESSAGE_ADDED =
    const GChatRoomChangeKind._('MESSAGE_ADDED');
const GChatRoomChangeKind _$gChatRoomChangeKindPARTICIPANT_CHANGED =
    const GChatRoomChangeKind._('PARTICIPANT_CHANGED');
const GChatRoomChangeKind _$gChatRoomChangeKindARCHIVED =
    const GChatRoomChangeKind._('ARCHIVED');

GChatRoomChangeKind _$gChatRoomChangeKindValueOf(String name) {
  switch (name) {
    case 'ROOM_CREATED':
      return _$gChatRoomChangeKindROOM_CREATED;
    case 'MESSAGE_ADDED':
      return _$gChatRoomChangeKindMESSAGE_ADDED;
    case 'PARTICIPANT_CHANGED':
      return _$gChatRoomChangeKindPARTICIPANT_CHANGED;
    case 'ARCHIVED':
      return _$gChatRoomChangeKindARCHIVED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<GChatRoomChangeKind> _$gChatRoomChangeKindValues =
    BuiltSet<GChatRoomChangeKind>(const <GChatRoomChangeKind>[
  _$gChatRoomChangeKindROOM_CREATED,
  _$gChatRoomChangeKindMESSAGE_ADDED,
  _$gChatRoomChangeKindPARTICIPANT_CHANGED,
  _$gChatRoomChangeKindARCHIVED,
]);

Serializer<GTagRootKind> _$gTagRootKindSerializer = _$GTagRootKindSerializer();
Serializer<GPermissionBundle> _$gPermissionBundleSerializer =
    _$GPermissionBundleSerializer();
Serializer<GSubscriptionUrgency> _$gSubscriptionUrgencySerializer =
    _$GSubscriptionUrgencySerializer();
Serializer<GPrincipalKind> _$gPrincipalKindSerializer =
    _$GPrincipalKindSerializer();
Serializer<GPrincipalStatus> _$gPrincipalStatusSerializer =
    _$GPrincipalStatusSerializer();
Serializer<GDecisionStatus> _$gDecisionStatusSerializer =
    _$GDecisionStatusSerializer();
Serializer<GSearchKind> _$gSearchKindSerializer = _$GSearchKindSerializer();
Serializer<GTaskStatus> _$gTaskStatusSerializer = _$GTaskStatusSerializer();
Serializer<GNotificationReason> _$gNotificationReasonSerializer =
    _$GNotificationReasonSerializer();
Serializer<GNotificationUrgency> _$gNotificationUrgencySerializer =
    _$GNotificationUrgencySerializer();
Serializer<GDevicePlatform> _$gDevicePlatformSerializer =
    _$GDevicePlatformSerializer();
Serializer<GAttachmentOwnerKind> _$gAttachmentOwnerKindSerializer =
    _$GAttachmentOwnerKindSerializer();
Serializer<GPostSort> _$gPostSortSerializer = _$GPostSortSerializer();
Serializer<GSetTagFeedSettingsInput> _$gSetTagFeedSettingsInputSerializer =
    _$GSetTagFeedSettingsInputSerializer();
Serializer<GNotificationFilter> _$gNotificationFilterSerializer =
    _$GNotificationFilterSerializer();
Serializer<GNotificationChannel> _$gNotificationChannelSerializer =
    _$GNotificationChannelSerializer();
Serializer<GQuietHoursMode> _$gQuietHoursModeSerializer =
    _$GQuietHoursModeSerializer();
Serializer<GChannelPrefsInput> _$gChannelPrefsInputSerializer =
    _$GChannelPrefsInputSerializer();
Serializer<GReasonChannelMatrixInput> _$gReasonChannelMatrixInputSerializer =
    _$GReasonChannelMatrixInputSerializer();
Serializer<GQuietHoursInput> _$gQuietHoursInputSerializer =
    _$GQuietHoursInputSerializer();
Serializer<GSetNotificationPreferencesInput>
    _$gSetNotificationPreferencesInputSerializer =
    _$GSetNotificationPreferencesInputSerializer();
Serializer<GSetTagNotificationOverrideInput>
    _$gSetTagNotificationOverrideInputSerializer =
    _$GSetTagNotificationOverrideInputSerializer();
Serializer<GReasonPushFilterInput> _$gReasonPushFilterInputSerializer =
    _$GReasonPushFilterInputSerializer();
Serializer<GSetDevicePushPrefsInput> _$gSetDevicePushPrefsInputSerializer =
    _$GSetDevicePushPrefsInputSerializer();
Serializer<GIssueAttachmentUploadInput>
    _$gIssueAttachmentUploadInputSerializer =
    _$GIssueAttachmentUploadInputSerializer();
Serializer<GCreateWorkspaceInput> _$gCreateWorkspaceInputSerializer =
    _$GCreateWorkspaceInputSerializer();
Serializer<GUpdateWorkspaceInput> _$gUpdateWorkspaceInputSerializer =
    _$GUpdateWorkspaceInputSerializer();
Serializer<GWorkspaceMembershipInput> _$gWorkspaceMembershipInputSerializer =
    _$GWorkspaceMembershipInputSerializer();
Serializer<GCreateTagInput> _$gCreateTagInputSerializer =
    _$GCreateTagInputSerializer();
Serializer<GGrantTagInput> _$gGrantTagInputSerializer =
    _$GGrantTagInputSerializer();
Serializer<GSubscribeTagInput> _$gSubscribeTagInputSerializer =
    _$GSubscribeTagInputSerializer();
Serializer<GPostTagInput> _$gPostTagInputSerializer =
    _$GPostTagInputSerializer();
Serializer<GCreatePostInput> _$gCreatePostInputSerializer =
    _$GCreatePostInputSerializer();
Serializer<GEditPostInput> _$gEditPostInputSerializer =
    _$GEditPostInputSerializer();
Serializer<GCreateCommentInput> _$gCreateCommentInputSerializer =
    _$GCreateCommentInputSerializer();
Serializer<GChatRoomChangeKind> _$gChatRoomChangeKindSerializer =
    _$GChatRoomChangeKindSerializer();
Serializer<GCreateChatRoomInput> _$gCreateChatRoomInputSerializer =
    _$GCreateChatRoomInputSerializer();
Serializer<GCreateDMInput> _$gCreateDMInputSerializer =
    _$GCreateDMInputSerializer();
Serializer<GSendMessageInput> _$gSendMessageInputSerializer =
    _$GSendMessageInputSerializer();
Serializer<GTaskTagInput> _$gTaskTagInputSerializer =
    _$GTaskTagInputSerializer();
Serializer<GCreateTaskInput> _$gCreateTaskInputSerializer =
    _$GCreateTaskInputSerializer();
Serializer<GEditTaskInput> _$gEditTaskInputSerializer =
    _$GEditTaskInputSerializer();

class _$GTagRootKindSerializer implements PrimitiveSerializer<GTagRootKind> {
  @override
  final Iterable<Type> types = const <Type>[GTagRootKind];
  @override
  final String wireName = 'GTagRootKind';

  @override
  Object serialize(Serializers serializers, GTagRootKind object,
          {FullType specifiedType = FullType.unspecified}) =>
      object.name;

  @override
  GTagRootKind deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      GTagRootKind.valueOf(serialized as String);
}

class _$GPermissionBundleSerializer
    implements PrimitiveSerializer<GPermissionBundle> {
  @override
  final Iterable<Type> types = const <Type>[GPermissionBundle];
  @override
  final String wireName = 'GPermissionBundle';

  @override
  Object serialize(Serializers serializers, GPermissionBundle object,
          {FullType specifiedType = FullType.unspecified}) =>
      object.name;

  @override
  GPermissionBundle deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      GPermissionBundle.valueOf(serialized as String);
}

class _$GSubscriptionUrgencySerializer
    implements PrimitiveSerializer<GSubscriptionUrgency> {
  @override
  final Iterable<Type> types = const <Type>[GSubscriptionUrgency];
  @override
  final String wireName = 'GSubscriptionUrgency';

  @override
  Object serialize(Serializers serializers, GSubscriptionUrgency object,
          {FullType specifiedType = FullType.unspecified}) =>
      object.name;

  @override
  GSubscriptionUrgency deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      GSubscriptionUrgency.valueOf(serialized as String);
}

class _$GPrincipalKindSerializer
    implements PrimitiveSerializer<GPrincipalKind> {
  @override
  final Iterable<Type> types = const <Type>[GPrincipalKind];
  @override
  final String wireName = 'GPrincipalKind';

  @override
  Object serialize(Serializers serializers, GPrincipalKind object,
          {FullType specifiedType = FullType.unspecified}) =>
      object.name;

  @override
  GPrincipalKind deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      GPrincipalKind.valueOf(serialized as String);
}

class _$GPrincipalStatusSerializer
    implements PrimitiveSerializer<GPrincipalStatus> {
  @override
  final Iterable<Type> types = const <Type>[GPrincipalStatus];
  @override
  final String wireName = 'GPrincipalStatus';

  @override
  Object serialize(Serializers serializers, GPrincipalStatus object,
          {FullType specifiedType = FullType.unspecified}) =>
      object.name;

  @override
  GPrincipalStatus deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      GPrincipalStatus.valueOf(serialized as String);
}

class _$GDecisionStatusSerializer
    implements PrimitiveSerializer<GDecisionStatus> {
  @override
  final Iterable<Type> types = const <Type>[GDecisionStatus];
  @override
  final String wireName = 'GDecisionStatus';

  @override
  Object serialize(Serializers serializers, GDecisionStatus object,
          {FullType specifiedType = FullType.unspecified}) =>
      object.name;

  @override
  GDecisionStatus deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      GDecisionStatus.valueOf(serialized as String);
}

class _$GSearchKindSerializer implements PrimitiveSerializer<GSearchKind> {
  @override
  final Iterable<Type> types = const <Type>[GSearchKind];
  @override
  final String wireName = 'GSearchKind';

  @override
  Object serialize(Serializers serializers, GSearchKind object,
          {FullType specifiedType = FullType.unspecified}) =>
      object.name;

  @override
  GSearchKind deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      GSearchKind.valueOf(serialized as String);
}

class _$GTaskStatusSerializer implements PrimitiveSerializer<GTaskStatus> {
  @override
  final Iterable<Type> types = const <Type>[GTaskStatus];
  @override
  final String wireName = 'GTaskStatus';

  @override
  Object serialize(Serializers serializers, GTaskStatus object,
          {FullType specifiedType = FullType.unspecified}) =>
      object.name;

  @override
  GTaskStatus deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      GTaskStatus.valueOf(serialized as String);
}

class _$GNotificationReasonSerializer
    implements PrimitiveSerializer<GNotificationReason> {
  @override
  final Iterable<Type> types = const <Type>[GNotificationReason];
  @override
  final String wireName = 'GNotificationReason';

  @override
  Object serialize(Serializers serializers, GNotificationReason object,
          {FullType specifiedType = FullType.unspecified}) =>
      object.name;

  @override
  GNotificationReason deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      GNotificationReason.valueOf(serialized as String);
}

class _$GNotificationUrgencySerializer
    implements PrimitiveSerializer<GNotificationUrgency> {
  @override
  final Iterable<Type> types = const <Type>[GNotificationUrgency];
  @override
  final String wireName = 'GNotificationUrgency';

  @override
  Object serialize(Serializers serializers, GNotificationUrgency object,
          {FullType specifiedType = FullType.unspecified}) =>
      object.name;

  @override
  GNotificationUrgency deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      GNotificationUrgency.valueOf(serialized as String);
}

class _$GDevicePlatformSerializer
    implements PrimitiveSerializer<GDevicePlatform> {
  @override
  final Iterable<Type> types = const <Type>[GDevicePlatform];
  @override
  final String wireName = 'GDevicePlatform';

  @override
  Object serialize(Serializers serializers, GDevicePlatform object,
          {FullType specifiedType = FullType.unspecified}) =>
      object.name;

  @override
  GDevicePlatform deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      GDevicePlatform.valueOf(serialized as String);
}

class _$GAttachmentOwnerKindSerializer
    implements PrimitiveSerializer<GAttachmentOwnerKind> {
  @override
  final Iterable<Type> types = const <Type>[GAttachmentOwnerKind];
  @override
  final String wireName = 'GAttachmentOwnerKind';

  @override
  Object serialize(Serializers serializers, GAttachmentOwnerKind object,
          {FullType specifiedType = FullType.unspecified}) =>
      object.name;

  @override
  GAttachmentOwnerKind deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      GAttachmentOwnerKind.valueOf(serialized as String);
}

class _$GPostSortSerializer implements PrimitiveSerializer<GPostSort> {
  @override
  final Iterable<Type> types = const <Type>[GPostSort];
  @override
  final String wireName = 'GPostSort';

  @override
  Object serialize(Serializers serializers, GPostSort object,
          {FullType specifiedType = FullType.unspecified}) =>
      object.name;

  @override
  GPostSort deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      GPostSort.valueOf(serialized as String);
}

class _$GSetTagFeedSettingsInputSerializer
    implements StructuredSerializer<GSetTagFeedSettingsInput> {
  @override
  final Iterable<Type> types = const [
    GSetTagFeedSettingsInput,
    _$GSetTagFeedSettingsInput
  ];
  @override
  final String wireName = 'GSetTagFeedSettingsInput';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GSetTagFeedSettingsInput object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'tagId',
      serializers.serialize(object.tagId,
          specifiedType: const FullType(String)),
      'includeDescendants',
      serializers.serialize(object.includeDescendants,
          specifiedType: const FullType(bool)),
    ];

    return result;
  }

  @override
  GSetTagFeedSettingsInput deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GSetTagFeedSettingsInputBuilder();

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
        case 'includeDescendants':
          result.includeDescendants = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
      }
    }

    return result.build();
  }
}

class _$GNotificationFilterSerializer
    implements StructuredSerializer<GNotificationFilter> {
  @override
  final Iterable<Type> types = const [
    GNotificationFilter,
    _$GNotificationFilter
  ];
  @override
  final String wireName = 'GNotificationFilter';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GNotificationFilter object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[];
    Object? value;
    value = object.unreadOnly;
    if (value != null) {
      result
        ..add('unreadOnly')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.reasons;
    if (value != null) {
      result
        ..add('reasons')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                BuiltList, const [const FullType(GNotificationReason)])));
    }
    return result;
  }

  @override
  GNotificationFilter deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GNotificationFilterBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'unreadOnly':
          result.unreadOnly = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'reasons':
          result.reasons.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      BuiltList, const [const FullType(GNotificationReason)]))!
              as BuiltList<Object?>);
          break;
      }
    }

    return result.build();
  }
}

class _$GNotificationChannelSerializer
    implements PrimitiveSerializer<GNotificationChannel> {
  @override
  final Iterable<Type> types = const <Type>[GNotificationChannel];
  @override
  final String wireName = 'GNotificationChannel';

  @override
  Object serialize(Serializers serializers, GNotificationChannel object,
          {FullType specifiedType = FullType.unspecified}) =>
      object.name;

  @override
  GNotificationChannel deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      GNotificationChannel.valueOf(serialized as String);
}

class _$GQuietHoursModeSerializer
    implements PrimitiveSerializer<GQuietHoursMode> {
  @override
  final Iterable<Type> types = const <Type>[GQuietHoursMode];
  @override
  final String wireName = 'GQuietHoursMode';

  @override
  Object serialize(Serializers serializers, GQuietHoursMode object,
          {FullType specifiedType = FullType.unspecified}) =>
      object.name;

  @override
  GQuietHoursMode deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      GQuietHoursMode.valueOf(serialized as String);
}

class _$GChannelPrefsInputSerializer
    implements StructuredSerializer<GChannelPrefsInput> {
  @override
  final Iterable<Type> types = const [GChannelPrefsInput, _$GChannelPrefsInput];
  @override
  final String wireName = 'GChannelPrefsInput';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GChannelPrefsInput object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[];
    Object? value;
    value = object.inbox;
    if (value != null) {
      result
        ..add('inbox')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.realtime;
    if (value != null) {
      result
        ..add('realtime')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.push;
    if (value != null) {
      result
        ..add('push')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.email;
    if (value != null) {
      result
        ..add('email')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    return result;
  }

  @override
  GChannelPrefsInput deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GChannelPrefsInputBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'inbox':
          result.inbox = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'realtime':
          result.realtime = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'push':
          result.push = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'email':
          result.email = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
      }
    }

    return result.build();
  }
}

class _$GReasonChannelMatrixInputSerializer
    implements StructuredSerializer<GReasonChannelMatrixInput> {
  @override
  final Iterable<Type> types = const [
    GReasonChannelMatrixInput,
    _$GReasonChannelMatrixInput
  ];
  @override
  final String wireName = 'GReasonChannelMatrixInput';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GReasonChannelMatrixInput object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[];
    Object? value;
    value = object.assignment;
    if (value != null) {
      result
        ..add('assignment')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(GChannelPrefsInput)));
    }
    value = object.mention;
    if (value != null) {
      result
        ..add('mention')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(GChannelPrefsInput)));
    }
    value = object.watcher;
    if (value != null) {
      result
        ..add('watcher')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(GChannelPrefsInput)));
    }
    value = object.tagSubscription;
    if (value != null) {
      result
        ..add('tagSubscription')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(GChannelPrefsInput)));
    }
    value = object.dm;
    if (value != null) {
      result
        ..add('dm')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(GChannelPrefsInput)));
    }
    return result;
  }

  @override
  GReasonChannelMatrixInput deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GReasonChannelMatrixInputBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'assignment':
          result.assignment.replace(serializers.deserialize(value,
                  specifiedType: const FullType(GChannelPrefsInput))!
              as GChannelPrefsInput);
          break;
        case 'mention':
          result.mention.replace(serializers.deserialize(value,
                  specifiedType: const FullType(GChannelPrefsInput))!
              as GChannelPrefsInput);
          break;
        case 'watcher':
          result.watcher.replace(serializers.deserialize(value,
                  specifiedType: const FullType(GChannelPrefsInput))!
              as GChannelPrefsInput);
          break;
        case 'tagSubscription':
          result.tagSubscription.replace(serializers.deserialize(value,
                  specifiedType: const FullType(GChannelPrefsInput))!
              as GChannelPrefsInput);
          break;
        case 'dm':
          result.dm.replace(serializers.deserialize(value,
                  specifiedType: const FullType(GChannelPrefsInput))!
              as GChannelPrefsInput);
          break;
      }
    }

    return result.build();
  }
}

class _$GQuietHoursInputSerializer
    implements StructuredSerializer<GQuietHoursInput> {
  @override
  final Iterable<Type> types = const [GQuietHoursInput, _$GQuietHoursInput];
  @override
  final String wireName = 'GQuietHoursInput';

  @override
  Iterable<Object?> serialize(Serializers serializers, GQuietHoursInput object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'startMinuteOfDay',
      serializers.serialize(object.startMinuteOfDay,
          specifiedType: const FullType(int)),
      'endMinuteOfDay',
      serializers.serialize(object.endMinuteOfDay,
          specifiedType: const FullType(int)),
      'timezone',
      serializers.serialize(object.timezone,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.mode;
    if (value != null) {
      result
        ..add('mode')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(GQuietHoursMode)));
    }
    return result;
  }

  @override
  GQuietHoursInput deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GQuietHoursInputBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'startMinuteOfDay':
          result.startMinuteOfDay = serializers.deserialize(value,
              specifiedType: const FullType(int))! as int;
          break;
        case 'endMinuteOfDay':
          result.endMinuteOfDay = serializers.deserialize(value,
              specifiedType: const FullType(int))! as int;
          break;
        case 'timezone':
          result.timezone = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'mode':
          result.mode = serializers.deserialize(value,
                  specifiedType: const FullType(GQuietHoursMode))
              as GQuietHoursMode?;
          break;
      }
    }

    return result.build();
  }
}

class _$GSetNotificationPreferencesInputSerializer
    implements StructuredSerializer<GSetNotificationPreferencesInput> {
  @override
  final Iterable<Type> types = const [
    GSetNotificationPreferencesInput,
    _$GSetNotificationPreferencesInput
  ];
  @override
  final String wireName = 'GSetNotificationPreferencesInput';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GSetNotificationPreferencesInput object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[];
    Object? value;
    value = object.reasons;
    if (value != null) {
      result
        ..add('reasons')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(GReasonChannelMatrixInput)));
    }
    value = object.quietHours;
    if (value != null) {
      result
        ..add('quietHours')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(GQuietHoursInput)));
    }
    value = object.clearQuietHours;
    if (value != null) {
      result
        ..add('clearQuietHours')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    return result;
  }

  @override
  GSetNotificationPreferencesInput deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GSetNotificationPreferencesInputBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'reasons':
          result.reasons.replace(serializers.deserialize(value,
                  specifiedType: const FullType(GReasonChannelMatrixInput))!
              as GReasonChannelMatrixInput);
          break;
        case 'quietHours':
          result.quietHours.replace(serializers.deserialize(value,
                  specifiedType: const FullType(GQuietHoursInput))!
              as GQuietHoursInput);
          break;
        case 'clearQuietHours':
          result.clearQuietHours = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
      }
    }

    return result.build();
  }
}

class _$GSetTagNotificationOverrideInputSerializer
    implements StructuredSerializer<GSetTagNotificationOverrideInput> {
  @override
  final Iterable<Type> types = const [
    GSetTagNotificationOverrideInput,
    _$GSetTagNotificationOverrideInput
  ];
  @override
  final String wireName = 'GSetTagNotificationOverrideInput';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GSetTagNotificationOverrideInput object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'tagId',
      serializers.serialize(object.tagId,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.reasons;
    if (value != null) {
      result
        ..add('reasons')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(GReasonChannelMatrixInput)));
    }
    value = object.cascade;
    if (value != null) {
      result
        ..add('cascade')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.forceMute;
    if (value != null) {
      result
        ..add('forceMute')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.bypassDnd;
    if (value != null) {
      result
        ..add('bypassDnd')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    return result;
  }

  @override
  GSetTagNotificationOverrideInput deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GSetTagNotificationOverrideInputBuilder();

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
        case 'reasons':
          result.reasons.replace(serializers.deserialize(value,
                  specifiedType: const FullType(GReasonChannelMatrixInput))!
              as GReasonChannelMatrixInput);
          break;
        case 'cascade':
          result.cascade = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'forceMute':
          result.forceMute = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'bypassDnd':
          result.bypassDnd = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
      }
    }

    return result.build();
  }
}

class _$GReasonPushFilterInputSerializer
    implements StructuredSerializer<GReasonPushFilterInput> {
  @override
  final Iterable<Type> types = const [
    GReasonPushFilterInput,
    _$GReasonPushFilterInput
  ];
  @override
  final String wireName = 'GReasonPushFilterInput';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GReasonPushFilterInput object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[];
    Object? value;
    value = object.assignment;
    if (value != null) {
      result
        ..add('assignment')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.mention;
    if (value != null) {
      result
        ..add('mention')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.watcher;
    if (value != null) {
      result
        ..add('watcher')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.tagSubscription;
    if (value != null) {
      result
        ..add('tagSubscription')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.dm;
    if (value != null) {
      result
        ..add('dm')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    return result;
  }

  @override
  GReasonPushFilterInput deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GReasonPushFilterInputBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'assignment':
          result.assignment = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'mention':
          result.mention = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'watcher':
          result.watcher = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'tagSubscription':
          result.tagSubscription = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'dm':
          result.dm = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
      }
    }

    return result.build();
  }
}

class _$GSetDevicePushPrefsInputSerializer
    implements StructuredSerializer<GSetDevicePushPrefsInput> {
  @override
  final Iterable<Type> types = const [
    GSetDevicePushPrefsInput,
    _$GSetDevicePushPrefsInput
  ];
  @override
  final String wireName = 'GSetDevicePushPrefsInput';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GSetDevicePushPrefsInput object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'deviceId',
      serializers.serialize(object.deviceId,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.pushEnabled;
    if (value != null) {
      result
        ..add('pushEnabled')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.pushFilter;
    if (value != null) {
      result
        ..add('pushFilter')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(GReasonPushFilterInput)));
    }
    return result;
  }

  @override
  GSetDevicePushPrefsInput deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GSetDevicePushPrefsInputBuilder();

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
        case 'pushEnabled':
          result.pushEnabled = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'pushFilter':
          result.pushFilter.replace(serializers.deserialize(value,
                  specifiedType: const FullType(GReasonPushFilterInput))!
              as GReasonPushFilterInput);
          break;
      }
    }

    return result.build();
  }
}

class _$GIssueAttachmentUploadInputSerializer
    implements StructuredSerializer<GIssueAttachmentUploadInput> {
  @override
  final Iterable<Type> types = const [
    GIssueAttachmentUploadInput,
    _$GIssueAttachmentUploadInput
  ];
  @override
  final String wireName = 'GIssueAttachmentUploadInput';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GIssueAttachmentUploadInput object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'ownerType',
      serializers.serialize(object.ownerType,
          specifiedType: const FullType(GAttachmentOwnerKind)),
      'ownerId',
      serializers.serialize(object.ownerId,
          specifiedType: const FullType(String)),
      'filename',
      serializers.serialize(object.filename,
          specifiedType: const FullType(String)),
      'mimeType',
      serializers.serialize(object.mimeType,
          specifiedType: const FullType(String)),
      'sizeBytes',
      serializers.serialize(object.sizeBytes,
          specifiedType: const FullType(int)),
    ];

    return result;
  }

  @override
  GIssueAttachmentUploadInput deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GIssueAttachmentUploadInputBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'ownerType':
          result.ownerType = serializers.deserialize(value,
                  specifiedType: const FullType(GAttachmentOwnerKind))!
              as GAttachmentOwnerKind;
          break;
        case 'ownerId':
          result.ownerId = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'filename':
          result.filename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'mimeType':
          result.mimeType = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'sizeBytes':
          result.sizeBytes = serializers.deserialize(value,
              specifiedType: const FullType(int))! as int;
          break;
      }
    }

    return result.build();
  }
}

class _$GCreateWorkspaceInputSerializer
    implements StructuredSerializer<GCreateWorkspaceInput> {
  @override
  final Iterable<Type> types = const [
    GCreateWorkspaceInput,
    _$GCreateWorkspaceInput
  ];
  @override
  final String wireName = 'GCreateWorkspaceInput';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GCreateWorkspaceInput object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'displayName',
      serializers.serialize(object.displayName,
          specifiedType: const FullType(String)),
    ];

    return result;
  }

  @override
  GCreateWorkspaceInput deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GCreateWorkspaceInputBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'displayName':
          result.displayName = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
      }
    }

    return result.build();
  }
}

class _$GUpdateWorkspaceInputSerializer
    implements StructuredSerializer<GUpdateWorkspaceInput> {
  @override
  final Iterable<Type> types = const [
    GUpdateWorkspaceInput,
    _$GUpdateWorkspaceInput
  ];
  @override
  final String wireName = 'GUpdateWorkspaceInput';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GUpdateWorkspaceInput object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'id',
      serializers.serialize(object.id, specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.displayName;
    if (value != null) {
      result
        ..add('displayName')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.retentionWindowDays;
    if (value != null) {
      result
        ..add('retentionWindowDays')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    return result;
  }

  @override
  GUpdateWorkspaceInput deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GUpdateWorkspaceInputBuilder();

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
        case 'displayName':
          result.displayName = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'retentionWindowDays':
          result.retentionWindowDays = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
      }
    }

    return result.build();
  }
}

class _$GWorkspaceMembershipInputSerializer
    implements StructuredSerializer<GWorkspaceMembershipInput> {
  @override
  final Iterable<Type> types = const [
    GWorkspaceMembershipInput,
    _$GWorkspaceMembershipInput
  ];
  @override
  final String wireName = 'GWorkspaceMembershipInput';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GWorkspaceMembershipInput object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'workspaceId',
      serializers.serialize(object.workspaceId,
          specifiedType: const FullType(String)),
      'principalId',
      serializers.serialize(object.principalId,
          specifiedType: const FullType(String)),
    ];

    return result;
  }

  @override
  GWorkspaceMembershipInput deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GWorkspaceMembershipInputBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'workspaceId':
          result.workspaceId = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'principalId':
          result.principalId = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
      }
    }

    return result.build();
  }
}

class _$GCreateTagInputSerializer
    implements StructuredSerializer<GCreateTagInput> {
  @override
  final Iterable<Type> types = const [GCreateTagInput, _$GCreateTagInput];
  @override
  final String wireName = 'GCreateTagInput';

  @override
  Iterable<Object?> serialize(Serializers serializers, GCreateTagInput object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'parentId',
      serializers.serialize(object.parentId,
          specifiedType: const FullType(String)),
      'slug',
      serializers.serialize(object.slug, specifiedType: const FullType(String)),
      'displayName',
      serializers.serialize(object.displayName,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.defaults;
    if (value != null) {
      result
        ..add('defaults')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(GJSON)));
    }
    return result;
  }

  @override
  GCreateTagInput deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GCreateTagInputBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'parentId':
          result.parentId = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'slug':
          result.slug = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'displayName':
          result.displayName = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'defaults':
          result.defaults.replace(serializers.deserialize(value,
              specifiedType: const FullType(GJSON))! as GJSON);
          break;
      }
    }

    return result.build();
  }
}

class _$GGrantTagInputSerializer
    implements StructuredSerializer<GGrantTagInput> {
  @override
  final Iterable<Type> types = const [GGrantTagInput, _$GGrantTagInput];
  @override
  final String wireName = 'GGrantTagInput';

  @override
  Iterable<Object?> serialize(Serializers serializers, GGrantTagInput object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'tagId',
      serializers.serialize(object.tagId,
          specifiedType: const FullType(String)),
      'principalId',
      serializers.serialize(object.principalId,
          specifiedType: const FullType(String)),
      'bundle',
      serializers.serialize(object.bundle,
          specifiedType: const FullType(GPermissionBundle)),
    ];
    Object? value;
    value = object.extras;
    if (value != null) {
      result
        ..add('extras')
        ..add(serializers.serialize(value,
            specifiedType:
                const FullType(BuiltList, const [const FullType(String)])));
    }
    value = object.cascade;
    if (value != null) {
      result
        ..add('cascade')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    return result;
  }

  @override
  GGrantTagInput deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GGrantTagInputBuilder();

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
        case 'principalId':
          result.principalId = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'bundle':
          result.bundle = serializers.deserialize(value,
                  specifiedType: const FullType(GPermissionBundle))!
              as GPermissionBundle;
          break;
        case 'extras':
          result.extras.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      BuiltList, const [const FullType(String)]))!
              as BuiltList<Object?>);
          break;
        case 'cascade':
          result.cascade = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
      }
    }

    return result.build();
  }
}

class _$GSubscribeTagInputSerializer
    implements StructuredSerializer<GSubscribeTagInput> {
  @override
  final Iterable<Type> types = const [GSubscribeTagInput, _$GSubscribeTagInput];
  @override
  final String wireName = 'GSubscribeTagInput';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GSubscribeTagInput object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'tagId',
      serializers.serialize(object.tagId,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.cascade;
    if (value != null) {
      result
        ..add('cascade')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.urgency;
    if (value != null) {
      result
        ..add('urgency')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(GSubscriptionUrgency)));
    }
    return result;
  }

  @override
  GSubscribeTagInput deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GSubscribeTagInputBuilder();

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
        case 'cascade':
          result.cascade = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'urgency':
          result.urgency = serializers.deserialize(value,
                  specifiedType: const FullType(GSubscriptionUrgency))
              as GSubscriptionUrgency?;
          break;
      }
    }

    return result.build();
  }
}

class _$GPostTagInputSerializer implements StructuredSerializer<GPostTagInput> {
  @override
  final Iterable<Type> types = const [GPostTagInput, _$GPostTagInput];
  @override
  final String wireName = 'GPostTagInput';

  @override
  Iterable<Object?> serialize(Serializers serializers, GPostTagInput object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'tagId',
      serializers.serialize(object.tagId,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.viewRole;
    if (value != null) {
      result
        ..add('viewRole')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.interactRole;
    if (value != null) {
      result
        ..add('interactRole')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.moderateRole;
    if (value != null) {
      result
        ..add('moderateRole')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    return result;
  }

  @override
  GPostTagInput deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GPostTagInputBuilder();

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
        case 'viewRole':
          result.viewRole = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'interactRole':
          result.interactRole = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'moderateRole':
          result.moderateRole = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
      }
    }

    return result.build();
  }
}

class _$GCreatePostInputSerializer
    implements StructuredSerializer<GCreatePostInput> {
  @override
  final Iterable<Type> types = const [GCreatePostInput, _$GCreatePostInput];
  @override
  final String wireName = 'GCreatePostInput';

  @override
  Iterable<Object?> serialize(Serializers serializers, GCreatePostInput object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'title',
      serializers.serialize(object.title,
          specifiedType: const FullType(String)),
      'body',
      serializers.serialize(object.body, specifiedType: const FullType(String)),
      'tags',
      serializers.serialize(object.tags,
          specifiedType:
              const FullType(BuiltList, const [const FullType(GPostTagInput)])),
    ];

    return result;
  }

  @override
  GCreatePostInput deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GCreatePostInputBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'title':
          result.title = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'body':
          result.body = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'tags':
          result.tags.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      BuiltList, const [const FullType(GPostTagInput)]))!
              as BuiltList<Object?>);
          break;
      }
    }

    return result.build();
  }
}

class _$GEditPostInputSerializer
    implements StructuredSerializer<GEditPostInput> {
  @override
  final Iterable<Type> types = const [GEditPostInput, _$GEditPostInput];
  @override
  final String wireName = 'GEditPostInput';

  @override
  Iterable<Object?> serialize(Serializers serializers, GEditPostInput object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'postId',
      serializers.serialize(object.postId,
          specifiedType: const FullType(String)),
      'title',
      serializers.serialize(object.title,
          specifiedType: const FullType(String)),
      'body',
      serializers.serialize(object.body, specifiedType: const FullType(String)),
    ];

    return result;
  }

  @override
  GEditPostInput deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GEditPostInputBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'postId':
          result.postId = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'title':
          result.title = serializers.deserialize(value,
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

class _$GCreateCommentInputSerializer
    implements StructuredSerializer<GCreateCommentInput> {
  @override
  final Iterable<Type> types = const [
    GCreateCommentInput,
    _$GCreateCommentInput
  ];
  @override
  final String wireName = 'GCreateCommentInput';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GCreateCommentInput object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'postId',
      serializers.serialize(object.postId,
          specifiedType: const FullType(String)),
      'body',
      serializers.serialize(object.body, specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.parentId;
    if (value != null) {
      result
        ..add('parentId')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  GCreateCommentInput deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GCreateCommentInputBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'postId':
          result.postId = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'parentId':
          result.parentId = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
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

class _$GChatRoomChangeKindSerializer
    implements PrimitiveSerializer<GChatRoomChangeKind> {
  @override
  final Iterable<Type> types = const <Type>[GChatRoomChangeKind];
  @override
  final String wireName = 'GChatRoomChangeKind';

  @override
  Object serialize(Serializers serializers, GChatRoomChangeKind object,
          {FullType specifiedType = FullType.unspecified}) =>
      object.name;

  @override
  GChatRoomChangeKind deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      GChatRoomChangeKind.valueOf(serialized as String);
}

class _$GCreateChatRoomInputSerializer
    implements StructuredSerializer<GCreateChatRoomInput> {
  @override
  final Iterable<Type> types = const [
    GCreateChatRoomInput,
    _$GCreateChatRoomInput
  ];
  @override
  final String wireName = 'GCreateChatRoomInput';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GCreateChatRoomInput object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[];
    Object? value;
    value = object.tagIds;
    if (value != null) {
      result
        ..add('tagIds')
        ..add(serializers.serialize(value,
            specifiedType:
                const FullType(BuiltList, const [const FullType(String)])));
    }
    value = object.participantIds;
    if (value != null) {
      result
        ..add('participantIds')
        ..add(serializers.serialize(value,
            specifiedType:
                const FullType(BuiltList, const [const FullType(String)])));
    }
    return result;
  }

  @override
  GCreateChatRoomInput deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GCreateChatRoomInputBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'tagIds':
          result.tagIds.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      BuiltList, const [const FullType(String)]))!
              as BuiltList<Object?>);
          break;
        case 'participantIds':
          result.participantIds.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      BuiltList, const [const FullType(String)]))!
              as BuiltList<Object?>);
          break;
      }
    }

    return result.build();
  }
}

class _$GCreateDMInputSerializer
    implements StructuredSerializer<GCreateDMInput> {
  @override
  final Iterable<Type> types = const [GCreateDMInput, _$GCreateDMInput];
  @override
  final String wireName = 'GCreateDMInput';

  @override
  Iterable<Object?> serialize(Serializers serializers, GCreateDMInput object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'participantIds',
      serializers.serialize(object.participantIds,
          specifiedType:
              const FullType(BuiltList, const [const FullType(String)])),
    ];

    return result;
  }

  @override
  GCreateDMInput deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GCreateDMInputBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'participantIds':
          result.participantIds.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      BuiltList, const [const FullType(String)]))!
              as BuiltList<Object?>);
          break;
      }
    }

    return result.build();
  }
}

class _$GSendMessageInputSerializer
    implements StructuredSerializer<GSendMessageInput> {
  @override
  final Iterable<Type> types = const [GSendMessageInput, _$GSendMessageInput];
  @override
  final String wireName = 'GSendMessageInput';

  @override
  Iterable<Object?> serialize(Serializers serializers, GSendMessageInput object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'roomId',
      serializers.serialize(object.roomId,
          specifiedType: const FullType(String)),
      'body',
      serializers.serialize(object.body, specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.replyTo;
    if (value != null) {
      result
        ..add('replyTo')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  GSendMessageInput deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GSendMessageInputBuilder();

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
        case 'body':
          result.body = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'replyTo':
          result.replyTo = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
      }
    }

    return result.build();
  }
}

class _$GTaskTagInputSerializer implements StructuredSerializer<GTaskTagInput> {
  @override
  final Iterable<Type> types = const [GTaskTagInput, _$GTaskTagInput];
  @override
  final String wireName = 'GTaskTagInput';

  @override
  Iterable<Object?> serialize(Serializers serializers, GTaskTagInput object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'tagId',
      serializers.serialize(object.tagId,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.viewRole;
    if (value != null) {
      result
        ..add('viewRole')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.interactRole;
    if (value != null) {
      result
        ..add('interactRole')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    value = object.moderateRole;
    if (value != null) {
      result
        ..add('moderateRole')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    return result;
  }

  @override
  GTaskTagInput deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GTaskTagInputBuilder();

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
        case 'viewRole':
          result.viewRole = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'interactRole':
          result.interactRole = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
        case 'moderateRole':
          result.moderateRole = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
      }
    }

    return result.build();
  }
}

class _$GCreateTaskInputSerializer
    implements StructuredSerializer<GCreateTaskInput> {
  @override
  final Iterable<Type> types = const [GCreateTaskInput, _$GCreateTaskInput];
  @override
  final String wireName = 'GCreateTaskInput';

  @override
  Iterable<Object?> serialize(Serializers serializers, GCreateTaskInput object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'title',
      serializers.serialize(object.title,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.description;
    if (value != null) {
      result
        ..add('description')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.dueAt;
    if (value != null) {
      result
        ..add('dueAt')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(GTime)));
    }
    value = object.tags;
    if (value != null) {
      result
        ..add('tags')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                BuiltList, const [const FullType(GTaskTagInput)])));
    }
    value = object.assignees;
    if (value != null) {
      result
        ..add('assignees')
        ..add(serializers.serialize(value,
            specifiedType:
                const FullType(BuiltList, const [const FullType(String)])));
    }
    return result;
  }

  @override
  GCreateTaskInput deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GCreateTaskInputBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'title':
          result.title = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'description':
          result.description = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'dueAt':
          result.dueAt.replace(serializers.deserialize(value,
              specifiedType: const FullType(GTime))! as GTime);
          break;
        case 'tags':
          result.tags.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      BuiltList, const [const FullType(GTaskTagInput)]))!
              as BuiltList<Object?>);
          break;
        case 'assignees':
          result.assignees.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      BuiltList, const [const FullType(String)]))!
              as BuiltList<Object?>);
          break;
      }
    }

    return result.build();
  }
}

class _$GEditTaskInputSerializer
    implements StructuredSerializer<GEditTaskInput> {
  @override
  final Iterable<Type> types = const [GEditTaskInput, _$GEditTaskInput];
  @override
  final String wireName = 'GEditTaskInput';

  @override
  Iterable<Object?> serialize(Serializers serializers, GEditTaskInput object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'taskId',
      serializers.serialize(object.taskId,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.title;
    if (value != null) {
      result
        ..add('title')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.description;
    if (value != null) {
      result
        ..add('description')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.dueAt;
    if (value != null) {
      result
        ..add('dueAt')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(GTime)));
    }
    value = object.clearDueAt;
    if (value != null) {
      result
        ..add('clearDueAt')
        ..add(
            serializers.serialize(value, specifiedType: const FullType(bool)));
    }
    return result;
  }

  @override
  GEditTaskInput deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GEditTaskInputBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'taskId':
          result.taskId = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'title':
          result.title = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'description':
          result.description = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'dueAt':
          result.dueAt.replace(serializers.deserialize(value,
              specifiedType: const FullType(GTime))! as GTime);
          break;
        case 'clearDueAt':
          result.clearDueAt = serializers.deserialize(value,
              specifiedType: const FullType(bool)) as bool?;
          break;
      }
    }

    return result.build();
  }
}

class _$GTime extends GTime {
  @override
  final String value;

  factory _$GTime([void Function(GTimeBuilder)? updates]) =>
      (GTimeBuilder()..update(updates))._build();

  _$GTime._({required this.value}) : super._();
  @override
  GTime rebuild(void Function(GTimeBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GTimeBuilder toBuilder() => GTimeBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GTime && value == other.value;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, value.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GTime')..add('value', value))
        .toString();
  }
}

class GTimeBuilder implements Builder<GTime, GTimeBuilder> {
  _$GTime? _$v;

  String? _value;
  String? get value => _$this._value;
  set value(String? value) => _$this._value = value;

  GTimeBuilder();

  GTimeBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _value = $v.value;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GTime other) {
    _$v = other as _$GTime;
  }

  @override
  void update(void Function(GTimeBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GTime build() => _build();

  _$GTime _build() {
    final _$result = _$v ??
        _$GTime._(
          value:
              BuiltValueNullFieldError.checkNotNull(value, r'GTime', 'value'),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GJSON extends GJSON {
  @override
  final String value;

  factory _$GJSON([void Function(GJSONBuilder)? updates]) =>
      (GJSONBuilder()..update(updates))._build();

  _$GJSON._({required this.value}) : super._();
  @override
  GJSON rebuild(void Function(GJSONBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GJSONBuilder toBuilder() => GJSONBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GJSON && value == other.value;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, value.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GJSON')..add('value', value))
        .toString();
  }
}

class GJSONBuilder implements Builder<GJSON, GJSONBuilder> {
  _$GJSON? _$v;

  String? _value;
  String? get value => _$this._value;
  set value(String? value) => _$this._value = value;

  GJSONBuilder();

  GJSONBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _value = $v.value;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GJSON other) {
    _$v = other as _$GJSON;
  }

  @override
  void update(void Function(GJSONBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GJSON build() => _build();

  _$GJSON _build() {
    final _$result = _$v ??
        _$GJSON._(
          value:
              BuiltValueNullFieldError.checkNotNull(value, r'GJSON', 'value'),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GSetTagFeedSettingsInput extends GSetTagFeedSettingsInput {
  @override
  final String tagId;
  @override
  final bool includeDescendants;

  factory _$GSetTagFeedSettingsInput(
          [void Function(GSetTagFeedSettingsInputBuilder)? updates]) =>
      (GSetTagFeedSettingsInputBuilder()..update(updates))._build();

  _$GSetTagFeedSettingsInput._(
      {required this.tagId, required this.includeDescendants})
      : super._();
  @override
  GSetTagFeedSettingsInput rebuild(
          void Function(GSetTagFeedSettingsInputBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GSetTagFeedSettingsInputBuilder toBuilder() =>
      GSetTagFeedSettingsInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GSetTagFeedSettingsInput &&
        tagId == other.tagId &&
        includeDescendants == other.includeDescendants;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, tagId.hashCode);
    _$hash = $jc(_$hash, includeDescendants.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GSetTagFeedSettingsInput')
          ..add('tagId', tagId)
          ..add('includeDescendants', includeDescendants))
        .toString();
  }
}

class GSetTagFeedSettingsInputBuilder
    implements
        Builder<GSetTagFeedSettingsInput, GSetTagFeedSettingsInputBuilder> {
  _$GSetTagFeedSettingsInput? _$v;

  String? _tagId;
  String? get tagId => _$this._tagId;
  set tagId(String? tagId) => _$this._tagId = tagId;

  bool? _includeDescendants;
  bool? get includeDescendants => _$this._includeDescendants;
  set includeDescendants(bool? includeDescendants) =>
      _$this._includeDescendants = includeDescendants;

  GSetTagFeedSettingsInputBuilder();

  GSetTagFeedSettingsInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _tagId = $v.tagId;
      _includeDescendants = $v.includeDescendants;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GSetTagFeedSettingsInput other) {
    _$v = other as _$GSetTagFeedSettingsInput;
  }

  @override
  void update(void Function(GSetTagFeedSettingsInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GSetTagFeedSettingsInput build() => _build();

  _$GSetTagFeedSettingsInput _build() {
    final _$result = _$v ??
        _$GSetTagFeedSettingsInput._(
          tagId: BuiltValueNullFieldError.checkNotNull(
              tagId, r'GSetTagFeedSettingsInput', 'tagId'),
          includeDescendants: BuiltValueNullFieldError.checkNotNull(
              includeDescendants,
              r'GSetTagFeedSettingsInput',
              'includeDescendants'),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GNotificationFilter extends GNotificationFilter {
  @override
  final bool? unreadOnly;
  @override
  final BuiltList<GNotificationReason>? reasons;

  factory _$GNotificationFilter(
          [void Function(GNotificationFilterBuilder)? updates]) =>
      (GNotificationFilterBuilder()..update(updates))._build();

  _$GNotificationFilter._({this.unreadOnly, this.reasons}) : super._();
  @override
  GNotificationFilter rebuild(
          void Function(GNotificationFilterBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GNotificationFilterBuilder toBuilder() =>
      GNotificationFilterBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GNotificationFilter &&
        unreadOnly == other.unreadOnly &&
        reasons == other.reasons;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, unreadOnly.hashCode);
    _$hash = $jc(_$hash, reasons.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GNotificationFilter')
          ..add('unreadOnly', unreadOnly)
          ..add('reasons', reasons))
        .toString();
  }
}

class GNotificationFilterBuilder
    implements Builder<GNotificationFilter, GNotificationFilterBuilder> {
  _$GNotificationFilter? _$v;

  bool? _unreadOnly;
  bool? get unreadOnly => _$this._unreadOnly;
  set unreadOnly(bool? unreadOnly) => _$this._unreadOnly = unreadOnly;

  ListBuilder<GNotificationReason>? _reasons;
  ListBuilder<GNotificationReason> get reasons =>
      _$this._reasons ??= ListBuilder<GNotificationReason>();
  set reasons(ListBuilder<GNotificationReason>? reasons) =>
      _$this._reasons = reasons;

  GNotificationFilterBuilder();

  GNotificationFilterBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _unreadOnly = $v.unreadOnly;
      _reasons = $v.reasons?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GNotificationFilter other) {
    _$v = other as _$GNotificationFilter;
  }

  @override
  void update(void Function(GNotificationFilterBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GNotificationFilter build() => _build();

  _$GNotificationFilter _build() {
    _$GNotificationFilter _$result;
    try {
      _$result = _$v ??
          _$GNotificationFilter._(
            unreadOnly: unreadOnly,
            reasons: _reasons?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'reasons';
        _reasons?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GNotificationFilter', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GChannelPrefsInput extends GChannelPrefsInput {
  @override
  final bool? inbox;
  @override
  final bool? realtime;
  @override
  final bool? push;
  @override
  final bool? email;

  factory _$GChannelPrefsInput(
          [void Function(GChannelPrefsInputBuilder)? updates]) =>
      (GChannelPrefsInputBuilder()..update(updates))._build();

  _$GChannelPrefsInput._({this.inbox, this.realtime, this.push, this.email})
      : super._();
  @override
  GChannelPrefsInput rebuild(
          void Function(GChannelPrefsInputBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GChannelPrefsInputBuilder toBuilder() =>
      GChannelPrefsInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GChannelPrefsInput &&
        inbox == other.inbox &&
        realtime == other.realtime &&
        push == other.push &&
        email == other.email;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, inbox.hashCode);
    _$hash = $jc(_$hash, realtime.hashCode);
    _$hash = $jc(_$hash, push.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GChannelPrefsInput')
          ..add('inbox', inbox)
          ..add('realtime', realtime)
          ..add('push', push)
          ..add('email', email))
        .toString();
  }
}

class GChannelPrefsInputBuilder
    implements Builder<GChannelPrefsInput, GChannelPrefsInputBuilder> {
  _$GChannelPrefsInput? _$v;

  bool? _inbox;
  bool? get inbox => _$this._inbox;
  set inbox(bool? inbox) => _$this._inbox = inbox;

  bool? _realtime;
  bool? get realtime => _$this._realtime;
  set realtime(bool? realtime) => _$this._realtime = realtime;

  bool? _push;
  bool? get push => _$this._push;
  set push(bool? push) => _$this._push = push;

  bool? _email;
  bool? get email => _$this._email;
  set email(bool? email) => _$this._email = email;

  GChannelPrefsInputBuilder();

  GChannelPrefsInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _inbox = $v.inbox;
      _realtime = $v.realtime;
      _push = $v.push;
      _email = $v.email;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GChannelPrefsInput other) {
    _$v = other as _$GChannelPrefsInput;
  }

  @override
  void update(void Function(GChannelPrefsInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GChannelPrefsInput build() => _build();

  _$GChannelPrefsInput _build() {
    final _$result = _$v ??
        _$GChannelPrefsInput._(
          inbox: inbox,
          realtime: realtime,
          push: push,
          email: email,
        );
    replace(_$result);
    return _$result;
  }
}

class _$GReasonChannelMatrixInput extends GReasonChannelMatrixInput {
  @override
  final GChannelPrefsInput? assignment;
  @override
  final GChannelPrefsInput? mention;
  @override
  final GChannelPrefsInput? watcher;
  @override
  final GChannelPrefsInput? tagSubscription;
  @override
  final GChannelPrefsInput? dm;

  factory _$GReasonChannelMatrixInput(
          [void Function(GReasonChannelMatrixInputBuilder)? updates]) =>
      (GReasonChannelMatrixInputBuilder()..update(updates))._build();

  _$GReasonChannelMatrixInput._(
      {this.assignment,
      this.mention,
      this.watcher,
      this.tagSubscription,
      this.dm})
      : super._();
  @override
  GReasonChannelMatrixInput rebuild(
          void Function(GReasonChannelMatrixInputBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GReasonChannelMatrixInputBuilder toBuilder() =>
      GReasonChannelMatrixInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GReasonChannelMatrixInput &&
        assignment == other.assignment &&
        mention == other.mention &&
        watcher == other.watcher &&
        tagSubscription == other.tagSubscription &&
        dm == other.dm;
  }

  @override
  int get hashCode {
    var _$hash = 0;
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
    return (newBuiltValueToStringHelper(r'GReasonChannelMatrixInput')
          ..add('assignment', assignment)
          ..add('mention', mention)
          ..add('watcher', watcher)
          ..add('tagSubscription', tagSubscription)
          ..add('dm', dm))
        .toString();
  }
}

class GReasonChannelMatrixInputBuilder
    implements
        Builder<GReasonChannelMatrixInput, GReasonChannelMatrixInputBuilder> {
  _$GReasonChannelMatrixInput? _$v;

  GChannelPrefsInputBuilder? _assignment;
  GChannelPrefsInputBuilder get assignment =>
      _$this._assignment ??= GChannelPrefsInputBuilder();
  set assignment(GChannelPrefsInputBuilder? assignment) =>
      _$this._assignment = assignment;

  GChannelPrefsInputBuilder? _mention;
  GChannelPrefsInputBuilder get mention =>
      _$this._mention ??= GChannelPrefsInputBuilder();
  set mention(GChannelPrefsInputBuilder? mention) => _$this._mention = mention;

  GChannelPrefsInputBuilder? _watcher;
  GChannelPrefsInputBuilder get watcher =>
      _$this._watcher ??= GChannelPrefsInputBuilder();
  set watcher(GChannelPrefsInputBuilder? watcher) => _$this._watcher = watcher;

  GChannelPrefsInputBuilder? _tagSubscription;
  GChannelPrefsInputBuilder get tagSubscription =>
      _$this._tagSubscription ??= GChannelPrefsInputBuilder();
  set tagSubscription(GChannelPrefsInputBuilder? tagSubscription) =>
      _$this._tagSubscription = tagSubscription;

  GChannelPrefsInputBuilder? _dm;
  GChannelPrefsInputBuilder get dm =>
      _$this._dm ??= GChannelPrefsInputBuilder();
  set dm(GChannelPrefsInputBuilder? dm) => _$this._dm = dm;

  GReasonChannelMatrixInputBuilder();

  GReasonChannelMatrixInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _assignment = $v.assignment?.toBuilder();
      _mention = $v.mention?.toBuilder();
      _watcher = $v.watcher?.toBuilder();
      _tagSubscription = $v.tagSubscription?.toBuilder();
      _dm = $v.dm?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GReasonChannelMatrixInput other) {
    _$v = other as _$GReasonChannelMatrixInput;
  }

  @override
  void update(void Function(GReasonChannelMatrixInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GReasonChannelMatrixInput build() => _build();

  _$GReasonChannelMatrixInput _build() {
    _$GReasonChannelMatrixInput _$result;
    try {
      _$result = _$v ??
          _$GReasonChannelMatrixInput._(
            assignment: _assignment?.build(),
            mention: _mention?.build(),
            watcher: _watcher?.build(),
            tagSubscription: _tagSubscription?.build(),
            dm: _dm?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'assignment';
        _assignment?.build();
        _$failedField = 'mention';
        _mention?.build();
        _$failedField = 'watcher';
        _watcher?.build();
        _$failedField = 'tagSubscription';
        _tagSubscription?.build();
        _$failedField = 'dm';
        _dm?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GReasonChannelMatrixInput', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GQuietHoursInput extends GQuietHoursInput {
  @override
  final int startMinuteOfDay;
  @override
  final int endMinuteOfDay;
  @override
  final String timezone;
  @override
  final GQuietHoursMode? mode;

  factory _$GQuietHoursInput(
          [void Function(GQuietHoursInputBuilder)? updates]) =>
      (GQuietHoursInputBuilder()..update(updates))._build();

  _$GQuietHoursInput._(
      {required this.startMinuteOfDay,
      required this.endMinuteOfDay,
      required this.timezone,
      this.mode})
      : super._();
  @override
  GQuietHoursInput rebuild(void Function(GQuietHoursInputBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GQuietHoursInputBuilder toBuilder() =>
      GQuietHoursInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GQuietHoursInput &&
        startMinuteOfDay == other.startMinuteOfDay &&
        endMinuteOfDay == other.endMinuteOfDay &&
        timezone == other.timezone &&
        mode == other.mode;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, startMinuteOfDay.hashCode);
    _$hash = $jc(_$hash, endMinuteOfDay.hashCode);
    _$hash = $jc(_$hash, timezone.hashCode);
    _$hash = $jc(_$hash, mode.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GQuietHoursInput')
          ..add('startMinuteOfDay', startMinuteOfDay)
          ..add('endMinuteOfDay', endMinuteOfDay)
          ..add('timezone', timezone)
          ..add('mode', mode))
        .toString();
  }
}

class GQuietHoursInputBuilder
    implements Builder<GQuietHoursInput, GQuietHoursInputBuilder> {
  _$GQuietHoursInput? _$v;

  int? _startMinuteOfDay;
  int? get startMinuteOfDay => _$this._startMinuteOfDay;
  set startMinuteOfDay(int? startMinuteOfDay) =>
      _$this._startMinuteOfDay = startMinuteOfDay;

  int? _endMinuteOfDay;
  int? get endMinuteOfDay => _$this._endMinuteOfDay;
  set endMinuteOfDay(int? endMinuteOfDay) =>
      _$this._endMinuteOfDay = endMinuteOfDay;

  String? _timezone;
  String? get timezone => _$this._timezone;
  set timezone(String? timezone) => _$this._timezone = timezone;

  GQuietHoursMode? _mode;
  GQuietHoursMode? get mode => _$this._mode;
  set mode(GQuietHoursMode? mode) => _$this._mode = mode;

  GQuietHoursInputBuilder();

  GQuietHoursInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _startMinuteOfDay = $v.startMinuteOfDay;
      _endMinuteOfDay = $v.endMinuteOfDay;
      _timezone = $v.timezone;
      _mode = $v.mode;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GQuietHoursInput other) {
    _$v = other as _$GQuietHoursInput;
  }

  @override
  void update(void Function(GQuietHoursInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GQuietHoursInput build() => _build();

  _$GQuietHoursInput _build() {
    final _$result = _$v ??
        _$GQuietHoursInput._(
          startMinuteOfDay: BuiltValueNullFieldError.checkNotNull(
              startMinuteOfDay, r'GQuietHoursInput', 'startMinuteOfDay'),
          endMinuteOfDay: BuiltValueNullFieldError.checkNotNull(
              endMinuteOfDay, r'GQuietHoursInput', 'endMinuteOfDay'),
          timezone: BuiltValueNullFieldError.checkNotNull(
              timezone, r'GQuietHoursInput', 'timezone'),
          mode: mode,
        );
    replace(_$result);
    return _$result;
  }
}

class _$GSetNotificationPreferencesInput
    extends GSetNotificationPreferencesInput {
  @override
  final GReasonChannelMatrixInput? reasons;
  @override
  final GQuietHoursInput? quietHours;
  @override
  final bool? clearQuietHours;

  factory _$GSetNotificationPreferencesInput(
          [void Function(GSetNotificationPreferencesInputBuilder)? updates]) =>
      (GSetNotificationPreferencesInputBuilder()..update(updates))._build();

  _$GSetNotificationPreferencesInput._(
      {this.reasons, this.quietHours, this.clearQuietHours})
      : super._();
  @override
  GSetNotificationPreferencesInput rebuild(
          void Function(GSetNotificationPreferencesInputBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GSetNotificationPreferencesInputBuilder toBuilder() =>
      GSetNotificationPreferencesInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GSetNotificationPreferencesInput &&
        reasons == other.reasons &&
        quietHours == other.quietHours &&
        clearQuietHours == other.clearQuietHours;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, reasons.hashCode);
    _$hash = $jc(_$hash, quietHours.hashCode);
    _$hash = $jc(_$hash, clearQuietHours.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GSetNotificationPreferencesInput')
          ..add('reasons', reasons)
          ..add('quietHours', quietHours)
          ..add('clearQuietHours', clearQuietHours))
        .toString();
  }
}

class GSetNotificationPreferencesInputBuilder
    implements
        Builder<GSetNotificationPreferencesInput,
            GSetNotificationPreferencesInputBuilder> {
  _$GSetNotificationPreferencesInput? _$v;

  GReasonChannelMatrixInputBuilder? _reasons;
  GReasonChannelMatrixInputBuilder get reasons =>
      _$this._reasons ??= GReasonChannelMatrixInputBuilder();
  set reasons(GReasonChannelMatrixInputBuilder? reasons) =>
      _$this._reasons = reasons;

  GQuietHoursInputBuilder? _quietHours;
  GQuietHoursInputBuilder get quietHours =>
      _$this._quietHours ??= GQuietHoursInputBuilder();
  set quietHours(GQuietHoursInputBuilder? quietHours) =>
      _$this._quietHours = quietHours;

  bool? _clearQuietHours;
  bool? get clearQuietHours => _$this._clearQuietHours;
  set clearQuietHours(bool? clearQuietHours) =>
      _$this._clearQuietHours = clearQuietHours;

  GSetNotificationPreferencesInputBuilder();

  GSetNotificationPreferencesInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _reasons = $v.reasons?.toBuilder();
      _quietHours = $v.quietHours?.toBuilder();
      _clearQuietHours = $v.clearQuietHours;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GSetNotificationPreferencesInput other) {
    _$v = other as _$GSetNotificationPreferencesInput;
  }

  @override
  void update(void Function(GSetNotificationPreferencesInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GSetNotificationPreferencesInput build() => _build();

  _$GSetNotificationPreferencesInput _build() {
    _$GSetNotificationPreferencesInput _$result;
    try {
      _$result = _$v ??
          _$GSetNotificationPreferencesInput._(
            reasons: _reasons?.build(),
            quietHours: _quietHours?.build(),
            clearQuietHours: clearQuietHours,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'reasons';
        _reasons?.build();
        _$failedField = 'quietHours';
        _quietHours?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GSetNotificationPreferencesInput', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GSetTagNotificationOverrideInput
    extends GSetTagNotificationOverrideInput {
  @override
  final String tagId;
  @override
  final GReasonChannelMatrixInput? reasons;
  @override
  final bool? cascade;
  @override
  final bool? forceMute;
  @override
  final bool? bypassDnd;

  factory _$GSetTagNotificationOverrideInput(
          [void Function(GSetTagNotificationOverrideInputBuilder)? updates]) =>
      (GSetTagNotificationOverrideInputBuilder()..update(updates))._build();

  _$GSetTagNotificationOverrideInput._(
      {required this.tagId,
      this.reasons,
      this.cascade,
      this.forceMute,
      this.bypassDnd})
      : super._();
  @override
  GSetTagNotificationOverrideInput rebuild(
          void Function(GSetTagNotificationOverrideInputBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GSetTagNotificationOverrideInputBuilder toBuilder() =>
      GSetTagNotificationOverrideInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GSetTagNotificationOverrideInput &&
        tagId == other.tagId &&
        reasons == other.reasons &&
        cascade == other.cascade &&
        forceMute == other.forceMute &&
        bypassDnd == other.bypassDnd;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, tagId.hashCode);
    _$hash = $jc(_$hash, reasons.hashCode);
    _$hash = $jc(_$hash, cascade.hashCode);
    _$hash = $jc(_$hash, forceMute.hashCode);
    _$hash = $jc(_$hash, bypassDnd.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GSetTagNotificationOverrideInput')
          ..add('tagId', tagId)
          ..add('reasons', reasons)
          ..add('cascade', cascade)
          ..add('forceMute', forceMute)
          ..add('bypassDnd', bypassDnd))
        .toString();
  }
}

class GSetTagNotificationOverrideInputBuilder
    implements
        Builder<GSetTagNotificationOverrideInput,
            GSetTagNotificationOverrideInputBuilder> {
  _$GSetTagNotificationOverrideInput? _$v;

  String? _tagId;
  String? get tagId => _$this._tagId;
  set tagId(String? tagId) => _$this._tagId = tagId;

  GReasonChannelMatrixInputBuilder? _reasons;
  GReasonChannelMatrixInputBuilder get reasons =>
      _$this._reasons ??= GReasonChannelMatrixInputBuilder();
  set reasons(GReasonChannelMatrixInputBuilder? reasons) =>
      _$this._reasons = reasons;

  bool? _cascade;
  bool? get cascade => _$this._cascade;
  set cascade(bool? cascade) => _$this._cascade = cascade;

  bool? _forceMute;
  bool? get forceMute => _$this._forceMute;
  set forceMute(bool? forceMute) => _$this._forceMute = forceMute;

  bool? _bypassDnd;
  bool? get bypassDnd => _$this._bypassDnd;
  set bypassDnd(bool? bypassDnd) => _$this._bypassDnd = bypassDnd;

  GSetTagNotificationOverrideInputBuilder();

  GSetTagNotificationOverrideInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _tagId = $v.tagId;
      _reasons = $v.reasons?.toBuilder();
      _cascade = $v.cascade;
      _forceMute = $v.forceMute;
      _bypassDnd = $v.bypassDnd;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GSetTagNotificationOverrideInput other) {
    _$v = other as _$GSetTagNotificationOverrideInput;
  }

  @override
  void update(void Function(GSetTagNotificationOverrideInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GSetTagNotificationOverrideInput build() => _build();

  _$GSetTagNotificationOverrideInput _build() {
    _$GSetTagNotificationOverrideInput _$result;
    try {
      _$result = _$v ??
          _$GSetTagNotificationOverrideInput._(
            tagId: BuiltValueNullFieldError.checkNotNull(
                tagId, r'GSetTagNotificationOverrideInput', 'tagId'),
            reasons: _reasons?.build(),
            cascade: cascade,
            forceMute: forceMute,
            bypassDnd: bypassDnd,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'reasons';
        _reasons?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GSetTagNotificationOverrideInput', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GReasonPushFilterInput extends GReasonPushFilterInput {
  @override
  final bool? assignment;
  @override
  final bool? mention;
  @override
  final bool? watcher;
  @override
  final bool? tagSubscription;
  @override
  final bool? dm;

  factory _$GReasonPushFilterInput(
          [void Function(GReasonPushFilterInputBuilder)? updates]) =>
      (GReasonPushFilterInputBuilder()..update(updates))._build();

  _$GReasonPushFilterInput._(
      {this.assignment,
      this.mention,
      this.watcher,
      this.tagSubscription,
      this.dm})
      : super._();
  @override
  GReasonPushFilterInput rebuild(
          void Function(GReasonPushFilterInputBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GReasonPushFilterInputBuilder toBuilder() =>
      GReasonPushFilterInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GReasonPushFilterInput &&
        assignment == other.assignment &&
        mention == other.mention &&
        watcher == other.watcher &&
        tagSubscription == other.tagSubscription &&
        dm == other.dm;
  }

  @override
  int get hashCode {
    var _$hash = 0;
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
    return (newBuiltValueToStringHelper(r'GReasonPushFilterInput')
          ..add('assignment', assignment)
          ..add('mention', mention)
          ..add('watcher', watcher)
          ..add('tagSubscription', tagSubscription)
          ..add('dm', dm))
        .toString();
  }
}

class GReasonPushFilterInputBuilder
    implements Builder<GReasonPushFilterInput, GReasonPushFilterInputBuilder> {
  _$GReasonPushFilterInput? _$v;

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

  GReasonPushFilterInputBuilder();

  GReasonPushFilterInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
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
  void replace(GReasonPushFilterInput other) {
    _$v = other as _$GReasonPushFilterInput;
  }

  @override
  void update(void Function(GReasonPushFilterInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GReasonPushFilterInput build() => _build();

  _$GReasonPushFilterInput _build() {
    final _$result = _$v ??
        _$GReasonPushFilterInput._(
          assignment: assignment,
          mention: mention,
          watcher: watcher,
          tagSubscription: tagSubscription,
          dm: dm,
        );
    replace(_$result);
    return _$result;
  }
}

class _$GSetDevicePushPrefsInput extends GSetDevicePushPrefsInput {
  @override
  final String deviceId;
  @override
  final bool? pushEnabled;
  @override
  final GReasonPushFilterInput? pushFilter;

  factory _$GSetDevicePushPrefsInput(
          [void Function(GSetDevicePushPrefsInputBuilder)? updates]) =>
      (GSetDevicePushPrefsInputBuilder()..update(updates))._build();

  _$GSetDevicePushPrefsInput._(
      {required this.deviceId, this.pushEnabled, this.pushFilter})
      : super._();
  @override
  GSetDevicePushPrefsInput rebuild(
          void Function(GSetDevicePushPrefsInputBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GSetDevicePushPrefsInputBuilder toBuilder() =>
      GSetDevicePushPrefsInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GSetDevicePushPrefsInput &&
        deviceId == other.deviceId &&
        pushEnabled == other.pushEnabled &&
        pushFilter == other.pushFilter;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, deviceId.hashCode);
    _$hash = $jc(_$hash, pushEnabled.hashCode);
    _$hash = $jc(_$hash, pushFilter.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GSetDevicePushPrefsInput')
          ..add('deviceId', deviceId)
          ..add('pushEnabled', pushEnabled)
          ..add('pushFilter', pushFilter))
        .toString();
  }
}

class GSetDevicePushPrefsInputBuilder
    implements
        Builder<GSetDevicePushPrefsInput, GSetDevicePushPrefsInputBuilder> {
  _$GSetDevicePushPrefsInput? _$v;

  String? _deviceId;
  String? get deviceId => _$this._deviceId;
  set deviceId(String? deviceId) => _$this._deviceId = deviceId;

  bool? _pushEnabled;
  bool? get pushEnabled => _$this._pushEnabled;
  set pushEnabled(bool? pushEnabled) => _$this._pushEnabled = pushEnabled;

  GReasonPushFilterInputBuilder? _pushFilter;
  GReasonPushFilterInputBuilder get pushFilter =>
      _$this._pushFilter ??= GReasonPushFilterInputBuilder();
  set pushFilter(GReasonPushFilterInputBuilder? pushFilter) =>
      _$this._pushFilter = pushFilter;

  GSetDevicePushPrefsInputBuilder();

  GSetDevicePushPrefsInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _deviceId = $v.deviceId;
      _pushEnabled = $v.pushEnabled;
      _pushFilter = $v.pushFilter?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GSetDevicePushPrefsInput other) {
    _$v = other as _$GSetDevicePushPrefsInput;
  }

  @override
  void update(void Function(GSetDevicePushPrefsInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GSetDevicePushPrefsInput build() => _build();

  _$GSetDevicePushPrefsInput _build() {
    _$GSetDevicePushPrefsInput _$result;
    try {
      _$result = _$v ??
          _$GSetDevicePushPrefsInput._(
            deviceId: BuiltValueNullFieldError.checkNotNull(
                deviceId, r'GSetDevicePushPrefsInput', 'deviceId'),
            pushEnabled: pushEnabled,
            pushFilter: _pushFilter?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'pushFilter';
        _pushFilter?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GSetDevicePushPrefsInput', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GIssueAttachmentUploadInput extends GIssueAttachmentUploadInput {
  @override
  final GAttachmentOwnerKind ownerType;
  @override
  final String ownerId;
  @override
  final String filename;
  @override
  final String mimeType;
  @override
  final int sizeBytes;

  factory _$GIssueAttachmentUploadInput(
          [void Function(GIssueAttachmentUploadInputBuilder)? updates]) =>
      (GIssueAttachmentUploadInputBuilder()..update(updates))._build();

  _$GIssueAttachmentUploadInput._(
      {required this.ownerType,
      required this.ownerId,
      required this.filename,
      required this.mimeType,
      required this.sizeBytes})
      : super._();
  @override
  GIssueAttachmentUploadInput rebuild(
          void Function(GIssueAttachmentUploadInputBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GIssueAttachmentUploadInputBuilder toBuilder() =>
      GIssueAttachmentUploadInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GIssueAttachmentUploadInput &&
        ownerType == other.ownerType &&
        ownerId == other.ownerId &&
        filename == other.filename &&
        mimeType == other.mimeType &&
        sizeBytes == other.sizeBytes;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, ownerType.hashCode);
    _$hash = $jc(_$hash, ownerId.hashCode);
    _$hash = $jc(_$hash, filename.hashCode);
    _$hash = $jc(_$hash, mimeType.hashCode);
    _$hash = $jc(_$hash, sizeBytes.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GIssueAttachmentUploadInput')
          ..add('ownerType', ownerType)
          ..add('ownerId', ownerId)
          ..add('filename', filename)
          ..add('mimeType', mimeType)
          ..add('sizeBytes', sizeBytes))
        .toString();
  }
}

class GIssueAttachmentUploadInputBuilder
    implements
        Builder<GIssueAttachmentUploadInput,
            GIssueAttachmentUploadInputBuilder> {
  _$GIssueAttachmentUploadInput? _$v;

  GAttachmentOwnerKind? _ownerType;
  GAttachmentOwnerKind? get ownerType => _$this._ownerType;
  set ownerType(GAttachmentOwnerKind? ownerType) =>
      _$this._ownerType = ownerType;

  String? _ownerId;
  String? get ownerId => _$this._ownerId;
  set ownerId(String? ownerId) => _$this._ownerId = ownerId;

  String? _filename;
  String? get filename => _$this._filename;
  set filename(String? filename) => _$this._filename = filename;

  String? _mimeType;
  String? get mimeType => _$this._mimeType;
  set mimeType(String? mimeType) => _$this._mimeType = mimeType;

  int? _sizeBytes;
  int? get sizeBytes => _$this._sizeBytes;
  set sizeBytes(int? sizeBytes) => _$this._sizeBytes = sizeBytes;

  GIssueAttachmentUploadInputBuilder();

  GIssueAttachmentUploadInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _ownerType = $v.ownerType;
      _ownerId = $v.ownerId;
      _filename = $v.filename;
      _mimeType = $v.mimeType;
      _sizeBytes = $v.sizeBytes;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GIssueAttachmentUploadInput other) {
    _$v = other as _$GIssueAttachmentUploadInput;
  }

  @override
  void update(void Function(GIssueAttachmentUploadInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GIssueAttachmentUploadInput build() => _build();

  _$GIssueAttachmentUploadInput _build() {
    final _$result = _$v ??
        _$GIssueAttachmentUploadInput._(
          ownerType: BuiltValueNullFieldError.checkNotNull(
              ownerType, r'GIssueAttachmentUploadInput', 'ownerType'),
          ownerId: BuiltValueNullFieldError.checkNotNull(
              ownerId, r'GIssueAttachmentUploadInput', 'ownerId'),
          filename: BuiltValueNullFieldError.checkNotNull(
              filename, r'GIssueAttachmentUploadInput', 'filename'),
          mimeType: BuiltValueNullFieldError.checkNotNull(
              mimeType, r'GIssueAttachmentUploadInput', 'mimeType'),
          sizeBytes: BuiltValueNullFieldError.checkNotNull(
              sizeBytes, r'GIssueAttachmentUploadInput', 'sizeBytes'),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GCreateWorkspaceInput extends GCreateWorkspaceInput {
  @override
  final String displayName;

  factory _$GCreateWorkspaceInput(
          [void Function(GCreateWorkspaceInputBuilder)? updates]) =>
      (GCreateWorkspaceInputBuilder()..update(updates))._build();

  _$GCreateWorkspaceInput._({required this.displayName}) : super._();
  @override
  GCreateWorkspaceInput rebuild(
          void Function(GCreateWorkspaceInputBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GCreateWorkspaceInputBuilder toBuilder() =>
      GCreateWorkspaceInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GCreateWorkspaceInput && displayName == other.displayName;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GCreateWorkspaceInput')
          ..add('displayName', displayName))
        .toString();
  }
}

class GCreateWorkspaceInputBuilder
    implements Builder<GCreateWorkspaceInput, GCreateWorkspaceInputBuilder> {
  _$GCreateWorkspaceInput? _$v;

  String? _displayName;
  String? get displayName => _$this._displayName;
  set displayName(String? displayName) => _$this._displayName = displayName;

  GCreateWorkspaceInputBuilder();

  GCreateWorkspaceInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _displayName = $v.displayName;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GCreateWorkspaceInput other) {
    _$v = other as _$GCreateWorkspaceInput;
  }

  @override
  void update(void Function(GCreateWorkspaceInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GCreateWorkspaceInput build() => _build();

  _$GCreateWorkspaceInput _build() {
    final _$result = _$v ??
        _$GCreateWorkspaceInput._(
          displayName: BuiltValueNullFieldError.checkNotNull(
              displayName, r'GCreateWorkspaceInput', 'displayName'),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GUpdateWorkspaceInput extends GUpdateWorkspaceInput {
  @override
  final String id;
  @override
  final String? displayName;
  @override
  final int? retentionWindowDays;

  factory _$GUpdateWorkspaceInput(
          [void Function(GUpdateWorkspaceInputBuilder)? updates]) =>
      (GUpdateWorkspaceInputBuilder()..update(updates))._build();

  _$GUpdateWorkspaceInput._(
      {required this.id, this.displayName, this.retentionWindowDays})
      : super._();
  @override
  GUpdateWorkspaceInput rebuild(
          void Function(GUpdateWorkspaceInputBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GUpdateWorkspaceInputBuilder toBuilder() =>
      GUpdateWorkspaceInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GUpdateWorkspaceInput &&
        id == other.id &&
        displayName == other.displayName &&
        retentionWindowDays == other.retentionWindowDays;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jc(_$hash, retentionWindowDays.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GUpdateWorkspaceInput')
          ..add('id', id)
          ..add('displayName', displayName)
          ..add('retentionWindowDays', retentionWindowDays))
        .toString();
  }
}

class GUpdateWorkspaceInputBuilder
    implements Builder<GUpdateWorkspaceInput, GUpdateWorkspaceInputBuilder> {
  _$GUpdateWorkspaceInput? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _displayName;
  String? get displayName => _$this._displayName;
  set displayName(String? displayName) => _$this._displayName = displayName;

  int? _retentionWindowDays;
  int? get retentionWindowDays => _$this._retentionWindowDays;
  set retentionWindowDays(int? retentionWindowDays) =>
      _$this._retentionWindowDays = retentionWindowDays;

  GUpdateWorkspaceInputBuilder();

  GUpdateWorkspaceInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _displayName = $v.displayName;
      _retentionWindowDays = $v.retentionWindowDays;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GUpdateWorkspaceInput other) {
    _$v = other as _$GUpdateWorkspaceInput;
  }

  @override
  void update(void Function(GUpdateWorkspaceInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GUpdateWorkspaceInput build() => _build();

  _$GUpdateWorkspaceInput _build() {
    final _$result = _$v ??
        _$GUpdateWorkspaceInput._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'GUpdateWorkspaceInput', 'id'),
          displayName: displayName,
          retentionWindowDays: retentionWindowDays,
        );
    replace(_$result);
    return _$result;
  }
}

class _$GWorkspaceMembershipInput extends GWorkspaceMembershipInput {
  @override
  final String workspaceId;
  @override
  final String principalId;

  factory _$GWorkspaceMembershipInput(
          [void Function(GWorkspaceMembershipInputBuilder)? updates]) =>
      (GWorkspaceMembershipInputBuilder()..update(updates))._build();

  _$GWorkspaceMembershipInput._(
      {required this.workspaceId, required this.principalId})
      : super._();
  @override
  GWorkspaceMembershipInput rebuild(
          void Function(GWorkspaceMembershipInputBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GWorkspaceMembershipInputBuilder toBuilder() =>
      GWorkspaceMembershipInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GWorkspaceMembershipInput &&
        workspaceId == other.workspaceId &&
        principalId == other.principalId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, workspaceId.hashCode);
    _$hash = $jc(_$hash, principalId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GWorkspaceMembershipInput')
          ..add('workspaceId', workspaceId)
          ..add('principalId', principalId))
        .toString();
  }
}

class GWorkspaceMembershipInputBuilder
    implements
        Builder<GWorkspaceMembershipInput, GWorkspaceMembershipInputBuilder> {
  _$GWorkspaceMembershipInput? _$v;

  String? _workspaceId;
  String? get workspaceId => _$this._workspaceId;
  set workspaceId(String? workspaceId) => _$this._workspaceId = workspaceId;

  String? _principalId;
  String? get principalId => _$this._principalId;
  set principalId(String? principalId) => _$this._principalId = principalId;

  GWorkspaceMembershipInputBuilder();

  GWorkspaceMembershipInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _workspaceId = $v.workspaceId;
      _principalId = $v.principalId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GWorkspaceMembershipInput other) {
    _$v = other as _$GWorkspaceMembershipInput;
  }

  @override
  void update(void Function(GWorkspaceMembershipInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GWorkspaceMembershipInput build() => _build();

  _$GWorkspaceMembershipInput _build() {
    final _$result = _$v ??
        _$GWorkspaceMembershipInput._(
          workspaceId: BuiltValueNullFieldError.checkNotNull(
              workspaceId, r'GWorkspaceMembershipInput', 'workspaceId'),
          principalId: BuiltValueNullFieldError.checkNotNull(
              principalId, r'GWorkspaceMembershipInput', 'principalId'),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GCreateTagInput extends GCreateTagInput {
  @override
  final String parentId;
  @override
  final String slug;
  @override
  final String displayName;
  @override
  final GJSON? defaults;

  factory _$GCreateTagInput([void Function(GCreateTagInputBuilder)? updates]) =>
      (GCreateTagInputBuilder()..update(updates))._build();

  _$GCreateTagInput._(
      {required this.parentId,
      required this.slug,
      required this.displayName,
      this.defaults})
      : super._();
  @override
  GCreateTagInput rebuild(void Function(GCreateTagInputBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GCreateTagInputBuilder toBuilder() => GCreateTagInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GCreateTagInput &&
        parentId == other.parentId &&
        slug == other.slug &&
        displayName == other.displayName &&
        defaults == other.defaults;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, parentId.hashCode);
    _$hash = $jc(_$hash, slug.hashCode);
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jc(_$hash, defaults.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GCreateTagInput')
          ..add('parentId', parentId)
          ..add('slug', slug)
          ..add('displayName', displayName)
          ..add('defaults', defaults))
        .toString();
  }
}

class GCreateTagInputBuilder
    implements Builder<GCreateTagInput, GCreateTagInputBuilder> {
  _$GCreateTagInput? _$v;

  String? _parentId;
  String? get parentId => _$this._parentId;
  set parentId(String? parentId) => _$this._parentId = parentId;

  String? _slug;
  String? get slug => _$this._slug;
  set slug(String? slug) => _$this._slug = slug;

  String? _displayName;
  String? get displayName => _$this._displayName;
  set displayName(String? displayName) => _$this._displayName = displayName;

  GJSONBuilder? _defaults;
  GJSONBuilder get defaults => _$this._defaults ??= GJSONBuilder();
  set defaults(GJSONBuilder? defaults) => _$this._defaults = defaults;

  GCreateTagInputBuilder();

  GCreateTagInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _parentId = $v.parentId;
      _slug = $v.slug;
      _displayName = $v.displayName;
      _defaults = $v.defaults?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GCreateTagInput other) {
    _$v = other as _$GCreateTagInput;
  }

  @override
  void update(void Function(GCreateTagInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GCreateTagInput build() => _build();

  _$GCreateTagInput _build() {
    _$GCreateTagInput _$result;
    try {
      _$result = _$v ??
          _$GCreateTagInput._(
            parentId: BuiltValueNullFieldError.checkNotNull(
                parentId, r'GCreateTagInput', 'parentId'),
            slug: BuiltValueNullFieldError.checkNotNull(
                slug, r'GCreateTagInput', 'slug'),
            displayName: BuiltValueNullFieldError.checkNotNull(
                displayName, r'GCreateTagInput', 'displayName'),
            defaults: _defaults?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'defaults';
        _defaults?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GCreateTagInput', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GGrantTagInput extends GGrantTagInput {
  @override
  final String tagId;
  @override
  final String principalId;
  @override
  final GPermissionBundle bundle;
  @override
  final BuiltList<String>? extras;
  @override
  final bool? cascade;

  factory _$GGrantTagInput([void Function(GGrantTagInputBuilder)? updates]) =>
      (GGrantTagInputBuilder()..update(updates))._build();

  _$GGrantTagInput._(
      {required this.tagId,
      required this.principalId,
      required this.bundle,
      this.extras,
      this.cascade})
      : super._();
  @override
  GGrantTagInput rebuild(void Function(GGrantTagInputBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GGrantTagInputBuilder toBuilder() => GGrantTagInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GGrantTagInput &&
        tagId == other.tagId &&
        principalId == other.principalId &&
        bundle == other.bundle &&
        extras == other.extras &&
        cascade == other.cascade;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, tagId.hashCode);
    _$hash = $jc(_$hash, principalId.hashCode);
    _$hash = $jc(_$hash, bundle.hashCode);
    _$hash = $jc(_$hash, extras.hashCode);
    _$hash = $jc(_$hash, cascade.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GGrantTagInput')
          ..add('tagId', tagId)
          ..add('principalId', principalId)
          ..add('bundle', bundle)
          ..add('extras', extras)
          ..add('cascade', cascade))
        .toString();
  }
}

class GGrantTagInputBuilder
    implements Builder<GGrantTagInput, GGrantTagInputBuilder> {
  _$GGrantTagInput? _$v;

  String? _tagId;
  String? get tagId => _$this._tagId;
  set tagId(String? tagId) => _$this._tagId = tagId;

  String? _principalId;
  String? get principalId => _$this._principalId;
  set principalId(String? principalId) => _$this._principalId = principalId;

  GPermissionBundle? _bundle;
  GPermissionBundle? get bundle => _$this._bundle;
  set bundle(GPermissionBundle? bundle) => _$this._bundle = bundle;

  ListBuilder<String>? _extras;
  ListBuilder<String> get extras => _$this._extras ??= ListBuilder<String>();
  set extras(ListBuilder<String>? extras) => _$this._extras = extras;

  bool? _cascade;
  bool? get cascade => _$this._cascade;
  set cascade(bool? cascade) => _$this._cascade = cascade;

  GGrantTagInputBuilder();

  GGrantTagInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _tagId = $v.tagId;
      _principalId = $v.principalId;
      _bundle = $v.bundle;
      _extras = $v.extras?.toBuilder();
      _cascade = $v.cascade;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GGrantTagInput other) {
    _$v = other as _$GGrantTagInput;
  }

  @override
  void update(void Function(GGrantTagInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GGrantTagInput build() => _build();

  _$GGrantTagInput _build() {
    _$GGrantTagInput _$result;
    try {
      _$result = _$v ??
          _$GGrantTagInput._(
            tagId: BuiltValueNullFieldError.checkNotNull(
                tagId, r'GGrantTagInput', 'tagId'),
            principalId: BuiltValueNullFieldError.checkNotNull(
                principalId, r'GGrantTagInput', 'principalId'),
            bundle: BuiltValueNullFieldError.checkNotNull(
                bundle, r'GGrantTagInput', 'bundle'),
            extras: _extras?.build(),
            cascade: cascade,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'extras';
        _extras?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GGrantTagInput', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GSubscribeTagInput extends GSubscribeTagInput {
  @override
  final String tagId;
  @override
  final bool? cascade;
  @override
  final GSubscriptionUrgency? urgency;

  factory _$GSubscribeTagInput(
          [void Function(GSubscribeTagInputBuilder)? updates]) =>
      (GSubscribeTagInputBuilder()..update(updates))._build();

  _$GSubscribeTagInput._({required this.tagId, this.cascade, this.urgency})
      : super._();
  @override
  GSubscribeTagInput rebuild(
          void Function(GSubscribeTagInputBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GSubscribeTagInputBuilder toBuilder() =>
      GSubscribeTagInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GSubscribeTagInput &&
        tagId == other.tagId &&
        cascade == other.cascade &&
        urgency == other.urgency;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, tagId.hashCode);
    _$hash = $jc(_$hash, cascade.hashCode);
    _$hash = $jc(_$hash, urgency.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GSubscribeTagInput')
          ..add('tagId', tagId)
          ..add('cascade', cascade)
          ..add('urgency', urgency))
        .toString();
  }
}

class GSubscribeTagInputBuilder
    implements Builder<GSubscribeTagInput, GSubscribeTagInputBuilder> {
  _$GSubscribeTagInput? _$v;

  String? _tagId;
  String? get tagId => _$this._tagId;
  set tagId(String? tagId) => _$this._tagId = tagId;

  bool? _cascade;
  bool? get cascade => _$this._cascade;
  set cascade(bool? cascade) => _$this._cascade = cascade;

  GSubscriptionUrgency? _urgency;
  GSubscriptionUrgency? get urgency => _$this._urgency;
  set urgency(GSubscriptionUrgency? urgency) => _$this._urgency = urgency;

  GSubscribeTagInputBuilder();

  GSubscribeTagInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _tagId = $v.tagId;
      _cascade = $v.cascade;
      _urgency = $v.urgency;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GSubscribeTagInput other) {
    _$v = other as _$GSubscribeTagInput;
  }

  @override
  void update(void Function(GSubscribeTagInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GSubscribeTagInput build() => _build();

  _$GSubscribeTagInput _build() {
    final _$result = _$v ??
        _$GSubscribeTagInput._(
          tagId: BuiltValueNullFieldError.checkNotNull(
              tagId, r'GSubscribeTagInput', 'tagId'),
          cascade: cascade,
          urgency: urgency,
        );
    replace(_$result);
    return _$result;
  }
}

class _$GPostTagInput extends GPostTagInput {
  @override
  final String tagId;
  @override
  final bool? viewRole;
  @override
  final bool? interactRole;
  @override
  final bool? moderateRole;

  factory _$GPostTagInput([void Function(GPostTagInputBuilder)? updates]) =>
      (GPostTagInputBuilder()..update(updates))._build();

  _$GPostTagInput._(
      {required this.tagId,
      this.viewRole,
      this.interactRole,
      this.moderateRole})
      : super._();
  @override
  GPostTagInput rebuild(void Function(GPostTagInputBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GPostTagInputBuilder toBuilder() => GPostTagInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GPostTagInput &&
        tagId == other.tagId &&
        viewRole == other.viewRole &&
        interactRole == other.interactRole &&
        moderateRole == other.moderateRole;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, tagId.hashCode);
    _$hash = $jc(_$hash, viewRole.hashCode);
    _$hash = $jc(_$hash, interactRole.hashCode);
    _$hash = $jc(_$hash, moderateRole.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GPostTagInput')
          ..add('tagId', tagId)
          ..add('viewRole', viewRole)
          ..add('interactRole', interactRole)
          ..add('moderateRole', moderateRole))
        .toString();
  }
}

class GPostTagInputBuilder
    implements Builder<GPostTagInput, GPostTagInputBuilder> {
  _$GPostTagInput? _$v;

  String? _tagId;
  String? get tagId => _$this._tagId;
  set tagId(String? tagId) => _$this._tagId = tagId;

  bool? _viewRole;
  bool? get viewRole => _$this._viewRole;
  set viewRole(bool? viewRole) => _$this._viewRole = viewRole;

  bool? _interactRole;
  bool? get interactRole => _$this._interactRole;
  set interactRole(bool? interactRole) => _$this._interactRole = interactRole;

  bool? _moderateRole;
  bool? get moderateRole => _$this._moderateRole;
  set moderateRole(bool? moderateRole) => _$this._moderateRole = moderateRole;

  GPostTagInputBuilder();

  GPostTagInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _tagId = $v.tagId;
      _viewRole = $v.viewRole;
      _interactRole = $v.interactRole;
      _moderateRole = $v.moderateRole;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GPostTagInput other) {
    _$v = other as _$GPostTagInput;
  }

  @override
  void update(void Function(GPostTagInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GPostTagInput build() => _build();

  _$GPostTagInput _build() {
    final _$result = _$v ??
        _$GPostTagInput._(
          tagId: BuiltValueNullFieldError.checkNotNull(
              tagId, r'GPostTagInput', 'tagId'),
          viewRole: viewRole,
          interactRole: interactRole,
          moderateRole: moderateRole,
        );
    replace(_$result);
    return _$result;
  }
}

class _$GCreatePostInput extends GCreatePostInput {
  @override
  final String title;
  @override
  final String body;
  @override
  final BuiltList<GPostTagInput> tags;

  factory _$GCreatePostInput(
          [void Function(GCreatePostInputBuilder)? updates]) =>
      (GCreatePostInputBuilder()..update(updates))._build();

  _$GCreatePostInput._(
      {required this.title, required this.body, required this.tags})
      : super._();
  @override
  GCreatePostInput rebuild(void Function(GCreatePostInputBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GCreatePostInputBuilder toBuilder() =>
      GCreatePostInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GCreatePostInput &&
        title == other.title &&
        body == other.body &&
        tags == other.tags;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, body.hashCode);
    _$hash = $jc(_$hash, tags.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GCreatePostInput')
          ..add('title', title)
          ..add('body', body)
          ..add('tags', tags))
        .toString();
  }
}

class GCreatePostInputBuilder
    implements Builder<GCreatePostInput, GCreatePostInputBuilder> {
  _$GCreatePostInput? _$v;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _body;
  String? get body => _$this._body;
  set body(String? body) => _$this._body = body;

  ListBuilder<GPostTagInput>? _tags;
  ListBuilder<GPostTagInput> get tags =>
      _$this._tags ??= ListBuilder<GPostTagInput>();
  set tags(ListBuilder<GPostTagInput>? tags) => _$this._tags = tags;

  GCreatePostInputBuilder();

  GCreatePostInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _title = $v.title;
      _body = $v.body;
      _tags = $v.tags.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GCreatePostInput other) {
    _$v = other as _$GCreatePostInput;
  }

  @override
  void update(void Function(GCreatePostInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GCreatePostInput build() => _build();

  _$GCreatePostInput _build() {
    _$GCreatePostInput _$result;
    try {
      _$result = _$v ??
          _$GCreatePostInput._(
            title: BuiltValueNullFieldError.checkNotNull(
                title, r'GCreatePostInput', 'title'),
            body: BuiltValueNullFieldError.checkNotNull(
                body, r'GCreatePostInput', 'body'),
            tags: tags.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'tags';
        tags.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GCreatePostInput', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GEditPostInput extends GEditPostInput {
  @override
  final String postId;
  @override
  final String title;
  @override
  final String body;

  factory _$GEditPostInput([void Function(GEditPostInputBuilder)? updates]) =>
      (GEditPostInputBuilder()..update(updates))._build();

  _$GEditPostInput._(
      {required this.postId, required this.title, required this.body})
      : super._();
  @override
  GEditPostInput rebuild(void Function(GEditPostInputBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GEditPostInputBuilder toBuilder() => GEditPostInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GEditPostInput &&
        postId == other.postId &&
        title == other.title &&
        body == other.body;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, postId.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, body.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GEditPostInput')
          ..add('postId', postId)
          ..add('title', title)
          ..add('body', body))
        .toString();
  }
}

class GEditPostInputBuilder
    implements Builder<GEditPostInput, GEditPostInputBuilder> {
  _$GEditPostInput? _$v;

  String? _postId;
  String? get postId => _$this._postId;
  set postId(String? postId) => _$this._postId = postId;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _body;
  String? get body => _$this._body;
  set body(String? body) => _$this._body = body;

  GEditPostInputBuilder();

  GEditPostInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _postId = $v.postId;
      _title = $v.title;
      _body = $v.body;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GEditPostInput other) {
    _$v = other as _$GEditPostInput;
  }

  @override
  void update(void Function(GEditPostInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GEditPostInput build() => _build();

  _$GEditPostInput _build() {
    final _$result = _$v ??
        _$GEditPostInput._(
          postId: BuiltValueNullFieldError.checkNotNull(
              postId, r'GEditPostInput', 'postId'),
          title: BuiltValueNullFieldError.checkNotNull(
              title, r'GEditPostInput', 'title'),
          body: BuiltValueNullFieldError.checkNotNull(
              body, r'GEditPostInput', 'body'),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GCreateCommentInput extends GCreateCommentInput {
  @override
  final String postId;
  @override
  final String? parentId;
  @override
  final String body;

  factory _$GCreateCommentInput(
          [void Function(GCreateCommentInputBuilder)? updates]) =>
      (GCreateCommentInputBuilder()..update(updates))._build();

  _$GCreateCommentInput._(
      {required this.postId, this.parentId, required this.body})
      : super._();
  @override
  GCreateCommentInput rebuild(
          void Function(GCreateCommentInputBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GCreateCommentInputBuilder toBuilder() =>
      GCreateCommentInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GCreateCommentInput &&
        postId == other.postId &&
        parentId == other.parentId &&
        body == other.body;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, postId.hashCode);
    _$hash = $jc(_$hash, parentId.hashCode);
    _$hash = $jc(_$hash, body.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GCreateCommentInput')
          ..add('postId', postId)
          ..add('parentId', parentId)
          ..add('body', body))
        .toString();
  }
}

class GCreateCommentInputBuilder
    implements Builder<GCreateCommentInput, GCreateCommentInputBuilder> {
  _$GCreateCommentInput? _$v;

  String? _postId;
  String? get postId => _$this._postId;
  set postId(String? postId) => _$this._postId = postId;

  String? _parentId;
  String? get parentId => _$this._parentId;
  set parentId(String? parentId) => _$this._parentId = parentId;

  String? _body;
  String? get body => _$this._body;
  set body(String? body) => _$this._body = body;

  GCreateCommentInputBuilder();

  GCreateCommentInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _postId = $v.postId;
      _parentId = $v.parentId;
      _body = $v.body;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GCreateCommentInput other) {
    _$v = other as _$GCreateCommentInput;
  }

  @override
  void update(void Function(GCreateCommentInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GCreateCommentInput build() => _build();

  _$GCreateCommentInput _build() {
    final _$result = _$v ??
        _$GCreateCommentInput._(
          postId: BuiltValueNullFieldError.checkNotNull(
              postId, r'GCreateCommentInput', 'postId'),
          parentId: parentId,
          body: BuiltValueNullFieldError.checkNotNull(
              body, r'GCreateCommentInput', 'body'),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GCreateChatRoomInput extends GCreateChatRoomInput {
  @override
  final BuiltList<String>? tagIds;
  @override
  final BuiltList<String>? participantIds;

  factory _$GCreateChatRoomInput(
          [void Function(GCreateChatRoomInputBuilder)? updates]) =>
      (GCreateChatRoomInputBuilder()..update(updates))._build();

  _$GCreateChatRoomInput._({this.tagIds, this.participantIds}) : super._();
  @override
  GCreateChatRoomInput rebuild(
          void Function(GCreateChatRoomInputBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GCreateChatRoomInputBuilder toBuilder() =>
      GCreateChatRoomInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GCreateChatRoomInput &&
        tagIds == other.tagIds &&
        participantIds == other.participantIds;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, tagIds.hashCode);
    _$hash = $jc(_$hash, participantIds.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GCreateChatRoomInput')
          ..add('tagIds', tagIds)
          ..add('participantIds', participantIds))
        .toString();
  }
}

class GCreateChatRoomInputBuilder
    implements Builder<GCreateChatRoomInput, GCreateChatRoomInputBuilder> {
  _$GCreateChatRoomInput? _$v;

  ListBuilder<String>? _tagIds;
  ListBuilder<String> get tagIds => _$this._tagIds ??= ListBuilder<String>();
  set tagIds(ListBuilder<String>? tagIds) => _$this._tagIds = tagIds;

  ListBuilder<String>? _participantIds;
  ListBuilder<String> get participantIds =>
      _$this._participantIds ??= ListBuilder<String>();
  set participantIds(ListBuilder<String>? participantIds) =>
      _$this._participantIds = participantIds;

  GCreateChatRoomInputBuilder();

  GCreateChatRoomInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _tagIds = $v.tagIds?.toBuilder();
      _participantIds = $v.participantIds?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GCreateChatRoomInput other) {
    _$v = other as _$GCreateChatRoomInput;
  }

  @override
  void update(void Function(GCreateChatRoomInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GCreateChatRoomInput build() => _build();

  _$GCreateChatRoomInput _build() {
    _$GCreateChatRoomInput _$result;
    try {
      _$result = _$v ??
          _$GCreateChatRoomInput._(
            tagIds: _tagIds?.build(),
            participantIds: _participantIds?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'tagIds';
        _tagIds?.build();
        _$failedField = 'participantIds';
        _participantIds?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GCreateChatRoomInput', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GCreateDMInput extends GCreateDMInput {
  @override
  final BuiltList<String> participantIds;

  factory _$GCreateDMInput([void Function(GCreateDMInputBuilder)? updates]) =>
      (GCreateDMInputBuilder()..update(updates))._build();

  _$GCreateDMInput._({required this.participantIds}) : super._();
  @override
  GCreateDMInput rebuild(void Function(GCreateDMInputBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GCreateDMInputBuilder toBuilder() => GCreateDMInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GCreateDMInput && participantIds == other.participantIds;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, participantIds.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GCreateDMInput')
          ..add('participantIds', participantIds))
        .toString();
  }
}

class GCreateDMInputBuilder
    implements Builder<GCreateDMInput, GCreateDMInputBuilder> {
  _$GCreateDMInput? _$v;

  ListBuilder<String>? _participantIds;
  ListBuilder<String> get participantIds =>
      _$this._participantIds ??= ListBuilder<String>();
  set participantIds(ListBuilder<String>? participantIds) =>
      _$this._participantIds = participantIds;

  GCreateDMInputBuilder();

  GCreateDMInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _participantIds = $v.participantIds.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GCreateDMInput other) {
    _$v = other as _$GCreateDMInput;
  }

  @override
  void update(void Function(GCreateDMInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GCreateDMInput build() => _build();

  _$GCreateDMInput _build() {
    _$GCreateDMInput _$result;
    try {
      _$result = _$v ??
          _$GCreateDMInput._(
            participantIds: participantIds.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'participantIds';
        participantIds.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GCreateDMInput', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GSendMessageInput extends GSendMessageInput {
  @override
  final String roomId;
  @override
  final String body;
  @override
  final String? replyTo;

  factory _$GSendMessageInput(
          [void Function(GSendMessageInputBuilder)? updates]) =>
      (GSendMessageInputBuilder()..update(updates))._build();

  _$GSendMessageInput._(
      {required this.roomId, required this.body, this.replyTo})
      : super._();
  @override
  GSendMessageInput rebuild(void Function(GSendMessageInputBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GSendMessageInputBuilder toBuilder() =>
      GSendMessageInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GSendMessageInput &&
        roomId == other.roomId &&
        body == other.body &&
        replyTo == other.replyTo;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, roomId.hashCode);
    _$hash = $jc(_$hash, body.hashCode);
    _$hash = $jc(_$hash, replyTo.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GSendMessageInput')
          ..add('roomId', roomId)
          ..add('body', body)
          ..add('replyTo', replyTo))
        .toString();
  }
}

class GSendMessageInputBuilder
    implements Builder<GSendMessageInput, GSendMessageInputBuilder> {
  _$GSendMessageInput? _$v;

  String? _roomId;
  String? get roomId => _$this._roomId;
  set roomId(String? roomId) => _$this._roomId = roomId;

  String? _body;
  String? get body => _$this._body;
  set body(String? body) => _$this._body = body;

  String? _replyTo;
  String? get replyTo => _$this._replyTo;
  set replyTo(String? replyTo) => _$this._replyTo = replyTo;

  GSendMessageInputBuilder();

  GSendMessageInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _roomId = $v.roomId;
      _body = $v.body;
      _replyTo = $v.replyTo;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GSendMessageInput other) {
    _$v = other as _$GSendMessageInput;
  }

  @override
  void update(void Function(GSendMessageInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GSendMessageInput build() => _build();

  _$GSendMessageInput _build() {
    final _$result = _$v ??
        _$GSendMessageInput._(
          roomId: BuiltValueNullFieldError.checkNotNull(
              roomId, r'GSendMessageInput', 'roomId'),
          body: BuiltValueNullFieldError.checkNotNull(
              body, r'GSendMessageInput', 'body'),
          replyTo: replyTo,
        );
    replace(_$result);
    return _$result;
  }
}

class _$GTaskTagInput extends GTaskTagInput {
  @override
  final String tagId;
  @override
  final bool? viewRole;
  @override
  final bool? interactRole;
  @override
  final bool? moderateRole;

  factory _$GTaskTagInput([void Function(GTaskTagInputBuilder)? updates]) =>
      (GTaskTagInputBuilder()..update(updates))._build();

  _$GTaskTagInput._(
      {required this.tagId,
      this.viewRole,
      this.interactRole,
      this.moderateRole})
      : super._();
  @override
  GTaskTagInput rebuild(void Function(GTaskTagInputBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GTaskTagInputBuilder toBuilder() => GTaskTagInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GTaskTagInput &&
        tagId == other.tagId &&
        viewRole == other.viewRole &&
        interactRole == other.interactRole &&
        moderateRole == other.moderateRole;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, tagId.hashCode);
    _$hash = $jc(_$hash, viewRole.hashCode);
    _$hash = $jc(_$hash, interactRole.hashCode);
    _$hash = $jc(_$hash, moderateRole.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GTaskTagInput')
          ..add('tagId', tagId)
          ..add('viewRole', viewRole)
          ..add('interactRole', interactRole)
          ..add('moderateRole', moderateRole))
        .toString();
  }
}

class GTaskTagInputBuilder
    implements Builder<GTaskTagInput, GTaskTagInputBuilder> {
  _$GTaskTagInput? _$v;

  String? _tagId;
  String? get tagId => _$this._tagId;
  set tagId(String? tagId) => _$this._tagId = tagId;

  bool? _viewRole;
  bool? get viewRole => _$this._viewRole;
  set viewRole(bool? viewRole) => _$this._viewRole = viewRole;

  bool? _interactRole;
  bool? get interactRole => _$this._interactRole;
  set interactRole(bool? interactRole) => _$this._interactRole = interactRole;

  bool? _moderateRole;
  bool? get moderateRole => _$this._moderateRole;
  set moderateRole(bool? moderateRole) => _$this._moderateRole = moderateRole;

  GTaskTagInputBuilder();

  GTaskTagInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _tagId = $v.tagId;
      _viewRole = $v.viewRole;
      _interactRole = $v.interactRole;
      _moderateRole = $v.moderateRole;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GTaskTagInput other) {
    _$v = other as _$GTaskTagInput;
  }

  @override
  void update(void Function(GTaskTagInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GTaskTagInput build() => _build();

  _$GTaskTagInput _build() {
    final _$result = _$v ??
        _$GTaskTagInput._(
          tagId: BuiltValueNullFieldError.checkNotNull(
              tagId, r'GTaskTagInput', 'tagId'),
          viewRole: viewRole,
          interactRole: interactRole,
          moderateRole: moderateRole,
        );
    replace(_$result);
    return _$result;
  }
}

class _$GCreateTaskInput extends GCreateTaskInput {
  @override
  final String title;
  @override
  final String? description;
  @override
  final GTime? dueAt;
  @override
  final BuiltList<GTaskTagInput>? tags;
  @override
  final BuiltList<String>? assignees;

  factory _$GCreateTaskInput(
          [void Function(GCreateTaskInputBuilder)? updates]) =>
      (GCreateTaskInputBuilder()..update(updates))._build();

  _$GCreateTaskInput._(
      {required this.title,
      this.description,
      this.dueAt,
      this.tags,
      this.assignees})
      : super._();
  @override
  GCreateTaskInput rebuild(void Function(GCreateTaskInputBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GCreateTaskInputBuilder toBuilder() =>
      GCreateTaskInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GCreateTaskInput &&
        title == other.title &&
        description == other.description &&
        dueAt == other.dueAt &&
        tags == other.tags &&
        assignees == other.assignees;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, dueAt.hashCode);
    _$hash = $jc(_$hash, tags.hashCode);
    _$hash = $jc(_$hash, assignees.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GCreateTaskInput')
          ..add('title', title)
          ..add('description', description)
          ..add('dueAt', dueAt)
          ..add('tags', tags)
          ..add('assignees', assignees))
        .toString();
  }
}

class GCreateTaskInputBuilder
    implements Builder<GCreateTaskInput, GCreateTaskInputBuilder> {
  _$GCreateTaskInput? _$v;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  GTimeBuilder? _dueAt;
  GTimeBuilder get dueAt => _$this._dueAt ??= GTimeBuilder();
  set dueAt(GTimeBuilder? dueAt) => _$this._dueAt = dueAt;

  ListBuilder<GTaskTagInput>? _tags;
  ListBuilder<GTaskTagInput> get tags =>
      _$this._tags ??= ListBuilder<GTaskTagInput>();
  set tags(ListBuilder<GTaskTagInput>? tags) => _$this._tags = tags;

  ListBuilder<String>? _assignees;
  ListBuilder<String> get assignees =>
      _$this._assignees ??= ListBuilder<String>();
  set assignees(ListBuilder<String>? assignees) =>
      _$this._assignees = assignees;

  GCreateTaskInputBuilder();

  GCreateTaskInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _title = $v.title;
      _description = $v.description;
      _dueAt = $v.dueAt?.toBuilder();
      _tags = $v.tags?.toBuilder();
      _assignees = $v.assignees?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GCreateTaskInput other) {
    _$v = other as _$GCreateTaskInput;
  }

  @override
  void update(void Function(GCreateTaskInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GCreateTaskInput build() => _build();

  _$GCreateTaskInput _build() {
    _$GCreateTaskInput _$result;
    try {
      _$result = _$v ??
          _$GCreateTaskInput._(
            title: BuiltValueNullFieldError.checkNotNull(
                title, r'GCreateTaskInput', 'title'),
            description: description,
            dueAt: _dueAt?.build(),
            tags: _tags?.build(),
            assignees: _assignees?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'dueAt';
        _dueAt?.build();
        _$failedField = 'tags';
        _tags?.build();
        _$failedField = 'assignees';
        _assignees?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GCreateTaskInput', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GEditTaskInput extends GEditTaskInput {
  @override
  final String taskId;
  @override
  final String? title;
  @override
  final String? description;
  @override
  final GTime? dueAt;
  @override
  final bool? clearDueAt;

  factory _$GEditTaskInput([void Function(GEditTaskInputBuilder)? updates]) =>
      (GEditTaskInputBuilder()..update(updates))._build();

  _$GEditTaskInput._(
      {required this.taskId,
      this.title,
      this.description,
      this.dueAt,
      this.clearDueAt})
      : super._();
  @override
  GEditTaskInput rebuild(void Function(GEditTaskInputBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GEditTaskInputBuilder toBuilder() => GEditTaskInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GEditTaskInput &&
        taskId == other.taskId &&
        title == other.title &&
        description == other.description &&
        dueAt == other.dueAt &&
        clearDueAt == other.clearDueAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, taskId.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, dueAt.hashCode);
    _$hash = $jc(_$hash, clearDueAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GEditTaskInput')
          ..add('taskId', taskId)
          ..add('title', title)
          ..add('description', description)
          ..add('dueAt', dueAt)
          ..add('clearDueAt', clearDueAt))
        .toString();
  }
}

class GEditTaskInputBuilder
    implements Builder<GEditTaskInput, GEditTaskInputBuilder> {
  _$GEditTaskInput? _$v;

  String? _taskId;
  String? get taskId => _$this._taskId;
  set taskId(String? taskId) => _$this._taskId = taskId;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  GTimeBuilder? _dueAt;
  GTimeBuilder get dueAt => _$this._dueAt ??= GTimeBuilder();
  set dueAt(GTimeBuilder? dueAt) => _$this._dueAt = dueAt;

  bool? _clearDueAt;
  bool? get clearDueAt => _$this._clearDueAt;
  set clearDueAt(bool? clearDueAt) => _$this._clearDueAt = clearDueAt;

  GEditTaskInputBuilder();

  GEditTaskInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _taskId = $v.taskId;
      _title = $v.title;
      _description = $v.description;
      _dueAt = $v.dueAt?.toBuilder();
      _clearDueAt = $v.clearDueAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GEditTaskInput other) {
    _$v = other as _$GEditTaskInput;
  }

  @override
  void update(void Function(GEditTaskInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GEditTaskInput build() => _build();

  _$GEditTaskInput _build() {
    _$GEditTaskInput _$result;
    try {
      _$result = _$v ??
          _$GEditTaskInput._(
            taskId: BuiltValueNullFieldError.checkNotNull(
                taskId, r'GEditTaskInput', 'taskId'),
            title: title,
            description: description,
            dueAt: _dueAt?.build(),
            clearDueAt: clearDueAt,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'dueAt';
        _dueAt?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GEditTaskInput', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
