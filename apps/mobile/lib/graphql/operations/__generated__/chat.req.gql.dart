// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:ferry_exec/ferry_exec.dart' as _i1;
import 'package:gql/ast.dart' as _i7;
import 'package:gql_exec/gql_exec.dart' as _i4;
import 'package:pulse/graphql/__generated__/serializers.gql.dart' as _i6;
import 'package:pulse/graphql/operations/__generated__/chat.ast.gql.dart'
    as _i5;
import 'package:pulse/graphql/operations/__generated__/chat.data.gql.dart'
    as _i2;
import 'package:pulse/graphql/operations/__generated__/chat.var.gql.dart'
    as _i3;

part 'chat.req.gql.g.dart';

abstract class GChatRoomDetailReq
    implements
        Built<GChatRoomDetailReq, GChatRoomDetailReqBuilder>,
        _i1.OperationRequest<_i2.GChatRoomDetailData, _i3.GChatRoomDetailVars> {
  GChatRoomDetailReq._();

  factory GChatRoomDetailReq(
          [void Function(GChatRoomDetailReqBuilder b) updates]) =
      _$GChatRoomDetailReq;

  static void _initializeBuilder(GChatRoomDetailReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'ChatRoomDetail',
    )
    ..executeOnListen = true;

  @override
  _i3.GChatRoomDetailVars get vars;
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
  _i2.GChatRoomDetailData? Function(
    _i2.GChatRoomDetailData?,
    _i2.GChatRoomDetailData?,
  )? get updateResult;
  @override
  _i2.GChatRoomDetailData? get optimisticResponse;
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
  _i2.GChatRoomDetailData? parseData(Map<String, dynamic> json) =>
      _i2.GChatRoomDetailData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GChatRoomDetailData data) =>
      data.toJson();

  @override
  _i1.OperationRequest<_i2.GChatRoomDetailData, _i3.GChatRoomDetailVars>
      transformOperation(_i4.Operation Function(_i4.Operation) transform) =>
          this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GChatRoomDetailReq> get serializer =>
      _$gChatRoomDetailReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GChatRoomDetailReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GChatRoomDetailReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GChatRoomDetailReq.serializer,
        json,
      );
}

abstract class GMyChatRoomsReq
    implements
        Built<GMyChatRoomsReq, GMyChatRoomsReqBuilder>,
        _i1.OperationRequest<_i2.GMyChatRoomsData, _i3.GMyChatRoomsVars> {
  GMyChatRoomsReq._();

  factory GMyChatRoomsReq([void Function(GMyChatRoomsReqBuilder b) updates]) =
      _$GMyChatRoomsReq;

  static void _initializeBuilder(GMyChatRoomsReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'MyChatRooms',
    )
    ..executeOnListen = true;

  @override
  _i3.GMyChatRoomsVars get vars;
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
  _i2.GMyChatRoomsData? Function(
    _i2.GMyChatRoomsData?,
    _i2.GMyChatRoomsData?,
  )? get updateResult;
  @override
  _i2.GMyChatRoomsData? get optimisticResponse;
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
  _i2.GMyChatRoomsData? parseData(Map<String, dynamic> json) =>
      _i2.GMyChatRoomsData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GMyChatRoomsData data) => data.toJson();

  @override
  _i1.OperationRequest<_i2.GMyChatRoomsData, _i3.GMyChatRoomsVars>
      transformOperation(_i4.Operation Function(_i4.Operation) transform) =>
          this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GMyChatRoomsReq> get serializer =>
      _$gMyChatRoomsReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GMyChatRoomsReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyChatRoomsReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GMyChatRoomsReq.serializer,
        json,
      );
}

abstract class GSendMessageReq
    implements
        Built<GSendMessageReq, GSendMessageReqBuilder>,
        _i1.OperationRequest<_i2.GSendMessageData, _i3.GSendMessageVars> {
  GSendMessageReq._();

  factory GSendMessageReq([void Function(GSendMessageReqBuilder b) updates]) =
      _$GSendMessageReq;

  static void _initializeBuilder(GSendMessageReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'SendMessage',
    )
    ..executeOnListen = true;

  @override
  _i3.GSendMessageVars get vars;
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
  _i2.GSendMessageData? Function(
    _i2.GSendMessageData?,
    _i2.GSendMessageData?,
  )? get updateResult;
  @override
  _i2.GSendMessageData? get optimisticResponse;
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
  _i2.GSendMessageData? parseData(Map<String, dynamic> json) =>
      _i2.GSendMessageData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GSendMessageData data) => data.toJson();

  @override
  _i1.OperationRequest<_i2.GSendMessageData, _i3.GSendMessageVars>
      transformOperation(_i4.Operation Function(_i4.Operation) transform) =>
          this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GSendMessageReq> get serializer =>
      _$gSendMessageReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GSendMessageReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSendMessageReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GSendMessageReq.serializer,
        json,
      );
}

abstract class GCreateChatRoomReq
    implements
        Built<GCreateChatRoomReq, GCreateChatRoomReqBuilder>,
        _i1.OperationRequest<_i2.GCreateChatRoomData, _i3.GCreateChatRoomVars> {
  GCreateChatRoomReq._();

  factory GCreateChatRoomReq(
          [void Function(GCreateChatRoomReqBuilder b) updates]) =
      _$GCreateChatRoomReq;

  static void _initializeBuilder(GCreateChatRoomReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'CreateChatRoom',
    )
    ..executeOnListen = true;

  @override
  _i3.GCreateChatRoomVars get vars;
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
  _i2.GCreateChatRoomData? Function(
    _i2.GCreateChatRoomData?,
    _i2.GCreateChatRoomData?,
  )? get updateResult;
  @override
  _i2.GCreateChatRoomData? get optimisticResponse;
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
  _i2.GCreateChatRoomData? parseData(Map<String, dynamic> json) =>
      _i2.GCreateChatRoomData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GCreateChatRoomData data) =>
      data.toJson();

  @override
  _i1.OperationRequest<_i2.GCreateChatRoomData, _i3.GCreateChatRoomVars>
      transformOperation(_i4.Operation Function(_i4.Operation) transform) =>
          this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GCreateChatRoomReq> get serializer =>
      _$gCreateChatRoomReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GCreateChatRoomReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GCreateChatRoomReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GCreateChatRoomReq.serializer,
        json,
      );
}

abstract class GCreateDMReq
    implements
        Built<GCreateDMReq, GCreateDMReqBuilder>,
        _i1.OperationRequest<_i2.GCreateDMData, _i3.GCreateDMVars> {
  GCreateDMReq._();

  factory GCreateDMReq([void Function(GCreateDMReqBuilder b) updates]) =
      _$GCreateDMReq;

  static void _initializeBuilder(GCreateDMReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'CreateDM',
    )
    ..executeOnListen = true;

  @override
  _i3.GCreateDMVars get vars;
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
  _i2.GCreateDMData? Function(
    _i2.GCreateDMData?,
    _i2.GCreateDMData?,
  )? get updateResult;
  @override
  _i2.GCreateDMData? get optimisticResponse;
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
  _i2.GCreateDMData? parseData(Map<String, dynamic> json) =>
      _i2.GCreateDMData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GCreateDMData data) => data.toJson();

  @override
  _i1.OperationRequest<_i2.GCreateDMData, _i3.GCreateDMVars> transformOperation(
          _i4.Operation Function(_i4.Operation) transform) =>
      this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GCreateDMReq> get serializer => _$gCreateDMReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GCreateDMReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GCreateDMReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GCreateDMReq.serializer,
        json,
      );
}

abstract class GEditMessageReq
    implements
        Built<GEditMessageReq, GEditMessageReqBuilder>,
        _i1.OperationRequest<_i2.GEditMessageData, _i3.GEditMessageVars> {
  GEditMessageReq._();

  factory GEditMessageReq([void Function(GEditMessageReqBuilder b) updates]) =
      _$GEditMessageReq;

  static void _initializeBuilder(GEditMessageReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'EditMessage',
    )
    ..executeOnListen = true;

  @override
  _i3.GEditMessageVars get vars;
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
  _i2.GEditMessageData? Function(
    _i2.GEditMessageData?,
    _i2.GEditMessageData?,
  )? get updateResult;
  @override
  _i2.GEditMessageData? get optimisticResponse;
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
  _i2.GEditMessageData? parseData(Map<String, dynamic> json) =>
      _i2.GEditMessageData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GEditMessageData data) => data.toJson();

  @override
  _i1.OperationRequest<_i2.GEditMessageData, _i3.GEditMessageVars>
      transformOperation(_i4.Operation Function(_i4.Operation) transform) =>
          this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GEditMessageReq> get serializer =>
      _$gEditMessageReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GEditMessageReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GEditMessageReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GEditMessageReq.serializer,
        json,
      );
}

abstract class GDeleteMessageReq
    implements
        Built<GDeleteMessageReq, GDeleteMessageReqBuilder>,
        _i1.OperationRequest<_i2.GDeleteMessageData, _i3.GDeleteMessageVars> {
  GDeleteMessageReq._();

  factory GDeleteMessageReq(
          [void Function(GDeleteMessageReqBuilder b) updates]) =
      _$GDeleteMessageReq;

  static void _initializeBuilder(GDeleteMessageReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'DeleteMessage',
    )
    ..executeOnListen = true;

  @override
  _i3.GDeleteMessageVars get vars;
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
  _i2.GDeleteMessageData? Function(
    _i2.GDeleteMessageData?,
    _i2.GDeleteMessageData?,
  )? get updateResult;
  @override
  _i2.GDeleteMessageData? get optimisticResponse;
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
  _i2.GDeleteMessageData? parseData(Map<String, dynamic> json) =>
      _i2.GDeleteMessageData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GDeleteMessageData data) => data.toJson();

  @override
  _i1.OperationRequest<_i2.GDeleteMessageData, _i3.GDeleteMessageVars>
      transformOperation(_i4.Operation Function(_i4.Operation) transform) =>
          this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GDeleteMessageReq> get serializer =>
      _$gDeleteMessageReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GDeleteMessageReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GDeleteMessageReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GDeleteMessageReq.serializer,
        json,
      );
}

abstract class GPromoteMessageReq
    implements
        Built<GPromoteMessageReq, GPromoteMessageReqBuilder>,
        _i1.OperationRequest<_i2.GPromoteMessageData, _i3.GPromoteMessageVars> {
  GPromoteMessageReq._();

  factory GPromoteMessageReq(
          [void Function(GPromoteMessageReqBuilder b) updates]) =
      _$GPromoteMessageReq;

  static void _initializeBuilder(GPromoteMessageReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'PromoteMessage',
    )
    ..executeOnListen = true;

  @override
  _i3.GPromoteMessageVars get vars;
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
  _i2.GPromoteMessageData? Function(
    _i2.GPromoteMessageData?,
    _i2.GPromoteMessageData?,
  )? get updateResult;
  @override
  _i2.GPromoteMessageData? get optimisticResponse;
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
  _i2.GPromoteMessageData? parseData(Map<String, dynamic> json) =>
      _i2.GPromoteMessageData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GPromoteMessageData data) =>
      data.toJson();

  @override
  _i1.OperationRequest<_i2.GPromoteMessageData, _i3.GPromoteMessageVars>
      transformOperation(_i4.Operation Function(_i4.Operation) transform) =>
          this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GPromoteMessageReq> get serializer =>
      _$gPromoteMessageReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GPromoteMessageReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GPromoteMessageReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GPromoteMessageReq.serializer,
        json,
      );
}

abstract class GMessageAddedReq
    implements
        Built<GMessageAddedReq, GMessageAddedReqBuilder>,
        _i1.OperationRequest<_i2.GMessageAddedData, _i3.GMessageAddedVars> {
  GMessageAddedReq._();

  factory GMessageAddedReq([void Function(GMessageAddedReqBuilder b) updates]) =
      _$GMessageAddedReq;

  static void _initializeBuilder(GMessageAddedReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'MessageAdded',
    )
    ..executeOnListen = true;

  @override
  _i3.GMessageAddedVars get vars;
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
  _i2.GMessageAddedData? Function(
    _i2.GMessageAddedData?,
    _i2.GMessageAddedData?,
  )? get updateResult;
  @override
  _i2.GMessageAddedData? get optimisticResponse;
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
  _i2.GMessageAddedData? parseData(Map<String, dynamic> json) =>
      _i2.GMessageAddedData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GMessageAddedData data) => data.toJson();

  @override
  _i1.OperationRequest<_i2.GMessageAddedData, _i3.GMessageAddedVars>
      transformOperation(_i4.Operation Function(_i4.Operation) transform) =>
          this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GMessageAddedReq> get serializer =>
      _$gMessageAddedReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GMessageAddedReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMessageAddedReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GMessageAddedReq.serializer,
        json,
      );
}

abstract class GRoomChangedReq
    implements
        Built<GRoomChangedReq, GRoomChangedReqBuilder>,
        _i1.OperationRequest<_i2.GRoomChangedData, _i3.GRoomChangedVars> {
  GRoomChangedReq._();

  factory GRoomChangedReq([void Function(GRoomChangedReqBuilder b) updates]) =
      _$GRoomChangedReq;

  static void _initializeBuilder(GRoomChangedReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'RoomChanged',
    )
    ..executeOnListen = true;

  @override
  _i3.GRoomChangedVars get vars;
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
  _i2.GRoomChangedData? Function(
    _i2.GRoomChangedData?,
    _i2.GRoomChangedData?,
  )? get updateResult;
  @override
  _i2.GRoomChangedData? get optimisticResponse;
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
  _i2.GRoomChangedData? parseData(Map<String, dynamic> json) =>
      _i2.GRoomChangedData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GRoomChangedData data) => data.toJson();

  @override
  _i1.OperationRequest<_i2.GRoomChangedData, _i3.GRoomChangedVars>
      transformOperation(_i4.Operation Function(_i4.Operation) transform) =>
          this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GRoomChangedReq> get serializer =>
      _$gRoomChangedReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GRoomChangedReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GRoomChangedReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GRoomChangedReq.serializer,
        json,
      );
}

abstract class GMessageSummaryReq
    implements
        Built<GMessageSummaryReq, GMessageSummaryReqBuilder>,
        _i1.FragmentRequest<_i2.GMessageSummaryData, _i3.GMessageSummaryVars> {
  GMessageSummaryReq._();

  factory GMessageSummaryReq(
          [void Function(GMessageSummaryReqBuilder b) updates]) =
      _$GMessageSummaryReq;

  static void _initializeBuilder(GMessageSummaryReqBuilder b) => b
    ..document = _i5.document
    ..fragmentName = 'MessageSummary';

  @override
  _i3.GMessageSummaryVars get vars;
  @override
  _i7.DocumentNode get document;
  @override
  String? get fragmentName;
  @override
  Map<String, dynamic> get idFields;
  @override
  _i2.GMessageSummaryData? parseData(Map<String, dynamic> json) =>
      _i2.GMessageSummaryData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GMessageSummaryData data) =>
      data.toJson();

  static Serializer<GMessageSummaryReq> get serializer =>
      _$gMessageSummaryReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GMessageSummaryReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMessageSummaryReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GMessageSummaryReq.serializer,
        json,
      );
}

abstract class GChatRoomSummaryReq
    implements
        Built<GChatRoomSummaryReq, GChatRoomSummaryReqBuilder>,
        _i1
        .FragmentRequest<_i2.GChatRoomSummaryData, _i3.GChatRoomSummaryVars> {
  GChatRoomSummaryReq._();

  factory GChatRoomSummaryReq(
          [void Function(GChatRoomSummaryReqBuilder b) updates]) =
      _$GChatRoomSummaryReq;

  static void _initializeBuilder(GChatRoomSummaryReqBuilder b) => b
    ..document = _i5.document
    ..fragmentName = 'ChatRoomSummary';

  @override
  _i3.GChatRoomSummaryVars get vars;
  @override
  _i7.DocumentNode get document;
  @override
  String? get fragmentName;
  @override
  Map<String, dynamic> get idFields;
  @override
  _i2.GChatRoomSummaryData? parseData(Map<String, dynamic> json) =>
      _i2.GChatRoomSummaryData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GChatRoomSummaryData data) =>
      data.toJson();

  static Serializer<GChatRoomSummaryReq> get serializer =>
      _$gChatRoomSummaryReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GChatRoomSummaryReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GChatRoomSummaryReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GChatRoomSummaryReq.serializer,
        json,
      );
}
