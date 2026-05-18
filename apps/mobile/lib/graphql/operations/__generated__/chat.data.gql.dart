// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:pulse/graphql/__generated__/schema.schema.gql.dart' as _i2;
import 'package:pulse/graphql/__generated__/serializers.gql.dart' as _i1;

part 'chat.data.gql.g.dart';

abstract class GChatRoomDetailData
    implements Built<GChatRoomDetailData, GChatRoomDetailDataBuilder> {
  GChatRoomDetailData._();

  factory GChatRoomDetailData(
          [void Function(GChatRoomDetailDataBuilder b) updates]) =
      _$GChatRoomDetailData;

  static void _initializeBuilder(GChatRoomDetailDataBuilder b) =>
      b..G__typename = 'Query';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GChatRoomDetailData_chatRoom? get chatRoom;
  static Serializer<GChatRoomDetailData> get serializer =>
      _$gChatRoomDetailDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GChatRoomDetailData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GChatRoomDetailData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GChatRoomDetailData.serializer,
        json,
      );
}

abstract class GChatRoomDetailData_chatRoom
    implements
        Built<GChatRoomDetailData_chatRoom,
            GChatRoomDetailData_chatRoomBuilder>,
        GChatRoomSummary {
  GChatRoomDetailData_chatRoom._();

  factory GChatRoomDetailData_chatRoom(
          [void Function(GChatRoomDetailData_chatRoomBuilder b) updates]) =
      _$GChatRoomDetailData_chatRoom;

  static void _initializeBuilder(GChatRoomDetailData_chatRoomBuilder b) =>
      b..G__typename = 'ChatRoom';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  bool get isDM;
  @override
  _i2.GTime get createdAt;
  @override
  _i2.GTime? get archivedAt;
  @override
  _i2.GTime get lastMessageAt;
  @override
  BuiltList<GChatRoomDetailData_chatRoom_tags> get tags;
  @override
  BuiltList<GChatRoomDetailData_chatRoom_participants> get participants;
  GChatRoomDetailData_chatRoom_messages get messages;
  static Serializer<GChatRoomDetailData_chatRoom> get serializer =>
      _$gChatRoomDetailDataChatRoomSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GChatRoomDetailData_chatRoom.serializer,
        this,
      ) as Map<String, dynamic>);

  static GChatRoomDetailData_chatRoom? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GChatRoomDetailData_chatRoom.serializer,
        json,
      );
}

abstract class GChatRoomDetailData_chatRoom_tags
    implements
        Built<GChatRoomDetailData_chatRoom_tags,
            GChatRoomDetailData_chatRoom_tagsBuilder>,
        GChatRoomSummary_tags {
  GChatRoomDetailData_chatRoom_tags._();

  factory GChatRoomDetailData_chatRoom_tags(
          [void Function(GChatRoomDetailData_chatRoom_tagsBuilder b) updates]) =
      _$GChatRoomDetailData_chatRoom_tags;

  static void _initializeBuilder(GChatRoomDetailData_chatRoom_tagsBuilder b) =>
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
  static Serializer<GChatRoomDetailData_chatRoom_tags> get serializer =>
      _$gChatRoomDetailDataChatRoomTagsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GChatRoomDetailData_chatRoom_tags.serializer,
        this,
      ) as Map<String, dynamic>);

  static GChatRoomDetailData_chatRoom_tags? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GChatRoomDetailData_chatRoom_tags.serializer,
        json,
      );
}

abstract class GChatRoomDetailData_chatRoom_participants
    implements
        Built<GChatRoomDetailData_chatRoom_participants,
            GChatRoomDetailData_chatRoom_participantsBuilder>,
        GChatRoomSummary_participants {
  GChatRoomDetailData_chatRoom_participants._();

  factory GChatRoomDetailData_chatRoom_participants(
      [void Function(GChatRoomDetailData_chatRoom_participantsBuilder b)
          updates]) = _$GChatRoomDetailData_chatRoom_participants;

  static void _initializeBuilder(
          GChatRoomDetailData_chatRoom_participantsBuilder b) =>
      b..G__typename = 'ChatRoomParticipant';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  GChatRoomDetailData_chatRoom_participants_principal get principal;
  static Serializer<GChatRoomDetailData_chatRoom_participants> get serializer =>
      _$gChatRoomDetailDataChatRoomParticipantsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GChatRoomDetailData_chatRoom_participants.serializer,
        this,
      ) as Map<String, dynamic>);

  static GChatRoomDetailData_chatRoom_participants? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GChatRoomDetailData_chatRoom_participants.serializer,
        json,
      );
}

abstract class GChatRoomDetailData_chatRoom_participants_principal
    implements
        Built<GChatRoomDetailData_chatRoom_participants_principal,
            GChatRoomDetailData_chatRoom_participants_principalBuilder>,
        GChatRoomSummary_participants_principal {
  GChatRoomDetailData_chatRoom_participants_principal._();

  factory GChatRoomDetailData_chatRoom_participants_principal(
      [void Function(
              GChatRoomDetailData_chatRoom_participants_principalBuilder b)
          updates]) = _$GChatRoomDetailData_chatRoom_participants_principal;

  static void _initializeBuilder(
          GChatRoomDetailData_chatRoom_participants_principalBuilder b) =>
      b..G__typename = 'Principal';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get displayName;
  static Serializer<GChatRoomDetailData_chatRoom_participants_principal>
      get serializer =>
          _$gChatRoomDetailDataChatRoomParticipantsPrincipalSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GChatRoomDetailData_chatRoom_participants_principal.serializer,
        this,
      ) as Map<String, dynamic>);

  static GChatRoomDetailData_chatRoom_participants_principal? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GChatRoomDetailData_chatRoom_participants_principal.serializer,
        json,
      );
}

abstract class GChatRoomDetailData_chatRoom_messages
    implements
        Built<GChatRoomDetailData_chatRoom_messages,
            GChatRoomDetailData_chatRoom_messagesBuilder> {
  GChatRoomDetailData_chatRoom_messages._();

  factory GChatRoomDetailData_chatRoom_messages(
      [void Function(GChatRoomDetailData_chatRoom_messagesBuilder b)
          updates]) = _$GChatRoomDetailData_chatRoom_messages;

  static void _initializeBuilder(
          GChatRoomDetailData_chatRoom_messagesBuilder b) =>
      b..G__typename = 'MessageConnection';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  BuiltList<GChatRoomDetailData_chatRoom_messages_edges> get edges;
  static Serializer<GChatRoomDetailData_chatRoom_messages> get serializer =>
      _$gChatRoomDetailDataChatRoomMessagesSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GChatRoomDetailData_chatRoom_messages.serializer,
        this,
      ) as Map<String, dynamic>);

  static GChatRoomDetailData_chatRoom_messages? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GChatRoomDetailData_chatRoom_messages.serializer,
        json,
      );
}

abstract class GChatRoomDetailData_chatRoom_messages_edges
    implements
        Built<GChatRoomDetailData_chatRoom_messages_edges,
            GChatRoomDetailData_chatRoom_messages_edgesBuilder> {
  GChatRoomDetailData_chatRoom_messages_edges._();

  factory GChatRoomDetailData_chatRoom_messages_edges(
      [void Function(GChatRoomDetailData_chatRoom_messages_edgesBuilder b)
          updates]) = _$GChatRoomDetailData_chatRoom_messages_edges;

  static void _initializeBuilder(
          GChatRoomDetailData_chatRoom_messages_edgesBuilder b) =>
      b..G__typename = 'MessageEdge';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String get cursor;
  GChatRoomDetailData_chatRoom_messages_edges_node get node;
  static Serializer<GChatRoomDetailData_chatRoom_messages_edges>
      get serializer => _$gChatRoomDetailDataChatRoomMessagesEdgesSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GChatRoomDetailData_chatRoom_messages_edges.serializer,
        this,
      ) as Map<String, dynamic>);

  static GChatRoomDetailData_chatRoom_messages_edges? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GChatRoomDetailData_chatRoom_messages_edges.serializer,
        json,
      );
}

abstract class GChatRoomDetailData_chatRoom_messages_edges_node
    implements
        Built<GChatRoomDetailData_chatRoom_messages_edges_node,
            GChatRoomDetailData_chatRoom_messages_edges_nodeBuilder>,
        GMessageSummary {
  GChatRoomDetailData_chatRoom_messages_edges_node._();

  factory GChatRoomDetailData_chatRoom_messages_edges_node(
      [void Function(GChatRoomDetailData_chatRoom_messages_edges_nodeBuilder b)
          updates]) = _$GChatRoomDetailData_chatRoom_messages_edges_node;

  static void _initializeBuilder(
          GChatRoomDetailData_chatRoom_messages_edges_nodeBuilder b) =>
      b..G__typename = 'Message';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get body;
  @override
  _i2.GTime get createdAt;
  @override
  _i2.GTime? get editedAt;
  @override
  _i2.GTime? get deletedAt;
  @override
  GChatRoomDetailData_chatRoom_messages_edges_node_author get author;
  @override
  BuiltList<GChatRoomDetailData_chatRoom_messages_edges_node_mentions>
      get mentions;
  @override
  BuiltList<GChatRoomDetailData_chatRoom_messages_edges_node_referencedTags>
      get referencedTags;
  @override
  GChatRoomDetailData_chatRoom_messages_edges_node_replyTo? get replyTo;
  static Serializer<GChatRoomDetailData_chatRoom_messages_edges_node>
      get serializer =>
          _$gChatRoomDetailDataChatRoomMessagesEdgesNodeSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GChatRoomDetailData_chatRoom_messages_edges_node.serializer,
        this,
      ) as Map<String, dynamic>);

  static GChatRoomDetailData_chatRoom_messages_edges_node? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GChatRoomDetailData_chatRoom_messages_edges_node.serializer,
        json,
      );
}

abstract class GChatRoomDetailData_chatRoom_messages_edges_node_author
    implements
        Built<GChatRoomDetailData_chatRoom_messages_edges_node_author,
            GChatRoomDetailData_chatRoom_messages_edges_node_authorBuilder>,
        GMessageSummary_author {
  GChatRoomDetailData_chatRoom_messages_edges_node_author._();

  factory GChatRoomDetailData_chatRoom_messages_edges_node_author(
      [void Function(
              GChatRoomDetailData_chatRoom_messages_edges_node_authorBuilder b)
          updates]) = _$GChatRoomDetailData_chatRoom_messages_edges_node_author;

  static void _initializeBuilder(
          GChatRoomDetailData_chatRoom_messages_edges_node_authorBuilder b) =>
      b..G__typename = 'Principal';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get displayName;
  @override
  GChatRoomDetailData_chatRoom_messages_edges_node_author_homeTag? get homeTag;
  static Serializer<GChatRoomDetailData_chatRoom_messages_edges_node_author>
      get serializer =>
          _$gChatRoomDetailDataChatRoomMessagesEdgesNodeAuthorSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GChatRoomDetailData_chatRoom_messages_edges_node_author.serializer,
        this,
      ) as Map<String, dynamic>);

  static GChatRoomDetailData_chatRoom_messages_edges_node_author? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GChatRoomDetailData_chatRoom_messages_edges_node_author.serializer,
        json,
      );
}

abstract class GChatRoomDetailData_chatRoom_messages_edges_node_author_homeTag
    implements
        Built<GChatRoomDetailData_chatRoom_messages_edges_node_author_homeTag,
            GChatRoomDetailData_chatRoom_messages_edges_node_author_homeTagBuilder>,
        GMessageSummary_author_homeTag {
  GChatRoomDetailData_chatRoom_messages_edges_node_author_homeTag._();

  factory GChatRoomDetailData_chatRoom_messages_edges_node_author_homeTag(
          [void Function(
                  GChatRoomDetailData_chatRoom_messages_edges_node_author_homeTagBuilder
                      b)
              updates]) =
      _$GChatRoomDetailData_chatRoom_messages_edges_node_author_homeTag;

  static void _initializeBuilder(
          GChatRoomDetailData_chatRoom_messages_edges_node_author_homeTagBuilder
              b) =>
      b..G__typename = 'Tag';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get slug;
  @override
  String get path;
  static Serializer<
          GChatRoomDetailData_chatRoom_messages_edges_node_author_homeTag>
      get serializer =>
          _$gChatRoomDetailDataChatRoomMessagesEdgesNodeAuthorHomeTagSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GChatRoomDetailData_chatRoom_messages_edges_node_author_homeTag
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GChatRoomDetailData_chatRoom_messages_edges_node_author_homeTag?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GChatRoomDetailData_chatRoom_messages_edges_node_author_homeTag
                .serializer,
            json,
          );
}

abstract class GChatRoomDetailData_chatRoom_messages_edges_node_mentions
    implements
        Built<GChatRoomDetailData_chatRoom_messages_edges_node_mentions,
            GChatRoomDetailData_chatRoom_messages_edges_node_mentionsBuilder>,
        GMessageSummary_mentions {
  GChatRoomDetailData_chatRoom_messages_edges_node_mentions._();

  factory GChatRoomDetailData_chatRoom_messages_edges_node_mentions(
      [void Function(
              GChatRoomDetailData_chatRoom_messages_edges_node_mentionsBuilder
                  b)
          updates]) = _$GChatRoomDetailData_chatRoom_messages_edges_node_mentions;

  static void _initializeBuilder(
          GChatRoomDetailData_chatRoom_messages_edges_node_mentionsBuilder b) =>
      b..G__typename = 'Principal';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get displayName;
  @override
  GChatRoomDetailData_chatRoom_messages_edges_node_mentions_homeTag?
      get homeTag;
  static Serializer<GChatRoomDetailData_chatRoom_messages_edges_node_mentions>
      get serializer =>
          _$gChatRoomDetailDataChatRoomMessagesEdgesNodeMentionsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GChatRoomDetailData_chatRoom_messages_edges_node_mentions.serializer,
        this,
      ) as Map<String, dynamic>);

  static GChatRoomDetailData_chatRoom_messages_edges_node_mentions? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GChatRoomDetailData_chatRoom_messages_edges_node_mentions.serializer,
        json,
      );
}

abstract class GChatRoomDetailData_chatRoom_messages_edges_node_mentions_homeTag
    implements
        Built<GChatRoomDetailData_chatRoom_messages_edges_node_mentions_homeTag,
            GChatRoomDetailData_chatRoom_messages_edges_node_mentions_homeTagBuilder>,
        GMessageSummary_mentions_homeTag {
  GChatRoomDetailData_chatRoom_messages_edges_node_mentions_homeTag._();

  factory GChatRoomDetailData_chatRoom_messages_edges_node_mentions_homeTag(
          [void Function(
                  GChatRoomDetailData_chatRoom_messages_edges_node_mentions_homeTagBuilder
                      b)
              updates]) =
      _$GChatRoomDetailData_chatRoom_messages_edges_node_mentions_homeTag;

  static void _initializeBuilder(
          GChatRoomDetailData_chatRoom_messages_edges_node_mentions_homeTagBuilder
              b) =>
      b..G__typename = 'Tag';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get slug;
  @override
  String get path;
  static Serializer<
          GChatRoomDetailData_chatRoom_messages_edges_node_mentions_homeTag>
      get serializer =>
          _$gChatRoomDetailDataChatRoomMessagesEdgesNodeMentionsHomeTagSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GChatRoomDetailData_chatRoom_messages_edges_node_mentions_homeTag
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GChatRoomDetailData_chatRoom_messages_edges_node_mentions_homeTag?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GChatRoomDetailData_chatRoom_messages_edges_node_mentions_homeTag
                .serializer,
            json,
          );
}

abstract class GChatRoomDetailData_chatRoom_messages_edges_node_referencedTags
    implements
        Built<GChatRoomDetailData_chatRoom_messages_edges_node_referencedTags,
            GChatRoomDetailData_chatRoom_messages_edges_node_referencedTagsBuilder>,
        GMessageSummary_referencedTags {
  GChatRoomDetailData_chatRoom_messages_edges_node_referencedTags._();

  factory GChatRoomDetailData_chatRoom_messages_edges_node_referencedTags(
          [void Function(
                  GChatRoomDetailData_chatRoom_messages_edges_node_referencedTagsBuilder
                      b)
              updates]) =
      _$GChatRoomDetailData_chatRoom_messages_edges_node_referencedTags;

  static void _initializeBuilder(
          GChatRoomDetailData_chatRoom_messages_edges_node_referencedTagsBuilder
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
          GChatRoomDetailData_chatRoom_messages_edges_node_referencedTags>
      get serializer =>
          _$gChatRoomDetailDataChatRoomMessagesEdgesNodeReferencedTagsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GChatRoomDetailData_chatRoom_messages_edges_node_referencedTags
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GChatRoomDetailData_chatRoom_messages_edges_node_referencedTags?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GChatRoomDetailData_chatRoom_messages_edges_node_referencedTags
                .serializer,
            json,
          );
}

abstract class GChatRoomDetailData_chatRoom_messages_edges_node_replyTo
    implements
        Built<GChatRoomDetailData_chatRoom_messages_edges_node_replyTo,
            GChatRoomDetailData_chatRoom_messages_edges_node_replyToBuilder>,
        GMessageSummary_replyTo {
  GChatRoomDetailData_chatRoom_messages_edges_node_replyTo._();

  factory GChatRoomDetailData_chatRoom_messages_edges_node_replyTo(
      [void Function(
              GChatRoomDetailData_chatRoom_messages_edges_node_replyToBuilder b)
          updates]) = _$GChatRoomDetailData_chatRoom_messages_edges_node_replyTo;

  static void _initializeBuilder(
          GChatRoomDetailData_chatRoom_messages_edges_node_replyToBuilder b) =>
      b..G__typename = 'Message';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get body;
  @override
  _i2.GTime get createdAt;
  @override
  GChatRoomDetailData_chatRoom_messages_edges_node_replyTo_author get author;
  static Serializer<GChatRoomDetailData_chatRoom_messages_edges_node_replyTo>
      get serializer =>
          _$gChatRoomDetailDataChatRoomMessagesEdgesNodeReplyToSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GChatRoomDetailData_chatRoom_messages_edges_node_replyTo.serializer,
        this,
      ) as Map<String, dynamic>);

  static GChatRoomDetailData_chatRoom_messages_edges_node_replyTo? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GChatRoomDetailData_chatRoom_messages_edges_node_replyTo.serializer,
        json,
      );
}

abstract class GChatRoomDetailData_chatRoom_messages_edges_node_replyTo_author
    implements
        Built<GChatRoomDetailData_chatRoom_messages_edges_node_replyTo_author,
            GChatRoomDetailData_chatRoom_messages_edges_node_replyTo_authorBuilder>,
        GMessageSummary_replyTo_author {
  GChatRoomDetailData_chatRoom_messages_edges_node_replyTo_author._();

  factory GChatRoomDetailData_chatRoom_messages_edges_node_replyTo_author(
          [void Function(
                  GChatRoomDetailData_chatRoom_messages_edges_node_replyTo_authorBuilder
                      b)
              updates]) =
      _$GChatRoomDetailData_chatRoom_messages_edges_node_replyTo_author;

  static void _initializeBuilder(
          GChatRoomDetailData_chatRoom_messages_edges_node_replyTo_authorBuilder
              b) =>
      b..G__typename = 'Principal';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get displayName;
  @override
  GChatRoomDetailData_chatRoom_messages_edges_node_replyTo_author_homeTag?
      get homeTag;
  static Serializer<
          GChatRoomDetailData_chatRoom_messages_edges_node_replyTo_author>
      get serializer =>
          _$gChatRoomDetailDataChatRoomMessagesEdgesNodeReplyToAuthorSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GChatRoomDetailData_chatRoom_messages_edges_node_replyTo_author
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GChatRoomDetailData_chatRoom_messages_edges_node_replyTo_author?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GChatRoomDetailData_chatRoom_messages_edges_node_replyTo_author
                .serializer,
            json,
          );
}

abstract class GChatRoomDetailData_chatRoom_messages_edges_node_replyTo_author_homeTag
    implements
        Built<
            GChatRoomDetailData_chatRoom_messages_edges_node_replyTo_author_homeTag,
            GChatRoomDetailData_chatRoom_messages_edges_node_replyTo_author_homeTagBuilder>,
        GMessageSummary_replyTo_author_homeTag {
  GChatRoomDetailData_chatRoom_messages_edges_node_replyTo_author_homeTag._();

  factory GChatRoomDetailData_chatRoom_messages_edges_node_replyTo_author_homeTag(
          [void Function(
                  GChatRoomDetailData_chatRoom_messages_edges_node_replyTo_author_homeTagBuilder
                      b)
              updates]) =
      _$GChatRoomDetailData_chatRoom_messages_edges_node_replyTo_author_homeTag;

  static void _initializeBuilder(
          GChatRoomDetailData_chatRoom_messages_edges_node_replyTo_author_homeTagBuilder
              b) =>
      b..G__typename = 'Tag';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get slug;
  @override
  String get path;
  static Serializer<
          GChatRoomDetailData_chatRoom_messages_edges_node_replyTo_author_homeTag>
      get serializer =>
          _$gChatRoomDetailDataChatRoomMessagesEdgesNodeReplyToAuthorHomeTagSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GChatRoomDetailData_chatRoom_messages_edges_node_replyTo_author_homeTag
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GChatRoomDetailData_chatRoom_messages_edges_node_replyTo_author_homeTag?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GChatRoomDetailData_chatRoom_messages_edges_node_replyTo_author_homeTag
                .serializer,
            json,
          );
}

abstract class GMyChatRoomsData
    implements Built<GMyChatRoomsData, GMyChatRoomsDataBuilder> {
  GMyChatRoomsData._();

  factory GMyChatRoomsData([void Function(GMyChatRoomsDataBuilder b) updates]) =
      _$GMyChatRoomsData;

  static void _initializeBuilder(GMyChatRoomsDataBuilder b) =>
      b..G__typename = 'Query';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GMyChatRoomsData_myChatRooms get myChatRooms;
  static Serializer<GMyChatRoomsData> get serializer =>
      _$gMyChatRoomsDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyChatRoomsData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyChatRoomsData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMyChatRoomsData.serializer,
        json,
      );
}

abstract class GMyChatRoomsData_myChatRooms
    implements
        Built<GMyChatRoomsData_myChatRooms,
            GMyChatRoomsData_myChatRoomsBuilder> {
  GMyChatRoomsData_myChatRooms._();

  factory GMyChatRoomsData_myChatRooms(
          [void Function(GMyChatRoomsData_myChatRoomsBuilder b) updates]) =
      _$GMyChatRoomsData_myChatRooms;

  static void _initializeBuilder(GMyChatRoomsData_myChatRoomsBuilder b) =>
      b..G__typename = 'ChatRoomConnection';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  BuiltList<GMyChatRoomsData_myChatRooms_edges> get edges;
  GMyChatRoomsData_myChatRooms_pageInfo get pageInfo;
  static Serializer<GMyChatRoomsData_myChatRooms> get serializer =>
      _$gMyChatRoomsDataMyChatRoomsSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyChatRoomsData_myChatRooms.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyChatRoomsData_myChatRooms? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMyChatRoomsData_myChatRooms.serializer,
        json,
      );
}

abstract class GMyChatRoomsData_myChatRooms_edges
    implements
        Built<GMyChatRoomsData_myChatRooms_edges,
            GMyChatRoomsData_myChatRooms_edgesBuilder> {
  GMyChatRoomsData_myChatRooms_edges._();

  factory GMyChatRoomsData_myChatRooms_edges(
      [void Function(GMyChatRoomsData_myChatRooms_edgesBuilder b)
          updates]) = _$GMyChatRoomsData_myChatRooms_edges;

  static void _initializeBuilder(GMyChatRoomsData_myChatRooms_edgesBuilder b) =>
      b..G__typename = 'ChatRoomEdge';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String get cursor;
  GMyChatRoomsData_myChatRooms_edges_node get node;
  static Serializer<GMyChatRoomsData_myChatRooms_edges> get serializer =>
      _$gMyChatRoomsDataMyChatRoomsEdgesSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyChatRoomsData_myChatRooms_edges.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyChatRoomsData_myChatRooms_edges? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMyChatRoomsData_myChatRooms_edges.serializer,
        json,
      );
}

abstract class GMyChatRoomsData_myChatRooms_edges_node
    implements
        Built<GMyChatRoomsData_myChatRooms_edges_node,
            GMyChatRoomsData_myChatRooms_edges_nodeBuilder>,
        GChatRoomSummary {
  GMyChatRoomsData_myChatRooms_edges_node._();

  factory GMyChatRoomsData_myChatRooms_edges_node(
      [void Function(GMyChatRoomsData_myChatRooms_edges_nodeBuilder b)
          updates]) = _$GMyChatRoomsData_myChatRooms_edges_node;

  static void _initializeBuilder(
          GMyChatRoomsData_myChatRooms_edges_nodeBuilder b) =>
      b..G__typename = 'ChatRoom';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  bool get isDM;
  @override
  _i2.GTime get createdAt;
  @override
  _i2.GTime? get archivedAt;
  @override
  _i2.GTime get lastMessageAt;
  @override
  BuiltList<GMyChatRoomsData_myChatRooms_edges_node_tags> get tags;
  @override
  BuiltList<GMyChatRoomsData_myChatRooms_edges_node_participants>
      get participants;
  static Serializer<GMyChatRoomsData_myChatRooms_edges_node> get serializer =>
      _$gMyChatRoomsDataMyChatRoomsEdgesNodeSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyChatRoomsData_myChatRooms_edges_node.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyChatRoomsData_myChatRooms_edges_node? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMyChatRoomsData_myChatRooms_edges_node.serializer,
        json,
      );
}

abstract class GMyChatRoomsData_myChatRooms_edges_node_tags
    implements
        Built<GMyChatRoomsData_myChatRooms_edges_node_tags,
            GMyChatRoomsData_myChatRooms_edges_node_tagsBuilder>,
        GChatRoomSummary_tags {
  GMyChatRoomsData_myChatRooms_edges_node_tags._();

  factory GMyChatRoomsData_myChatRooms_edges_node_tags(
      [void Function(GMyChatRoomsData_myChatRooms_edges_node_tagsBuilder b)
          updates]) = _$GMyChatRoomsData_myChatRooms_edges_node_tags;

  static void _initializeBuilder(
          GMyChatRoomsData_myChatRooms_edges_node_tagsBuilder b) =>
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
  static Serializer<GMyChatRoomsData_myChatRooms_edges_node_tags>
      get serializer => _$gMyChatRoomsDataMyChatRoomsEdgesNodeTagsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyChatRoomsData_myChatRooms_edges_node_tags.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyChatRoomsData_myChatRooms_edges_node_tags? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMyChatRoomsData_myChatRooms_edges_node_tags.serializer,
        json,
      );
}

abstract class GMyChatRoomsData_myChatRooms_edges_node_participants
    implements
        Built<GMyChatRoomsData_myChatRooms_edges_node_participants,
            GMyChatRoomsData_myChatRooms_edges_node_participantsBuilder>,
        GChatRoomSummary_participants {
  GMyChatRoomsData_myChatRooms_edges_node_participants._();

  factory GMyChatRoomsData_myChatRooms_edges_node_participants(
      [void Function(
              GMyChatRoomsData_myChatRooms_edges_node_participantsBuilder b)
          updates]) = _$GMyChatRoomsData_myChatRooms_edges_node_participants;

  static void _initializeBuilder(
          GMyChatRoomsData_myChatRooms_edges_node_participantsBuilder b) =>
      b..G__typename = 'ChatRoomParticipant';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  GMyChatRoomsData_myChatRooms_edges_node_participants_principal get principal;
  static Serializer<GMyChatRoomsData_myChatRooms_edges_node_participants>
      get serializer =>
          _$gMyChatRoomsDataMyChatRoomsEdgesNodeParticipantsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyChatRoomsData_myChatRooms_edges_node_participants.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyChatRoomsData_myChatRooms_edges_node_participants? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMyChatRoomsData_myChatRooms_edges_node_participants.serializer,
        json,
      );
}

abstract class GMyChatRoomsData_myChatRooms_edges_node_participants_principal
    implements
        Built<GMyChatRoomsData_myChatRooms_edges_node_participants_principal,
            GMyChatRoomsData_myChatRooms_edges_node_participants_principalBuilder>,
        GChatRoomSummary_participants_principal {
  GMyChatRoomsData_myChatRooms_edges_node_participants_principal._();

  factory GMyChatRoomsData_myChatRooms_edges_node_participants_principal(
          [void Function(
                  GMyChatRoomsData_myChatRooms_edges_node_participants_principalBuilder
                      b)
              updates]) =
      _$GMyChatRoomsData_myChatRooms_edges_node_participants_principal;

  static void _initializeBuilder(
          GMyChatRoomsData_myChatRooms_edges_node_participants_principalBuilder
              b) =>
      b..G__typename = 'Principal';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get displayName;
  static Serializer<
          GMyChatRoomsData_myChatRooms_edges_node_participants_principal>
      get serializer =>
          _$gMyChatRoomsDataMyChatRoomsEdgesNodeParticipantsPrincipalSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyChatRoomsData_myChatRooms_edges_node_participants_principal
            .serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyChatRoomsData_myChatRooms_edges_node_participants_principal?
      fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
            GMyChatRoomsData_myChatRooms_edges_node_participants_principal
                .serializer,
            json,
          );
}

abstract class GMyChatRoomsData_myChatRooms_pageInfo
    implements
        Built<GMyChatRoomsData_myChatRooms_pageInfo,
            GMyChatRoomsData_myChatRooms_pageInfoBuilder> {
  GMyChatRoomsData_myChatRooms_pageInfo._();

  factory GMyChatRoomsData_myChatRooms_pageInfo(
      [void Function(GMyChatRoomsData_myChatRooms_pageInfoBuilder b)
          updates]) = _$GMyChatRoomsData_myChatRooms_pageInfo;

  static void _initializeBuilder(
          GMyChatRoomsData_myChatRooms_pageInfoBuilder b) =>
      b..G__typename = 'PageInfo';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String? get endCursor;
  bool get hasNextPage;
  static Serializer<GMyChatRoomsData_myChatRooms_pageInfo> get serializer =>
      _$gMyChatRoomsDataMyChatRoomsPageInfoSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMyChatRoomsData_myChatRooms_pageInfo.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMyChatRoomsData_myChatRooms_pageInfo? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMyChatRoomsData_myChatRooms_pageInfo.serializer,
        json,
      );
}

abstract class GSendMessageData
    implements Built<GSendMessageData, GSendMessageDataBuilder> {
  GSendMessageData._();

  factory GSendMessageData([void Function(GSendMessageDataBuilder b) updates]) =
      _$GSendMessageData;

  static void _initializeBuilder(GSendMessageDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GSendMessageData_sendMessage get sendMessage;
  static Serializer<GSendMessageData> get serializer =>
      _$gSendMessageDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSendMessageData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSendMessageData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GSendMessageData.serializer,
        json,
      );
}

abstract class GSendMessageData_sendMessage
    implements
        Built<GSendMessageData_sendMessage,
            GSendMessageData_sendMessageBuilder>,
        GMessageSummary {
  GSendMessageData_sendMessage._();

  factory GSendMessageData_sendMessage(
          [void Function(GSendMessageData_sendMessageBuilder b) updates]) =
      _$GSendMessageData_sendMessage;

  static void _initializeBuilder(GSendMessageData_sendMessageBuilder b) =>
      b..G__typename = 'Message';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get body;
  @override
  _i2.GTime get createdAt;
  @override
  _i2.GTime? get editedAt;
  @override
  _i2.GTime? get deletedAt;
  @override
  GSendMessageData_sendMessage_author get author;
  @override
  BuiltList<GSendMessageData_sendMessage_mentions> get mentions;
  @override
  BuiltList<GSendMessageData_sendMessage_referencedTags> get referencedTags;
  @override
  GSendMessageData_sendMessage_replyTo? get replyTo;
  static Serializer<GSendMessageData_sendMessage> get serializer =>
      _$gSendMessageDataSendMessageSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSendMessageData_sendMessage.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSendMessageData_sendMessage? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GSendMessageData_sendMessage.serializer,
        json,
      );
}

abstract class GSendMessageData_sendMessage_author
    implements
        Built<GSendMessageData_sendMessage_author,
            GSendMessageData_sendMessage_authorBuilder>,
        GMessageSummary_author {
  GSendMessageData_sendMessage_author._();

  factory GSendMessageData_sendMessage_author(
      [void Function(GSendMessageData_sendMessage_authorBuilder b)
          updates]) = _$GSendMessageData_sendMessage_author;

  static void _initializeBuilder(
          GSendMessageData_sendMessage_authorBuilder b) =>
      b..G__typename = 'Principal';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get displayName;
  @override
  GSendMessageData_sendMessage_author_homeTag? get homeTag;
  static Serializer<GSendMessageData_sendMessage_author> get serializer =>
      _$gSendMessageDataSendMessageAuthorSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSendMessageData_sendMessage_author.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSendMessageData_sendMessage_author? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GSendMessageData_sendMessage_author.serializer,
        json,
      );
}

abstract class GSendMessageData_sendMessage_author_homeTag
    implements
        Built<GSendMessageData_sendMessage_author_homeTag,
            GSendMessageData_sendMessage_author_homeTagBuilder>,
        GMessageSummary_author_homeTag {
  GSendMessageData_sendMessage_author_homeTag._();

  factory GSendMessageData_sendMessage_author_homeTag(
      [void Function(GSendMessageData_sendMessage_author_homeTagBuilder b)
          updates]) = _$GSendMessageData_sendMessage_author_homeTag;

  static void _initializeBuilder(
          GSendMessageData_sendMessage_author_homeTagBuilder b) =>
      b..G__typename = 'Tag';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get slug;
  @override
  String get path;
  static Serializer<GSendMessageData_sendMessage_author_homeTag>
      get serializer => _$gSendMessageDataSendMessageAuthorHomeTagSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSendMessageData_sendMessage_author_homeTag.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSendMessageData_sendMessage_author_homeTag? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GSendMessageData_sendMessage_author_homeTag.serializer,
        json,
      );
}

abstract class GSendMessageData_sendMessage_mentions
    implements
        Built<GSendMessageData_sendMessage_mentions,
            GSendMessageData_sendMessage_mentionsBuilder>,
        GMessageSummary_mentions {
  GSendMessageData_sendMessage_mentions._();

  factory GSendMessageData_sendMessage_mentions(
      [void Function(GSendMessageData_sendMessage_mentionsBuilder b)
          updates]) = _$GSendMessageData_sendMessage_mentions;

  static void _initializeBuilder(
          GSendMessageData_sendMessage_mentionsBuilder b) =>
      b..G__typename = 'Principal';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get displayName;
  @override
  GSendMessageData_sendMessage_mentions_homeTag? get homeTag;
  static Serializer<GSendMessageData_sendMessage_mentions> get serializer =>
      _$gSendMessageDataSendMessageMentionsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSendMessageData_sendMessage_mentions.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSendMessageData_sendMessage_mentions? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GSendMessageData_sendMessage_mentions.serializer,
        json,
      );
}

abstract class GSendMessageData_sendMessage_mentions_homeTag
    implements
        Built<GSendMessageData_sendMessage_mentions_homeTag,
            GSendMessageData_sendMessage_mentions_homeTagBuilder>,
        GMessageSummary_mentions_homeTag {
  GSendMessageData_sendMessage_mentions_homeTag._();

  factory GSendMessageData_sendMessage_mentions_homeTag(
      [void Function(GSendMessageData_sendMessage_mentions_homeTagBuilder b)
          updates]) = _$GSendMessageData_sendMessage_mentions_homeTag;

  static void _initializeBuilder(
          GSendMessageData_sendMessage_mentions_homeTagBuilder b) =>
      b..G__typename = 'Tag';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get slug;
  @override
  String get path;
  static Serializer<GSendMessageData_sendMessage_mentions_homeTag>
      get serializer => _$gSendMessageDataSendMessageMentionsHomeTagSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSendMessageData_sendMessage_mentions_homeTag.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSendMessageData_sendMessage_mentions_homeTag? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GSendMessageData_sendMessage_mentions_homeTag.serializer,
        json,
      );
}

abstract class GSendMessageData_sendMessage_referencedTags
    implements
        Built<GSendMessageData_sendMessage_referencedTags,
            GSendMessageData_sendMessage_referencedTagsBuilder>,
        GMessageSummary_referencedTags {
  GSendMessageData_sendMessage_referencedTags._();

  factory GSendMessageData_sendMessage_referencedTags(
      [void Function(GSendMessageData_sendMessage_referencedTagsBuilder b)
          updates]) = _$GSendMessageData_sendMessage_referencedTags;

  static void _initializeBuilder(
          GSendMessageData_sendMessage_referencedTagsBuilder b) =>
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
  static Serializer<GSendMessageData_sendMessage_referencedTags>
      get serializer => _$gSendMessageDataSendMessageReferencedTagsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSendMessageData_sendMessage_referencedTags.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSendMessageData_sendMessage_referencedTags? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GSendMessageData_sendMessage_referencedTags.serializer,
        json,
      );
}

abstract class GSendMessageData_sendMessage_replyTo
    implements
        Built<GSendMessageData_sendMessage_replyTo,
            GSendMessageData_sendMessage_replyToBuilder>,
        GMessageSummary_replyTo {
  GSendMessageData_sendMessage_replyTo._();

  factory GSendMessageData_sendMessage_replyTo(
      [void Function(GSendMessageData_sendMessage_replyToBuilder b)
          updates]) = _$GSendMessageData_sendMessage_replyTo;

  static void _initializeBuilder(
          GSendMessageData_sendMessage_replyToBuilder b) =>
      b..G__typename = 'Message';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get body;
  @override
  _i2.GTime get createdAt;
  @override
  GSendMessageData_sendMessage_replyTo_author get author;
  static Serializer<GSendMessageData_sendMessage_replyTo> get serializer =>
      _$gSendMessageDataSendMessageReplyToSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSendMessageData_sendMessage_replyTo.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSendMessageData_sendMessage_replyTo? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GSendMessageData_sendMessage_replyTo.serializer,
        json,
      );
}

abstract class GSendMessageData_sendMessage_replyTo_author
    implements
        Built<GSendMessageData_sendMessage_replyTo_author,
            GSendMessageData_sendMessage_replyTo_authorBuilder>,
        GMessageSummary_replyTo_author {
  GSendMessageData_sendMessage_replyTo_author._();

  factory GSendMessageData_sendMessage_replyTo_author(
      [void Function(GSendMessageData_sendMessage_replyTo_authorBuilder b)
          updates]) = _$GSendMessageData_sendMessage_replyTo_author;

  static void _initializeBuilder(
          GSendMessageData_sendMessage_replyTo_authorBuilder b) =>
      b..G__typename = 'Principal';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get displayName;
  @override
  GSendMessageData_sendMessage_replyTo_author_homeTag? get homeTag;
  static Serializer<GSendMessageData_sendMessage_replyTo_author>
      get serializer => _$gSendMessageDataSendMessageReplyToAuthorSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSendMessageData_sendMessage_replyTo_author.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSendMessageData_sendMessage_replyTo_author? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GSendMessageData_sendMessage_replyTo_author.serializer,
        json,
      );
}

abstract class GSendMessageData_sendMessage_replyTo_author_homeTag
    implements
        Built<GSendMessageData_sendMessage_replyTo_author_homeTag,
            GSendMessageData_sendMessage_replyTo_author_homeTagBuilder>,
        GMessageSummary_replyTo_author_homeTag {
  GSendMessageData_sendMessage_replyTo_author_homeTag._();

  factory GSendMessageData_sendMessage_replyTo_author_homeTag(
      [void Function(
              GSendMessageData_sendMessage_replyTo_author_homeTagBuilder b)
          updates]) = _$GSendMessageData_sendMessage_replyTo_author_homeTag;

  static void _initializeBuilder(
          GSendMessageData_sendMessage_replyTo_author_homeTagBuilder b) =>
      b..G__typename = 'Tag';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get slug;
  @override
  String get path;
  static Serializer<GSendMessageData_sendMessage_replyTo_author_homeTag>
      get serializer =>
          _$gSendMessageDataSendMessageReplyToAuthorHomeTagSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GSendMessageData_sendMessage_replyTo_author_homeTag.serializer,
        this,
      ) as Map<String, dynamic>);

  static GSendMessageData_sendMessage_replyTo_author_homeTag? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GSendMessageData_sendMessage_replyTo_author_homeTag.serializer,
        json,
      );
}

abstract class GCreateChatRoomData
    implements Built<GCreateChatRoomData, GCreateChatRoomDataBuilder> {
  GCreateChatRoomData._();

  factory GCreateChatRoomData(
          [void Function(GCreateChatRoomDataBuilder b) updates]) =
      _$GCreateChatRoomData;

  static void _initializeBuilder(GCreateChatRoomDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GCreateChatRoomData_createChatRoom get createChatRoom;
  static Serializer<GCreateChatRoomData> get serializer =>
      _$gCreateChatRoomDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GCreateChatRoomData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GCreateChatRoomData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GCreateChatRoomData.serializer,
        json,
      );
}

abstract class GCreateChatRoomData_createChatRoom
    implements
        Built<GCreateChatRoomData_createChatRoom,
            GCreateChatRoomData_createChatRoomBuilder>,
        GChatRoomSummary {
  GCreateChatRoomData_createChatRoom._();

  factory GCreateChatRoomData_createChatRoom(
      [void Function(GCreateChatRoomData_createChatRoomBuilder b)
          updates]) = _$GCreateChatRoomData_createChatRoom;

  static void _initializeBuilder(GCreateChatRoomData_createChatRoomBuilder b) =>
      b..G__typename = 'ChatRoom';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  bool get isDM;
  @override
  _i2.GTime get createdAt;
  @override
  _i2.GTime? get archivedAt;
  @override
  _i2.GTime get lastMessageAt;
  @override
  BuiltList<GCreateChatRoomData_createChatRoom_tags> get tags;
  @override
  BuiltList<GCreateChatRoomData_createChatRoom_participants> get participants;
  static Serializer<GCreateChatRoomData_createChatRoom> get serializer =>
      _$gCreateChatRoomDataCreateChatRoomSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GCreateChatRoomData_createChatRoom.serializer,
        this,
      ) as Map<String, dynamic>);

  static GCreateChatRoomData_createChatRoom? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GCreateChatRoomData_createChatRoom.serializer,
        json,
      );
}

abstract class GCreateChatRoomData_createChatRoom_tags
    implements
        Built<GCreateChatRoomData_createChatRoom_tags,
            GCreateChatRoomData_createChatRoom_tagsBuilder>,
        GChatRoomSummary_tags {
  GCreateChatRoomData_createChatRoom_tags._();

  factory GCreateChatRoomData_createChatRoom_tags(
      [void Function(GCreateChatRoomData_createChatRoom_tagsBuilder b)
          updates]) = _$GCreateChatRoomData_createChatRoom_tags;

  static void _initializeBuilder(
          GCreateChatRoomData_createChatRoom_tagsBuilder b) =>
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
  static Serializer<GCreateChatRoomData_createChatRoom_tags> get serializer =>
      _$gCreateChatRoomDataCreateChatRoomTagsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GCreateChatRoomData_createChatRoom_tags.serializer,
        this,
      ) as Map<String, dynamic>);

  static GCreateChatRoomData_createChatRoom_tags? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GCreateChatRoomData_createChatRoom_tags.serializer,
        json,
      );
}

abstract class GCreateChatRoomData_createChatRoom_participants
    implements
        Built<GCreateChatRoomData_createChatRoom_participants,
            GCreateChatRoomData_createChatRoom_participantsBuilder>,
        GChatRoomSummary_participants {
  GCreateChatRoomData_createChatRoom_participants._();

  factory GCreateChatRoomData_createChatRoom_participants(
      [void Function(GCreateChatRoomData_createChatRoom_participantsBuilder b)
          updates]) = _$GCreateChatRoomData_createChatRoom_participants;

  static void _initializeBuilder(
          GCreateChatRoomData_createChatRoom_participantsBuilder b) =>
      b..G__typename = 'ChatRoomParticipant';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  GCreateChatRoomData_createChatRoom_participants_principal get principal;
  static Serializer<GCreateChatRoomData_createChatRoom_participants>
      get serializer =>
          _$gCreateChatRoomDataCreateChatRoomParticipantsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GCreateChatRoomData_createChatRoom_participants.serializer,
        this,
      ) as Map<String, dynamic>);

  static GCreateChatRoomData_createChatRoom_participants? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GCreateChatRoomData_createChatRoom_participants.serializer,
        json,
      );
}

abstract class GCreateChatRoomData_createChatRoom_participants_principal
    implements
        Built<GCreateChatRoomData_createChatRoom_participants_principal,
            GCreateChatRoomData_createChatRoom_participants_principalBuilder>,
        GChatRoomSummary_participants_principal {
  GCreateChatRoomData_createChatRoom_participants_principal._();

  factory GCreateChatRoomData_createChatRoom_participants_principal(
      [void Function(
              GCreateChatRoomData_createChatRoom_participants_principalBuilder
                  b)
          updates]) = _$GCreateChatRoomData_createChatRoom_participants_principal;

  static void _initializeBuilder(
          GCreateChatRoomData_createChatRoom_participants_principalBuilder b) =>
      b..G__typename = 'Principal';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get displayName;
  static Serializer<GCreateChatRoomData_createChatRoom_participants_principal>
      get serializer =>
          _$gCreateChatRoomDataCreateChatRoomParticipantsPrincipalSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GCreateChatRoomData_createChatRoom_participants_principal.serializer,
        this,
      ) as Map<String, dynamic>);

  static GCreateChatRoomData_createChatRoom_participants_principal? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GCreateChatRoomData_createChatRoom_participants_principal.serializer,
        json,
      );
}

abstract class GCreateDMData
    implements Built<GCreateDMData, GCreateDMDataBuilder> {
  GCreateDMData._();

  factory GCreateDMData([void Function(GCreateDMDataBuilder b) updates]) =
      _$GCreateDMData;

  static void _initializeBuilder(GCreateDMDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GCreateDMData_createDM get createDM;
  static Serializer<GCreateDMData> get serializer => _$gCreateDMDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GCreateDMData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GCreateDMData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GCreateDMData.serializer,
        json,
      );
}

abstract class GCreateDMData_createDM
    implements
        Built<GCreateDMData_createDM, GCreateDMData_createDMBuilder>,
        GChatRoomSummary {
  GCreateDMData_createDM._();

  factory GCreateDMData_createDM(
          [void Function(GCreateDMData_createDMBuilder b) updates]) =
      _$GCreateDMData_createDM;

  static void _initializeBuilder(GCreateDMData_createDMBuilder b) =>
      b..G__typename = 'ChatRoom';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  bool get isDM;
  @override
  _i2.GTime get createdAt;
  @override
  _i2.GTime? get archivedAt;
  @override
  _i2.GTime get lastMessageAt;
  @override
  BuiltList<GCreateDMData_createDM_tags> get tags;
  @override
  BuiltList<GCreateDMData_createDM_participants> get participants;
  static Serializer<GCreateDMData_createDM> get serializer =>
      _$gCreateDMDataCreateDMSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GCreateDMData_createDM.serializer,
        this,
      ) as Map<String, dynamic>);

  static GCreateDMData_createDM? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GCreateDMData_createDM.serializer,
        json,
      );
}

abstract class GCreateDMData_createDM_tags
    implements
        Built<GCreateDMData_createDM_tags, GCreateDMData_createDM_tagsBuilder>,
        GChatRoomSummary_tags {
  GCreateDMData_createDM_tags._();

  factory GCreateDMData_createDM_tags(
          [void Function(GCreateDMData_createDM_tagsBuilder b) updates]) =
      _$GCreateDMData_createDM_tags;

  static void _initializeBuilder(GCreateDMData_createDM_tagsBuilder b) =>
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
  static Serializer<GCreateDMData_createDM_tags> get serializer =>
      _$gCreateDMDataCreateDMTagsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GCreateDMData_createDM_tags.serializer,
        this,
      ) as Map<String, dynamic>);

  static GCreateDMData_createDM_tags? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GCreateDMData_createDM_tags.serializer,
        json,
      );
}

abstract class GCreateDMData_createDM_participants
    implements
        Built<GCreateDMData_createDM_participants,
            GCreateDMData_createDM_participantsBuilder>,
        GChatRoomSummary_participants {
  GCreateDMData_createDM_participants._();

  factory GCreateDMData_createDM_participants(
      [void Function(GCreateDMData_createDM_participantsBuilder b)
          updates]) = _$GCreateDMData_createDM_participants;

  static void _initializeBuilder(
          GCreateDMData_createDM_participantsBuilder b) =>
      b..G__typename = 'ChatRoomParticipant';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  GCreateDMData_createDM_participants_principal get principal;
  static Serializer<GCreateDMData_createDM_participants> get serializer =>
      _$gCreateDMDataCreateDMParticipantsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GCreateDMData_createDM_participants.serializer,
        this,
      ) as Map<String, dynamic>);

  static GCreateDMData_createDM_participants? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GCreateDMData_createDM_participants.serializer,
        json,
      );
}

abstract class GCreateDMData_createDM_participants_principal
    implements
        Built<GCreateDMData_createDM_participants_principal,
            GCreateDMData_createDM_participants_principalBuilder>,
        GChatRoomSummary_participants_principal {
  GCreateDMData_createDM_participants_principal._();

  factory GCreateDMData_createDM_participants_principal(
      [void Function(GCreateDMData_createDM_participants_principalBuilder b)
          updates]) = _$GCreateDMData_createDM_participants_principal;

  static void _initializeBuilder(
          GCreateDMData_createDM_participants_principalBuilder b) =>
      b..G__typename = 'Principal';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get displayName;
  static Serializer<GCreateDMData_createDM_participants_principal>
      get serializer => _$gCreateDMDataCreateDMParticipantsPrincipalSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GCreateDMData_createDM_participants_principal.serializer,
        this,
      ) as Map<String, dynamic>);

  static GCreateDMData_createDM_participants_principal? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GCreateDMData_createDM_participants_principal.serializer,
        json,
      );
}

abstract class GEditMessageData
    implements Built<GEditMessageData, GEditMessageDataBuilder> {
  GEditMessageData._();

  factory GEditMessageData([void Function(GEditMessageDataBuilder b) updates]) =
      _$GEditMessageData;

  static void _initializeBuilder(GEditMessageDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GEditMessageData_editMessage get editMessage;
  static Serializer<GEditMessageData> get serializer =>
      _$gEditMessageDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GEditMessageData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GEditMessageData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GEditMessageData.serializer,
        json,
      );
}

abstract class GEditMessageData_editMessage
    implements
        Built<GEditMessageData_editMessage,
            GEditMessageData_editMessageBuilder>,
        GMessageSummary {
  GEditMessageData_editMessage._();

  factory GEditMessageData_editMessage(
          [void Function(GEditMessageData_editMessageBuilder b) updates]) =
      _$GEditMessageData_editMessage;

  static void _initializeBuilder(GEditMessageData_editMessageBuilder b) =>
      b..G__typename = 'Message';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get body;
  @override
  _i2.GTime get createdAt;
  @override
  _i2.GTime? get editedAt;
  @override
  _i2.GTime? get deletedAt;
  @override
  GEditMessageData_editMessage_author get author;
  @override
  BuiltList<GEditMessageData_editMessage_mentions> get mentions;
  @override
  BuiltList<GEditMessageData_editMessage_referencedTags> get referencedTags;
  @override
  GEditMessageData_editMessage_replyTo? get replyTo;
  static Serializer<GEditMessageData_editMessage> get serializer =>
      _$gEditMessageDataEditMessageSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GEditMessageData_editMessage.serializer,
        this,
      ) as Map<String, dynamic>);

  static GEditMessageData_editMessage? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GEditMessageData_editMessage.serializer,
        json,
      );
}

abstract class GEditMessageData_editMessage_author
    implements
        Built<GEditMessageData_editMessage_author,
            GEditMessageData_editMessage_authorBuilder>,
        GMessageSummary_author {
  GEditMessageData_editMessage_author._();

  factory GEditMessageData_editMessage_author(
      [void Function(GEditMessageData_editMessage_authorBuilder b)
          updates]) = _$GEditMessageData_editMessage_author;

  static void _initializeBuilder(
          GEditMessageData_editMessage_authorBuilder b) =>
      b..G__typename = 'Principal';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get displayName;
  @override
  GEditMessageData_editMessage_author_homeTag? get homeTag;
  static Serializer<GEditMessageData_editMessage_author> get serializer =>
      _$gEditMessageDataEditMessageAuthorSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GEditMessageData_editMessage_author.serializer,
        this,
      ) as Map<String, dynamic>);

  static GEditMessageData_editMessage_author? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GEditMessageData_editMessage_author.serializer,
        json,
      );
}

abstract class GEditMessageData_editMessage_author_homeTag
    implements
        Built<GEditMessageData_editMessage_author_homeTag,
            GEditMessageData_editMessage_author_homeTagBuilder>,
        GMessageSummary_author_homeTag {
  GEditMessageData_editMessage_author_homeTag._();

  factory GEditMessageData_editMessage_author_homeTag(
      [void Function(GEditMessageData_editMessage_author_homeTagBuilder b)
          updates]) = _$GEditMessageData_editMessage_author_homeTag;

  static void _initializeBuilder(
          GEditMessageData_editMessage_author_homeTagBuilder b) =>
      b..G__typename = 'Tag';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get slug;
  @override
  String get path;
  static Serializer<GEditMessageData_editMessage_author_homeTag>
      get serializer => _$gEditMessageDataEditMessageAuthorHomeTagSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GEditMessageData_editMessage_author_homeTag.serializer,
        this,
      ) as Map<String, dynamic>);

  static GEditMessageData_editMessage_author_homeTag? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GEditMessageData_editMessage_author_homeTag.serializer,
        json,
      );
}

abstract class GEditMessageData_editMessage_mentions
    implements
        Built<GEditMessageData_editMessage_mentions,
            GEditMessageData_editMessage_mentionsBuilder>,
        GMessageSummary_mentions {
  GEditMessageData_editMessage_mentions._();

  factory GEditMessageData_editMessage_mentions(
      [void Function(GEditMessageData_editMessage_mentionsBuilder b)
          updates]) = _$GEditMessageData_editMessage_mentions;

  static void _initializeBuilder(
          GEditMessageData_editMessage_mentionsBuilder b) =>
      b..G__typename = 'Principal';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get displayName;
  @override
  GEditMessageData_editMessage_mentions_homeTag? get homeTag;
  static Serializer<GEditMessageData_editMessage_mentions> get serializer =>
      _$gEditMessageDataEditMessageMentionsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GEditMessageData_editMessage_mentions.serializer,
        this,
      ) as Map<String, dynamic>);

  static GEditMessageData_editMessage_mentions? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GEditMessageData_editMessage_mentions.serializer,
        json,
      );
}

abstract class GEditMessageData_editMessage_mentions_homeTag
    implements
        Built<GEditMessageData_editMessage_mentions_homeTag,
            GEditMessageData_editMessage_mentions_homeTagBuilder>,
        GMessageSummary_mentions_homeTag {
  GEditMessageData_editMessage_mentions_homeTag._();

  factory GEditMessageData_editMessage_mentions_homeTag(
      [void Function(GEditMessageData_editMessage_mentions_homeTagBuilder b)
          updates]) = _$GEditMessageData_editMessage_mentions_homeTag;

  static void _initializeBuilder(
          GEditMessageData_editMessage_mentions_homeTagBuilder b) =>
      b..G__typename = 'Tag';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get slug;
  @override
  String get path;
  static Serializer<GEditMessageData_editMessage_mentions_homeTag>
      get serializer => _$gEditMessageDataEditMessageMentionsHomeTagSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GEditMessageData_editMessage_mentions_homeTag.serializer,
        this,
      ) as Map<String, dynamic>);

  static GEditMessageData_editMessage_mentions_homeTag? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GEditMessageData_editMessage_mentions_homeTag.serializer,
        json,
      );
}

abstract class GEditMessageData_editMessage_referencedTags
    implements
        Built<GEditMessageData_editMessage_referencedTags,
            GEditMessageData_editMessage_referencedTagsBuilder>,
        GMessageSummary_referencedTags {
  GEditMessageData_editMessage_referencedTags._();

  factory GEditMessageData_editMessage_referencedTags(
      [void Function(GEditMessageData_editMessage_referencedTagsBuilder b)
          updates]) = _$GEditMessageData_editMessage_referencedTags;

  static void _initializeBuilder(
          GEditMessageData_editMessage_referencedTagsBuilder b) =>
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
  static Serializer<GEditMessageData_editMessage_referencedTags>
      get serializer => _$gEditMessageDataEditMessageReferencedTagsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GEditMessageData_editMessage_referencedTags.serializer,
        this,
      ) as Map<String, dynamic>);

  static GEditMessageData_editMessage_referencedTags? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GEditMessageData_editMessage_referencedTags.serializer,
        json,
      );
}

abstract class GEditMessageData_editMessage_replyTo
    implements
        Built<GEditMessageData_editMessage_replyTo,
            GEditMessageData_editMessage_replyToBuilder>,
        GMessageSummary_replyTo {
  GEditMessageData_editMessage_replyTo._();

  factory GEditMessageData_editMessage_replyTo(
      [void Function(GEditMessageData_editMessage_replyToBuilder b)
          updates]) = _$GEditMessageData_editMessage_replyTo;

  static void _initializeBuilder(
          GEditMessageData_editMessage_replyToBuilder b) =>
      b..G__typename = 'Message';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get body;
  @override
  _i2.GTime get createdAt;
  @override
  GEditMessageData_editMessage_replyTo_author get author;
  static Serializer<GEditMessageData_editMessage_replyTo> get serializer =>
      _$gEditMessageDataEditMessageReplyToSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GEditMessageData_editMessage_replyTo.serializer,
        this,
      ) as Map<String, dynamic>);

  static GEditMessageData_editMessage_replyTo? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GEditMessageData_editMessage_replyTo.serializer,
        json,
      );
}

abstract class GEditMessageData_editMessage_replyTo_author
    implements
        Built<GEditMessageData_editMessage_replyTo_author,
            GEditMessageData_editMessage_replyTo_authorBuilder>,
        GMessageSummary_replyTo_author {
  GEditMessageData_editMessage_replyTo_author._();

  factory GEditMessageData_editMessage_replyTo_author(
      [void Function(GEditMessageData_editMessage_replyTo_authorBuilder b)
          updates]) = _$GEditMessageData_editMessage_replyTo_author;

  static void _initializeBuilder(
          GEditMessageData_editMessage_replyTo_authorBuilder b) =>
      b..G__typename = 'Principal';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get displayName;
  @override
  GEditMessageData_editMessage_replyTo_author_homeTag? get homeTag;
  static Serializer<GEditMessageData_editMessage_replyTo_author>
      get serializer => _$gEditMessageDataEditMessageReplyToAuthorSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GEditMessageData_editMessage_replyTo_author.serializer,
        this,
      ) as Map<String, dynamic>);

  static GEditMessageData_editMessage_replyTo_author? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GEditMessageData_editMessage_replyTo_author.serializer,
        json,
      );
}

abstract class GEditMessageData_editMessage_replyTo_author_homeTag
    implements
        Built<GEditMessageData_editMessage_replyTo_author_homeTag,
            GEditMessageData_editMessage_replyTo_author_homeTagBuilder>,
        GMessageSummary_replyTo_author_homeTag {
  GEditMessageData_editMessage_replyTo_author_homeTag._();

  factory GEditMessageData_editMessage_replyTo_author_homeTag(
      [void Function(
              GEditMessageData_editMessage_replyTo_author_homeTagBuilder b)
          updates]) = _$GEditMessageData_editMessage_replyTo_author_homeTag;

  static void _initializeBuilder(
          GEditMessageData_editMessage_replyTo_author_homeTagBuilder b) =>
      b..G__typename = 'Tag';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get slug;
  @override
  String get path;
  static Serializer<GEditMessageData_editMessage_replyTo_author_homeTag>
      get serializer =>
          _$gEditMessageDataEditMessageReplyToAuthorHomeTagSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GEditMessageData_editMessage_replyTo_author_homeTag.serializer,
        this,
      ) as Map<String, dynamic>);

  static GEditMessageData_editMessage_replyTo_author_homeTag? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GEditMessageData_editMessage_replyTo_author_homeTag.serializer,
        json,
      );
}

abstract class GDeleteMessageData
    implements Built<GDeleteMessageData, GDeleteMessageDataBuilder> {
  GDeleteMessageData._();

  factory GDeleteMessageData(
          [void Function(GDeleteMessageDataBuilder b) updates]) =
      _$GDeleteMessageData;

  static void _initializeBuilder(GDeleteMessageDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  bool get deleteMessage;
  static Serializer<GDeleteMessageData> get serializer =>
      _$gDeleteMessageDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GDeleteMessageData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GDeleteMessageData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GDeleteMessageData.serializer,
        json,
      );
}

abstract class GPromoteMessageData
    implements Built<GPromoteMessageData, GPromoteMessageDataBuilder> {
  GPromoteMessageData._();

  factory GPromoteMessageData(
          [void Function(GPromoteMessageDataBuilder b) updates]) =
      _$GPromoteMessageData;

  static void _initializeBuilder(GPromoteMessageDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GPromoteMessageData_promoteMessage get promoteMessage;
  static Serializer<GPromoteMessageData> get serializer =>
      _$gPromoteMessageDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GPromoteMessageData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GPromoteMessageData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GPromoteMessageData.serializer,
        json,
      );
}

abstract class GPromoteMessageData_promoteMessage
    implements
        Built<GPromoteMessageData_promoteMessage,
            GPromoteMessageData_promoteMessageBuilder> {
  GPromoteMessageData_promoteMessage._();

  factory GPromoteMessageData_promoteMessage(
      [void Function(GPromoteMessageData_promoteMessageBuilder b)
          updates]) = _$GPromoteMessageData_promoteMessage;

  static void _initializeBuilder(GPromoteMessageData_promoteMessageBuilder b) =>
      b..G__typename = 'Post';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String get id;
  static Serializer<GPromoteMessageData_promoteMessage> get serializer =>
      _$gPromoteMessageDataPromoteMessageSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GPromoteMessageData_promoteMessage.serializer,
        this,
      ) as Map<String, dynamic>);

  static GPromoteMessageData_promoteMessage? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GPromoteMessageData_promoteMessage.serializer,
        json,
      );
}

abstract class GMessageAddedData
    implements Built<GMessageAddedData, GMessageAddedDataBuilder> {
  GMessageAddedData._();

  factory GMessageAddedData(
          [void Function(GMessageAddedDataBuilder b) updates]) =
      _$GMessageAddedData;

  static void _initializeBuilder(GMessageAddedDataBuilder b) =>
      b..G__typename = 'Subscription';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GMessageAddedData_messageAdded get messageAdded;
  static Serializer<GMessageAddedData> get serializer =>
      _$gMessageAddedDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMessageAddedData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMessageAddedData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMessageAddedData.serializer,
        json,
      );
}

abstract class GMessageAddedData_messageAdded
    implements
        Built<GMessageAddedData_messageAdded,
            GMessageAddedData_messageAddedBuilder>,
        GMessageSummary {
  GMessageAddedData_messageAdded._();

  factory GMessageAddedData_messageAdded(
          [void Function(GMessageAddedData_messageAddedBuilder b) updates]) =
      _$GMessageAddedData_messageAdded;

  static void _initializeBuilder(GMessageAddedData_messageAddedBuilder b) =>
      b..G__typename = 'Message';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get body;
  @override
  _i2.GTime get createdAt;
  @override
  _i2.GTime? get editedAt;
  @override
  _i2.GTime? get deletedAt;
  @override
  GMessageAddedData_messageAdded_author get author;
  @override
  BuiltList<GMessageAddedData_messageAdded_mentions> get mentions;
  @override
  BuiltList<GMessageAddedData_messageAdded_referencedTags> get referencedTags;
  @override
  GMessageAddedData_messageAdded_replyTo? get replyTo;
  static Serializer<GMessageAddedData_messageAdded> get serializer =>
      _$gMessageAddedDataMessageAddedSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMessageAddedData_messageAdded.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMessageAddedData_messageAdded? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMessageAddedData_messageAdded.serializer,
        json,
      );
}

abstract class GMessageAddedData_messageAdded_author
    implements
        Built<GMessageAddedData_messageAdded_author,
            GMessageAddedData_messageAdded_authorBuilder>,
        GMessageSummary_author {
  GMessageAddedData_messageAdded_author._();

  factory GMessageAddedData_messageAdded_author(
      [void Function(GMessageAddedData_messageAdded_authorBuilder b)
          updates]) = _$GMessageAddedData_messageAdded_author;

  static void _initializeBuilder(
          GMessageAddedData_messageAdded_authorBuilder b) =>
      b..G__typename = 'Principal';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get displayName;
  @override
  GMessageAddedData_messageAdded_author_homeTag? get homeTag;
  static Serializer<GMessageAddedData_messageAdded_author> get serializer =>
      _$gMessageAddedDataMessageAddedAuthorSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMessageAddedData_messageAdded_author.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMessageAddedData_messageAdded_author? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMessageAddedData_messageAdded_author.serializer,
        json,
      );
}

abstract class GMessageAddedData_messageAdded_author_homeTag
    implements
        Built<GMessageAddedData_messageAdded_author_homeTag,
            GMessageAddedData_messageAdded_author_homeTagBuilder>,
        GMessageSummary_author_homeTag {
  GMessageAddedData_messageAdded_author_homeTag._();

  factory GMessageAddedData_messageAdded_author_homeTag(
      [void Function(GMessageAddedData_messageAdded_author_homeTagBuilder b)
          updates]) = _$GMessageAddedData_messageAdded_author_homeTag;

  static void _initializeBuilder(
          GMessageAddedData_messageAdded_author_homeTagBuilder b) =>
      b..G__typename = 'Tag';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get slug;
  @override
  String get path;
  static Serializer<GMessageAddedData_messageAdded_author_homeTag>
      get serializer => _$gMessageAddedDataMessageAddedAuthorHomeTagSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMessageAddedData_messageAdded_author_homeTag.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMessageAddedData_messageAdded_author_homeTag? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMessageAddedData_messageAdded_author_homeTag.serializer,
        json,
      );
}

abstract class GMessageAddedData_messageAdded_mentions
    implements
        Built<GMessageAddedData_messageAdded_mentions,
            GMessageAddedData_messageAdded_mentionsBuilder>,
        GMessageSummary_mentions {
  GMessageAddedData_messageAdded_mentions._();

  factory GMessageAddedData_messageAdded_mentions(
      [void Function(GMessageAddedData_messageAdded_mentionsBuilder b)
          updates]) = _$GMessageAddedData_messageAdded_mentions;

  static void _initializeBuilder(
          GMessageAddedData_messageAdded_mentionsBuilder b) =>
      b..G__typename = 'Principal';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get displayName;
  @override
  GMessageAddedData_messageAdded_mentions_homeTag? get homeTag;
  static Serializer<GMessageAddedData_messageAdded_mentions> get serializer =>
      _$gMessageAddedDataMessageAddedMentionsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMessageAddedData_messageAdded_mentions.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMessageAddedData_messageAdded_mentions? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMessageAddedData_messageAdded_mentions.serializer,
        json,
      );
}

abstract class GMessageAddedData_messageAdded_mentions_homeTag
    implements
        Built<GMessageAddedData_messageAdded_mentions_homeTag,
            GMessageAddedData_messageAdded_mentions_homeTagBuilder>,
        GMessageSummary_mentions_homeTag {
  GMessageAddedData_messageAdded_mentions_homeTag._();

  factory GMessageAddedData_messageAdded_mentions_homeTag(
      [void Function(GMessageAddedData_messageAdded_mentions_homeTagBuilder b)
          updates]) = _$GMessageAddedData_messageAdded_mentions_homeTag;

  static void _initializeBuilder(
          GMessageAddedData_messageAdded_mentions_homeTagBuilder b) =>
      b..G__typename = 'Tag';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get slug;
  @override
  String get path;
  static Serializer<GMessageAddedData_messageAdded_mentions_homeTag>
      get serializer =>
          _$gMessageAddedDataMessageAddedMentionsHomeTagSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMessageAddedData_messageAdded_mentions_homeTag.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMessageAddedData_messageAdded_mentions_homeTag? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMessageAddedData_messageAdded_mentions_homeTag.serializer,
        json,
      );
}

abstract class GMessageAddedData_messageAdded_referencedTags
    implements
        Built<GMessageAddedData_messageAdded_referencedTags,
            GMessageAddedData_messageAdded_referencedTagsBuilder>,
        GMessageSummary_referencedTags {
  GMessageAddedData_messageAdded_referencedTags._();

  factory GMessageAddedData_messageAdded_referencedTags(
      [void Function(GMessageAddedData_messageAdded_referencedTagsBuilder b)
          updates]) = _$GMessageAddedData_messageAdded_referencedTags;

  static void _initializeBuilder(
          GMessageAddedData_messageAdded_referencedTagsBuilder b) =>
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
  static Serializer<GMessageAddedData_messageAdded_referencedTags>
      get serializer => _$gMessageAddedDataMessageAddedReferencedTagsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMessageAddedData_messageAdded_referencedTags.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMessageAddedData_messageAdded_referencedTags? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMessageAddedData_messageAdded_referencedTags.serializer,
        json,
      );
}

abstract class GMessageAddedData_messageAdded_replyTo
    implements
        Built<GMessageAddedData_messageAdded_replyTo,
            GMessageAddedData_messageAdded_replyToBuilder>,
        GMessageSummary_replyTo {
  GMessageAddedData_messageAdded_replyTo._();

  factory GMessageAddedData_messageAdded_replyTo(
      [void Function(GMessageAddedData_messageAdded_replyToBuilder b)
          updates]) = _$GMessageAddedData_messageAdded_replyTo;

  static void _initializeBuilder(
          GMessageAddedData_messageAdded_replyToBuilder b) =>
      b..G__typename = 'Message';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get body;
  @override
  _i2.GTime get createdAt;
  @override
  GMessageAddedData_messageAdded_replyTo_author get author;
  static Serializer<GMessageAddedData_messageAdded_replyTo> get serializer =>
      _$gMessageAddedDataMessageAddedReplyToSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMessageAddedData_messageAdded_replyTo.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMessageAddedData_messageAdded_replyTo? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMessageAddedData_messageAdded_replyTo.serializer,
        json,
      );
}

abstract class GMessageAddedData_messageAdded_replyTo_author
    implements
        Built<GMessageAddedData_messageAdded_replyTo_author,
            GMessageAddedData_messageAdded_replyTo_authorBuilder>,
        GMessageSummary_replyTo_author {
  GMessageAddedData_messageAdded_replyTo_author._();

  factory GMessageAddedData_messageAdded_replyTo_author(
      [void Function(GMessageAddedData_messageAdded_replyTo_authorBuilder b)
          updates]) = _$GMessageAddedData_messageAdded_replyTo_author;

  static void _initializeBuilder(
          GMessageAddedData_messageAdded_replyTo_authorBuilder b) =>
      b..G__typename = 'Principal';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get displayName;
  @override
  GMessageAddedData_messageAdded_replyTo_author_homeTag? get homeTag;
  static Serializer<GMessageAddedData_messageAdded_replyTo_author>
      get serializer => _$gMessageAddedDataMessageAddedReplyToAuthorSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMessageAddedData_messageAdded_replyTo_author.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMessageAddedData_messageAdded_replyTo_author? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMessageAddedData_messageAdded_replyTo_author.serializer,
        json,
      );
}

abstract class GMessageAddedData_messageAdded_replyTo_author_homeTag
    implements
        Built<GMessageAddedData_messageAdded_replyTo_author_homeTag,
            GMessageAddedData_messageAdded_replyTo_author_homeTagBuilder>,
        GMessageSummary_replyTo_author_homeTag {
  GMessageAddedData_messageAdded_replyTo_author_homeTag._();

  factory GMessageAddedData_messageAdded_replyTo_author_homeTag(
      [void Function(
              GMessageAddedData_messageAdded_replyTo_author_homeTagBuilder b)
          updates]) = _$GMessageAddedData_messageAdded_replyTo_author_homeTag;

  static void _initializeBuilder(
          GMessageAddedData_messageAdded_replyTo_author_homeTagBuilder b) =>
      b..G__typename = 'Tag';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get slug;
  @override
  String get path;
  static Serializer<GMessageAddedData_messageAdded_replyTo_author_homeTag>
      get serializer =>
          _$gMessageAddedDataMessageAddedReplyToAuthorHomeTagSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMessageAddedData_messageAdded_replyTo_author_homeTag.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMessageAddedData_messageAdded_replyTo_author_homeTag? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMessageAddedData_messageAdded_replyTo_author_homeTag.serializer,
        json,
      );
}

abstract class GRoomChangedData
    implements Built<GRoomChangedData, GRoomChangedDataBuilder> {
  GRoomChangedData._();

  factory GRoomChangedData([void Function(GRoomChangedDataBuilder b) updates]) =
      _$GRoomChangedData;

  static void _initializeBuilder(GRoomChangedDataBuilder b) =>
      b..G__typename = 'Subscription';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GRoomChangedData_roomChanged get roomChanged;
  static Serializer<GRoomChangedData> get serializer =>
      _$gRoomChangedDataSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GRoomChangedData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GRoomChangedData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GRoomChangedData.serializer,
        json,
      );
}

abstract class GRoomChangedData_roomChanged
    implements
        Built<GRoomChangedData_roomChanged,
            GRoomChangedData_roomChangedBuilder> {
  GRoomChangedData_roomChanged._();

  factory GRoomChangedData_roomChanged(
          [void Function(GRoomChangedData_roomChangedBuilder b) updates]) =
      _$GRoomChangedData_roomChanged;

  static void _initializeBuilder(GRoomChangedData_roomChangedBuilder b) =>
      b..G__typename = 'ChatRoomChange';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  _i2.GChatRoomChangeKind get kind;
  _i2.GTime? get lastMessageAt;
  GRoomChangedData_roomChanged_room get room;
  static Serializer<GRoomChangedData_roomChanged> get serializer =>
      _$gRoomChangedDataRoomChangedSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GRoomChangedData_roomChanged.serializer,
        this,
      ) as Map<String, dynamic>);

  static GRoomChangedData_roomChanged? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GRoomChangedData_roomChanged.serializer,
        json,
      );
}

abstract class GRoomChangedData_roomChanged_room
    implements
        Built<GRoomChangedData_roomChanged_room,
            GRoomChangedData_roomChanged_roomBuilder>,
        GChatRoomSummary {
  GRoomChangedData_roomChanged_room._();

  factory GRoomChangedData_roomChanged_room(
          [void Function(GRoomChangedData_roomChanged_roomBuilder b) updates]) =
      _$GRoomChangedData_roomChanged_room;

  static void _initializeBuilder(GRoomChangedData_roomChanged_roomBuilder b) =>
      b..G__typename = 'ChatRoom';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  bool get isDM;
  @override
  _i2.GTime get createdAt;
  @override
  _i2.GTime? get archivedAt;
  @override
  _i2.GTime get lastMessageAt;
  @override
  BuiltList<GRoomChangedData_roomChanged_room_tags> get tags;
  @override
  BuiltList<GRoomChangedData_roomChanged_room_participants> get participants;
  static Serializer<GRoomChangedData_roomChanged_room> get serializer =>
      _$gRoomChangedDataRoomChangedRoomSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GRoomChangedData_roomChanged_room.serializer,
        this,
      ) as Map<String, dynamic>);

  static GRoomChangedData_roomChanged_room? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GRoomChangedData_roomChanged_room.serializer,
        json,
      );
}

abstract class GRoomChangedData_roomChanged_room_tags
    implements
        Built<GRoomChangedData_roomChanged_room_tags,
            GRoomChangedData_roomChanged_room_tagsBuilder>,
        GChatRoomSummary_tags {
  GRoomChangedData_roomChanged_room_tags._();

  factory GRoomChangedData_roomChanged_room_tags(
      [void Function(GRoomChangedData_roomChanged_room_tagsBuilder b)
          updates]) = _$GRoomChangedData_roomChanged_room_tags;

  static void _initializeBuilder(
          GRoomChangedData_roomChanged_room_tagsBuilder b) =>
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
  static Serializer<GRoomChangedData_roomChanged_room_tags> get serializer =>
      _$gRoomChangedDataRoomChangedRoomTagsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GRoomChangedData_roomChanged_room_tags.serializer,
        this,
      ) as Map<String, dynamic>);

  static GRoomChangedData_roomChanged_room_tags? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GRoomChangedData_roomChanged_room_tags.serializer,
        json,
      );
}

abstract class GRoomChangedData_roomChanged_room_participants
    implements
        Built<GRoomChangedData_roomChanged_room_participants,
            GRoomChangedData_roomChanged_room_participantsBuilder>,
        GChatRoomSummary_participants {
  GRoomChangedData_roomChanged_room_participants._();

  factory GRoomChangedData_roomChanged_room_participants(
      [void Function(GRoomChangedData_roomChanged_room_participantsBuilder b)
          updates]) = _$GRoomChangedData_roomChanged_room_participants;

  static void _initializeBuilder(
          GRoomChangedData_roomChanged_room_participantsBuilder b) =>
      b..G__typename = 'ChatRoomParticipant';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  GRoomChangedData_roomChanged_room_participants_principal get principal;
  static Serializer<GRoomChangedData_roomChanged_room_participants>
      get serializer => _$gRoomChangedDataRoomChangedRoomParticipantsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GRoomChangedData_roomChanged_room_participants.serializer,
        this,
      ) as Map<String, dynamic>);

  static GRoomChangedData_roomChanged_room_participants? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GRoomChangedData_roomChanged_room_participants.serializer,
        json,
      );
}

abstract class GRoomChangedData_roomChanged_room_participants_principal
    implements
        Built<GRoomChangedData_roomChanged_room_participants_principal,
            GRoomChangedData_roomChanged_room_participants_principalBuilder>,
        GChatRoomSummary_participants_principal {
  GRoomChangedData_roomChanged_room_participants_principal._();

  factory GRoomChangedData_roomChanged_room_participants_principal(
      [void Function(
              GRoomChangedData_roomChanged_room_participants_principalBuilder b)
          updates]) = _$GRoomChangedData_roomChanged_room_participants_principal;

  static void _initializeBuilder(
          GRoomChangedData_roomChanged_room_participants_principalBuilder b) =>
      b..G__typename = 'Principal';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get displayName;
  static Serializer<GRoomChangedData_roomChanged_room_participants_principal>
      get serializer =>
          _$gRoomChangedDataRoomChangedRoomParticipantsPrincipalSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GRoomChangedData_roomChanged_room_participants_principal.serializer,
        this,
      ) as Map<String, dynamic>);

  static GRoomChangedData_roomChanged_room_participants_principal? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GRoomChangedData_roomChanged_room_participants_principal.serializer,
        json,
      );
}

abstract class GMessageSummary {
  String get G__typename;
  String get id;
  String get body;
  _i2.GTime get createdAt;
  _i2.GTime? get editedAt;
  _i2.GTime? get deletedAt;
  GMessageSummary_author get author;
  BuiltList<GMessageSummary_mentions> get mentions;
  BuiltList<GMessageSummary_referencedTags> get referencedTags;
  GMessageSummary_replyTo? get replyTo;
  Map<String, dynamic> toJson();
}

abstract class GMessageSummary_author {
  String get G__typename;
  String get id;
  String get displayName;
  GMessageSummary_author_homeTag? get homeTag;
  Map<String, dynamic> toJson();
}

abstract class GMessageSummary_author_homeTag {
  String get G__typename;
  String get slug;
  String get path;
  Map<String, dynamic> toJson();
}

abstract class GMessageSummary_mentions {
  String get G__typename;
  String get id;
  String get displayName;
  GMessageSummary_mentions_homeTag? get homeTag;
  Map<String, dynamic> toJson();
}

abstract class GMessageSummary_mentions_homeTag {
  String get G__typename;
  String get slug;
  String get path;
  Map<String, dynamic> toJson();
}

abstract class GMessageSummary_referencedTags {
  String get G__typename;
  String get id;
  String get slug;
  String get displayName;
  String get path;
  Map<String, dynamic> toJson();
}

abstract class GMessageSummary_replyTo {
  String get G__typename;
  String get id;
  String get body;
  _i2.GTime get createdAt;
  GMessageSummary_replyTo_author get author;
  Map<String, dynamic> toJson();
}

abstract class GMessageSummary_replyTo_author {
  String get G__typename;
  String get id;
  String get displayName;
  GMessageSummary_replyTo_author_homeTag? get homeTag;
  Map<String, dynamic> toJson();
}

abstract class GMessageSummary_replyTo_author_homeTag {
  String get G__typename;
  String get slug;
  String get path;
  Map<String, dynamic> toJson();
}

abstract class GMessageSummaryData
    implements
        Built<GMessageSummaryData, GMessageSummaryDataBuilder>,
        GMessageSummary {
  GMessageSummaryData._();

  factory GMessageSummaryData(
          [void Function(GMessageSummaryDataBuilder b) updates]) =
      _$GMessageSummaryData;

  static void _initializeBuilder(GMessageSummaryDataBuilder b) =>
      b..G__typename = 'Message';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get body;
  @override
  _i2.GTime get createdAt;
  @override
  _i2.GTime? get editedAt;
  @override
  _i2.GTime? get deletedAt;
  @override
  GMessageSummaryData_author get author;
  @override
  BuiltList<GMessageSummaryData_mentions> get mentions;
  @override
  BuiltList<GMessageSummaryData_referencedTags> get referencedTags;
  @override
  GMessageSummaryData_replyTo? get replyTo;
  static Serializer<GMessageSummaryData> get serializer =>
      _$gMessageSummaryDataSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMessageSummaryData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMessageSummaryData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMessageSummaryData.serializer,
        json,
      );
}

abstract class GMessageSummaryData_author
    implements
        Built<GMessageSummaryData_author, GMessageSummaryData_authorBuilder>,
        GMessageSummary_author {
  GMessageSummaryData_author._();

  factory GMessageSummaryData_author(
          [void Function(GMessageSummaryData_authorBuilder b) updates]) =
      _$GMessageSummaryData_author;

  static void _initializeBuilder(GMessageSummaryData_authorBuilder b) =>
      b..G__typename = 'Principal';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get displayName;
  @override
  GMessageSummaryData_author_homeTag? get homeTag;
  static Serializer<GMessageSummaryData_author> get serializer =>
      _$gMessageSummaryDataAuthorSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMessageSummaryData_author.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMessageSummaryData_author? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMessageSummaryData_author.serializer,
        json,
      );
}

abstract class GMessageSummaryData_author_homeTag
    implements
        Built<GMessageSummaryData_author_homeTag,
            GMessageSummaryData_author_homeTagBuilder>,
        GMessageSummary_author_homeTag {
  GMessageSummaryData_author_homeTag._();

  factory GMessageSummaryData_author_homeTag(
      [void Function(GMessageSummaryData_author_homeTagBuilder b)
          updates]) = _$GMessageSummaryData_author_homeTag;

  static void _initializeBuilder(GMessageSummaryData_author_homeTagBuilder b) =>
      b..G__typename = 'Tag';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get slug;
  @override
  String get path;
  static Serializer<GMessageSummaryData_author_homeTag> get serializer =>
      _$gMessageSummaryDataAuthorHomeTagSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMessageSummaryData_author_homeTag.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMessageSummaryData_author_homeTag? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMessageSummaryData_author_homeTag.serializer,
        json,
      );
}

abstract class GMessageSummaryData_mentions
    implements
        Built<GMessageSummaryData_mentions,
            GMessageSummaryData_mentionsBuilder>,
        GMessageSummary_mentions {
  GMessageSummaryData_mentions._();

  factory GMessageSummaryData_mentions(
          [void Function(GMessageSummaryData_mentionsBuilder b) updates]) =
      _$GMessageSummaryData_mentions;

  static void _initializeBuilder(GMessageSummaryData_mentionsBuilder b) =>
      b..G__typename = 'Principal';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get displayName;
  @override
  GMessageSummaryData_mentions_homeTag? get homeTag;
  static Serializer<GMessageSummaryData_mentions> get serializer =>
      _$gMessageSummaryDataMentionsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMessageSummaryData_mentions.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMessageSummaryData_mentions? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMessageSummaryData_mentions.serializer,
        json,
      );
}

abstract class GMessageSummaryData_mentions_homeTag
    implements
        Built<GMessageSummaryData_mentions_homeTag,
            GMessageSummaryData_mentions_homeTagBuilder>,
        GMessageSummary_mentions_homeTag {
  GMessageSummaryData_mentions_homeTag._();

  factory GMessageSummaryData_mentions_homeTag(
      [void Function(GMessageSummaryData_mentions_homeTagBuilder b)
          updates]) = _$GMessageSummaryData_mentions_homeTag;

  static void _initializeBuilder(
          GMessageSummaryData_mentions_homeTagBuilder b) =>
      b..G__typename = 'Tag';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get slug;
  @override
  String get path;
  static Serializer<GMessageSummaryData_mentions_homeTag> get serializer =>
      _$gMessageSummaryDataMentionsHomeTagSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMessageSummaryData_mentions_homeTag.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMessageSummaryData_mentions_homeTag? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMessageSummaryData_mentions_homeTag.serializer,
        json,
      );
}

abstract class GMessageSummaryData_referencedTags
    implements
        Built<GMessageSummaryData_referencedTags,
            GMessageSummaryData_referencedTagsBuilder>,
        GMessageSummary_referencedTags {
  GMessageSummaryData_referencedTags._();

  factory GMessageSummaryData_referencedTags(
      [void Function(GMessageSummaryData_referencedTagsBuilder b)
          updates]) = _$GMessageSummaryData_referencedTags;

  static void _initializeBuilder(GMessageSummaryData_referencedTagsBuilder b) =>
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
  static Serializer<GMessageSummaryData_referencedTags> get serializer =>
      _$gMessageSummaryDataReferencedTagsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMessageSummaryData_referencedTags.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMessageSummaryData_referencedTags? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMessageSummaryData_referencedTags.serializer,
        json,
      );
}

abstract class GMessageSummaryData_replyTo
    implements
        Built<GMessageSummaryData_replyTo, GMessageSummaryData_replyToBuilder>,
        GMessageSummary_replyTo {
  GMessageSummaryData_replyTo._();

  factory GMessageSummaryData_replyTo(
          [void Function(GMessageSummaryData_replyToBuilder b) updates]) =
      _$GMessageSummaryData_replyTo;

  static void _initializeBuilder(GMessageSummaryData_replyToBuilder b) =>
      b..G__typename = 'Message';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get body;
  @override
  _i2.GTime get createdAt;
  @override
  GMessageSummaryData_replyTo_author get author;
  static Serializer<GMessageSummaryData_replyTo> get serializer =>
      _$gMessageSummaryDataReplyToSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMessageSummaryData_replyTo.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMessageSummaryData_replyTo? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMessageSummaryData_replyTo.serializer,
        json,
      );
}

abstract class GMessageSummaryData_replyTo_author
    implements
        Built<GMessageSummaryData_replyTo_author,
            GMessageSummaryData_replyTo_authorBuilder>,
        GMessageSummary_replyTo_author {
  GMessageSummaryData_replyTo_author._();

  factory GMessageSummaryData_replyTo_author(
      [void Function(GMessageSummaryData_replyTo_authorBuilder b)
          updates]) = _$GMessageSummaryData_replyTo_author;

  static void _initializeBuilder(GMessageSummaryData_replyTo_authorBuilder b) =>
      b..G__typename = 'Principal';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get displayName;
  @override
  GMessageSummaryData_replyTo_author_homeTag? get homeTag;
  static Serializer<GMessageSummaryData_replyTo_author> get serializer =>
      _$gMessageSummaryDataReplyToAuthorSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMessageSummaryData_replyTo_author.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMessageSummaryData_replyTo_author? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMessageSummaryData_replyTo_author.serializer,
        json,
      );
}

abstract class GMessageSummaryData_replyTo_author_homeTag
    implements
        Built<GMessageSummaryData_replyTo_author_homeTag,
            GMessageSummaryData_replyTo_author_homeTagBuilder>,
        GMessageSummary_replyTo_author_homeTag {
  GMessageSummaryData_replyTo_author_homeTag._();

  factory GMessageSummaryData_replyTo_author_homeTag(
      [void Function(GMessageSummaryData_replyTo_author_homeTagBuilder b)
          updates]) = _$GMessageSummaryData_replyTo_author_homeTag;

  static void _initializeBuilder(
          GMessageSummaryData_replyTo_author_homeTagBuilder b) =>
      b..G__typename = 'Tag';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get slug;
  @override
  String get path;
  static Serializer<GMessageSummaryData_replyTo_author_homeTag>
      get serializer => _$gMessageSummaryDataReplyToAuthorHomeTagSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GMessageSummaryData_replyTo_author_homeTag.serializer,
        this,
      ) as Map<String, dynamic>);

  static GMessageSummaryData_replyTo_author_homeTag? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMessageSummaryData_replyTo_author_homeTag.serializer,
        json,
      );
}

abstract class GChatRoomSummary {
  String get G__typename;
  String get id;
  bool get isDM;
  _i2.GTime get createdAt;
  _i2.GTime? get archivedAt;
  _i2.GTime get lastMessageAt;
  BuiltList<GChatRoomSummary_tags> get tags;
  BuiltList<GChatRoomSummary_participants> get participants;
  Map<String, dynamic> toJson();
}

abstract class GChatRoomSummary_tags {
  String get G__typename;
  String get id;
  String get slug;
  String get displayName;
  Map<String, dynamic> toJson();
}

abstract class GChatRoomSummary_participants {
  String get G__typename;
  GChatRoomSummary_participants_principal get principal;
  Map<String, dynamic> toJson();
}

abstract class GChatRoomSummary_participants_principal {
  String get G__typename;
  String get id;
  String get displayName;
  Map<String, dynamic> toJson();
}

abstract class GChatRoomSummaryData
    implements
        Built<GChatRoomSummaryData, GChatRoomSummaryDataBuilder>,
        GChatRoomSummary {
  GChatRoomSummaryData._();

  factory GChatRoomSummaryData(
          [void Function(GChatRoomSummaryDataBuilder b) updates]) =
      _$GChatRoomSummaryData;

  static void _initializeBuilder(GChatRoomSummaryDataBuilder b) =>
      b..G__typename = 'ChatRoom';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  bool get isDM;
  @override
  _i2.GTime get createdAt;
  @override
  _i2.GTime? get archivedAt;
  @override
  _i2.GTime get lastMessageAt;
  @override
  BuiltList<GChatRoomSummaryData_tags> get tags;
  @override
  BuiltList<GChatRoomSummaryData_participants> get participants;
  static Serializer<GChatRoomSummaryData> get serializer =>
      _$gChatRoomSummaryDataSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GChatRoomSummaryData.serializer,
        this,
      ) as Map<String, dynamic>);

  static GChatRoomSummaryData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GChatRoomSummaryData.serializer,
        json,
      );
}

abstract class GChatRoomSummaryData_tags
    implements
        Built<GChatRoomSummaryData_tags, GChatRoomSummaryData_tagsBuilder>,
        GChatRoomSummary_tags {
  GChatRoomSummaryData_tags._();

  factory GChatRoomSummaryData_tags(
          [void Function(GChatRoomSummaryData_tagsBuilder b) updates]) =
      _$GChatRoomSummaryData_tags;

  static void _initializeBuilder(GChatRoomSummaryData_tagsBuilder b) =>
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
  static Serializer<GChatRoomSummaryData_tags> get serializer =>
      _$gChatRoomSummaryDataTagsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GChatRoomSummaryData_tags.serializer,
        this,
      ) as Map<String, dynamic>);

  static GChatRoomSummaryData_tags? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GChatRoomSummaryData_tags.serializer,
        json,
      );
}

abstract class GChatRoomSummaryData_participants
    implements
        Built<GChatRoomSummaryData_participants,
            GChatRoomSummaryData_participantsBuilder>,
        GChatRoomSummary_participants {
  GChatRoomSummaryData_participants._();

  factory GChatRoomSummaryData_participants(
          [void Function(GChatRoomSummaryData_participantsBuilder b) updates]) =
      _$GChatRoomSummaryData_participants;

  static void _initializeBuilder(GChatRoomSummaryData_participantsBuilder b) =>
      b..G__typename = 'ChatRoomParticipant';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  GChatRoomSummaryData_participants_principal get principal;
  static Serializer<GChatRoomSummaryData_participants> get serializer =>
      _$gChatRoomSummaryDataParticipantsSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GChatRoomSummaryData_participants.serializer,
        this,
      ) as Map<String, dynamic>);

  static GChatRoomSummaryData_participants? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GChatRoomSummaryData_participants.serializer,
        json,
      );
}

abstract class GChatRoomSummaryData_participants_principal
    implements
        Built<GChatRoomSummaryData_participants_principal,
            GChatRoomSummaryData_participants_principalBuilder>,
        GChatRoomSummary_participants_principal {
  GChatRoomSummaryData_participants_principal._();

  factory GChatRoomSummaryData_participants_principal(
      [void Function(GChatRoomSummaryData_participants_principalBuilder b)
          updates]) = _$GChatRoomSummaryData_participants_principal;

  static void _initializeBuilder(
          GChatRoomSummaryData_participants_principalBuilder b) =>
      b..G__typename = 'Principal';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String get displayName;
  static Serializer<GChatRoomSummaryData_participants_principal>
      get serializer => _$gChatRoomSummaryDataParticipantsPrincipalSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
        GChatRoomSummaryData_participants_principal.serializer,
        this,
      ) as Map<String, dynamic>);

  static GChatRoomSummaryData_participants_principal? fromJson(
          Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GChatRoomSummaryData_participants_principal.serializer,
        json,
      );
}
