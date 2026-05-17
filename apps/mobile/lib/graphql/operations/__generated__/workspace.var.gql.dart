// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:pulse/graphql/__generated__/schema.schema.gql.dart' as _i1;
import 'package:pulse/graphql/__generated__/serializers.gql.dart' as _i2;

part 'workspace.var.gql.g.dart';

abstract class GCreateWorkspaceVars
    implements Built<GCreateWorkspaceVars, GCreateWorkspaceVarsBuilder> {
  GCreateWorkspaceVars._();

  factory GCreateWorkspaceVars(
          [void Function(GCreateWorkspaceVarsBuilder b) updates]) =
      _$GCreateWorkspaceVars;

  _i1.GCreateWorkspaceInput get input;
  static Serializer<GCreateWorkspaceVars> get serializer =>
      _$gCreateWorkspaceVarsSerializer;

  Map<String, dynamic> toJson() => (_i2.serializers.serializeWith(
        GCreateWorkspaceVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GCreateWorkspaceVars? fromJson(Map<String, dynamic> json) =>
      _i2.serializers.deserializeWith(
        GCreateWorkspaceVars.serializer,
        json,
      );
}

abstract class GUpdateWorkspaceVars
    implements Built<GUpdateWorkspaceVars, GUpdateWorkspaceVarsBuilder> {
  GUpdateWorkspaceVars._();

  factory GUpdateWorkspaceVars(
          [void Function(GUpdateWorkspaceVarsBuilder b) updates]) =
      _$GUpdateWorkspaceVars;

  _i1.GUpdateWorkspaceInput get input;
  static Serializer<GUpdateWorkspaceVars> get serializer =>
      _$gUpdateWorkspaceVarsSerializer;

  Map<String, dynamic> toJson() => (_i2.serializers.serializeWith(
        GUpdateWorkspaceVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GUpdateWorkspaceVars? fromJson(Map<String, dynamic> json) =>
      _i2.serializers.deserializeWith(
        GUpdateWorkspaceVars.serializer,
        json,
      );
}

abstract class GAddWorkspaceMemberVars
    implements Built<GAddWorkspaceMemberVars, GAddWorkspaceMemberVarsBuilder> {
  GAddWorkspaceMemberVars._();

  factory GAddWorkspaceMemberVars(
          [void Function(GAddWorkspaceMemberVarsBuilder b) updates]) =
      _$GAddWorkspaceMemberVars;

  _i1.GWorkspaceMembershipInput get input;
  static Serializer<GAddWorkspaceMemberVars> get serializer =>
      _$gAddWorkspaceMemberVarsSerializer;

  Map<String, dynamic> toJson() => (_i2.serializers.serializeWith(
        GAddWorkspaceMemberVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GAddWorkspaceMemberVars? fromJson(Map<String, dynamic> json) =>
      _i2.serializers.deserializeWith(
        GAddWorkspaceMemberVars.serializer,
        json,
      );
}

abstract class GRemoveWorkspaceMemberVars
    implements
        Built<GRemoveWorkspaceMemberVars, GRemoveWorkspaceMemberVarsBuilder> {
  GRemoveWorkspaceMemberVars._();

  factory GRemoveWorkspaceMemberVars(
          [void Function(GRemoveWorkspaceMemberVarsBuilder b) updates]) =
      _$GRemoveWorkspaceMemberVars;

  _i1.GWorkspaceMembershipInput get input;
  static Serializer<GRemoveWorkspaceMemberVars> get serializer =>
      _$gRemoveWorkspaceMemberVarsSerializer;

  Map<String, dynamic> toJson() => (_i2.serializers.serializeWith(
        GRemoveWorkspaceMemberVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GRemoveWorkspaceMemberVars? fromJson(Map<String, dynamic> json) =>
      _i2.serializers.deserializeWith(
        GRemoveWorkspaceMemberVars.serializer,
        json,
      );
}

abstract class GWorkspaceMembersVars
    implements Built<GWorkspaceMembersVars, GWorkspaceMembersVarsBuilder> {
  GWorkspaceMembersVars._();

  factory GWorkspaceMembersVars(
          [void Function(GWorkspaceMembersVarsBuilder b) updates]) =
      _$GWorkspaceMembersVars;

  String get id;
  static Serializer<GWorkspaceMembersVars> get serializer =>
      _$gWorkspaceMembersVarsSerializer;

  Map<String, dynamic> toJson() => (_i2.serializers.serializeWith(
        GWorkspaceMembersVars.serializer,
        this,
      ) as Map<String, dynamic>);

  static GWorkspaceMembersVars? fromJson(Map<String, dynamic> json) =>
      _i2.serializers.deserializeWith(
        GWorkspaceMembersVars.serializer,
        json,
      );
}
