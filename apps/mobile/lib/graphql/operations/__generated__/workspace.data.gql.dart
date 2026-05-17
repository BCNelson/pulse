// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gql_code_builder_serializers/gql_code_builder_serializers.dart'
    as _i3;
import 'package:pulse/graphql/__generated__/schema.schema.gql.dart' as _i2;
import 'package:pulse/graphql/__generated__/serializers.gql.dart' as _i1;

part 'workspace.data.gql.g.dart';

abstract class GCreateWorkspaceData
    implements Built<GCreateWorkspaceData, GCreateWorkspaceDataBuilder> {
  GCreateWorkspaceData._();

  factory GCreateWorkspaceData(
          [void Function(GCreateWorkspaceDataBuilder b) updates]) =
      _$GCreateWorkspaceData;

  static void _initializeBuilder(GCreateWorkspaceDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GCreateWorkspaceData_createWorkspace get createWorkspace;
  static Serializer<GCreateWorkspaceData> get serializer =>
      _$gCreateWorkspaceDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GCreateWorkspaceData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GCreateWorkspaceData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GCreateWorkspaceData.serializer,
        json,
      );
}

abstract class GCreateWorkspaceData_createWorkspace
    implements
        Built<GCreateWorkspaceData_createWorkspace,
            GCreateWorkspaceData_createWorkspaceBuilder> {
  GCreateWorkspaceData_createWorkspace._();

  factory GCreateWorkspaceData_createWorkspace(
      [void Function(GCreateWorkspaceData_createWorkspaceBuilder b)
          updates]) = _$GCreateWorkspaceData_createWorkspace;

  static void _initializeBuilder(
          GCreateWorkspaceData_createWorkspaceBuilder b) =>
      b..G__typename = 'Workspace';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String get id;
  String get displayName;
  int get retentionWindowDays;
  _i2.GPermissionBundle? get myAccess;
  GCreateWorkspaceData_createWorkspace_rootTag get rootTag;
  static Serializer<GCreateWorkspaceData_createWorkspace> get serializer =>
      _$gCreateWorkspaceDataCreateWorkspaceSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GCreateWorkspaceData_createWorkspace.serializer,
        this,
      ) as Map<String, dynamic>);

  static GCreateWorkspaceData_createWorkspace? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GCreateWorkspaceData_createWorkspace.serializer,
        json,
      );
}

abstract class GCreateWorkspaceData_createWorkspace_rootTag
    implements
        Built<GCreateWorkspaceData_createWorkspace_rootTag,
            GCreateWorkspaceData_createWorkspace_rootTagBuilder> {
  GCreateWorkspaceData_createWorkspace_rootTag._();

  factory GCreateWorkspaceData_createWorkspace_rootTag(
      [void Function(GCreateWorkspaceData_createWorkspace_rootTagBuilder b)
          updates]) = _$GCreateWorkspaceData_createWorkspace_rootTag;

  static void _initializeBuilder(
          GCreateWorkspaceData_createWorkspace_rootTagBuilder b) =>
      b..G__typename = 'Tag';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String get id;
  String get slug;
  String get displayName;
  static Serializer<GCreateWorkspaceData_createWorkspace_rootTag>
      get serializer => _$gCreateWorkspaceDataCreateWorkspaceRootTagSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GCreateWorkspaceData_createWorkspace_rootTag.serializer,
        this,
      ) as Map<String, dynamic>);

  static GCreateWorkspaceData_createWorkspace_rootTag? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GCreateWorkspaceData_createWorkspace_rootTag.serializer,
        json,
      );
}

abstract class GUpdateWorkspaceData
    implements Built<GUpdateWorkspaceData, GUpdateWorkspaceDataBuilder> {
  GUpdateWorkspaceData._();

  factory GUpdateWorkspaceData(
          [void Function(GUpdateWorkspaceDataBuilder b) updates]) =
      _$GUpdateWorkspaceData;

  static void _initializeBuilder(GUpdateWorkspaceDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GUpdateWorkspaceData_updateWorkspace get updateWorkspace;
  static Serializer<GUpdateWorkspaceData> get serializer =>
      _$gUpdateWorkspaceDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GUpdateWorkspaceData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GUpdateWorkspaceData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GUpdateWorkspaceData.serializer,
        json,
      );
}

abstract class GUpdateWorkspaceData_updateWorkspace
    implements
        Built<GUpdateWorkspaceData_updateWorkspace,
            GUpdateWorkspaceData_updateWorkspaceBuilder> {
  GUpdateWorkspaceData_updateWorkspace._();

  factory GUpdateWorkspaceData_updateWorkspace(
      [void Function(GUpdateWorkspaceData_updateWorkspaceBuilder b)
          updates]) = _$GUpdateWorkspaceData_updateWorkspace;

  static void _initializeBuilder(
          GUpdateWorkspaceData_updateWorkspaceBuilder b) =>
      b..G__typename = 'Workspace';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String get id;
  String get displayName;
  int get retentionWindowDays;
  _i2.GPermissionBundle? get myAccess;
  static Serializer<GUpdateWorkspaceData_updateWorkspace> get serializer =>
      _$gUpdateWorkspaceDataUpdateWorkspaceSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GUpdateWorkspaceData_updateWorkspace.serializer,
        this,
      ) as Map<String, dynamic>);

  static GUpdateWorkspaceData_updateWorkspace? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GUpdateWorkspaceData_updateWorkspace.serializer,
        json,
      );
}

abstract class GAddWorkspaceMemberData
    implements Built<GAddWorkspaceMemberData, GAddWorkspaceMemberDataBuilder> {
  GAddWorkspaceMemberData._();

  factory GAddWorkspaceMemberData(
          [void Function(GAddWorkspaceMemberDataBuilder b) updates]) =
      _$GAddWorkspaceMemberData;

  static void _initializeBuilder(GAddWorkspaceMemberDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GAddWorkspaceMemberData_addWorkspaceMember get addWorkspaceMember;
  static Serializer<GAddWorkspaceMemberData> get serializer =>
      _$gAddWorkspaceMemberDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GAddWorkspaceMemberData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GAddWorkspaceMemberData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GAddWorkspaceMemberData.serializer,
        json,
      );
}

abstract class GAddWorkspaceMemberData_addWorkspaceMember
    implements
        Built<GAddWorkspaceMemberData_addWorkspaceMember,
            GAddWorkspaceMemberData_addWorkspaceMemberBuilder> {
  GAddWorkspaceMemberData_addWorkspaceMember._();

  factory GAddWorkspaceMemberData_addWorkspaceMember(
      [void Function(GAddWorkspaceMemberData_addWorkspaceMemberBuilder b)
          updates]) = _$GAddWorkspaceMemberData_addWorkspaceMember;

  static void _initializeBuilder(
          GAddWorkspaceMemberData_addWorkspaceMemberBuilder b) =>
      b..G__typename = 'Workspace';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String get id;
  BuiltList<GAddWorkspaceMemberData_addWorkspaceMember_members> get members;
  static Serializer<GAddWorkspaceMemberData_addWorkspaceMember>
      get serializer => _$gAddWorkspaceMemberDataAddWorkspaceMemberSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GAddWorkspaceMemberData_addWorkspaceMember.serializer,
        this,
      ) as Map<String, dynamic>);

  static GAddWorkspaceMemberData_addWorkspaceMember? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GAddWorkspaceMemberData_addWorkspaceMember.serializer,
        json,
      );
}

abstract class GAddWorkspaceMemberData_addWorkspaceMember_members
    implements
        Built<GAddWorkspaceMemberData_addWorkspaceMember_members,
            GAddWorkspaceMemberData_addWorkspaceMember_membersBuilder> {
  GAddWorkspaceMemberData_addWorkspaceMember_members._();

  factory GAddWorkspaceMemberData_addWorkspaceMember_members(
      [void Function(
              GAddWorkspaceMemberData_addWorkspaceMember_membersBuilder b)
          updates]) = _$GAddWorkspaceMemberData_addWorkspaceMember_members;

  static void _initializeBuilder(
          GAddWorkspaceMemberData_addWorkspaceMember_membersBuilder b) =>
      b..G__typename = 'Principal';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String get id;
  String get displayName;
  static Serializer<GAddWorkspaceMemberData_addWorkspaceMember_members>
      get serializer =>
          _$gAddWorkspaceMemberDataAddWorkspaceMemberMembersSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GAddWorkspaceMemberData_addWorkspaceMember_members.serializer,
        this,
      ) as Map<String, dynamic>);

  static GAddWorkspaceMemberData_addWorkspaceMember_members? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GAddWorkspaceMemberData_addWorkspaceMember_members.serializer,
        json,
      );
}

abstract class GRemoveWorkspaceMemberData
    implements
        Built<GRemoveWorkspaceMemberData, GRemoveWorkspaceMemberDataBuilder> {
  GRemoveWorkspaceMemberData._();

  factory GRemoveWorkspaceMemberData(
          [void Function(GRemoveWorkspaceMemberDataBuilder b) updates]) =
      _$GRemoveWorkspaceMemberData;

  static void _initializeBuilder(GRemoveWorkspaceMemberDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GRemoveWorkspaceMemberData_removeWorkspaceMember get removeWorkspaceMember;
  static Serializer<GRemoveWorkspaceMemberData> get serializer =>
      _$gRemoveWorkspaceMemberDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GRemoveWorkspaceMemberData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GRemoveWorkspaceMemberData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GRemoveWorkspaceMemberData.serializer,
        json,
      );
}

abstract class GRemoveWorkspaceMemberData_removeWorkspaceMember
    implements
        Built<GRemoveWorkspaceMemberData_removeWorkspaceMember,
            GRemoveWorkspaceMemberData_removeWorkspaceMemberBuilder> {
  GRemoveWorkspaceMemberData_removeWorkspaceMember._();

  factory GRemoveWorkspaceMemberData_removeWorkspaceMember(
      [void Function(GRemoveWorkspaceMemberData_removeWorkspaceMemberBuilder b)
          updates]) = _$GRemoveWorkspaceMemberData_removeWorkspaceMember;

  static void _initializeBuilder(
          GRemoveWorkspaceMemberData_removeWorkspaceMemberBuilder b) =>
      b..G__typename = 'Workspace';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String get id;
  BuiltList<GRemoveWorkspaceMemberData_removeWorkspaceMember_members>
      get members;
  static Serializer<GRemoveWorkspaceMemberData_removeWorkspaceMember>
      get serializer =>
          _$gRemoveWorkspaceMemberDataRemoveWorkspaceMemberSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GRemoveWorkspaceMemberData_removeWorkspaceMember.serializer,
        this,
      ) as Map<String, dynamic>);

  static GRemoveWorkspaceMemberData_removeWorkspaceMember? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GRemoveWorkspaceMemberData_removeWorkspaceMember.serializer,
        json,
      );
}

abstract class GRemoveWorkspaceMemberData_removeWorkspaceMember_members
    implements
        Built<GRemoveWorkspaceMemberData_removeWorkspaceMember_members,
            GRemoveWorkspaceMemberData_removeWorkspaceMember_membersBuilder> {
  GRemoveWorkspaceMemberData_removeWorkspaceMember_members._();

  factory GRemoveWorkspaceMemberData_removeWorkspaceMember_members(
      [void Function(
              GRemoveWorkspaceMemberData_removeWorkspaceMember_membersBuilder b)
          updates]) = _$GRemoveWorkspaceMemberData_removeWorkspaceMember_members;

  static void _initializeBuilder(
          GRemoveWorkspaceMemberData_removeWorkspaceMember_membersBuilder b) =>
      b..G__typename = 'Principal';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String get id;
  String get displayName;
  static Serializer<GRemoveWorkspaceMemberData_removeWorkspaceMember_members>
      get serializer =>
          _$gRemoveWorkspaceMemberDataRemoveWorkspaceMemberMembersSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GRemoveWorkspaceMemberData_removeWorkspaceMember_members.serializer,
        this,
      ) as Map<String, dynamic>);

  static GRemoveWorkspaceMemberData_removeWorkspaceMember_members? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GRemoveWorkspaceMemberData_removeWorkspaceMember_members.serializer,
        json,
      );
}

abstract class GWorkspaceMembersData
    implements Built<GWorkspaceMembersData, GWorkspaceMembersDataBuilder> {
  GWorkspaceMembersData._();

  factory GWorkspaceMembersData(
          [void Function(GWorkspaceMembersDataBuilder b) updates]) =
      _$GWorkspaceMembersData;

  static void _initializeBuilder(GWorkspaceMembersDataBuilder b) =>
      b..G__typename = 'Query';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GWorkspaceMembersData_viewer? get viewer;
  static Serializer<GWorkspaceMembersData> get serializer =>
      _$gWorkspaceMembersDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GWorkspaceMembersData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GWorkspaceMembersData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GWorkspaceMembersData.serializer,
        json,
      );
}

abstract class GWorkspaceMembersData_viewer
    implements
        Built<GWorkspaceMembersData_viewer,
            GWorkspaceMembersData_viewerBuilder> {
  GWorkspaceMembersData_viewer._();

  factory GWorkspaceMembersData_viewer(
          [void Function(GWorkspaceMembersData_viewerBuilder b) updates]) =
      _$GWorkspaceMembersData_viewer;

  static void _initializeBuilder(GWorkspaceMembersData_viewerBuilder b) =>
      b..G__typename = 'User';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  BuiltList<GWorkspaceMembersData_viewer_workspaces> get workspaces;
  static Serializer<GWorkspaceMembersData_viewer> get serializer =>
      _$gWorkspaceMembersDataViewerSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GWorkspaceMembersData_viewer.serializer,
        this,
      ) as Map<String, dynamic>);

  static GWorkspaceMembersData_viewer? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GWorkspaceMembersData_viewer.serializer,
        json,
      );
}

abstract class GWorkspaceMembersData_viewer_workspaces
    implements
        Built<GWorkspaceMembersData_viewer_workspaces,
            GWorkspaceMembersData_viewer_workspacesBuilder> {
  GWorkspaceMembersData_viewer_workspaces._();

  factory GWorkspaceMembersData_viewer_workspaces(
      [void Function(GWorkspaceMembersData_viewer_workspacesBuilder b)
          updates]) = _$GWorkspaceMembersData_viewer_workspaces;

  static void _initializeBuilder(
          GWorkspaceMembersData_viewer_workspacesBuilder b) =>
      b..G__typename = 'Workspace';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String get id;
  String get displayName;
  BuiltList<GWorkspaceMembersData_viewer_workspaces_members> get members;
  static Serializer<GWorkspaceMembersData_viewer_workspaces> get serializer =>
      _$gWorkspaceMembersDataViewerWorkspacesSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GWorkspaceMembersData_viewer_workspaces.serializer,
        this,
      ) as Map<String, dynamic>);

  static GWorkspaceMembersData_viewer_workspaces? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GWorkspaceMembersData_viewer_workspaces.serializer,
        json,
      );
}

abstract class GWorkspaceMembersData_viewer_workspaces_members {
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String get id;
  String get displayName;
  static Serializer<GWorkspaceMembersData_viewer_workspaces_members>
      get serializer => _i3.InlineFragmentSerializer<
              GWorkspaceMembersData_viewer_workspaces_members>(
            'GWorkspaceMembersData_viewer_workspaces_members',
            GWorkspaceMembersData_viewer_workspaces_members__base,
            {'User': GWorkspaceMembersData_viewer_workspaces_members__asUser},
          );

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GWorkspaceMembersData_viewer_workspaces_members.serializer,
        this,
      ) as Map<String, dynamic>);

  static GWorkspaceMembersData_viewer_workspaces_members? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GWorkspaceMembersData_viewer_workspaces_members.serializer,
        json,
      );
}

abstract class GWorkspaceMembersData_viewer_workspaces_members__base
    implements
        Built<GWorkspaceMembersData_viewer_workspaces_members__base,
            GWorkspaceMembersData_viewer_workspaces_members__baseBuilder>,
        GWorkspaceMembersData_viewer_workspaces_members {
  GWorkspaceMembersData_viewer_workspaces_members__base._();

  factory GWorkspaceMembersData_viewer_workspaces_members__base(
      [void Function(
              GWorkspaceMembersData_viewer_workspaces_members__baseBuilder b)
          updates]) = _$GWorkspaceMembersData_viewer_workspaces_members__base;

  static void _initializeBuilder(
          GWorkspaceMembersData_viewer_workspaces_members__baseBuilder b) =>
      b..G__typename = 'Principal';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get displayName;
  static Serializer<GWorkspaceMembersData_viewer_workspaces_members__base>
      get serializer =>
          _$gWorkspaceMembersDataViewerWorkspacesMembersBaseSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GWorkspaceMembersData_viewer_workspaces_members__base.serializer,
        this,
      ) as Map<String, dynamic>);

  static GWorkspaceMembersData_viewer_workspaces_members__base? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GWorkspaceMembersData_viewer_workspaces_members__base.serializer,
        json,
      );
}

abstract class GWorkspaceMembersData_viewer_workspaces_members__asUser
    implements
        Built<GWorkspaceMembersData_viewer_workspaces_members__asUser,
            GWorkspaceMembersData_viewer_workspaces_members__asUserBuilder>,
        GWorkspaceMembersData_viewer_workspaces_members {
  GWorkspaceMembersData_viewer_workspaces_members__asUser._();

  factory GWorkspaceMembersData_viewer_workspaces_members__asUser(
      [void Function(
              GWorkspaceMembersData_viewer_workspaces_members__asUserBuilder b)
          updates]) = _$GWorkspaceMembersData_viewer_workspaces_members__asUser;

  static void _initializeBuilder(
          GWorkspaceMembersData_viewer_workspaces_members__asUserBuilder b) =>
      b..G__typename = 'User';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get displayName;
  String? get email;
  static Serializer<GWorkspaceMembersData_viewer_workspaces_members__asUser>
      get serializer =>
          _$gWorkspaceMembersDataViewerWorkspacesMembersAsUserSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GWorkspaceMembersData_viewer_workspaces_members__asUser.serializer,
        this,
      ) as Map<String, dynamic>);

  static GWorkspaceMembersData_viewer_workspaces_members__asUser? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GWorkspaceMembersData_viewer_workspaces_members__asUser.serializer,
        json,
      );
}
