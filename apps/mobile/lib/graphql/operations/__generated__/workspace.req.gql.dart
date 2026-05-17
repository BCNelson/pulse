// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:ferry_exec/ferry_exec.dart' as _i1;
import 'package:gql_exec/gql_exec.dart' as _i4;
import 'package:pulse/graphql/__generated__/serializers.gql.dart' as _i6;
import 'package:pulse/graphql/operations/__generated__/workspace.ast.gql.dart'
    as _i5;
import 'package:pulse/graphql/operations/__generated__/workspace.data.gql.dart'
    as _i2;
import 'package:pulse/graphql/operations/__generated__/workspace.var.gql.dart'
    as _i3;

part 'workspace.req.gql.g.dart';

abstract class GCreateWorkspaceReq
    implements
        Built<GCreateWorkspaceReq, GCreateWorkspaceReqBuilder>,
        _i1
        .OperationRequest<_i2.GCreateWorkspaceData, _i3.GCreateWorkspaceVars> {
  GCreateWorkspaceReq._();

  factory GCreateWorkspaceReq(
          [void Function(GCreateWorkspaceReqBuilder b) updates]) =
      _$GCreateWorkspaceReq;

  static void _initializeBuilder(GCreateWorkspaceReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'CreateWorkspace',
    )
    ..executeOnListen = true;

  @override
  _i3.GCreateWorkspaceVars get vars;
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
  _i2.GCreateWorkspaceData? Function(
    _i2.GCreateWorkspaceData?,
    _i2.GCreateWorkspaceData?,
  )? get updateResult;
  @override
  _i2.GCreateWorkspaceData? get optimisticResponse;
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
  _i2.GCreateWorkspaceData? parseData(Map<String, dynamic> json) =>
      _i2.GCreateWorkspaceData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GCreateWorkspaceData data) =>
      data.toJson();

  @override
  _i1.OperationRequest<_i2.GCreateWorkspaceData, _i3.GCreateWorkspaceVars>
      transformOperation(_i4.Operation Function(_i4.Operation) transform) =>
          this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GCreateWorkspaceReq> get serializer =>
      _$gCreateWorkspaceReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GCreateWorkspaceReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GCreateWorkspaceReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GCreateWorkspaceReq.serializer,
        json,
      );
}

abstract class GUpdateWorkspaceReq
    implements
        Built<GUpdateWorkspaceReq, GUpdateWorkspaceReqBuilder>,
        _i1
        .OperationRequest<_i2.GUpdateWorkspaceData, _i3.GUpdateWorkspaceVars> {
  GUpdateWorkspaceReq._();

  factory GUpdateWorkspaceReq(
          [void Function(GUpdateWorkspaceReqBuilder b) updates]) =
      _$GUpdateWorkspaceReq;

  static void _initializeBuilder(GUpdateWorkspaceReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'UpdateWorkspace',
    )
    ..executeOnListen = true;

  @override
  _i3.GUpdateWorkspaceVars get vars;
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
  _i2.GUpdateWorkspaceData? Function(
    _i2.GUpdateWorkspaceData?,
    _i2.GUpdateWorkspaceData?,
  )? get updateResult;
  @override
  _i2.GUpdateWorkspaceData? get optimisticResponse;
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
  _i2.GUpdateWorkspaceData? parseData(Map<String, dynamic> json) =>
      _i2.GUpdateWorkspaceData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GUpdateWorkspaceData data) =>
      data.toJson();

  @override
  _i1.OperationRequest<_i2.GUpdateWorkspaceData, _i3.GUpdateWorkspaceVars>
      transformOperation(_i4.Operation Function(_i4.Operation) transform) =>
          this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GUpdateWorkspaceReq> get serializer =>
      _$gUpdateWorkspaceReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GUpdateWorkspaceReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GUpdateWorkspaceReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GUpdateWorkspaceReq.serializer,
        json,
      );
}

abstract class GAddWorkspaceMemberReq
    implements
        Built<GAddWorkspaceMemberReq, GAddWorkspaceMemberReqBuilder>,
        _i1.OperationRequest<_i2.GAddWorkspaceMemberData,
            _i3.GAddWorkspaceMemberVars> {
  GAddWorkspaceMemberReq._();

  factory GAddWorkspaceMemberReq(
          [void Function(GAddWorkspaceMemberReqBuilder b) updates]) =
      _$GAddWorkspaceMemberReq;

  static void _initializeBuilder(GAddWorkspaceMemberReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'AddWorkspaceMember',
    )
    ..executeOnListen = true;

  @override
  _i3.GAddWorkspaceMemberVars get vars;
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
  _i2.GAddWorkspaceMemberData? Function(
    _i2.GAddWorkspaceMemberData?,
    _i2.GAddWorkspaceMemberData?,
  )? get updateResult;
  @override
  _i2.GAddWorkspaceMemberData? get optimisticResponse;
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
  _i2.GAddWorkspaceMemberData? parseData(Map<String, dynamic> json) =>
      _i2.GAddWorkspaceMemberData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GAddWorkspaceMemberData data) =>
      data.toJson();

  @override
  _i1.OperationRequest<_i2.GAddWorkspaceMemberData, _i3.GAddWorkspaceMemberVars>
      transformOperation(_i4.Operation Function(_i4.Operation) transform) =>
          this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GAddWorkspaceMemberReq> get serializer =>
      _$gAddWorkspaceMemberReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GAddWorkspaceMemberReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GAddWorkspaceMemberReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GAddWorkspaceMemberReq.serializer,
        json,
      );
}

abstract class GRemoveWorkspaceMemberReq
    implements
        Built<GRemoveWorkspaceMemberReq, GRemoveWorkspaceMemberReqBuilder>,
        _i1.OperationRequest<_i2.GRemoveWorkspaceMemberData,
            _i3.GRemoveWorkspaceMemberVars> {
  GRemoveWorkspaceMemberReq._();

  factory GRemoveWorkspaceMemberReq(
          [void Function(GRemoveWorkspaceMemberReqBuilder b) updates]) =
      _$GRemoveWorkspaceMemberReq;

  static void _initializeBuilder(GRemoveWorkspaceMemberReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'RemoveWorkspaceMember',
    )
    ..executeOnListen = true;

  @override
  _i3.GRemoveWorkspaceMemberVars get vars;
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
  _i2.GRemoveWorkspaceMemberData? Function(
    _i2.GRemoveWorkspaceMemberData?,
    _i2.GRemoveWorkspaceMemberData?,
  )? get updateResult;
  @override
  _i2.GRemoveWorkspaceMemberData? get optimisticResponse;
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
  _i2.GRemoveWorkspaceMemberData? parseData(Map<String, dynamic> json) =>
      _i2.GRemoveWorkspaceMemberData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GRemoveWorkspaceMemberData data) =>
      data.toJson();

  @override
  _i1.OperationRequest<_i2.GRemoveWorkspaceMemberData,
      _i3.GRemoveWorkspaceMemberVars> transformOperation(
          _i4.Operation Function(_i4.Operation) transform) =>
      this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GRemoveWorkspaceMemberReq> get serializer =>
      _$gRemoveWorkspaceMemberReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GRemoveWorkspaceMemberReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GRemoveWorkspaceMemberReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GRemoveWorkspaceMemberReq.serializer,
        json,
      );
}

abstract class GWorkspaceMembersReq
    implements
        Built<GWorkspaceMembersReq, GWorkspaceMembersReqBuilder>,
        _i1.OperationRequest<_i2.GWorkspaceMembersData,
            _i3.GWorkspaceMembersVars> {
  GWorkspaceMembersReq._();

  factory GWorkspaceMembersReq(
          [void Function(GWorkspaceMembersReqBuilder b) updates]) =
      _$GWorkspaceMembersReq;

  static void _initializeBuilder(GWorkspaceMembersReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'WorkspaceMembers',
    )
    ..executeOnListen = true;

  @override
  _i3.GWorkspaceMembersVars get vars;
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
  _i2.GWorkspaceMembersData? Function(
    _i2.GWorkspaceMembersData?,
    _i2.GWorkspaceMembersData?,
  )? get updateResult;
  @override
  _i2.GWorkspaceMembersData? get optimisticResponse;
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
  _i2.GWorkspaceMembersData? parseData(Map<String, dynamic> json) =>
      _i2.GWorkspaceMembersData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GWorkspaceMembersData data) =>
      data.toJson();

  @override
  _i1.OperationRequest<_i2.GWorkspaceMembersData, _i3.GWorkspaceMembersVars>
      transformOperation(_i4.Operation Function(_i4.Operation) transform) =>
          this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GWorkspaceMembersReq> get serializer =>
      _$gWorkspaceMembersReqSerializer;

  Map<String, dynamic> toJson() => (_i6.serializers.serializeWith(
        GWorkspaceMembersReq.serializer,
        this,
      ) as Map<String, dynamic>);

  static GWorkspaceMembersReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(
        GWorkspaceMembersReq.serializer,
        json,
      );
}
