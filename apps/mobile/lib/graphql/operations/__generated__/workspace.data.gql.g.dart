// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workspace.data.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GCreateWorkspaceData> _$gCreateWorkspaceDataSerializer =
    _$GCreateWorkspaceDataSerializer();
Serializer<GCreateWorkspaceData_createWorkspace>
    _$gCreateWorkspaceDataCreateWorkspaceSerializer =
    _$GCreateWorkspaceData_createWorkspaceSerializer();
Serializer<GCreateWorkspaceData_createWorkspace_rootTag>
    _$gCreateWorkspaceDataCreateWorkspaceRootTagSerializer =
    _$GCreateWorkspaceData_createWorkspace_rootTagSerializer();
Serializer<GUpdateWorkspaceData> _$gUpdateWorkspaceDataSerializer =
    _$GUpdateWorkspaceDataSerializer();
Serializer<GUpdateWorkspaceData_updateWorkspace>
    _$gUpdateWorkspaceDataUpdateWorkspaceSerializer =
    _$GUpdateWorkspaceData_updateWorkspaceSerializer();
Serializer<GAddWorkspaceMemberData> _$gAddWorkspaceMemberDataSerializer =
    _$GAddWorkspaceMemberDataSerializer();
Serializer<GAddWorkspaceMemberData_addWorkspaceMember>
    _$gAddWorkspaceMemberDataAddWorkspaceMemberSerializer =
    _$GAddWorkspaceMemberData_addWorkspaceMemberSerializer();
Serializer<GAddWorkspaceMemberData_addWorkspaceMember_members>
    _$gAddWorkspaceMemberDataAddWorkspaceMemberMembersSerializer =
    _$GAddWorkspaceMemberData_addWorkspaceMember_membersSerializer();
Serializer<GRemoveWorkspaceMemberData> _$gRemoveWorkspaceMemberDataSerializer =
    _$GRemoveWorkspaceMemberDataSerializer();
Serializer<GRemoveWorkspaceMemberData_removeWorkspaceMember>
    _$gRemoveWorkspaceMemberDataRemoveWorkspaceMemberSerializer =
    _$GRemoveWorkspaceMemberData_removeWorkspaceMemberSerializer();
Serializer<GRemoveWorkspaceMemberData_removeWorkspaceMember_members>
    _$gRemoveWorkspaceMemberDataRemoveWorkspaceMemberMembersSerializer =
    _$GRemoveWorkspaceMemberData_removeWorkspaceMember_membersSerializer();
Serializer<GWorkspaceMembersData> _$gWorkspaceMembersDataSerializer =
    _$GWorkspaceMembersDataSerializer();
Serializer<GWorkspaceMembersData_viewer>
    _$gWorkspaceMembersDataViewerSerializer =
    _$GWorkspaceMembersData_viewerSerializer();
Serializer<GWorkspaceMembersData_viewer_workspaces>
    _$gWorkspaceMembersDataViewerWorkspacesSerializer =
    _$GWorkspaceMembersData_viewer_workspacesSerializer();
Serializer<GWorkspaceMembersData_viewer_workspaces_members__base>
    _$gWorkspaceMembersDataViewerWorkspacesMembersBaseSerializer =
    _$GWorkspaceMembersData_viewer_workspaces_members__baseSerializer();
Serializer<GWorkspaceMembersData_viewer_workspaces_members__asUser>
    _$gWorkspaceMembersDataViewerWorkspacesMembersAsUserSerializer =
    _$GWorkspaceMembersData_viewer_workspaces_members__asUserSerializer();

class _$GCreateWorkspaceDataSerializer
    implements StructuredSerializer<GCreateWorkspaceData> {
  @override
  final Iterable<Type> types = const [
    GCreateWorkspaceData,
    _$GCreateWorkspaceData
  ];
  @override
  final String wireName = 'GCreateWorkspaceData';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GCreateWorkspaceData object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
      'createWorkspace',
      serializers.serialize(object.createWorkspace,
          specifiedType: const FullType(GCreateWorkspaceData_createWorkspace)),
    ];

    return result;
  }

  @override
  GCreateWorkspaceData deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GCreateWorkspaceDataBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'createWorkspace':
          result.createWorkspace.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(GCreateWorkspaceData_createWorkspace))!
              as GCreateWorkspaceData_createWorkspace);
          break;
      }
    }

    return result.build();
  }
}

class _$GCreateWorkspaceData_createWorkspaceSerializer
    implements StructuredSerializer<GCreateWorkspaceData_createWorkspace> {
  @override
  final Iterable<Type> types = const [
    GCreateWorkspaceData_createWorkspace,
    _$GCreateWorkspaceData_createWorkspace
  ];
  @override
  final String wireName = 'GCreateWorkspaceData_createWorkspace';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GCreateWorkspaceData_createWorkspace object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
      'id',
      serializers.serialize(object.id, specifiedType: const FullType(String)),
      'displayName',
      serializers.serialize(object.displayName,
          specifiedType: const FullType(String)),
      'retentionWindowDays',
      serializers.serialize(object.retentionWindowDays,
          specifiedType: const FullType(int)),
      'rootTag',
      serializers.serialize(object.rootTag,
          specifiedType:
              const FullType(GCreateWorkspaceData_createWorkspace_rootTag)),
    ];
    Object? value;
    value = object.myAccess;
    if (value != null) {
      result
        ..add('myAccess')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(_i2.GPermissionBundle)));
    }
    return result;
  }

  @override
  GCreateWorkspaceData_createWorkspace deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GCreateWorkspaceData_createWorkspaceBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'id':
          result.id = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'displayName':
          result.displayName = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'retentionWindowDays':
          result.retentionWindowDays = serializers.deserialize(value,
              specifiedType: const FullType(int))! as int;
          break;
        case 'myAccess':
          result.myAccess = serializers.deserialize(value,
                  specifiedType: const FullType(_i2.GPermissionBundle))
              as _i2.GPermissionBundle?;
          break;
        case 'rootTag':
          result.rootTag.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      GCreateWorkspaceData_createWorkspace_rootTag))!
              as GCreateWorkspaceData_createWorkspace_rootTag);
          break;
      }
    }

    return result.build();
  }
}

class _$GCreateWorkspaceData_createWorkspace_rootTagSerializer
    implements
        StructuredSerializer<GCreateWorkspaceData_createWorkspace_rootTag> {
  @override
  final Iterable<Type> types = const [
    GCreateWorkspaceData_createWorkspace_rootTag,
    _$GCreateWorkspaceData_createWorkspace_rootTag
  ];
  @override
  final String wireName = 'GCreateWorkspaceData_createWorkspace_rootTag';

  @override
  Iterable<Object?> serialize(Serializers serializers,
      GCreateWorkspaceData_createWorkspace_rootTag object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
      'id',
      serializers.serialize(object.id, specifiedType: const FullType(String)),
      'slug',
      serializers.serialize(object.slug, specifiedType: const FullType(String)),
      'displayName',
      serializers.serialize(object.displayName,
          specifiedType: const FullType(String)),
    ];

    return result;
  }

  @override
  GCreateWorkspaceData_createWorkspace_rootTag deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GCreateWorkspaceData_createWorkspace_rootTagBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'id':
          result.id = serializers.deserialize(value,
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
      }
    }

    return result.build();
  }
}

class _$GUpdateWorkspaceDataSerializer
    implements StructuredSerializer<GUpdateWorkspaceData> {
  @override
  final Iterable<Type> types = const [
    GUpdateWorkspaceData,
    _$GUpdateWorkspaceData
  ];
  @override
  final String wireName = 'GUpdateWorkspaceData';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GUpdateWorkspaceData object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
      'updateWorkspace',
      serializers.serialize(object.updateWorkspace,
          specifiedType: const FullType(GUpdateWorkspaceData_updateWorkspace)),
    ];

    return result;
  }

  @override
  GUpdateWorkspaceData deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GUpdateWorkspaceDataBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'updateWorkspace':
          result.updateWorkspace.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(GUpdateWorkspaceData_updateWorkspace))!
              as GUpdateWorkspaceData_updateWorkspace);
          break;
      }
    }

    return result.build();
  }
}

class _$GUpdateWorkspaceData_updateWorkspaceSerializer
    implements StructuredSerializer<GUpdateWorkspaceData_updateWorkspace> {
  @override
  final Iterable<Type> types = const [
    GUpdateWorkspaceData_updateWorkspace,
    _$GUpdateWorkspaceData_updateWorkspace
  ];
  @override
  final String wireName = 'GUpdateWorkspaceData_updateWorkspace';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GUpdateWorkspaceData_updateWorkspace object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
      'id',
      serializers.serialize(object.id, specifiedType: const FullType(String)),
      'displayName',
      serializers.serialize(object.displayName,
          specifiedType: const FullType(String)),
      'retentionWindowDays',
      serializers.serialize(object.retentionWindowDays,
          specifiedType: const FullType(int)),
    ];
    Object? value;
    value = object.myAccess;
    if (value != null) {
      result
        ..add('myAccess')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(_i2.GPermissionBundle)));
    }
    return result;
  }

  @override
  GUpdateWorkspaceData_updateWorkspace deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GUpdateWorkspaceData_updateWorkspaceBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'id':
          result.id = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'displayName':
          result.displayName = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'retentionWindowDays':
          result.retentionWindowDays = serializers.deserialize(value,
              specifiedType: const FullType(int))! as int;
          break;
        case 'myAccess':
          result.myAccess = serializers.deserialize(value,
                  specifiedType: const FullType(_i2.GPermissionBundle))
              as _i2.GPermissionBundle?;
          break;
      }
    }

    return result.build();
  }
}

class _$GAddWorkspaceMemberDataSerializer
    implements StructuredSerializer<GAddWorkspaceMemberData> {
  @override
  final Iterable<Type> types = const [
    GAddWorkspaceMemberData,
    _$GAddWorkspaceMemberData
  ];
  @override
  final String wireName = 'GAddWorkspaceMemberData';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GAddWorkspaceMemberData object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
      'addWorkspaceMember',
      serializers.serialize(object.addWorkspaceMember,
          specifiedType:
              const FullType(GAddWorkspaceMemberData_addWorkspaceMember)),
    ];

    return result;
  }

  @override
  GAddWorkspaceMemberData deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GAddWorkspaceMemberDataBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'addWorkspaceMember':
          result.addWorkspaceMember.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      GAddWorkspaceMemberData_addWorkspaceMember))!
              as GAddWorkspaceMemberData_addWorkspaceMember);
          break;
      }
    }

    return result.build();
  }
}

class _$GAddWorkspaceMemberData_addWorkspaceMemberSerializer
    implements
        StructuredSerializer<GAddWorkspaceMemberData_addWorkspaceMember> {
  @override
  final Iterable<Type> types = const [
    GAddWorkspaceMemberData_addWorkspaceMember,
    _$GAddWorkspaceMemberData_addWorkspaceMember
  ];
  @override
  final String wireName = 'GAddWorkspaceMemberData_addWorkspaceMember';

  @override
  Iterable<Object?> serialize(Serializers serializers,
      GAddWorkspaceMemberData_addWorkspaceMember object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
      'id',
      serializers.serialize(object.id, specifiedType: const FullType(String)),
      'members',
      serializers.serialize(object.members,
          specifiedType: const FullType(BuiltList, const [
            const FullType(GAddWorkspaceMemberData_addWorkspaceMember_members)
          ])),
    ];

    return result;
  }

  @override
  GAddWorkspaceMemberData_addWorkspaceMember deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GAddWorkspaceMemberData_addWorkspaceMemberBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'id':
          result.id = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'members':
          result.members.replace(serializers.deserialize(value,
              specifiedType: const FullType(BuiltList, const [
                const FullType(
                    GAddWorkspaceMemberData_addWorkspaceMember_members)
              ]))! as BuiltList<Object?>);
          break;
      }
    }

    return result.build();
  }
}

class _$GAddWorkspaceMemberData_addWorkspaceMember_membersSerializer
    implements
        StructuredSerializer<
            GAddWorkspaceMemberData_addWorkspaceMember_members> {
  @override
  final Iterable<Type> types = const [
    GAddWorkspaceMemberData_addWorkspaceMember_members,
    _$GAddWorkspaceMemberData_addWorkspaceMember_members
  ];
  @override
  final String wireName = 'GAddWorkspaceMemberData_addWorkspaceMember_members';

  @override
  Iterable<Object?> serialize(Serializers serializers,
      GAddWorkspaceMemberData_addWorkspaceMember_members object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
      'id',
      serializers.serialize(object.id, specifiedType: const FullType(String)),
      'displayName',
      serializers.serialize(object.displayName,
          specifiedType: const FullType(String)),
    ];

    return result;
  }

  @override
  GAddWorkspaceMemberData_addWorkspaceMember_members deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GAddWorkspaceMemberData_addWorkspaceMember_membersBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'id':
          result.id = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'displayName':
          result.displayName = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
      }
    }

    return result.build();
  }
}

class _$GRemoveWorkspaceMemberDataSerializer
    implements StructuredSerializer<GRemoveWorkspaceMemberData> {
  @override
  final Iterable<Type> types = const [
    GRemoveWorkspaceMemberData,
    _$GRemoveWorkspaceMemberData
  ];
  @override
  final String wireName = 'GRemoveWorkspaceMemberData';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GRemoveWorkspaceMemberData object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
      'removeWorkspaceMember',
      serializers.serialize(object.removeWorkspaceMember,
          specifiedType:
              const FullType(GRemoveWorkspaceMemberData_removeWorkspaceMember)),
    ];

    return result;
  }

  @override
  GRemoveWorkspaceMemberData deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GRemoveWorkspaceMemberDataBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'removeWorkspaceMember':
          result.removeWorkspaceMember.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      GRemoveWorkspaceMemberData_removeWorkspaceMember))!
              as GRemoveWorkspaceMemberData_removeWorkspaceMember);
          break;
      }
    }

    return result.build();
  }
}

class _$GRemoveWorkspaceMemberData_removeWorkspaceMemberSerializer
    implements
        StructuredSerializer<GRemoveWorkspaceMemberData_removeWorkspaceMember> {
  @override
  final Iterable<Type> types = const [
    GRemoveWorkspaceMemberData_removeWorkspaceMember,
    _$GRemoveWorkspaceMemberData_removeWorkspaceMember
  ];
  @override
  final String wireName = 'GRemoveWorkspaceMemberData_removeWorkspaceMember';

  @override
  Iterable<Object?> serialize(Serializers serializers,
      GRemoveWorkspaceMemberData_removeWorkspaceMember object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
      'id',
      serializers.serialize(object.id, specifiedType: const FullType(String)),
      'members',
      serializers.serialize(object.members,
          specifiedType: const FullType(BuiltList, const [
            const FullType(
                GRemoveWorkspaceMemberData_removeWorkspaceMember_members)
          ])),
    ];

    return result;
  }

  @override
  GRemoveWorkspaceMemberData_removeWorkspaceMember deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GRemoveWorkspaceMemberData_removeWorkspaceMemberBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'id':
          result.id = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'members':
          result.members.replace(serializers.deserialize(value,
              specifiedType: const FullType(BuiltList, const [
                const FullType(
                    GRemoveWorkspaceMemberData_removeWorkspaceMember_members)
              ]))! as BuiltList<Object?>);
          break;
      }
    }

    return result.build();
  }
}

class _$GRemoveWorkspaceMemberData_removeWorkspaceMember_membersSerializer
    implements
        StructuredSerializer<
            GRemoveWorkspaceMemberData_removeWorkspaceMember_members> {
  @override
  final Iterable<Type> types = const [
    GRemoveWorkspaceMemberData_removeWorkspaceMember_members,
    _$GRemoveWorkspaceMemberData_removeWorkspaceMember_members
  ];
  @override
  final String wireName =
      'GRemoveWorkspaceMemberData_removeWorkspaceMember_members';

  @override
  Iterable<Object?> serialize(Serializers serializers,
      GRemoveWorkspaceMemberData_removeWorkspaceMember_members object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
      'id',
      serializers.serialize(object.id, specifiedType: const FullType(String)),
      'displayName',
      serializers.serialize(object.displayName,
          specifiedType: const FullType(String)),
    ];

    return result;
  }

  @override
  GRemoveWorkspaceMemberData_removeWorkspaceMember_members deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result =
        GRemoveWorkspaceMemberData_removeWorkspaceMember_membersBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'id':
          result.id = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'displayName':
          result.displayName = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
      }
    }

    return result.build();
  }
}

class _$GWorkspaceMembersDataSerializer
    implements StructuredSerializer<GWorkspaceMembersData> {
  @override
  final Iterable<Type> types = const [
    GWorkspaceMembersData,
    _$GWorkspaceMembersData
  ];
  @override
  final String wireName = 'GWorkspaceMembersData';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GWorkspaceMembersData object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.viewer;
    if (value != null) {
      result
        ..add('viewer')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(GWorkspaceMembersData_viewer)));
    }
    return result;
  }

  @override
  GWorkspaceMembersData deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GWorkspaceMembersDataBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'viewer':
          result.viewer.replace(serializers.deserialize(value,
                  specifiedType: const FullType(GWorkspaceMembersData_viewer))!
              as GWorkspaceMembersData_viewer);
          break;
      }
    }

    return result.build();
  }
}

class _$GWorkspaceMembersData_viewerSerializer
    implements StructuredSerializer<GWorkspaceMembersData_viewer> {
  @override
  final Iterable<Type> types = const [
    GWorkspaceMembersData_viewer,
    _$GWorkspaceMembersData_viewer
  ];
  @override
  final String wireName = 'GWorkspaceMembersData_viewer';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GWorkspaceMembersData_viewer object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
      'workspaces',
      serializers.serialize(object.workspaces,
          specifiedType: const FullType(BuiltList,
              const [const FullType(GWorkspaceMembersData_viewer_workspaces)])),
    ];

    return result;
  }

  @override
  GWorkspaceMembersData_viewer deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GWorkspaceMembersData_viewerBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'workspaces':
          result.workspaces.replace(serializers.deserialize(value,
              specifiedType: const FullType(BuiltList, const [
                const FullType(GWorkspaceMembersData_viewer_workspaces)
              ]))! as BuiltList<Object?>);
          break;
      }
    }

    return result.build();
  }
}

class _$GWorkspaceMembersData_viewer_workspacesSerializer
    implements StructuredSerializer<GWorkspaceMembersData_viewer_workspaces> {
  @override
  final Iterable<Type> types = const [
    GWorkspaceMembersData_viewer_workspaces,
    _$GWorkspaceMembersData_viewer_workspaces
  ];
  @override
  final String wireName = 'GWorkspaceMembersData_viewer_workspaces';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, GWorkspaceMembersData_viewer_workspaces object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
      'id',
      serializers.serialize(object.id, specifiedType: const FullType(String)),
      'displayName',
      serializers.serialize(object.displayName,
          specifiedType: const FullType(String)),
      'members',
      serializers.serialize(object.members,
          specifiedType: const FullType(BuiltList, const [
            const FullType(GWorkspaceMembersData_viewer_workspaces_members)
          ])),
    ];

    return result;
  }

  @override
  GWorkspaceMembersData_viewer_workspaces deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = GWorkspaceMembersData_viewer_workspacesBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'id':
          result.id = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'displayName':
          result.displayName = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'members':
          result.members.replace(serializers.deserialize(value,
              specifiedType: const FullType(BuiltList, const [
                const FullType(GWorkspaceMembersData_viewer_workspaces_members)
              ]))! as BuiltList<Object?>);
          break;
      }
    }

    return result.build();
  }
}

class _$GWorkspaceMembersData_viewer_workspaces_members__baseSerializer
    implements
        StructuredSerializer<
            GWorkspaceMembersData_viewer_workspaces_members__base> {
  @override
  final Iterable<Type> types = const [
    GWorkspaceMembersData_viewer_workspaces_members__base,
    _$GWorkspaceMembersData_viewer_workspaces_members__base
  ];
  @override
  final String wireName =
      'GWorkspaceMembersData_viewer_workspaces_members__base';

  @override
  Iterable<Object?> serialize(Serializers serializers,
      GWorkspaceMembersData_viewer_workspaces_members__base object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
      'id',
      serializers.serialize(object.id, specifiedType: const FullType(String)),
      'displayName',
      serializers.serialize(object.displayName,
          specifiedType: const FullType(String)),
    ];

    return result;
  }

  @override
  GWorkspaceMembersData_viewer_workspaces_members__base deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result =
        GWorkspaceMembersData_viewer_workspaces_members__baseBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'id':
          result.id = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'displayName':
          result.displayName = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
      }
    }

    return result.build();
  }
}

class _$GWorkspaceMembersData_viewer_workspaces_members__asUserSerializer
    implements
        StructuredSerializer<
            GWorkspaceMembersData_viewer_workspaces_members__asUser> {
  @override
  final Iterable<Type> types = const [
    GWorkspaceMembersData_viewer_workspaces_members__asUser,
    _$GWorkspaceMembersData_viewer_workspaces_members__asUser
  ];
  @override
  final String wireName =
      'GWorkspaceMembersData_viewer_workspaces_members__asUser';

  @override
  Iterable<Object?> serialize(Serializers serializers,
      GWorkspaceMembersData_viewer_workspaces_members__asUser object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(object.G__typename,
          specifiedType: const FullType(String)),
      'id',
      serializers.serialize(object.id, specifiedType: const FullType(String)),
      'displayName',
      serializers.serialize(object.displayName,
          specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.email;
    if (value != null) {
      result
        ..add('email')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  GWorkspaceMembersData_viewer_workspaces_members__asUser deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result =
        GWorkspaceMembersData_viewer_workspaces_members__asUserBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'id':
          result.id = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'displayName':
          result.displayName = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'email':
          result.email = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
      }
    }

    return result.build();
  }
}

class _$GCreateWorkspaceData extends GCreateWorkspaceData {
  @override
  final String G__typename;
  @override
  final GCreateWorkspaceData_createWorkspace createWorkspace;

  factory _$GCreateWorkspaceData(
          [void Function(GCreateWorkspaceDataBuilder)? updates]) =>
      (GCreateWorkspaceDataBuilder()..update(updates))._build();

  _$GCreateWorkspaceData._(
      {required this.G__typename, required this.createWorkspace})
      : super._();
  @override
  GCreateWorkspaceData rebuild(
          void Function(GCreateWorkspaceDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GCreateWorkspaceDataBuilder toBuilder() =>
      GCreateWorkspaceDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GCreateWorkspaceData &&
        G__typename == other.G__typename &&
        createWorkspace == other.createWorkspace;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, createWorkspace.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GCreateWorkspaceData')
          ..add('G__typename', G__typename)
          ..add('createWorkspace', createWorkspace))
        .toString();
  }
}

class GCreateWorkspaceDataBuilder
    implements Builder<GCreateWorkspaceData, GCreateWorkspaceDataBuilder> {
  _$GCreateWorkspaceData? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  GCreateWorkspaceData_createWorkspaceBuilder? _createWorkspace;
  GCreateWorkspaceData_createWorkspaceBuilder get createWorkspace =>
      _$this._createWorkspace ??= GCreateWorkspaceData_createWorkspaceBuilder();
  set createWorkspace(
          GCreateWorkspaceData_createWorkspaceBuilder? createWorkspace) =>
      _$this._createWorkspace = createWorkspace;

  GCreateWorkspaceDataBuilder() {
    GCreateWorkspaceData._initializeBuilder(this);
  }

  GCreateWorkspaceDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _createWorkspace = $v.createWorkspace.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GCreateWorkspaceData other) {
    _$v = other as _$GCreateWorkspaceData;
  }

  @override
  void update(void Function(GCreateWorkspaceDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GCreateWorkspaceData build() => _build();

  _$GCreateWorkspaceData _build() {
    _$GCreateWorkspaceData _$result;
    try {
      _$result = _$v ??
          _$GCreateWorkspaceData._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename, r'GCreateWorkspaceData', 'G__typename'),
            createWorkspace: createWorkspace.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'createWorkspace';
        createWorkspace.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GCreateWorkspaceData', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GCreateWorkspaceData_createWorkspace
    extends GCreateWorkspaceData_createWorkspace {
  @override
  final String G__typename;
  @override
  final String id;
  @override
  final String displayName;
  @override
  final int retentionWindowDays;
  @override
  final _i2.GPermissionBundle? myAccess;
  @override
  final GCreateWorkspaceData_createWorkspace_rootTag rootTag;

  factory _$GCreateWorkspaceData_createWorkspace(
          [void Function(GCreateWorkspaceData_createWorkspaceBuilder)?
              updates]) =>
      (GCreateWorkspaceData_createWorkspaceBuilder()..update(updates))._build();

  _$GCreateWorkspaceData_createWorkspace._(
      {required this.G__typename,
      required this.id,
      required this.displayName,
      required this.retentionWindowDays,
      this.myAccess,
      required this.rootTag})
      : super._();
  @override
  GCreateWorkspaceData_createWorkspace rebuild(
          void Function(GCreateWorkspaceData_createWorkspaceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GCreateWorkspaceData_createWorkspaceBuilder toBuilder() =>
      GCreateWorkspaceData_createWorkspaceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GCreateWorkspaceData_createWorkspace &&
        G__typename == other.G__typename &&
        id == other.id &&
        displayName == other.displayName &&
        retentionWindowDays == other.retentionWindowDays &&
        myAccess == other.myAccess &&
        rootTag == other.rootTag;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jc(_$hash, retentionWindowDays.hashCode);
    _$hash = $jc(_$hash, myAccess.hashCode);
    _$hash = $jc(_$hash, rootTag.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GCreateWorkspaceData_createWorkspace')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('displayName', displayName)
          ..add('retentionWindowDays', retentionWindowDays)
          ..add('myAccess', myAccess)
          ..add('rootTag', rootTag))
        .toString();
  }
}

class GCreateWorkspaceData_createWorkspaceBuilder
    implements
        Builder<GCreateWorkspaceData_createWorkspace,
            GCreateWorkspaceData_createWorkspaceBuilder> {
  _$GCreateWorkspaceData_createWorkspace? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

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

  _i2.GPermissionBundle? _myAccess;
  _i2.GPermissionBundle? get myAccess => _$this._myAccess;
  set myAccess(_i2.GPermissionBundle? myAccess) => _$this._myAccess = myAccess;

  GCreateWorkspaceData_createWorkspace_rootTagBuilder? _rootTag;
  GCreateWorkspaceData_createWorkspace_rootTagBuilder get rootTag =>
      _$this._rootTag ??= GCreateWorkspaceData_createWorkspace_rootTagBuilder();
  set rootTag(GCreateWorkspaceData_createWorkspace_rootTagBuilder? rootTag) =>
      _$this._rootTag = rootTag;

  GCreateWorkspaceData_createWorkspaceBuilder() {
    GCreateWorkspaceData_createWorkspace._initializeBuilder(this);
  }

  GCreateWorkspaceData_createWorkspaceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _displayName = $v.displayName;
      _retentionWindowDays = $v.retentionWindowDays;
      _myAccess = $v.myAccess;
      _rootTag = $v.rootTag.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GCreateWorkspaceData_createWorkspace other) {
    _$v = other as _$GCreateWorkspaceData_createWorkspace;
  }

  @override
  void update(
      void Function(GCreateWorkspaceData_createWorkspaceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GCreateWorkspaceData_createWorkspace build() => _build();

  _$GCreateWorkspaceData_createWorkspace _build() {
    _$GCreateWorkspaceData_createWorkspace _$result;
    try {
      _$result = _$v ??
          _$GCreateWorkspaceData_createWorkspace._(
            G__typename: BuiltValueNullFieldError.checkNotNull(G__typename,
                r'GCreateWorkspaceData_createWorkspace', 'G__typename'),
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'GCreateWorkspaceData_createWorkspace', 'id'),
            displayName: BuiltValueNullFieldError.checkNotNull(displayName,
                r'GCreateWorkspaceData_createWorkspace', 'displayName'),
            retentionWindowDays: BuiltValueNullFieldError.checkNotNull(
                retentionWindowDays,
                r'GCreateWorkspaceData_createWorkspace',
                'retentionWindowDays'),
            myAccess: myAccess,
            rootTag: rootTag.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'rootTag';
        rootTag.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GCreateWorkspaceData_createWorkspace',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GCreateWorkspaceData_createWorkspace_rootTag
    extends GCreateWorkspaceData_createWorkspace_rootTag {
  @override
  final String G__typename;
  @override
  final String id;
  @override
  final String slug;
  @override
  final String displayName;

  factory _$GCreateWorkspaceData_createWorkspace_rootTag(
          [void Function(GCreateWorkspaceData_createWorkspace_rootTagBuilder)?
              updates]) =>
      (GCreateWorkspaceData_createWorkspace_rootTagBuilder()..update(updates))
          ._build();

  _$GCreateWorkspaceData_createWorkspace_rootTag._(
      {required this.G__typename,
      required this.id,
      required this.slug,
      required this.displayName})
      : super._();
  @override
  GCreateWorkspaceData_createWorkspace_rootTag rebuild(
          void Function(GCreateWorkspaceData_createWorkspace_rootTagBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GCreateWorkspaceData_createWorkspace_rootTagBuilder toBuilder() =>
      GCreateWorkspaceData_createWorkspace_rootTagBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GCreateWorkspaceData_createWorkspace_rootTag &&
        G__typename == other.G__typename &&
        id == other.id &&
        slug == other.slug &&
        displayName == other.displayName;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, slug.hashCode);
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GCreateWorkspaceData_createWorkspace_rootTag')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('slug', slug)
          ..add('displayName', displayName))
        .toString();
  }
}

class GCreateWorkspaceData_createWorkspace_rootTagBuilder
    implements
        Builder<GCreateWorkspaceData_createWorkspace_rootTag,
            GCreateWorkspaceData_createWorkspace_rootTagBuilder> {
  _$GCreateWorkspaceData_createWorkspace_rootTag? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _slug;
  String? get slug => _$this._slug;
  set slug(String? slug) => _$this._slug = slug;

  String? _displayName;
  String? get displayName => _$this._displayName;
  set displayName(String? displayName) => _$this._displayName = displayName;

  GCreateWorkspaceData_createWorkspace_rootTagBuilder() {
    GCreateWorkspaceData_createWorkspace_rootTag._initializeBuilder(this);
  }

  GCreateWorkspaceData_createWorkspace_rootTagBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _slug = $v.slug;
      _displayName = $v.displayName;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GCreateWorkspaceData_createWorkspace_rootTag other) {
    _$v = other as _$GCreateWorkspaceData_createWorkspace_rootTag;
  }

  @override
  void update(
      void Function(GCreateWorkspaceData_createWorkspace_rootTagBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GCreateWorkspaceData_createWorkspace_rootTag build() => _build();

  _$GCreateWorkspaceData_createWorkspace_rootTag _build() {
    final _$result = _$v ??
        _$GCreateWorkspaceData_createWorkspace_rootTag._(
          G__typename: BuiltValueNullFieldError.checkNotNull(G__typename,
              r'GCreateWorkspaceData_createWorkspace_rootTag', 'G__typename'),
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'GCreateWorkspaceData_createWorkspace_rootTag', 'id'),
          slug: BuiltValueNullFieldError.checkNotNull(
              slug, r'GCreateWorkspaceData_createWorkspace_rootTag', 'slug'),
          displayName: BuiltValueNullFieldError.checkNotNull(displayName,
              r'GCreateWorkspaceData_createWorkspace_rootTag', 'displayName'),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GUpdateWorkspaceData extends GUpdateWorkspaceData {
  @override
  final String G__typename;
  @override
  final GUpdateWorkspaceData_updateWorkspace updateWorkspace;

  factory _$GUpdateWorkspaceData(
          [void Function(GUpdateWorkspaceDataBuilder)? updates]) =>
      (GUpdateWorkspaceDataBuilder()..update(updates))._build();

  _$GUpdateWorkspaceData._(
      {required this.G__typename, required this.updateWorkspace})
      : super._();
  @override
  GUpdateWorkspaceData rebuild(
          void Function(GUpdateWorkspaceDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GUpdateWorkspaceDataBuilder toBuilder() =>
      GUpdateWorkspaceDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GUpdateWorkspaceData &&
        G__typename == other.G__typename &&
        updateWorkspace == other.updateWorkspace;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, updateWorkspace.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GUpdateWorkspaceData')
          ..add('G__typename', G__typename)
          ..add('updateWorkspace', updateWorkspace))
        .toString();
  }
}

class GUpdateWorkspaceDataBuilder
    implements Builder<GUpdateWorkspaceData, GUpdateWorkspaceDataBuilder> {
  _$GUpdateWorkspaceData? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  GUpdateWorkspaceData_updateWorkspaceBuilder? _updateWorkspace;
  GUpdateWorkspaceData_updateWorkspaceBuilder get updateWorkspace =>
      _$this._updateWorkspace ??= GUpdateWorkspaceData_updateWorkspaceBuilder();
  set updateWorkspace(
          GUpdateWorkspaceData_updateWorkspaceBuilder? updateWorkspace) =>
      _$this._updateWorkspace = updateWorkspace;

  GUpdateWorkspaceDataBuilder() {
    GUpdateWorkspaceData._initializeBuilder(this);
  }

  GUpdateWorkspaceDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _updateWorkspace = $v.updateWorkspace.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GUpdateWorkspaceData other) {
    _$v = other as _$GUpdateWorkspaceData;
  }

  @override
  void update(void Function(GUpdateWorkspaceDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GUpdateWorkspaceData build() => _build();

  _$GUpdateWorkspaceData _build() {
    _$GUpdateWorkspaceData _$result;
    try {
      _$result = _$v ??
          _$GUpdateWorkspaceData._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename, r'GUpdateWorkspaceData', 'G__typename'),
            updateWorkspace: updateWorkspace.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'updateWorkspace';
        updateWorkspace.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GUpdateWorkspaceData', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GUpdateWorkspaceData_updateWorkspace
    extends GUpdateWorkspaceData_updateWorkspace {
  @override
  final String G__typename;
  @override
  final String id;
  @override
  final String displayName;
  @override
  final int retentionWindowDays;
  @override
  final _i2.GPermissionBundle? myAccess;

  factory _$GUpdateWorkspaceData_updateWorkspace(
          [void Function(GUpdateWorkspaceData_updateWorkspaceBuilder)?
              updates]) =>
      (GUpdateWorkspaceData_updateWorkspaceBuilder()..update(updates))._build();

  _$GUpdateWorkspaceData_updateWorkspace._(
      {required this.G__typename,
      required this.id,
      required this.displayName,
      required this.retentionWindowDays,
      this.myAccess})
      : super._();
  @override
  GUpdateWorkspaceData_updateWorkspace rebuild(
          void Function(GUpdateWorkspaceData_updateWorkspaceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GUpdateWorkspaceData_updateWorkspaceBuilder toBuilder() =>
      GUpdateWorkspaceData_updateWorkspaceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GUpdateWorkspaceData_updateWorkspace &&
        G__typename == other.G__typename &&
        id == other.id &&
        displayName == other.displayName &&
        retentionWindowDays == other.retentionWindowDays &&
        myAccess == other.myAccess;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jc(_$hash, retentionWindowDays.hashCode);
    _$hash = $jc(_$hash, myAccess.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GUpdateWorkspaceData_updateWorkspace')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('displayName', displayName)
          ..add('retentionWindowDays', retentionWindowDays)
          ..add('myAccess', myAccess))
        .toString();
  }
}

class GUpdateWorkspaceData_updateWorkspaceBuilder
    implements
        Builder<GUpdateWorkspaceData_updateWorkspace,
            GUpdateWorkspaceData_updateWorkspaceBuilder> {
  _$GUpdateWorkspaceData_updateWorkspace? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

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

  _i2.GPermissionBundle? _myAccess;
  _i2.GPermissionBundle? get myAccess => _$this._myAccess;
  set myAccess(_i2.GPermissionBundle? myAccess) => _$this._myAccess = myAccess;

  GUpdateWorkspaceData_updateWorkspaceBuilder() {
    GUpdateWorkspaceData_updateWorkspace._initializeBuilder(this);
  }

  GUpdateWorkspaceData_updateWorkspaceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _displayName = $v.displayName;
      _retentionWindowDays = $v.retentionWindowDays;
      _myAccess = $v.myAccess;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GUpdateWorkspaceData_updateWorkspace other) {
    _$v = other as _$GUpdateWorkspaceData_updateWorkspace;
  }

  @override
  void update(
      void Function(GUpdateWorkspaceData_updateWorkspaceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GUpdateWorkspaceData_updateWorkspace build() => _build();

  _$GUpdateWorkspaceData_updateWorkspace _build() {
    final _$result = _$v ??
        _$GUpdateWorkspaceData_updateWorkspace._(
          G__typename: BuiltValueNullFieldError.checkNotNull(G__typename,
              r'GUpdateWorkspaceData_updateWorkspace', 'G__typename'),
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'GUpdateWorkspaceData_updateWorkspace', 'id'),
          displayName: BuiltValueNullFieldError.checkNotNull(displayName,
              r'GUpdateWorkspaceData_updateWorkspace', 'displayName'),
          retentionWindowDays: BuiltValueNullFieldError.checkNotNull(
              retentionWindowDays,
              r'GUpdateWorkspaceData_updateWorkspace',
              'retentionWindowDays'),
          myAccess: myAccess,
        );
    replace(_$result);
    return _$result;
  }
}

class _$GAddWorkspaceMemberData extends GAddWorkspaceMemberData {
  @override
  final String G__typename;
  @override
  final GAddWorkspaceMemberData_addWorkspaceMember addWorkspaceMember;

  factory _$GAddWorkspaceMemberData(
          [void Function(GAddWorkspaceMemberDataBuilder)? updates]) =>
      (GAddWorkspaceMemberDataBuilder()..update(updates))._build();

  _$GAddWorkspaceMemberData._(
      {required this.G__typename, required this.addWorkspaceMember})
      : super._();
  @override
  GAddWorkspaceMemberData rebuild(
          void Function(GAddWorkspaceMemberDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GAddWorkspaceMemberDataBuilder toBuilder() =>
      GAddWorkspaceMemberDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GAddWorkspaceMemberData &&
        G__typename == other.G__typename &&
        addWorkspaceMember == other.addWorkspaceMember;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, addWorkspaceMember.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GAddWorkspaceMemberData')
          ..add('G__typename', G__typename)
          ..add('addWorkspaceMember', addWorkspaceMember))
        .toString();
  }
}

class GAddWorkspaceMemberDataBuilder
    implements
        Builder<GAddWorkspaceMemberData, GAddWorkspaceMemberDataBuilder> {
  _$GAddWorkspaceMemberData? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  GAddWorkspaceMemberData_addWorkspaceMemberBuilder? _addWorkspaceMember;
  GAddWorkspaceMemberData_addWorkspaceMemberBuilder get addWorkspaceMember =>
      _$this._addWorkspaceMember ??=
          GAddWorkspaceMemberData_addWorkspaceMemberBuilder();
  set addWorkspaceMember(
          GAddWorkspaceMemberData_addWorkspaceMemberBuilder?
              addWorkspaceMember) =>
      _$this._addWorkspaceMember = addWorkspaceMember;

  GAddWorkspaceMemberDataBuilder() {
    GAddWorkspaceMemberData._initializeBuilder(this);
  }

  GAddWorkspaceMemberDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _addWorkspaceMember = $v.addWorkspaceMember.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GAddWorkspaceMemberData other) {
    _$v = other as _$GAddWorkspaceMemberData;
  }

  @override
  void update(void Function(GAddWorkspaceMemberDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GAddWorkspaceMemberData build() => _build();

  _$GAddWorkspaceMemberData _build() {
    _$GAddWorkspaceMemberData _$result;
    try {
      _$result = _$v ??
          _$GAddWorkspaceMemberData._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename, r'GAddWorkspaceMemberData', 'G__typename'),
            addWorkspaceMember: addWorkspaceMember.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'addWorkspaceMember';
        addWorkspaceMember.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GAddWorkspaceMemberData', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GAddWorkspaceMemberData_addWorkspaceMember
    extends GAddWorkspaceMemberData_addWorkspaceMember {
  @override
  final String G__typename;
  @override
  final String id;
  @override
  final BuiltList<GAddWorkspaceMemberData_addWorkspaceMember_members> members;

  factory _$GAddWorkspaceMemberData_addWorkspaceMember(
          [void Function(GAddWorkspaceMemberData_addWorkspaceMemberBuilder)?
              updates]) =>
      (GAddWorkspaceMemberData_addWorkspaceMemberBuilder()..update(updates))
          ._build();

  _$GAddWorkspaceMemberData_addWorkspaceMember._(
      {required this.G__typename, required this.id, required this.members})
      : super._();
  @override
  GAddWorkspaceMemberData_addWorkspaceMember rebuild(
          void Function(GAddWorkspaceMemberData_addWorkspaceMemberBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GAddWorkspaceMemberData_addWorkspaceMemberBuilder toBuilder() =>
      GAddWorkspaceMemberData_addWorkspaceMemberBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GAddWorkspaceMemberData_addWorkspaceMember &&
        G__typename == other.G__typename &&
        id == other.id &&
        members == other.members;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, members.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GAddWorkspaceMemberData_addWorkspaceMember')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('members', members))
        .toString();
  }
}

class GAddWorkspaceMemberData_addWorkspaceMemberBuilder
    implements
        Builder<GAddWorkspaceMemberData_addWorkspaceMember,
            GAddWorkspaceMemberData_addWorkspaceMemberBuilder> {
  _$GAddWorkspaceMemberData_addWorkspaceMember? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  ListBuilder<GAddWorkspaceMemberData_addWorkspaceMember_members>? _members;
  ListBuilder<GAddWorkspaceMemberData_addWorkspaceMember_members> get members =>
      _$this._members ??=
          ListBuilder<GAddWorkspaceMemberData_addWorkspaceMember_members>();
  set members(
          ListBuilder<GAddWorkspaceMemberData_addWorkspaceMember_members>?
              members) =>
      _$this._members = members;

  GAddWorkspaceMemberData_addWorkspaceMemberBuilder() {
    GAddWorkspaceMemberData_addWorkspaceMember._initializeBuilder(this);
  }

  GAddWorkspaceMemberData_addWorkspaceMemberBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _members = $v.members.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GAddWorkspaceMemberData_addWorkspaceMember other) {
    _$v = other as _$GAddWorkspaceMemberData_addWorkspaceMember;
  }

  @override
  void update(
      void Function(GAddWorkspaceMemberData_addWorkspaceMemberBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GAddWorkspaceMemberData_addWorkspaceMember build() => _build();

  _$GAddWorkspaceMemberData_addWorkspaceMember _build() {
    _$GAddWorkspaceMemberData_addWorkspaceMember _$result;
    try {
      _$result = _$v ??
          _$GAddWorkspaceMemberData_addWorkspaceMember._(
            G__typename: BuiltValueNullFieldError.checkNotNull(G__typename,
                r'GAddWorkspaceMemberData_addWorkspaceMember', 'G__typename'),
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'GAddWorkspaceMemberData_addWorkspaceMember', 'id'),
            members: members.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'members';
        members.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GAddWorkspaceMemberData_addWorkspaceMember',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GAddWorkspaceMemberData_addWorkspaceMember_members
    extends GAddWorkspaceMemberData_addWorkspaceMember_members {
  @override
  final String G__typename;
  @override
  final String id;
  @override
  final String displayName;

  factory _$GAddWorkspaceMemberData_addWorkspaceMember_members(
          [void Function(
                  GAddWorkspaceMemberData_addWorkspaceMember_membersBuilder)?
              updates]) =>
      (GAddWorkspaceMemberData_addWorkspaceMember_membersBuilder()
            ..update(updates))
          ._build();

  _$GAddWorkspaceMemberData_addWorkspaceMember_members._(
      {required this.G__typename, required this.id, required this.displayName})
      : super._();
  @override
  GAddWorkspaceMemberData_addWorkspaceMember_members rebuild(
          void Function(
                  GAddWorkspaceMemberData_addWorkspaceMember_membersBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GAddWorkspaceMemberData_addWorkspaceMember_membersBuilder toBuilder() =>
      GAddWorkspaceMemberData_addWorkspaceMember_membersBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GAddWorkspaceMemberData_addWorkspaceMember_members &&
        G__typename == other.G__typename &&
        id == other.id &&
        displayName == other.displayName;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GAddWorkspaceMemberData_addWorkspaceMember_members')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('displayName', displayName))
        .toString();
  }
}

class GAddWorkspaceMemberData_addWorkspaceMember_membersBuilder
    implements
        Builder<GAddWorkspaceMemberData_addWorkspaceMember_members,
            GAddWorkspaceMemberData_addWorkspaceMember_membersBuilder> {
  _$GAddWorkspaceMemberData_addWorkspaceMember_members? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _displayName;
  String? get displayName => _$this._displayName;
  set displayName(String? displayName) => _$this._displayName = displayName;

  GAddWorkspaceMemberData_addWorkspaceMember_membersBuilder() {
    GAddWorkspaceMemberData_addWorkspaceMember_members._initializeBuilder(this);
  }

  GAddWorkspaceMemberData_addWorkspaceMember_membersBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _displayName = $v.displayName;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GAddWorkspaceMemberData_addWorkspaceMember_members other) {
    _$v = other as _$GAddWorkspaceMemberData_addWorkspaceMember_members;
  }

  @override
  void update(
      void Function(GAddWorkspaceMemberData_addWorkspaceMember_membersBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GAddWorkspaceMemberData_addWorkspaceMember_members build() => _build();

  _$GAddWorkspaceMemberData_addWorkspaceMember_members _build() {
    final _$result = _$v ??
        _$GAddWorkspaceMemberData_addWorkspaceMember_members._(
          G__typename: BuiltValueNullFieldError.checkNotNull(
              G__typename,
              r'GAddWorkspaceMemberData_addWorkspaceMember_members',
              'G__typename'),
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'GAddWorkspaceMemberData_addWorkspaceMember_members', 'id'),
          displayName: BuiltValueNullFieldError.checkNotNull(
              displayName,
              r'GAddWorkspaceMemberData_addWorkspaceMember_members',
              'displayName'),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GRemoveWorkspaceMemberData extends GRemoveWorkspaceMemberData {
  @override
  final String G__typename;
  @override
  final GRemoveWorkspaceMemberData_removeWorkspaceMember removeWorkspaceMember;

  factory _$GRemoveWorkspaceMemberData(
          [void Function(GRemoveWorkspaceMemberDataBuilder)? updates]) =>
      (GRemoveWorkspaceMemberDataBuilder()..update(updates))._build();

  _$GRemoveWorkspaceMemberData._(
      {required this.G__typename, required this.removeWorkspaceMember})
      : super._();
  @override
  GRemoveWorkspaceMemberData rebuild(
          void Function(GRemoveWorkspaceMemberDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GRemoveWorkspaceMemberDataBuilder toBuilder() =>
      GRemoveWorkspaceMemberDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GRemoveWorkspaceMemberData &&
        G__typename == other.G__typename &&
        removeWorkspaceMember == other.removeWorkspaceMember;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, removeWorkspaceMember.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GRemoveWorkspaceMemberData')
          ..add('G__typename', G__typename)
          ..add('removeWorkspaceMember', removeWorkspaceMember))
        .toString();
  }
}

class GRemoveWorkspaceMemberDataBuilder
    implements
        Builder<GRemoveWorkspaceMemberData, GRemoveWorkspaceMemberDataBuilder> {
  _$GRemoveWorkspaceMemberData? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  GRemoveWorkspaceMemberData_removeWorkspaceMemberBuilder?
      _removeWorkspaceMember;
  GRemoveWorkspaceMemberData_removeWorkspaceMemberBuilder
      get removeWorkspaceMember => _$this._removeWorkspaceMember ??=
          GRemoveWorkspaceMemberData_removeWorkspaceMemberBuilder();
  set removeWorkspaceMember(
          GRemoveWorkspaceMemberData_removeWorkspaceMemberBuilder?
              removeWorkspaceMember) =>
      _$this._removeWorkspaceMember = removeWorkspaceMember;

  GRemoveWorkspaceMemberDataBuilder() {
    GRemoveWorkspaceMemberData._initializeBuilder(this);
  }

  GRemoveWorkspaceMemberDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _removeWorkspaceMember = $v.removeWorkspaceMember.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GRemoveWorkspaceMemberData other) {
    _$v = other as _$GRemoveWorkspaceMemberData;
  }

  @override
  void update(void Function(GRemoveWorkspaceMemberDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GRemoveWorkspaceMemberData build() => _build();

  _$GRemoveWorkspaceMemberData _build() {
    _$GRemoveWorkspaceMemberData _$result;
    try {
      _$result = _$v ??
          _$GRemoveWorkspaceMemberData._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename, r'GRemoveWorkspaceMemberData', 'G__typename'),
            removeWorkspaceMember: removeWorkspaceMember.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'removeWorkspaceMember';
        removeWorkspaceMember.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GRemoveWorkspaceMemberData', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GRemoveWorkspaceMemberData_removeWorkspaceMember
    extends GRemoveWorkspaceMemberData_removeWorkspaceMember {
  @override
  final String G__typename;
  @override
  final String id;
  @override
  final BuiltList<GRemoveWorkspaceMemberData_removeWorkspaceMember_members>
      members;

  factory _$GRemoveWorkspaceMemberData_removeWorkspaceMember(
          [void Function(
                  GRemoveWorkspaceMemberData_removeWorkspaceMemberBuilder)?
              updates]) =>
      (GRemoveWorkspaceMemberData_removeWorkspaceMemberBuilder()
            ..update(updates))
          ._build();

  _$GRemoveWorkspaceMemberData_removeWorkspaceMember._(
      {required this.G__typename, required this.id, required this.members})
      : super._();
  @override
  GRemoveWorkspaceMemberData_removeWorkspaceMember rebuild(
          void Function(GRemoveWorkspaceMemberData_removeWorkspaceMemberBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GRemoveWorkspaceMemberData_removeWorkspaceMemberBuilder toBuilder() =>
      GRemoveWorkspaceMemberData_removeWorkspaceMemberBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GRemoveWorkspaceMemberData_removeWorkspaceMember &&
        G__typename == other.G__typename &&
        id == other.id &&
        members == other.members;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, members.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GRemoveWorkspaceMemberData_removeWorkspaceMember')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('members', members))
        .toString();
  }
}

class GRemoveWorkspaceMemberData_removeWorkspaceMemberBuilder
    implements
        Builder<GRemoveWorkspaceMemberData_removeWorkspaceMember,
            GRemoveWorkspaceMemberData_removeWorkspaceMemberBuilder> {
  _$GRemoveWorkspaceMemberData_removeWorkspaceMember? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  ListBuilder<GRemoveWorkspaceMemberData_removeWorkspaceMember_members>?
      _members;
  ListBuilder<GRemoveWorkspaceMemberData_removeWorkspaceMember_members>
      get members => _$this._members ??= ListBuilder<
          GRemoveWorkspaceMemberData_removeWorkspaceMember_members>();
  set members(
          ListBuilder<GRemoveWorkspaceMemberData_removeWorkspaceMember_members>?
              members) =>
      _$this._members = members;

  GRemoveWorkspaceMemberData_removeWorkspaceMemberBuilder() {
    GRemoveWorkspaceMemberData_removeWorkspaceMember._initializeBuilder(this);
  }

  GRemoveWorkspaceMemberData_removeWorkspaceMemberBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _members = $v.members.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GRemoveWorkspaceMemberData_removeWorkspaceMember other) {
    _$v = other as _$GRemoveWorkspaceMemberData_removeWorkspaceMember;
  }

  @override
  void update(
      void Function(GRemoveWorkspaceMemberData_removeWorkspaceMemberBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GRemoveWorkspaceMemberData_removeWorkspaceMember build() => _build();

  _$GRemoveWorkspaceMemberData_removeWorkspaceMember _build() {
    _$GRemoveWorkspaceMemberData_removeWorkspaceMember _$result;
    try {
      _$result = _$v ??
          _$GRemoveWorkspaceMemberData_removeWorkspaceMember._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename,
                r'GRemoveWorkspaceMemberData_removeWorkspaceMember',
                'G__typename'),
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'GRemoveWorkspaceMemberData_removeWorkspaceMember', 'id'),
            members: members.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'members';
        members.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GRemoveWorkspaceMemberData_removeWorkspaceMember',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GRemoveWorkspaceMemberData_removeWorkspaceMember_members
    extends GRemoveWorkspaceMemberData_removeWorkspaceMember_members {
  @override
  final String G__typename;
  @override
  final String id;
  @override
  final String displayName;

  factory _$GRemoveWorkspaceMemberData_removeWorkspaceMember_members(
          [void Function(
                  GRemoveWorkspaceMemberData_removeWorkspaceMember_membersBuilder)?
              updates]) =>
      (GRemoveWorkspaceMemberData_removeWorkspaceMember_membersBuilder()
            ..update(updates))
          ._build();

  _$GRemoveWorkspaceMemberData_removeWorkspaceMember_members._(
      {required this.G__typename, required this.id, required this.displayName})
      : super._();
  @override
  GRemoveWorkspaceMemberData_removeWorkspaceMember_members rebuild(
          void Function(
                  GRemoveWorkspaceMemberData_removeWorkspaceMember_membersBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GRemoveWorkspaceMemberData_removeWorkspaceMember_membersBuilder toBuilder() =>
      GRemoveWorkspaceMemberData_removeWorkspaceMember_membersBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GRemoveWorkspaceMemberData_removeWorkspaceMember_members &&
        G__typename == other.G__typename &&
        id == other.id &&
        displayName == other.displayName;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GRemoveWorkspaceMemberData_removeWorkspaceMember_members')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('displayName', displayName))
        .toString();
  }
}

class GRemoveWorkspaceMemberData_removeWorkspaceMember_membersBuilder
    implements
        Builder<GRemoveWorkspaceMemberData_removeWorkspaceMember_members,
            GRemoveWorkspaceMemberData_removeWorkspaceMember_membersBuilder> {
  _$GRemoveWorkspaceMemberData_removeWorkspaceMember_members? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _displayName;
  String? get displayName => _$this._displayName;
  set displayName(String? displayName) => _$this._displayName = displayName;

  GRemoveWorkspaceMemberData_removeWorkspaceMember_membersBuilder() {
    GRemoveWorkspaceMemberData_removeWorkspaceMember_members._initializeBuilder(
        this);
  }

  GRemoveWorkspaceMemberData_removeWorkspaceMember_membersBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _displayName = $v.displayName;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GRemoveWorkspaceMemberData_removeWorkspaceMember_members other) {
    _$v = other as _$GRemoveWorkspaceMemberData_removeWorkspaceMember_members;
  }

  @override
  void update(
      void Function(
              GRemoveWorkspaceMemberData_removeWorkspaceMember_membersBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GRemoveWorkspaceMemberData_removeWorkspaceMember_members build() => _build();

  _$GRemoveWorkspaceMemberData_removeWorkspaceMember_members _build() {
    final _$result = _$v ??
        _$GRemoveWorkspaceMemberData_removeWorkspaceMember_members._(
          G__typename: BuiltValueNullFieldError.checkNotNull(
              G__typename,
              r'GRemoveWorkspaceMemberData_removeWorkspaceMember_members',
              'G__typename'),
          id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'GRemoveWorkspaceMemberData_removeWorkspaceMember_members',
              'id'),
          displayName: BuiltValueNullFieldError.checkNotNull(
              displayName,
              r'GRemoveWorkspaceMemberData_removeWorkspaceMember_members',
              'displayName'),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GWorkspaceMembersData extends GWorkspaceMembersData {
  @override
  final String G__typename;
  @override
  final GWorkspaceMembersData_viewer? viewer;

  factory _$GWorkspaceMembersData(
          [void Function(GWorkspaceMembersDataBuilder)? updates]) =>
      (GWorkspaceMembersDataBuilder()..update(updates))._build();

  _$GWorkspaceMembersData._({required this.G__typename, this.viewer})
      : super._();
  @override
  GWorkspaceMembersData rebuild(
          void Function(GWorkspaceMembersDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GWorkspaceMembersDataBuilder toBuilder() =>
      GWorkspaceMembersDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GWorkspaceMembersData &&
        G__typename == other.G__typename &&
        viewer == other.viewer;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, viewer.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GWorkspaceMembersData')
          ..add('G__typename', G__typename)
          ..add('viewer', viewer))
        .toString();
  }
}

class GWorkspaceMembersDataBuilder
    implements Builder<GWorkspaceMembersData, GWorkspaceMembersDataBuilder> {
  _$GWorkspaceMembersData? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  GWorkspaceMembersData_viewerBuilder? _viewer;
  GWorkspaceMembersData_viewerBuilder get viewer =>
      _$this._viewer ??= GWorkspaceMembersData_viewerBuilder();
  set viewer(GWorkspaceMembersData_viewerBuilder? viewer) =>
      _$this._viewer = viewer;

  GWorkspaceMembersDataBuilder() {
    GWorkspaceMembersData._initializeBuilder(this);
  }

  GWorkspaceMembersDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _viewer = $v.viewer?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GWorkspaceMembersData other) {
    _$v = other as _$GWorkspaceMembersData;
  }

  @override
  void update(void Function(GWorkspaceMembersDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GWorkspaceMembersData build() => _build();

  _$GWorkspaceMembersData _build() {
    _$GWorkspaceMembersData _$result;
    try {
      _$result = _$v ??
          _$GWorkspaceMembersData._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename, r'GWorkspaceMembersData', 'G__typename'),
            viewer: _viewer?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'viewer';
        _viewer?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GWorkspaceMembersData', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GWorkspaceMembersData_viewer extends GWorkspaceMembersData_viewer {
  @override
  final String G__typename;
  @override
  final BuiltList<GWorkspaceMembersData_viewer_workspaces> workspaces;

  factory _$GWorkspaceMembersData_viewer(
          [void Function(GWorkspaceMembersData_viewerBuilder)? updates]) =>
      (GWorkspaceMembersData_viewerBuilder()..update(updates))._build();

  _$GWorkspaceMembersData_viewer._(
      {required this.G__typename, required this.workspaces})
      : super._();
  @override
  GWorkspaceMembersData_viewer rebuild(
          void Function(GWorkspaceMembersData_viewerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GWorkspaceMembersData_viewerBuilder toBuilder() =>
      GWorkspaceMembersData_viewerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GWorkspaceMembersData_viewer &&
        G__typename == other.G__typename &&
        workspaces == other.workspaces;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, workspaces.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GWorkspaceMembersData_viewer')
          ..add('G__typename', G__typename)
          ..add('workspaces', workspaces))
        .toString();
  }
}

class GWorkspaceMembersData_viewerBuilder
    implements
        Builder<GWorkspaceMembersData_viewer,
            GWorkspaceMembersData_viewerBuilder> {
  _$GWorkspaceMembersData_viewer? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  ListBuilder<GWorkspaceMembersData_viewer_workspaces>? _workspaces;
  ListBuilder<GWorkspaceMembersData_viewer_workspaces> get workspaces =>
      _$this._workspaces ??=
          ListBuilder<GWorkspaceMembersData_viewer_workspaces>();
  set workspaces(
          ListBuilder<GWorkspaceMembersData_viewer_workspaces>? workspaces) =>
      _$this._workspaces = workspaces;

  GWorkspaceMembersData_viewerBuilder() {
    GWorkspaceMembersData_viewer._initializeBuilder(this);
  }

  GWorkspaceMembersData_viewerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _workspaces = $v.workspaces.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GWorkspaceMembersData_viewer other) {
    _$v = other as _$GWorkspaceMembersData_viewer;
  }

  @override
  void update(void Function(GWorkspaceMembersData_viewerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GWorkspaceMembersData_viewer build() => _build();

  _$GWorkspaceMembersData_viewer _build() {
    _$GWorkspaceMembersData_viewer _$result;
    try {
      _$result = _$v ??
          _$GWorkspaceMembersData_viewer._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename, r'GWorkspaceMembersData_viewer', 'G__typename'),
            workspaces: workspaces.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'workspaces';
        workspaces.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GWorkspaceMembersData_viewer', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GWorkspaceMembersData_viewer_workspaces
    extends GWorkspaceMembersData_viewer_workspaces {
  @override
  final String G__typename;
  @override
  final String id;
  @override
  final String displayName;
  @override
  final BuiltList<GWorkspaceMembersData_viewer_workspaces_members> members;

  factory _$GWorkspaceMembersData_viewer_workspaces(
          [void Function(GWorkspaceMembersData_viewer_workspacesBuilder)?
              updates]) =>
      (GWorkspaceMembersData_viewer_workspacesBuilder()..update(updates))
          ._build();

  _$GWorkspaceMembersData_viewer_workspaces._(
      {required this.G__typename,
      required this.id,
      required this.displayName,
      required this.members})
      : super._();
  @override
  GWorkspaceMembersData_viewer_workspaces rebuild(
          void Function(GWorkspaceMembersData_viewer_workspacesBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GWorkspaceMembersData_viewer_workspacesBuilder toBuilder() =>
      GWorkspaceMembersData_viewer_workspacesBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GWorkspaceMembersData_viewer_workspaces &&
        G__typename == other.G__typename &&
        id == other.id &&
        displayName == other.displayName &&
        members == other.members;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jc(_$hash, members.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GWorkspaceMembersData_viewer_workspaces')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('displayName', displayName)
          ..add('members', members))
        .toString();
  }
}

class GWorkspaceMembersData_viewer_workspacesBuilder
    implements
        Builder<GWorkspaceMembersData_viewer_workspaces,
            GWorkspaceMembersData_viewer_workspacesBuilder> {
  _$GWorkspaceMembersData_viewer_workspaces? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _displayName;
  String? get displayName => _$this._displayName;
  set displayName(String? displayName) => _$this._displayName = displayName;

  ListBuilder<GWorkspaceMembersData_viewer_workspaces_members>? _members;
  ListBuilder<GWorkspaceMembersData_viewer_workspaces_members> get members =>
      _$this._members ??=
          ListBuilder<GWorkspaceMembersData_viewer_workspaces_members>();
  set members(
          ListBuilder<GWorkspaceMembersData_viewer_workspaces_members>?
              members) =>
      _$this._members = members;

  GWorkspaceMembersData_viewer_workspacesBuilder() {
    GWorkspaceMembersData_viewer_workspaces._initializeBuilder(this);
  }

  GWorkspaceMembersData_viewer_workspacesBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _displayName = $v.displayName;
      _members = $v.members.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GWorkspaceMembersData_viewer_workspaces other) {
    _$v = other as _$GWorkspaceMembersData_viewer_workspaces;
  }

  @override
  void update(
      void Function(GWorkspaceMembersData_viewer_workspacesBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GWorkspaceMembersData_viewer_workspaces build() => _build();

  _$GWorkspaceMembersData_viewer_workspaces _build() {
    _$GWorkspaceMembersData_viewer_workspaces _$result;
    try {
      _$result = _$v ??
          _$GWorkspaceMembersData_viewer_workspaces._(
            G__typename: BuiltValueNullFieldError.checkNotNull(G__typename,
                r'GWorkspaceMembersData_viewer_workspaces', 'G__typename'),
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'GWorkspaceMembersData_viewer_workspaces', 'id'),
            displayName: BuiltValueNullFieldError.checkNotNull(displayName,
                r'GWorkspaceMembersData_viewer_workspaces', 'displayName'),
            members: members.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'members';
        members.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GWorkspaceMembersData_viewer_workspaces',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

class _$GWorkspaceMembersData_viewer_workspaces_members__base
    extends GWorkspaceMembersData_viewer_workspaces_members__base {
  @override
  final String G__typename;
  @override
  final String id;
  @override
  final String displayName;

  factory _$GWorkspaceMembersData_viewer_workspaces_members__base(
          [void Function(
                  GWorkspaceMembersData_viewer_workspaces_members__baseBuilder)?
              updates]) =>
      (GWorkspaceMembersData_viewer_workspaces_members__baseBuilder()
            ..update(updates))
          ._build();

  _$GWorkspaceMembersData_viewer_workspaces_members__base._(
      {required this.G__typename, required this.id, required this.displayName})
      : super._();
  @override
  GWorkspaceMembersData_viewer_workspaces_members__base rebuild(
          void Function(
                  GWorkspaceMembersData_viewer_workspaces_members__baseBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GWorkspaceMembersData_viewer_workspaces_members__baseBuilder toBuilder() =>
      GWorkspaceMembersData_viewer_workspaces_members__baseBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GWorkspaceMembersData_viewer_workspaces_members__base &&
        G__typename == other.G__typename &&
        id == other.id &&
        displayName == other.displayName;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GWorkspaceMembersData_viewer_workspaces_members__base')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('displayName', displayName))
        .toString();
  }
}

class GWorkspaceMembersData_viewer_workspaces_members__baseBuilder
    implements
        Builder<GWorkspaceMembersData_viewer_workspaces_members__base,
            GWorkspaceMembersData_viewer_workspaces_members__baseBuilder> {
  _$GWorkspaceMembersData_viewer_workspaces_members__base? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _displayName;
  String? get displayName => _$this._displayName;
  set displayName(String? displayName) => _$this._displayName = displayName;

  GWorkspaceMembersData_viewer_workspaces_members__baseBuilder() {
    GWorkspaceMembersData_viewer_workspaces_members__base._initializeBuilder(
        this);
  }

  GWorkspaceMembersData_viewer_workspaces_members__baseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _displayName = $v.displayName;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GWorkspaceMembersData_viewer_workspaces_members__base other) {
    _$v = other as _$GWorkspaceMembersData_viewer_workspaces_members__base;
  }

  @override
  void update(
      void Function(
              GWorkspaceMembersData_viewer_workspaces_members__baseBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GWorkspaceMembersData_viewer_workspaces_members__base build() => _build();

  _$GWorkspaceMembersData_viewer_workspaces_members__base _build() {
    final _$result = _$v ??
        _$GWorkspaceMembersData_viewer_workspaces_members__base._(
          G__typename: BuiltValueNullFieldError.checkNotNull(
              G__typename,
              r'GWorkspaceMembersData_viewer_workspaces_members__base',
              'G__typename'),
          id: BuiltValueNullFieldError.checkNotNull(id,
              r'GWorkspaceMembersData_viewer_workspaces_members__base', 'id'),
          displayName: BuiltValueNullFieldError.checkNotNull(
              displayName,
              r'GWorkspaceMembersData_viewer_workspaces_members__base',
              'displayName'),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GWorkspaceMembersData_viewer_workspaces_members__asUser
    extends GWorkspaceMembersData_viewer_workspaces_members__asUser {
  @override
  final String G__typename;
  @override
  final String id;
  @override
  final String displayName;
  @override
  final String? email;

  factory _$GWorkspaceMembersData_viewer_workspaces_members__asUser(
          [void Function(
                  GWorkspaceMembersData_viewer_workspaces_members__asUserBuilder)?
              updates]) =>
      (GWorkspaceMembersData_viewer_workspaces_members__asUserBuilder()
            ..update(updates))
          ._build();

  _$GWorkspaceMembersData_viewer_workspaces_members__asUser._(
      {required this.G__typename,
      required this.id,
      required this.displayName,
      this.email})
      : super._();
  @override
  GWorkspaceMembersData_viewer_workspaces_members__asUser rebuild(
          void Function(
                  GWorkspaceMembersData_viewer_workspaces_members__asUserBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GWorkspaceMembersData_viewer_workspaces_members__asUserBuilder toBuilder() =>
      GWorkspaceMembersData_viewer_workspaces_members__asUserBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GWorkspaceMembersData_viewer_workspaces_members__asUser &&
        G__typename == other.G__typename &&
        id == other.id &&
        displayName == other.displayName &&
        email == other.email;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GWorkspaceMembersData_viewer_workspaces_members__asUser')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('displayName', displayName)
          ..add('email', email))
        .toString();
  }
}

class GWorkspaceMembersData_viewer_workspaces_members__asUserBuilder
    implements
        Builder<GWorkspaceMembersData_viewer_workspaces_members__asUser,
            GWorkspaceMembersData_viewer_workspaces_members__asUserBuilder> {
  _$GWorkspaceMembersData_viewer_workspaces_members__asUser? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _displayName;
  String? get displayName => _$this._displayName;
  set displayName(String? displayName) => _$this._displayName = displayName;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  GWorkspaceMembersData_viewer_workspaces_members__asUserBuilder() {
    GWorkspaceMembersData_viewer_workspaces_members__asUser._initializeBuilder(
        this);
  }

  GWorkspaceMembersData_viewer_workspaces_members__asUserBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _displayName = $v.displayName;
      _email = $v.email;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GWorkspaceMembersData_viewer_workspaces_members__asUser other) {
    _$v = other as _$GWorkspaceMembersData_viewer_workspaces_members__asUser;
  }

  @override
  void update(
      void Function(
              GWorkspaceMembersData_viewer_workspaces_members__asUserBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GWorkspaceMembersData_viewer_workspaces_members__asUser build() => _build();

  _$GWorkspaceMembersData_viewer_workspaces_members__asUser _build() {
    final _$result = _$v ??
        _$GWorkspaceMembersData_viewer_workspaces_members__asUser._(
          G__typename: BuiltValueNullFieldError.checkNotNull(
              G__typename,
              r'GWorkspaceMembersData_viewer_workspaces_members__asUser',
              'G__typename'),
          id: BuiltValueNullFieldError.checkNotNull(id,
              r'GWorkspaceMembersData_viewer_workspaces_members__asUser', 'id'),
          displayName: BuiltValueNullFieldError.checkNotNull(
              displayName,
              r'GWorkspaceMembersData_viewer_workspaces_members__asUser',
              'displayName'),
          email: email,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
