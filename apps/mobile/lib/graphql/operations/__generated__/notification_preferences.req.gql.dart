// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:ferry_exec/ferry_exec.dart' as _i1;
import 'package:gql/ast.dart' as _i7;
import 'package:gql_exec/gql_exec.dart' as _i4;
import 'package:pulse/graphql/__generated__/serializers.gql.dart' as _i6;
import 'package:pulse/graphql/operations/__generated__/notification_preferences.ast.gql.dart'
    as _i5;
import 'package:pulse/graphql/operations/__generated__/notification_preferences.data.gql.dart'
    as _i2;
import 'package:pulse/graphql/operations/__generated__/notification_preferences.var.gql.dart'
    as _i3;

part 'notification_preferences.req.gql.g.dart';

abstract class GMyNotificationPreferencesReq
    implements
        Built<GMyNotificationPreferencesReq,
            GMyNotificationPreferencesReqBuilder>,
        _i1.OperationRequest<_i2.GMyNotificationPreferencesData,
            _i3.GMyNotificationPreferencesVars> {
  GMyNotificationPreferencesReq._();

  factory GMyNotificationPreferencesReq(
          [void Function(GMyNotificationPreferencesReqBuilder b) updates]) =
      _$GMyNotificationPreferencesReq;

  static void _initializeBuilder(GMyNotificationPreferencesReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'MyNotificationPreferences',
    )
    ..executeOnListen = true;

  @override
  _i3.GMyNotificationPreferencesVars get vars;
  @override
  _i4.Operation get operation;
  @override
  _i4.Request get execRequest => _i4.Request(
        operation: operation,
        variables: vars.toJson(),
        context: context ?? const _i4.Context(),
      );

  @override
  String? get requestId;
  @override
  @BuiltValueField(serialize: false)
  _i2.GMyNotificationPreferencesData? Function(
    _i2.GMyNotificationPreferencesData?,
    _i2.GMyNotificationPreferencesData?,
  )? get updateResult;
  @override
  _i2.GMyNotificationPreferencesData? get optimisticResponse;
  @override
  String? get updateCacheHandlerKey;
  @override
  Map<String, dynamic>? get updateCacheHandlerContext;
  @override
  _i1.FetchPolicy? get fetchPolicy;
  @override
  bool get executeOnListen;
  @override
  @BuiltValueField(serialize: false)
  _i4.Context? get context;
  @override
  _i2.GMyNotificationPreferencesData? parseData(Map<String, dynamic> json) =>
      _i2.GMyNotificationPreferencesData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GMyNotificationPreferencesData data) =>
      data.toJson();

  @override
  _i1.OperationRequest<_i2.GMyNotificationPreferencesData,
      _i3.GMyNotificationPreferencesVars> transformOperation(
          _i4.Operation Function(_i4.Operation) transform) =>
      this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GMyNotificationPreferencesReq> get serializer =>
      _$gMyNotificationPreferencesReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GMyNotificationPreferencesReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyNotificationPreferencesReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GMyNotificationPreferencesReq.serializer,
        json,
      );
}

abstract class GMyTagNotificationOverridesReq
    implements
        Built<GMyTagNotificationOverridesReq,
            GMyTagNotificationOverridesReqBuilder>,
        _i1.OperationRequest<_i2.GMyTagNotificationOverridesData,
            _i3.GMyTagNotificationOverridesVars> {
  GMyTagNotificationOverridesReq._();

  factory GMyTagNotificationOverridesReq(
          [void Function(GMyTagNotificationOverridesReqBuilder b) updates]) =
      _$GMyTagNotificationOverridesReq;

  static void _initializeBuilder(GMyTagNotificationOverridesReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'MyTagNotificationOverrides',
    )
    ..executeOnListen = true;

  @override
  _i3.GMyTagNotificationOverridesVars get vars;
  @override
  _i4.Operation get operation;
  @override
  _i4.Request get execRequest => _i4.Request(
        operation: operation,
        variables: vars.toJson(),
        context: context ?? const _i4.Context(),
      );

  @override
  String? get requestId;
  @override
  @BuiltValueField(serialize: false)
  _i2.GMyTagNotificationOverridesData? Function(
    _i2.GMyTagNotificationOverridesData?,
    _i2.GMyTagNotificationOverridesData?,
  )? get updateResult;
  @override
  _i2.GMyTagNotificationOverridesData? get optimisticResponse;
  @override
  String? get updateCacheHandlerKey;
  @override
  Map<String, dynamic>? get updateCacheHandlerContext;
  @override
  _i1.FetchPolicy? get fetchPolicy;
  @override
  bool get executeOnListen;
  @override
  @BuiltValueField(serialize: false)
  _i4.Context? get context;
  @override
  _i2.GMyTagNotificationOverridesData? parseData(Map<String, dynamic> json) =>
      _i2.GMyTagNotificationOverridesData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GMyTagNotificationOverridesData data) =>
      data.toJson();

  @override
  _i1.OperationRequest<_i2.GMyTagNotificationOverridesData,
      _i3.GMyTagNotificationOverridesVars> transformOperation(
          _i4.Operation Function(_i4.Operation) transform) =>
      this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GMyTagNotificationOverridesReq> get serializer =>
      _$gMyTagNotificationOverridesReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GMyTagNotificationOverridesReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyTagNotificationOverridesReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GMyTagNotificationOverridesReq.serializer,
        json,
      );
}

abstract class GMyTagNotificationOverrideReq
    implements
        Built<GMyTagNotificationOverrideReq,
            GMyTagNotificationOverrideReqBuilder>,
        _i1.OperationRequest<_i2.GMyTagNotificationOverrideData,
            _i3.GMyTagNotificationOverrideVars> {
  GMyTagNotificationOverrideReq._();

  factory GMyTagNotificationOverrideReq(
          [void Function(GMyTagNotificationOverrideReqBuilder b) updates]) =
      _$GMyTagNotificationOverrideReq;

  static void _initializeBuilder(GMyTagNotificationOverrideReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'MyTagNotificationOverride',
    )
    ..executeOnListen = true;

  @override
  _i3.GMyTagNotificationOverrideVars get vars;
  @override
  _i4.Operation get operation;
  @override
  _i4.Request get execRequest => _i4.Request(
        operation: operation,
        variables: vars.toJson(),
        context: context ?? const _i4.Context(),
      );

  @override
  String? get requestId;
  @override
  @BuiltValueField(serialize: false)
  _i2.GMyTagNotificationOverrideData? Function(
    _i2.GMyTagNotificationOverrideData?,
    _i2.GMyTagNotificationOverrideData?,
  )? get updateResult;
  @override
  _i2.GMyTagNotificationOverrideData? get optimisticResponse;
  @override
  String? get updateCacheHandlerKey;
  @override
  Map<String, dynamic>? get updateCacheHandlerContext;
  @override
  _i1.FetchPolicy? get fetchPolicy;
  @override
  bool get executeOnListen;
  @override
  @BuiltValueField(serialize: false)
  _i4.Context? get context;
  @override
  _i2.GMyTagNotificationOverrideData? parseData(Map<String, dynamic> json) =>
      _i2.GMyTagNotificationOverrideData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GMyTagNotificationOverrideData data) =>
      data.toJson();

  @override
  _i1.OperationRequest<_i2.GMyTagNotificationOverrideData,
      _i3.GMyTagNotificationOverrideVars> transformOperation(
          _i4.Operation Function(_i4.Operation) transform) =>
      this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GMyTagNotificationOverrideReq> get serializer =>
      _$gMyTagNotificationOverrideReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GMyTagNotificationOverrideReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyTagNotificationOverrideReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GMyTagNotificationOverrideReq.serializer,
        json,
      );
}

abstract class GSetNotificationPreferencesReq
    implements
        Built<GSetNotificationPreferencesReq,
            GSetNotificationPreferencesReqBuilder>,
        _i1.OperationRequest<_i2.GSetNotificationPreferencesData,
            _i3.GSetNotificationPreferencesVars> {
  GSetNotificationPreferencesReq._();

  factory GSetNotificationPreferencesReq(
          [void Function(GSetNotificationPreferencesReqBuilder b) updates]) =
      _$GSetNotificationPreferencesReq;

  static void _initializeBuilder(GSetNotificationPreferencesReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'SetNotificationPreferences',
    )
    ..executeOnListen = true;

  @override
  _i3.GSetNotificationPreferencesVars get vars;
  @override
  _i4.Operation get operation;
  @override
  _i4.Request get execRequest => _i4.Request(
        operation: operation,
        variables: vars.toJson(),
        context: context ?? const _i4.Context(),
      );

  @override
  String? get requestId;
  @override
  @BuiltValueField(serialize: false)
  _i2.GSetNotificationPreferencesData? Function(
    _i2.GSetNotificationPreferencesData?,
    _i2.GSetNotificationPreferencesData?,
  )? get updateResult;
  @override
  _i2.GSetNotificationPreferencesData? get optimisticResponse;
  @override
  String? get updateCacheHandlerKey;
  @override
  Map<String, dynamic>? get updateCacheHandlerContext;
  @override
  _i1.FetchPolicy? get fetchPolicy;
  @override
  bool get executeOnListen;
  @override
  @BuiltValueField(serialize: false)
  _i4.Context? get context;
  @override
  _i2.GSetNotificationPreferencesData? parseData(Map<String, dynamic> json) =>
      _i2.GSetNotificationPreferencesData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GSetNotificationPreferencesData data) =>
      data.toJson();

  @override
  _i1.OperationRequest<_i2.GSetNotificationPreferencesData,
      _i3.GSetNotificationPreferencesVars> transformOperation(
          _i4.Operation Function(_i4.Operation) transform) =>
      this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GSetNotificationPreferencesReq> get serializer =>
      _$gSetNotificationPreferencesReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GSetNotificationPreferencesReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSetNotificationPreferencesReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GSetNotificationPreferencesReq.serializer,
        json,
      );
}

abstract class GSetTagNotificationOverrideReq
    implements
        Built<GSetTagNotificationOverrideReq,
            GSetTagNotificationOverrideReqBuilder>,
        _i1.OperationRequest<_i2.GSetTagNotificationOverrideData,
            _i3.GSetTagNotificationOverrideVars> {
  GSetTagNotificationOverrideReq._();

  factory GSetTagNotificationOverrideReq(
          [void Function(GSetTagNotificationOverrideReqBuilder b) updates]) =
      _$GSetTagNotificationOverrideReq;

  static void _initializeBuilder(GSetTagNotificationOverrideReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'SetTagNotificationOverride',
    )
    ..executeOnListen = true;

  @override
  _i3.GSetTagNotificationOverrideVars get vars;
  @override
  _i4.Operation get operation;
  @override
  _i4.Request get execRequest => _i4.Request(
        operation: operation,
        variables: vars.toJson(),
        context: context ?? const _i4.Context(),
      );

  @override
  String? get requestId;
  @override
  @BuiltValueField(serialize: false)
  _i2.GSetTagNotificationOverrideData? Function(
    _i2.GSetTagNotificationOverrideData?,
    _i2.GSetTagNotificationOverrideData?,
  )? get updateResult;
  @override
  _i2.GSetTagNotificationOverrideData? get optimisticResponse;
  @override
  String? get updateCacheHandlerKey;
  @override
  Map<String, dynamic>? get updateCacheHandlerContext;
  @override
  _i1.FetchPolicy? get fetchPolicy;
  @override
  bool get executeOnListen;
  @override
  @BuiltValueField(serialize: false)
  _i4.Context? get context;
  @override
  _i2.GSetTagNotificationOverrideData? parseData(Map<String, dynamic> json) =>
      _i2.GSetTagNotificationOverrideData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GSetTagNotificationOverrideData data) =>
      data.toJson();

  @override
  _i1.OperationRequest<_i2.GSetTagNotificationOverrideData,
      _i3.GSetTagNotificationOverrideVars> transformOperation(
          _i4.Operation Function(_i4.Operation) transform) =>
      this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GSetTagNotificationOverrideReq> get serializer =>
      _$gSetTagNotificationOverrideReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GSetTagNotificationOverrideReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSetTagNotificationOverrideReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GSetTagNotificationOverrideReq.serializer,
        json,
      );
}

abstract class GClearTagNotificationOverrideReq
    implements
        Built<GClearTagNotificationOverrideReq,
            GClearTagNotificationOverrideReqBuilder>,
        _i1.OperationRequest<_i2.GClearTagNotificationOverrideData,
            _i3.GClearTagNotificationOverrideVars> {
  GClearTagNotificationOverrideReq._();

  factory GClearTagNotificationOverrideReq(
          [void Function(GClearTagNotificationOverrideReqBuilder b) updates]) =
      _$GClearTagNotificationOverrideReq;

  static void _initializeBuilder(GClearTagNotificationOverrideReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'ClearTagNotificationOverride',
    )
    ..executeOnListen = true;

  @override
  _i3.GClearTagNotificationOverrideVars get vars;
  @override
  _i4.Operation get operation;
  @override
  _i4.Request get execRequest => _i4.Request(
        operation: operation,
        variables: vars.toJson(),
        context: context ?? const _i4.Context(),
      );

  @override
  String? get requestId;
  @override
  @BuiltValueField(serialize: false)
  _i2.GClearTagNotificationOverrideData? Function(
    _i2.GClearTagNotificationOverrideData?,
    _i2.GClearTagNotificationOverrideData?,
  )? get updateResult;
  @override
  _i2.GClearTagNotificationOverrideData? get optimisticResponse;
  @override
  String? get updateCacheHandlerKey;
  @override
  Map<String, dynamic>? get updateCacheHandlerContext;
  @override
  _i1.FetchPolicy? get fetchPolicy;
  @override
  bool get executeOnListen;
  @override
  @BuiltValueField(serialize: false)
  _i4.Context? get context;
  @override
  _i2.GClearTagNotificationOverrideData? parseData(Map<String, dynamic> json) =>
      _i2.GClearTagNotificationOverrideData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GClearTagNotificationOverrideData data) =>
      data.toJson();

  @override
  _i1.OperationRequest<_i2.GClearTagNotificationOverrideData,
      _i3.GClearTagNotificationOverrideVars> transformOperation(
          _i4.Operation Function(_i4.Operation) transform) =>
      this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GClearTagNotificationOverrideReq> get serializer =>
      _$gClearTagNotificationOverrideReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GClearTagNotificationOverrideReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GClearTagNotificationOverrideReq? fromJson(
          Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GClearTagNotificationOverrideReq.serializer,
        json,
      );
}

abstract class GSnoozeNotificationsReq
    implements
        Built<GSnoozeNotificationsReq, GSnoozeNotificationsReqBuilder>,
        _i1.OperationRequest<_i2.GSnoozeNotificationsData,
            _i3.GSnoozeNotificationsVars> {
  GSnoozeNotificationsReq._();

  factory GSnoozeNotificationsReq(
          [void Function(GSnoozeNotificationsReqBuilder b) updates]) =
      _$GSnoozeNotificationsReq;

  static void _initializeBuilder(GSnoozeNotificationsReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'SnoozeNotifications',
    )
    ..executeOnListen = true;

  @override
  _i3.GSnoozeNotificationsVars get vars;
  @override
  _i4.Operation get operation;
  @override
  _i4.Request get execRequest => _i4.Request(
        operation: operation,
        variables: vars.toJson(),
        context: context ?? const _i4.Context(),
      );

  @override
  String? get requestId;
  @override
  @BuiltValueField(serialize: false)
  _i2.GSnoozeNotificationsData? Function(
    _i2.GSnoozeNotificationsData?,
    _i2.GSnoozeNotificationsData?,
  )? get updateResult;
  @override
  _i2.GSnoozeNotificationsData? get optimisticResponse;
  @override
  String? get updateCacheHandlerKey;
  @override
  Map<String, dynamic>? get updateCacheHandlerContext;
  @override
  _i1.FetchPolicy? get fetchPolicy;
  @override
  bool get executeOnListen;
  @override
  @BuiltValueField(serialize: false)
  _i4.Context? get context;
  @override
  _i2.GSnoozeNotificationsData? parseData(Map<String, dynamic> json) =>
      _i2.GSnoozeNotificationsData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GSnoozeNotificationsData data) =>
      data.toJson();

  @override
  _i1.OperationRequest<_i2.GSnoozeNotificationsData,
      _i3.GSnoozeNotificationsVars> transformOperation(
          _i4.Operation Function(_i4.Operation) transform) =>
      this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GSnoozeNotificationsReq> get serializer =>
      _$gSnoozeNotificationsReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GSnoozeNotificationsReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSnoozeNotificationsReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GSnoozeNotificationsReq.serializer,
        json,
      );
}

abstract class GCancelSnoozeReq
    implements
        Built<GCancelSnoozeReq, GCancelSnoozeReqBuilder>,
        _i1.OperationRequest<_i2.GCancelSnoozeData, _i3.GCancelSnoozeVars> {
  GCancelSnoozeReq._();

  factory GCancelSnoozeReq([void Function(GCancelSnoozeReqBuilder b) updates]) =
      _$GCancelSnoozeReq;

  static void _initializeBuilder(GCancelSnoozeReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'CancelSnooze',
    )
    ..executeOnListen = true;

  @override
  _i3.GCancelSnoozeVars get vars;
  @override
  _i4.Operation get operation;
  @override
  _i4.Request get execRequest => _i4.Request(
        operation: operation,
        variables: vars.toJson(),
        context: context ?? const _i4.Context(),
      );

  @override
  String? get requestId;
  @override
  @BuiltValueField(serialize: false)
  _i2.GCancelSnoozeData? Function(
    _i2.GCancelSnoozeData?,
    _i2.GCancelSnoozeData?,
  )? get updateResult;
  @override
  _i2.GCancelSnoozeData? get optimisticResponse;
  @override
  String? get updateCacheHandlerKey;
  @override
  Map<String, dynamic>? get updateCacheHandlerContext;
  @override
  _i1.FetchPolicy? get fetchPolicy;
  @override
  bool get executeOnListen;
  @override
  @BuiltValueField(serialize: false)
  _i4.Context? get context;
  @override
  _i2.GCancelSnoozeData? parseData(Map<String, dynamic> json) =>
      _i2.GCancelSnoozeData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GCancelSnoozeData data) => data.toJson();

  @override
  _i1.OperationRequest<_i2.GCancelSnoozeData, _i3.GCancelSnoozeVars>
      transformOperation(_i4.Operation Function(_i4.Operation) transform) =>
          this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GCancelSnoozeReq> get serializer =>
      _$gCancelSnoozeReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GCancelSnoozeReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GCancelSnoozeReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GCancelSnoozeReq.serializer,
        json,
      );
}

abstract class GChannelPrefsFieldsReq
    implements
        Built<GChannelPrefsFieldsReq, GChannelPrefsFieldsReqBuilder>,
        _i1.FragmentRequest<_i2.GChannelPrefsFieldsData,
            _i3.GChannelPrefsFieldsVars> {
  GChannelPrefsFieldsReq._();

  factory GChannelPrefsFieldsReq(
          [void Function(GChannelPrefsFieldsReqBuilder b) updates]) =
      _$GChannelPrefsFieldsReq;

  static void _initializeBuilder(GChannelPrefsFieldsReqBuilder b) => b
    ..document = _i5.document
    ..fragmentName = 'ChannelPrefsFields';

  @override
  _i3.GChannelPrefsFieldsVars get vars;
  @override
  _i7.DocumentNode get document;
  @override
  String? get fragmentName;
  @override
  Map<String, dynamic> get idFields;
  @override
  _i2.GChannelPrefsFieldsData? parseData(Map<String, dynamic> json) =>
      _i2.GChannelPrefsFieldsData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GChannelPrefsFieldsData data) =>
      data.toJson();

  static Serializer<GChannelPrefsFieldsReq> get serializer =>
      _$gChannelPrefsFieldsReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GChannelPrefsFieldsReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GChannelPrefsFieldsReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GChannelPrefsFieldsReq.serializer,
        json,
      );
}

abstract class GReasonChannelMatrixFieldsReq
    implements
        Built<GReasonChannelMatrixFieldsReq,
            GReasonChannelMatrixFieldsReqBuilder>,
        _i1.FragmentRequest<_i2.GReasonChannelMatrixFieldsData,
            _i3.GReasonChannelMatrixFieldsVars> {
  GReasonChannelMatrixFieldsReq._();

  factory GReasonChannelMatrixFieldsReq(
          [void Function(GReasonChannelMatrixFieldsReqBuilder b) updates]) =
      _$GReasonChannelMatrixFieldsReq;

  static void _initializeBuilder(GReasonChannelMatrixFieldsReqBuilder b) => b
    ..document = _i5.document
    ..fragmentName = 'ReasonChannelMatrixFields';

  @override
  _i3.GReasonChannelMatrixFieldsVars get vars;
  @override
  _i7.DocumentNode get document;
  @override
  String? get fragmentName;
  @override
  Map<String, dynamic> get idFields;
  @override
  _i2.GReasonChannelMatrixFieldsData? parseData(Map<String, dynamic> json) =>
      _i2.GReasonChannelMatrixFieldsData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GReasonChannelMatrixFieldsData data) =>
      data.toJson();

  static Serializer<GReasonChannelMatrixFieldsReq> get serializer =>
      _$gReasonChannelMatrixFieldsReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GReasonChannelMatrixFieldsReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GReasonChannelMatrixFieldsReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GReasonChannelMatrixFieldsReq.serializer,
        json,
      );
}

abstract class GQuietHoursFieldsReq
    implements
        Built<GQuietHoursFieldsReq, GQuietHoursFieldsReqBuilder>,
        _i1
        .FragmentRequest<_i2.GQuietHoursFieldsData, _i3.GQuietHoursFieldsVars> {
  GQuietHoursFieldsReq._();

  factory GQuietHoursFieldsReq(
          [void Function(GQuietHoursFieldsReqBuilder b) updates]) =
      _$GQuietHoursFieldsReq;

  static void _initializeBuilder(GQuietHoursFieldsReqBuilder b) => b
    ..document = _i5.document
    ..fragmentName = 'QuietHoursFields';

  @override
  _i3.GQuietHoursFieldsVars get vars;
  @override
  _i7.DocumentNode get document;
  @override
  String? get fragmentName;
  @override
  Map<String, dynamic> get idFields;
  @override
  _i2.GQuietHoursFieldsData? parseData(Map<String, dynamic> json) =>
      _i2.GQuietHoursFieldsData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GQuietHoursFieldsData data) =>
      data.toJson();

  static Serializer<GQuietHoursFieldsReq> get serializer =>
      _$gQuietHoursFieldsReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GQuietHoursFieldsReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GQuietHoursFieldsReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GQuietHoursFieldsReq.serializer,
        json,
      );
}

abstract class GNotificationPreferencesFieldsReq
    implements
        Built<GNotificationPreferencesFieldsReq,
            GNotificationPreferencesFieldsReqBuilder>,
        _i1.FragmentRequest<_i2.GNotificationPreferencesFieldsData,
            _i3.GNotificationPreferencesFieldsVars> {
  GNotificationPreferencesFieldsReq._();

  factory GNotificationPreferencesFieldsReq(
          [void Function(GNotificationPreferencesFieldsReqBuilder b) updates]) =
      _$GNotificationPreferencesFieldsReq;

  static void _initializeBuilder(GNotificationPreferencesFieldsReqBuilder b) =>
      b
        ..document = _i5.document
        ..fragmentName = 'NotificationPreferencesFields';

  @override
  _i3.GNotificationPreferencesFieldsVars get vars;
  @override
  _i7.DocumentNode get document;
  @override
  String? get fragmentName;
  @override
  Map<String, dynamic> get idFields;
  @override
  _i2.GNotificationPreferencesFieldsData? parseData(
          Map<String, dynamic> json) =>
      _i2.GNotificationPreferencesFieldsData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(
          _i2.GNotificationPreferencesFieldsData data) =>
      data.toJson();

  static Serializer<GNotificationPreferencesFieldsReq> get serializer =>
      _$gNotificationPreferencesFieldsReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GNotificationPreferencesFieldsReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GNotificationPreferencesFieldsReq? fromJson(
          Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GNotificationPreferencesFieldsReq.serializer,
        json,
      );
}

abstract class GTagNotificationOverrideFieldsReq
    implements
        Built<GTagNotificationOverrideFieldsReq,
            GTagNotificationOverrideFieldsReqBuilder>,
        _i1.FragmentRequest<_i2.GTagNotificationOverrideFieldsData,
            _i3.GTagNotificationOverrideFieldsVars> {
  GTagNotificationOverrideFieldsReq._();

  factory GTagNotificationOverrideFieldsReq(
          [void Function(GTagNotificationOverrideFieldsReqBuilder b) updates]) =
      _$GTagNotificationOverrideFieldsReq;

  static void _initializeBuilder(GTagNotificationOverrideFieldsReqBuilder b) =>
      b
        ..document = _i5.document
        ..fragmentName = 'TagNotificationOverrideFields';

  @override
  _i3.GTagNotificationOverrideFieldsVars get vars;
  @override
  _i7.DocumentNode get document;
  @override
  String? get fragmentName;
  @override
  Map<String, dynamic> get idFields;
  @override
  _i2.GTagNotificationOverrideFieldsData? parseData(
          Map<String, dynamic> json) =>
      _i2.GTagNotificationOverrideFieldsData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(
          _i2.GTagNotificationOverrideFieldsData data) =>
      data.toJson();

  static Serializer<GTagNotificationOverrideFieldsReq> get serializer =>
      _$gTagNotificationOverrideFieldsReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GTagNotificationOverrideFieldsReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GTagNotificationOverrideFieldsReq? fromJson(
          Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GTagNotificationOverrideFieldsReq.serializer,
        json,
      );
}
