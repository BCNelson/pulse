// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:ferry_exec/ferry_exec.dart' as _i1;
import 'package:gql/ast.dart' as _i7;
import 'package:gql_exec/gql_exec.dart' as _i4;
import 'package:pulse/graphql/__generated__/serializers.gql.dart' as _i6;
import 'package:pulse/graphql/operations/__generated__/devices.ast.gql.dart'
    as _i5;
import 'package:pulse/graphql/operations/__generated__/devices.data.gql.dart'
    as _i2;
import 'package:pulse/graphql/operations/__generated__/devices.var.gql.dart'
    as _i3;

part 'devices.req.gql.g.dart';

abstract class GMyDevicesReq
    implements
        Built<GMyDevicesReq, GMyDevicesReqBuilder>,
        _i1.OperationRequest<_i2.GMyDevicesData, _i3.GMyDevicesVars> {
  GMyDevicesReq._();

  factory GMyDevicesReq([void Function(GMyDevicesReqBuilder b) updates]) =
      _$GMyDevicesReq;

  static void _initializeBuilder(GMyDevicesReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'MyDevices',
    )
    ..executeOnListen = true;

  @override
  _i3.GMyDevicesVars get vars;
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
  _i2.GMyDevicesData? Function(
    _i2.GMyDevicesData?,
    _i2.GMyDevicesData?,
  )? get updateResult;
  @override
  _i2.GMyDevicesData? get optimisticResponse;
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
  _i2.GMyDevicesData? parseData(Map<String, dynamic> json) =>
      _i2.GMyDevicesData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GMyDevicesData data) => data.toJson();

  @override
  _i1.OperationRequest<_i2.GMyDevicesData, _i3.GMyDevicesVars>
      transformOperation(_i4.Operation Function(_i4.Operation) transform) =>
          this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GMyDevicesReq> get serializer => _$gMyDevicesReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GMyDevicesReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyDevicesReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GMyDevicesReq.serializer,
        json,
      );
}

abstract class GRenameDeviceReq
    implements
        Built<GRenameDeviceReq, GRenameDeviceReqBuilder>,
        _i1.OperationRequest<_i2.GRenameDeviceData, _i3.GRenameDeviceVars> {
  GRenameDeviceReq._();

  factory GRenameDeviceReq([void Function(GRenameDeviceReqBuilder b) updates]) =
      _$GRenameDeviceReq;

  static void _initializeBuilder(GRenameDeviceReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'RenameDevice',
    )
    ..executeOnListen = true;

  @override
  _i3.GRenameDeviceVars get vars;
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
  _i2.GRenameDeviceData? Function(
    _i2.GRenameDeviceData?,
    _i2.GRenameDeviceData?,
  )? get updateResult;
  @override
  _i2.GRenameDeviceData? get optimisticResponse;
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
  _i2.GRenameDeviceData? parseData(Map<String, dynamic> json) =>
      _i2.GRenameDeviceData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GRenameDeviceData data) => data.toJson();

  @override
  _i1.OperationRequest<_i2.GRenameDeviceData, _i3.GRenameDeviceVars>
      transformOperation(_i4.Operation Function(_i4.Operation) transform) =>
          this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GRenameDeviceReq> get serializer =>
      _$gRenameDeviceReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GRenameDeviceReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GRenameDeviceReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GRenameDeviceReq.serializer,
        json,
      );
}

abstract class GSetDevicePushPrefsReq
    implements
        Built<GSetDevicePushPrefsReq, GSetDevicePushPrefsReqBuilder>,
        _i1.OperationRequest<_i2.GSetDevicePushPrefsData,
            _i3.GSetDevicePushPrefsVars> {
  GSetDevicePushPrefsReq._();

  factory GSetDevicePushPrefsReq(
          [void Function(GSetDevicePushPrefsReqBuilder b) updates]) =
      _$GSetDevicePushPrefsReq;

  static void _initializeBuilder(GSetDevicePushPrefsReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'SetDevicePushPrefs',
    )
    ..executeOnListen = true;

  @override
  _i3.GSetDevicePushPrefsVars get vars;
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
  _i2.GSetDevicePushPrefsData? Function(
    _i2.GSetDevicePushPrefsData?,
    _i2.GSetDevicePushPrefsData?,
  )? get updateResult;
  @override
  _i2.GSetDevicePushPrefsData? get optimisticResponse;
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
  _i2.GSetDevicePushPrefsData? parseData(Map<String, dynamic> json) =>
      _i2.GSetDevicePushPrefsData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GSetDevicePushPrefsData data) =>
      data.toJson();

  @override
  _i1.OperationRequest<_i2.GSetDevicePushPrefsData, _i3.GSetDevicePushPrefsVars>
      transformOperation(_i4.Operation Function(_i4.Operation) transform) =>
          this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GSetDevicePushPrefsReq> get serializer =>
      _$gSetDevicePushPrefsReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GSetDevicePushPrefsReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSetDevicePushPrefsReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GSetDevicePushPrefsReq.serializer,
        json,
      );
}

abstract class GUnregisterDeviceReq
    implements
        Built<GUnregisterDeviceReq, GUnregisterDeviceReqBuilder>,
        _i1.OperationRequest<_i2.GUnregisterDeviceData,
            _i3.GUnregisterDeviceVars> {
  GUnregisterDeviceReq._();

  factory GUnregisterDeviceReq(
          [void Function(GUnregisterDeviceReqBuilder b) updates]) =
      _$GUnregisterDeviceReq;

  static void _initializeBuilder(GUnregisterDeviceReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'UnregisterDevice',
    )
    ..executeOnListen = true;

  @override
  _i3.GUnregisterDeviceVars get vars;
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
  _i2.GUnregisterDeviceData? Function(
    _i2.GUnregisterDeviceData?,
    _i2.GUnregisterDeviceData?,
  )? get updateResult;
  @override
  _i2.GUnregisterDeviceData? get optimisticResponse;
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
  _i2.GUnregisterDeviceData? parseData(Map<String, dynamic> json) =>
      _i2.GUnregisterDeviceData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GUnregisterDeviceData data) =>
      data.toJson();

  @override
  _i1.OperationRequest<_i2.GUnregisterDeviceData, _i3.GUnregisterDeviceVars>
      transformOperation(_i4.Operation Function(_i4.Operation) transform) =>
          this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GUnregisterDeviceReq> get serializer =>
      _$gUnregisterDeviceReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GUnregisterDeviceReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GUnregisterDeviceReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GUnregisterDeviceReq.serializer,
        json,
      );
}

abstract class GReasonPushFilterFieldsReq
    implements
        Built<GReasonPushFilterFieldsReq, GReasonPushFilterFieldsReqBuilder>,
        _i1.FragmentRequest<_i2.GReasonPushFilterFieldsData,
            _i3.GReasonPushFilterFieldsVars> {
  GReasonPushFilterFieldsReq._();

  factory GReasonPushFilterFieldsReq(
          [void Function(GReasonPushFilterFieldsReqBuilder b) updates]) =
      _$GReasonPushFilterFieldsReq;

  static void _initializeBuilder(GReasonPushFilterFieldsReqBuilder b) => b
    ..document = _i5.document
    ..fragmentName = 'ReasonPushFilterFields';

  @override
  _i3.GReasonPushFilterFieldsVars get vars;
  @override
  _i7.DocumentNode get document;
  @override
  String? get fragmentName;
  @override
  Map<String, dynamic> get idFields;
  @override
  _i2.GReasonPushFilterFieldsData? parseData(Map<String, dynamic> json) =>
      _i2.GReasonPushFilterFieldsData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GReasonPushFilterFieldsData data) =>
      data.toJson();

  static Serializer<GReasonPushFilterFieldsReq> get serializer =>
      _$gReasonPushFilterFieldsReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GReasonPushFilterFieldsReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GReasonPushFilterFieldsReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GReasonPushFilterFieldsReq.serializer,
        json,
      );
}

abstract class GDeviceFieldsReq
    implements
        Built<GDeviceFieldsReq, GDeviceFieldsReqBuilder>,
        _i1.FragmentRequest<_i2.GDeviceFieldsData, _i3.GDeviceFieldsVars> {
  GDeviceFieldsReq._();

  factory GDeviceFieldsReq([void Function(GDeviceFieldsReqBuilder b) updates]) =
      _$GDeviceFieldsReq;

  static void _initializeBuilder(GDeviceFieldsReqBuilder b) => b
    ..document = _i5.document
    ..fragmentName = 'DeviceFields';

  @override
  _i3.GDeviceFieldsVars get vars;
  @override
  _i7.DocumentNode get document;
  @override
  String? get fragmentName;
  @override
  Map<String, dynamic> get idFields;
  @override
  _i2.GDeviceFieldsData? parseData(Map<String, dynamic> json) =>
      _i2.GDeviceFieldsData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GDeviceFieldsData data) => data.toJson();

  static Serializer<GDeviceFieldsReq> get serializer =>
      _$gDeviceFieldsReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GDeviceFieldsReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GDeviceFieldsReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GDeviceFieldsReq.serializer,
        json,
      );
}
