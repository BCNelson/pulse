// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'serializers.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializers _$serializers = (Serializers().toBuilder()
      ..add(FetchPolicy.serializer)
      ..add(GAddWorkspaceMemberData.serializer)
      ..add(GAddWorkspaceMemberData_addWorkspaceMember.serializer)
      ..add(GAddWorkspaceMemberData_addWorkspaceMember_members.serializer)
      ..add(GAddWorkspaceMemberReq.serializer)
      ..add(GAddWorkspaceMemberVars.serializer)
      ..add(GAttachmentOwnerKind.serializer)
      ..add(GCancelSnoozeData.serializer)
      ..add(GCancelSnoozeData_cancelSnooze.serializer)
      ..add(GCancelSnoozeData_cancelSnooze_quietHours.serializer)
      ..add(GCancelSnoozeData_cancelSnooze_reasons.serializer)
      ..add(GCancelSnoozeData_cancelSnooze_reasons_assignment.serializer)
      ..add(GCancelSnoozeData_cancelSnooze_reasons_dm.serializer)
      ..add(GCancelSnoozeData_cancelSnooze_reasons_mention.serializer)
      ..add(GCancelSnoozeData_cancelSnooze_reasons_tagSubscription.serializer)
      ..add(GCancelSnoozeData_cancelSnooze_reasons_watcher.serializer)
      ..add(GCancelSnoozeReq.serializer)
      ..add(GCancelSnoozeVars.serializer)
      ..add(GChannelPrefsFieldsData.serializer)
      ..add(GChannelPrefsFieldsReq.serializer)
      ..add(GChannelPrefsFieldsVars.serializer)
      ..add(GChannelPrefsInput.serializer)
      ..add(GChatRoomChangeKind.serializer)
      ..add(GChatRoomDetailData.serializer)
      ..add(GChatRoomDetailData_chatRoom.serializer)
      ..add(GChatRoomDetailData_chatRoom_messages.serializer)
      ..add(GChatRoomDetailData_chatRoom_messages_edges.serializer)
      ..add(GChatRoomDetailData_chatRoom_messages_edges_node.serializer)
      ..add(GChatRoomDetailData_chatRoom_messages_edges_node_author.serializer)
      ..add(GChatRoomDetailData_chatRoom_messages_edges_node_author_homeTag
          .serializer)
      ..add(
          GChatRoomDetailData_chatRoom_messages_edges_node_mentions.serializer)
      ..add(GChatRoomDetailData_chatRoom_messages_edges_node_mentions_homeTag
          .serializer)
      ..add(GChatRoomDetailData_chatRoom_messages_edges_node_referencedTags
          .serializer)
      ..add(GChatRoomDetailData_chatRoom_messages_edges_node_replyTo.serializer)
      ..add(GChatRoomDetailData_chatRoom_messages_edges_node_replyTo_author
          .serializer)
      ..add(
          GChatRoomDetailData_chatRoom_messages_edges_node_replyTo_author_homeTag
              .serializer)
      ..add(GChatRoomDetailData_chatRoom_participants.serializer)
      ..add(GChatRoomDetailData_chatRoom_participants_principal.serializer)
      ..add(GChatRoomDetailData_chatRoom_tags.serializer)
      ..add(GChatRoomDetailReq.serializer)
      ..add(GChatRoomDetailVars.serializer)
      ..add(GChatRoomSummaryData.serializer)
      ..add(GChatRoomSummaryData_participants.serializer)
      ..add(GChatRoomSummaryData_participants_principal.serializer)
      ..add(GChatRoomSummaryData_tags.serializer)
      ..add(GChatRoomSummaryReq.serializer)
      ..add(GChatRoomSummaryVars.serializer)
      ..add(GClearTagNotificationOverrideData.serializer)
      ..add(GClearTagNotificationOverrideReq.serializer)
      ..add(GClearTagNotificationOverrideVars.serializer)
      ..add(GCommentSummaryData.serializer)
      ..add(GCommentSummaryData_author.serializer)
      ..add(GCommentSummaryData_author_homeTag.serializer)
      ..add(GCommentSummaryData_mentions.serializer)
      ..add(GCommentSummaryData_mentions_homeTag.serializer)
      ..add(GCommentSummaryData_reactions.serializer)
      ..add(GCommentSummaryData_referencedTags.serializer)
      ..add(GCommentSummaryReq.serializer)
      ..add(GCommentSummaryVars.serializer)
      ..add(GCreateChatRoomData.serializer)
      ..add(GCreateChatRoomData_createChatRoom.serializer)
      ..add(GCreateChatRoomData_createChatRoom_participants.serializer)
      ..add(
          GCreateChatRoomData_createChatRoom_participants_principal.serializer)
      ..add(GCreateChatRoomData_createChatRoom_tags.serializer)
      ..add(GCreateChatRoomInput.serializer)
      ..add(GCreateChatRoomReq.serializer)
      ..add(GCreateChatRoomVars.serializer)
      ..add(GCreateCommentData.serializer)
      ..add(GCreateCommentData_createComment.serializer)
      ..add(GCreateCommentData_createComment_author.serializer)
      ..add(GCreateCommentData_createComment_author_homeTag.serializer)
      ..add(GCreateCommentData_createComment_mentions.serializer)
      ..add(GCreateCommentData_createComment_mentions_homeTag.serializer)
      ..add(GCreateCommentData_createComment_reactions.serializer)
      ..add(GCreateCommentData_createComment_referencedTags.serializer)
      ..add(GCreateCommentInput.serializer)
      ..add(GCreateCommentReq.serializer)
      ..add(GCreateCommentVars.serializer)
      ..add(GCreateDMData.serializer)
      ..add(GCreateDMData_createDM.serializer)
      ..add(GCreateDMData_createDM_participants.serializer)
      ..add(GCreateDMData_createDM_participants_principal.serializer)
      ..add(GCreateDMData_createDM_tags.serializer)
      ..add(GCreateDMInput.serializer)
      ..add(GCreateDMReq.serializer)
      ..add(GCreateDMVars.serializer)
      ..add(GCreatePostData.serializer)
      ..add(GCreatePostData_createPost.serializer)
      ..add(GCreatePostData_createPost_author.serializer)
      ..add(GCreatePostData_createPost_author_homeTag.serializer)
      ..add(GCreatePostData_createPost_comments.serializer)
      ..add(GCreatePostData_createPost_comments_edges.serializer)
      ..add(GCreatePostData_createPost_comments_edges_node.serializer)
      ..add(GCreatePostData_createPost_mentions.serializer)
      ..add(GCreatePostData_createPost_mentions_homeTag.serializer)
      ..add(GCreatePostData_createPost_reactions.serializer)
      ..add(GCreatePostData_createPost_referencedTags.serializer)
      ..add(GCreatePostInput.serializer)
      ..add(GCreatePostReq.serializer)
      ..add(GCreatePostVars.serializer)
      ..add(GCreateTagInput.serializer)
      ..add(GCreateTaskInput.serializer)
      ..add(GCreateWorkspaceData.serializer)
      ..add(GCreateWorkspaceData_createWorkspace.serializer)
      ..add(GCreateWorkspaceData_createWorkspace_rootTag.serializer)
      ..add(GCreateWorkspaceInput.serializer)
      ..add(GCreateWorkspaceReq.serializer)
      ..add(GCreateWorkspaceVars.serializer)
      ..add(GDecisionStatus.serializer)
      ..add(GDeleteMessageData.serializer)
      ..add(GDeleteMessageReq.serializer)
      ..add(GDeleteMessageVars.serializer)
      ..add(GDeviceFieldsData.serializer)
      ..add(GDeviceFieldsData_pushFilter.serializer)
      ..add(GDeviceFieldsReq.serializer)
      ..add(GDeviceFieldsVars.serializer)
      ..add(GDevicePlatform.serializer)
      ..add(GEditMessageData.serializer)
      ..add(GEditMessageData_editMessage.serializer)
      ..add(GEditMessageData_editMessage_author.serializer)
      ..add(GEditMessageData_editMessage_author_homeTag.serializer)
      ..add(GEditMessageData_editMessage_mentions.serializer)
      ..add(GEditMessageData_editMessage_mentions_homeTag.serializer)
      ..add(GEditMessageData_editMessage_referencedTags.serializer)
      ..add(GEditMessageData_editMessage_replyTo.serializer)
      ..add(GEditMessageData_editMessage_replyTo_author.serializer)
      ..add(GEditMessageData_editMessage_replyTo_author_homeTag.serializer)
      ..add(GEditMessageReq.serializer)
      ..add(GEditMessageVars.serializer)
      ..add(GEditPostInput.serializer)
      ..add(GEditTaskInput.serializer)
      ..add(GEndImpersonationData.serializer)
      ..add(GEndImpersonationData_endImpersonation.serializer)
      ..add(GEndImpersonationData_endImpersonation_acting.serializer)
      ..add(GEndImpersonationData_endImpersonation_effective.serializer)
      ..add(GEndImpersonationReq.serializer)
      ..add(GEndImpersonationVars.serializer)
      ..add(GGrantTagInput.serializer)
      ..add(GHealthData.serializer)
      ..add(GHealthReq.serializer)
      ..add(GHealthVars.serializer)
      ..add(GImpersonateData.serializer)
      ..add(GImpersonateData_impersonate.serializer)
      ..add(GImpersonateData_impersonate_acting.serializer)
      ..add(GImpersonateData_impersonate_effective.serializer)
      ..add(GImpersonateReq.serializer)
      ..add(GImpersonateVars.serializer)
      ..add(GIssueAttachmentUploadInput.serializer)
      ..add(GJSON.serializer)
      ..add(GLoginData.serializer)
      ..add(GLoginData_login.serializer)
      ..add(GLoginData_login_viewer.serializer)
      ..add(GLoginReq.serializer)
      ..add(GLoginVars.serializer)
      ..add(GLogoutData.serializer)
      ..add(GLogoutReq.serializer)
      ..add(GLogoutVars.serializer)
      ..add(GMarkAllNotificationsReadData.serializer)
      ..add(GMarkAllNotificationsReadReq.serializer)
      ..add(GMarkAllNotificationsReadVars.serializer)
      ..add(GMarkNotificationReadData.serializer)
      ..add(GMarkNotificationReadReq.serializer)
      ..add(GMarkNotificationReadVars.serializer)
      ..add(GMarkPostReadData.serializer)
      ..add(GMarkPostReadData_markPostRead.serializer)
      ..add(GMarkPostReadReq.serializer)
      ..add(GMarkPostReadVars.serializer)
      ..add(GMentionHoverTagData.serializer)
      ..add(GMentionHoverTagData_tagBySlugPath.serializer)
      ..add(GMentionHoverTagData_tagBySlugPath_parent.serializer)
      ..add(GMentionHoverTagReq.serializer)
      ..add(GMentionHoverTagVars.serializer)
      ..add(GMentionHoverUserData.serializer)
      ..add(GMentionHoverUserData_userByHandle.serializer)
      ..add(GMentionHoverUserData_userByHandle_homeTag.serializer)
      ..add(GMentionHoverUserReq.serializer)
      ..add(GMentionHoverUserVars.serializer)
      ..add(GMentionPreviewPostData.serializer)
      ..add(GMentionPreviewPostData_author.serializer)
      ..add(GMentionPreviewPostReq.serializer)
      ..add(GMentionPreviewPostVars.serializer)
      ..add(GMentionPreviewTagData.serializer)
      ..add(GMentionPreviewTagData_tagBySlugPath.serializer)
      ..add(GMentionPreviewTagData_tagBySlugPath_parent.serializer)
      ..add(GMentionPreviewTagData_tagBySlugPath_posts.serializer)
      ..add(GMentionPreviewTagData_tagBySlugPath_posts_edges.serializer)
      ..add(GMentionPreviewTagData_tagBySlugPath_posts_edges_node.serializer)
      ..add(GMentionPreviewTagData_tagBySlugPath_posts_edges_node_author
          .serializer)
      ..add(GMentionPreviewTagReq.serializer)
      ..add(GMentionPreviewTagVars.serializer)
      ..add(GMentionPreviewUserData.serializer)
      ..add(GMentionPreviewUserData_userByHandle.serializer)
      ..add(GMentionPreviewUserData_userByHandle_homeTag.serializer)
      ..add(GMentionPreviewUserData_userByHandle_recentPosts.serializer)
      ..add(GMentionPreviewUserData_userByHandle_recentPosts_author.serializer)
      ..add(GMentionPreviewUserReq.serializer)
      ..add(GMentionPreviewUserVars.serializer)
      ..add(GMessageAddedData.serializer)
      ..add(GMessageAddedData_messageAdded.serializer)
      ..add(GMessageAddedData_messageAdded_author.serializer)
      ..add(GMessageAddedData_messageAdded_author_homeTag.serializer)
      ..add(GMessageAddedData_messageAdded_mentions.serializer)
      ..add(GMessageAddedData_messageAdded_mentions_homeTag.serializer)
      ..add(GMessageAddedData_messageAdded_referencedTags.serializer)
      ..add(GMessageAddedData_messageAdded_replyTo.serializer)
      ..add(GMessageAddedData_messageAdded_replyTo_author.serializer)
      ..add(GMessageAddedData_messageAdded_replyTo_author_homeTag.serializer)
      ..add(GMessageAddedReq.serializer)
      ..add(GMessageAddedVars.serializer)
      ..add(GMessageSummaryData.serializer)
      ..add(GMessageSummaryData_author.serializer)
      ..add(GMessageSummaryData_author_homeTag.serializer)
      ..add(GMessageSummaryData_mentions.serializer)
      ..add(GMessageSummaryData_mentions_homeTag.serializer)
      ..add(GMessageSummaryData_referencedTags.serializer)
      ..add(GMessageSummaryData_replyTo.serializer)
      ..add(GMessageSummaryData_replyTo_author.serializer)
      ..add(GMessageSummaryData_replyTo_author_homeTag.serializer)
      ..add(GMessageSummaryReq.serializer)
      ..add(GMessageSummaryVars.serializer)
      ..add(GMyChatRoomsData.serializer)
      ..add(GMyChatRoomsData_myChatRooms.serializer)
      ..add(GMyChatRoomsData_myChatRooms_edges.serializer)
      ..add(GMyChatRoomsData_myChatRooms_edges_node.serializer)
      ..add(GMyChatRoomsData_myChatRooms_edges_node_participants.serializer)
      ..add(GMyChatRoomsData_myChatRooms_edges_node_participants_principal
          .serializer)
      ..add(GMyChatRoomsData_myChatRooms_edges_node_tags.serializer)
      ..add(GMyChatRoomsData_myChatRooms_pageInfo.serializer)
      ..add(GMyChatRoomsReq.serializer)
      ..add(GMyChatRoomsVars.serializer)
      ..add(GMyDevicesData.serializer)
      ..add(GMyDevicesData_myDevices.serializer)
      ..add(GMyDevicesData_myDevices_pushFilter.serializer)
      ..add(GMyDevicesReq.serializer)
      ..add(GMyDevicesVars.serializer)
      ..add(GMyNotificationPreferencesData.serializer)
      ..add(GMyNotificationPreferencesData_myNotificationPreferences.serializer)
      ..add(GMyNotificationPreferencesData_myNotificationPreferences_quietHours
          .serializer)
      ..add(GMyNotificationPreferencesData_myNotificationPreferences_reasons
          .serializer)
      ..add(
          GMyNotificationPreferencesData_myNotificationPreferences_reasons_assignment
              .serializer)
      ..add(GMyNotificationPreferencesData_myNotificationPreferences_reasons_dm
          .serializer)
      ..add(
          GMyNotificationPreferencesData_myNotificationPreferences_reasons_mention
              .serializer)
      ..add(
          GMyNotificationPreferencesData_myNotificationPreferences_reasons_tagSubscription
              .serializer)
      ..add(
          GMyNotificationPreferencesData_myNotificationPreferences_reasons_watcher
              .serializer)
      ..add(GMyNotificationPreferencesReq.serializer)
      ..add(GMyNotificationPreferencesVars.serializer)
      ..add(GMyTagNotificationOverrideData.serializer)
      ..add(GMyTagNotificationOverrideData_myTagNotificationOverride.serializer)
      ..add(GMyTagNotificationOverrideData_myTagNotificationOverride_reasons
          .serializer)
      ..add(
          GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_assignment
              .serializer)
      ..add(GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_dm
          .serializer)
      ..add(
          GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_mention
              .serializer)
      ..add(
          GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_tagSubscription
              .serializer)
      ..add(
          GMyTagNotificationOverrideData_myTagNotificationOverride_reasons_watcher
              .serializer)
      ..add(GMyTagNotificationOverrideData_myTagNotificationOverride_tag
          .serializer)
      ..add(GMyTagNotificationOverrideReq.serializer)
      ..add(GMyTagNotificationOverrideVars.serializer)
      ..add(GMyTagNotificationOverridesData.serializer)
      ..add(
          GMyTagNotificationOverridesData_myTagNotificationOverrides.serializer)
      ..add(GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons
          .serializer)
      ..add(
          GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_assignment
              .serializer)
      ..add(
          GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_dm
              .serializer)
      ..add(
          GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_mention
              .serializer)
      ..add(
          GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_tagSubscription
              .serializer)
      ..add(
          GMyTagNotificationOverridesData_myTagNotificationOverrides_reasons_watcher
              .serializer)
      ..add(GMyTagNotificationOverridesData_myTagNotificationOverrides_tag
          .serializer)
      ..add(GMyTagNotificationOverridesReq.serializer)
      ..add(GMyTagNotificationOverridesVars.serializer)
      ..add(GNotificationChannel.serializer)
      ..add(GNotificationFilter.serializer)
      ..add(GNotificationPreferencesFieldsData.serializer)
      ..add(GNotificationPreferencesFieldsData_quietHours.serializer)
      ..add(GNotificationPreferencesFieldsData_reasons.serializer)
      ..add(GNotificationPreferencesFieldsData_reasons_assignment.serializer)
      ..add(GNotificationPreferencesFieldsData_reasons_dm.serializer)
      ..add(GNotificationPreferencesFieldsData_reasons_mention.serializer)
      ..add(
          GNotificationPreferencesFieldsData_reasons_tagSubscription.serializer)
      ..add(GNotificationPreferencesFieldsData_reasons_watcher.serializer)
      ..add(GNotificationPreferencesFieldsReq.serializer)
      ..add(GNotificationPreferencesFieldsVars.serializer)
      ..add(GNotificationReason.serializer)
      ..add(GNotificationReceivedData.serializer)
      ..add(GNotificationReceivedData_notificationReceived.serializer)
      ..add(GNotificationReceivedData_notificationReceived_sourceTag.serializer)
      ..add(GNotificationReceivedData_notificationReceived_source__asComment
          .serializer)
      ..add(GNotificationReceivedData_notificationReceived_source__asMessage
          .serializer)
      ..add(GNotificationReceivedData_notificationReceived_source__asPost
          .serializer)
      ..add(GNotificationReceivedData_notificationReceived_source__asTask
          .serializer)
      ..add(GNotificationReceivedData_notificationReceived_source__base
          .serializer)
      ..add(GNotificationReceivedReq.serializer)
      ..add(GNotificationReceivedVars.serializer)
      ..add(GNotificationSummaryData.serializer)
      ..add(GNotificationSummaryData_sourceTag.serializer)
      ..add(GNotificationSummaryData_source__asComment.serializer)
      ..add(GNotificationSummaryData_source__asMessage.serializer)
      ..add(GNotificationSummaryData_source__asPost.serializer)
      ..add(GNotificationSummaryData_source__asTask.serializer)
      ..add(GNotificationSummaryData_source__base.serializer)
      ..add(GNotificationSummaryReq.serializer)
      ..add(GNotificationSummaryVars.serializer)
      ..add(GNotificationUrgency.serializer)
      ..add(GNotificationsInboxData.serializer)
      ..add(GNotificationsInboxData_notifications.serializer)
      ..add(GNotificationsInboxData_notifications_edges.serializer)
      ..add(GNotificationsInboxData_notifications_edges_node.serializer)
      ..add(
          GNotificationsInboxData_notifications_edges_node_sourceTag.serializer)
      ..add(GNotificationsInboxData_notifications_edges_node_source__asComment
          .serializer)
      ..add(GNotificationsInboxData_notifications_edges_node_source__asMessage
          .serializer)
      ..add(GNotificationsInboxData_notifications_edges_node_source__asPost
          .serializer)
      ..add(GNotificationsInboxData_notifications_edges_node_source__asTask
          .serializer)
      ..add(GNotificationsInboxData_notifications_edges_node_source__base
          .serializer)
      ..add(GNotificationsInboxReq.serializer)
      ..add(GNotificationsInboxVars.serializer)
      ..add(GPermissionBundle.serializer)
      ..add(GPostChangedData.serializer)
      ..add(GPostChangedData_postChanged.serializer)
      ..add(GPostChangedData_postChanged_author.serializer)
      ..add(GPostChangedData_postChanged_author_homeTag.serializer)
      ..add(GPostChangedData_postChanged_comments.serializer)
      ..add(GPostChangedData_postChanged_comments_edges.serializer)
      ..add(GPostChangedData_postChanged_comments_edges_node.serializer)
      ..add(GPostChangedData_postChanged_mentions.serializer)
      ..add(GPostChangedData_postChanged_mentions_homeTag.serializer)
      ..add(GPostChangedData_postChanged_reactions.serializer)
      ..add(GPostChangedData_postChanged_referencedTags.serializer)
      ..add(GPostChangedReq.serializer)
      ..add(GPostChangedVars.serializer)
      ..add(GPostDetailData.serializer)
      ..add(GPostDetailData_post.serializer)
      ..add(GPostDetailData_post_author.serializer)
      ..add(GPostDetailData_post_author_homeTag.serializer)
      ..add(GPostDetailData_post_comments.serializer)
      ..add(GPostDetailData_post_comments_edges.serializer)
      ..add(GPostDetailData_post_comments_edges_node.serializer)
      ..add(GPostDetailData_post_comments_edges_node_author.serializer)
      ..add(GPostDetailData_post_comments_edges_node_author_homeTag.serializer)
      ..add(GPostDetailData_post_comments_edges_node_mentions.serializer)
      ..add(
          GPostDetailData_post_comments_edges_node_mentions_homeTag.serializer)
      ..add(GPostDetailData_post_comments_edges_node_reactions.serializer)
      ..add(GPostDetailData_post_comments_edges_node_referencedTags.serializer)
      ..add(GPostDetailData_post_mentions.serializer)
      ..add(GPostDetailData_post_mentions_homeTag.serializer)
      ..add(GPostDetailData_post_myPermissions.serializer)
      ..add(GPostDetailData_post_reactions.serializer)
      ..add(GPostDetailData_post_referencedTags.serializer)
      ..add(GPostDetailData_post_tags.serializer)
      ..add(GPostDetailData_post_tags_tag.serializer)
      ..add(GPostDetailReq.serializer)
      ..add(GPostDetailVars.serializer)
      ..add(GPostSort.serializer)
      ..add(GPostSummaryData.serializer)
      ..add(GPostSummaryData_author.serializer)
      ..add(GPostSummaryData_author_homeTag.serializer)
      ..add(GPostSummaryData_comments.serializer)
      ..add(GPostSummaryData_comments_edges.serializer)
      ..add(GPostSummaryData_comments_edges_node.serializer)
      ..add(GPostSummaryData_mentions.serializer)
      ..add(GPostSummaryData_mentions_homeTag.serializer)
      ..add(GPostSummaryData_reactions.serializer)
      ..add(GPostSummaryData_referencedTags.serializer)
      ..add(GPostSummaryReq.serializer)
      ..add(GPostSummaryVars.serializer)
      ..add(GPostTagInput.serializer)
      ..add(GPostsForTagData.serializer)
      ..add(GPostsForTagData_tag.serializer)
      ..add(GPostsForTagData_tag_myFeedSettings.serializer)
      ..add(GPostsForTagData_tag_posts.serializer)
      ..add(GPostsForTagData_tag_posts_edges.serializer)
      ..add(GPostsForTagData_tag_posts_edges_node.serializer)
      ..add(GPostsForTagData_tag_posts_edges_node_author.serializer)
      ..add(GPostsForTagData_tag_posts_edges_node_author_homeTag.serializer)
      ..add(GPostsForTagData_tag_posts_edges_node_comments.serializer)
      ..add(GPostsForTagData_tag_posts_edges_node_comments_edges.serializer)
      ..add(
          GPostsForTagData_tag_posts_edges_node_comments_edges_node.serializer)
      ..add(GPostsForTagData_tag_posts_edges_node_mentions.serializer)
      ..add(GPostsForTagData_tag_posts_edges_node_mentions_homeTag.serializer)
      ..add(GPostsForTagData_tag_posts_edges_node_reactions.serializer)
      ..add(GPostsForTagData_tag_posts_edges_node_referencedTags.serializer)
      ..add(GPostsForTagReq.serializer)
      ..add(GPostsForTagVars.serializer)
      ..add(GPrincipalKind.serializer)
      ..add(GPrincipalStatus.serializer)
      ..add(GPromoteMessageData.serializer)
      ..add(GPromoteMessageData_promoteMessage.serializer)
      ..add(GPromoteMessageReq.serializer)
      ..add(GPromoteMessageVars.serializer)
      ..add(GQuietHoursFieldsData.serializer)
      ..add(GQuietHoursFieldsReq.serializer)
      ..add(GQuietHoursFieldsVars.serializer)
      ..add(GQuietHoursInput.serializer)
      ..add(GQuietHoursMode.serializer)
      ..add(GReactToPostData.serializer)
      ..add(GReactToPostData_reactToPost.serializer)
      ..add(GReactToPostData_reactToPost_reactions.serializer)
      ..add(GReactToPostReq.serializer)
      ..add(GReactToPostVars.serializer)
      ..add(GReasonChannelMatrixFieldsData.serializer)
      ..add(GReasonChannelMatrixFieldsData_assignment.serializer)
      ..add(GReasonChannelMatrixFieldsData_dm.serializer)
      ..add(GReasonChannelMatrixFieldsData_mention.serializer)
      ..add(GReasonChannelMatrixFieldsData_tagSubscription.serializer)
      ..add(GReasonChannelMatrixFieldsData_watcher.serializer)
      ..add(GReasonChannelMatrixFieldsReq.serializer)
      ..add(GReasonChannelMatrixFieldsVars.serializer)
      ..add(GReasonChannelMatrixInput.serializer)
      ..add(GReasonPushFilterFieldsData.serializer)
      ..add(GReasonPushFilterFieldsReq.serializer)
      ..add(GReasonPushFilterFieldsVars.serializer)
      ..add(GReasonPushFilterInput.serializer)
      ..add(GRegisterDeviceTokenData.serializer)
      ..add(GRegisterDeviceTokenReq.serializer)
      ..add(GRegisterDeviceTokenVars.serializer)
      ..add(GRemoveWorkspaceMemberData.serializer)
      ..add(GRemoveWorkspaceMemberData_removeWorkspaceMember.serializer)
      ..add(GRemoveWorkspaceMemberData_removeWorkspaceMember_members.serializer)
      ..add(GRemoveWorkspaceMemberReq.serializer)
      ..add(GRemoveWorkspaceMemberVars.serializer)
      ..add(GRenameDeviceData.serializer)
      ..add(GRenameDeviceData_renameDevice.serializer)
      ..add(GRenameDeviceData_renameDevice_pushFilter.serializer)
      ..add(GRenameDeviceReq.serializer)
      ..add(GRenameDeviceVars.serializer)
      ..add(GRoomChangedData.serializer)
      ..add(GRoomChangedData_roomChanged.serializer)
      ..add(GRoomChangedData_roomChanged_room.serializer)
      ..add(GRoomChangedData_roomChanged_room_participants.serializer)
      ..add(GRoomChangedData_roomChanged_room_participants_principal.serializer)
      ..add(GRoomChangedData_roomChanged_room_tags.serializer)
      ..add(GRoomChangedReq.serializer)
      ..add(GRoomChangedVars.serializer)
      ..add(GSearchData.serializer)
      ..add(GSearchData_search.serializer)
      ..add(GSearchData_search_edges.serializer)
      ..add(GSearchData_search_edges_node__asComment.serializer)
      ..add(GSearchData_search_edges_node__asPost.serializer)
      ..add(GSearchData_search_edges_node__asPost_author.serializer)
      ..add(GSearchData_search_edges_node__base.serializer)
      ..add(GSearchKind.serializer)
      ..add(GSearchReq.serializer)
      ..add(GSearchTagsData.serializer)
      ..add(GSearchTagsData_searchTags.serializer)
      ..add(GSearchTagsData_searchTags_tag.serializer)
      ..add(GSearchTagsReq.serializer)
      ..add(GSearchTagsVars.serializer)
      ..add(GSearchUsersData.serializer)
      ..add(GSearchUsersData_searchUsers.serializer)
      ..add(GSearchUsersData_searchUsers_homeTag.serializer)
      ..add(GSearchUsersReq.serializer)
      ..add(GSearchUsersVars.serializer)
      ..add(GSearchVars.serializer)
      ..add(GSendMessageData.serializer)
      ..add(GSendMessageData_sendMessage.serializer)
      ..add(GSendMessageData_sendMessage_author.serializer)
      ..add(GSendMessageData_sendMessage_author_homeTag.serializer)
      ..add(GSendMessageData_sendMessage_mentions.serializer)
      ..add(GSendMessageData_sendMessage_mentions_homeTag.serializer)
      ..add(GSendMessageData_sendMessage_referencedTags.serializer)
      ..add(GSendMessageData_sendMessage_replyTo.serializer)
      ..add(GSendMessageData_sendMessage_replyTo_author.serializer)
      ..add(GSendMessageData_sendMessage_replyTo_author_homeTag.serializer)
      ..add(GSendMessageInput.serializer)
      ..add(GSendMessageReq.serializer)
      ..add(GSendMessageVars.serializer)
      ..add(GSetDevicePushPrefsData.serializer)
      ..add(GSetDevicePushPrefsData_setDevicePushPrefs.serializer)
      ..add(GSetDevicePushPrefsData_setDevicePushPrefs_pushFilter.serializer)
      ..add(GSetDevicePushPrefsInput.serializer)
      ..add(GSetDevicePushPrefsReq.serializer)
      ..add(GSetDevicePushPrefsVars.serializer)
      ..add(GSetNotificationPreferencesData.serializer)
      ..add(
          GSetNotificationPreferencesData_setNotificationPreferences.serializer)
      ..add(
          GSetNotificationPreferencesData_setNotificationPreferences_quietHours
              .serializer)
      ..add(GSetNotificationPreferencesData_setNotificationPreferences_reasons
          .serializer)
      ..add(
          GSetNotificationPreferencesData_setNotificationPreferences_reasons_assignment
              .serializer)
      ..add(
          GSetNotificationPreferencesData_setNotificationPreferences_reasons_dm
              .serializer)
      ..add(
          GSetNotificationPreferencesData_setNotificationPreferences_reasons_mention
              .serializer)
      ..add(
          GSetNotificationPreferencesData_setNotificationPreferences_reasons_tagSubscription
              .serializer)
      ..add(
          GSetNotificationPreferencesData_setNotificationPreferences_reasons_watcher
              .serializer)
      ..add(GSetNotificationPreferencesInput.serializer)
      ..add(GSetNotificationPreferencesReq.serializer)
      ..add(GSetNotificationPreferencesVars.serializer)
      ..add(GSetTagFeedSettingsData.serializer)
      ..add(GSetTagFeedSettingsData_setTagFeedSettings.serializer)
      ..add(GSetTagFeedSettingsInput.serializer)
      ..add(GSetTagFeedSettingsReq.serializer)
      ..add(GSetTagFeedSettingsVars.serializer)
      ..add(GSetTagNotificationOverrideData.serializer)
      ..add(
          GSetTagNotificationOverrideData_setTagNotificationOverride.serializer)
      ..add(GSetTagNotificationOverrideData_setTagNotificationOverride_reasons
          .serializer)
      ..add(
          GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_assignment
              .serializer)
      ..add(
          GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_dm
              .serializer)
      ..add(
          GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_mention
              .serializer)
      ..add(
          GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_tagSubscription
              .serializer)
      ..add(
          GSetTagNotificationOverrideData_setTagNotificationOverride_reasons_watcher
              .serializer)
      ..add(GSetTagNotificationOverrideData_setTagNotificationOverride_tag
          .serializer)
      ..add(GSetTagNotificationOverrideInput.serializer)
      ..add(GSetTagNotificationOverrideReq.serializer)
      ..add(GSetTagNotificationOverrideVars.serializer)
      ..add(GSnoozeNotificationsData.serializer)
      ..add(GSnoozeNotificationsData_snoozeNotifications.serializer)
      ..add(GSnoozeNotificationsData_snoozeNotifications_quietHours.serializer)
      ..add(GSnoozeNotificationsData_snoozeNotifications_reasons.serializer)
      ..add(GSnoozeNotificationsData_snoozeNotifications_reasons_assignment
          .serializer)
      ..add(GSnoozeNotificationsData_snoozeNotifications_reasons_dm.serializer)
      ..add(GSnoozeNotificationsData_snoozeNotifications_reasons_mention
          .serializer)
      ..add(GSnoozeNotificationsData_snoozeNotifications_reasons_tagSubscription
          .serializer)
      ..add(GSnoozeNotificationsData_snoozeNotifications_reasons_watcher
          .serializer)
      ..add(GSnoozeNotificationsReq.serializer)
      ..add(GSnoozeNotificationsVars.serializer)
      ..add(GSubscribeTagInput.serializer)
      ..add(GSubscriptionUrgency.serializer)
      ..add(GTagBySlugPathData.serializer)
      ..add(GTagBySlugPathData_tagBySlugPath.serializer)
      ..add(GTagBySlugPathReq.serializer)
      ..add(GTagBySlugPathVars.serializer)
      ..add(GTagChildrenData.serializer)
      ..add(GTagChildrenData_tag.serializer)
      ..add(GTagChildrenData_tag_children.serializer)
      ..add(GTagChildrenData_tag_children_children.serializer)
      ..add(GTagChildrenData_tag_children_children_children.serializer)
      ..add(GTagChildrenReq.serializer)
      ..add(GTagChildrenVars.serializer)
      ..add(GTagNotificationOverrideFieldsData.serializer)
      ..add(GTagNotificationOverrideFieldsData_reasons.serializer)
      ..add(GTagNotificationOverrideFieldsData_reasons_assignment.serializer)
      ..add(GTagNotificationOverrideFieldsData_reasons_dm.serializer)
      ..add(GTagNotificationOverrideFieldsData_reasons_mention.serializer)
      ..add(
          GTagNotificationOverrideFieldsData_reasons_tagSubscription.serializer)
      ..add(GTagNotificationOverrideFieldsData_reasons_watcher.serializer)
      ..add(GTagNotificationOverrideFieldsData_tag.serializer)
      ..add(GTagNotificationOverrideFieldsReq.serializer)
      ..add(GTagNotificationOverrideFieldsVars.serializer)
      ..add(GTagRootKind.serializer)
      ..add(GTagSummaryData.serializer)
      ..add(GTagSummaryReq.serializer)
      ..add(GTagSummaryVars.serializer)
      ..add(GTagTreeData.serializer)
      ..add(GTagTreeData_myTagRoots.serializer)
      ..add(GTagTreeData_myTagRoots_children.serializer)
      ..add(GTagTreeData_myTagRoots_children_children.serializer)
      ..add(GTagTreeData_myTagRoots_children_children_children.serializer)
      ..add(GTagTreeReq.serializer)
      ..add(GTagTreeVars.serializer)
      ..add(GTaskStatus.serializer)
      ..add(GTaskTagInput.serializer)
      ..add(GTime.serializer)
      ..add(GUnreactToPostData.serializer)
      ..add(GUnreactToPostData_unreactToPost.serializer)
      ..add(GUnreactToPostData_unreactToPost_reactions.serializer)
      ..add(GUnreactToPostReq.serializer)
      ..add(GUnreactToPostVars.serializer)
      ..add(GUnregisterDeviceData.serializer)
      ..add(GUnregisterDeviceReq.serializer)
      ..add(GUnregisterDeviceTokenData.serializer)
      ..add(GUnregisterDeviceTokenReq.serializer)
      ..add(GUnregisterDeviceTokenVars.serializer)
      ..add(GUnregisterDeviceVars.serializer)
      ..add(GUpdateWorkspaceData.serializer)
      ..add(GUpdateWorkspaceData_updateWorkspace.serializer)
      ..add(GUpdateWorkspaceInput.serializer)
      ..add(GUpdateWorkspaceReq.serializer)
      ..add(GUpdateWorkspaceVars.serializer)
      ..add(GViewerData.serializer)
      ..add(GViewerData_viewer.serializer)
      ..add(GViewerData_viewer_homeTag.serializer)
      ..add(GViewerData_viewer_workspaces.serializer)
      ..add(GViewerData_viewer_workspaces_rootTag.serializer)
      ..add(GViewerImpersonationStateData.serializer)
      ..add(GViewerImpersonationStateData_viewerImpersonationState.serializer)
      ..add(GViewerImpersonationStateData_viewerImpersonationState_acting
          .serializer)
      ..add(GViewerImpersonationStateData_viewerImpersonationState_effective
          .serializer)
      ..add(GViewerImpersonationStateReq.serializer)
      ..add(GViewerImpersonationStateVars.serializer)
      ..add(GViewerReq.serializer)
      ..add(GViewerVars.serializer)
      ..add(GWorkspaceMembersData.serializer)
      ..add(GWorkspaceMembersData_viewer.serializer)
      ..add(GWorkspaceMembersData_viewer_workspaces.serializer)
      ..add(GWorkspaceMembersData_viewer_workspaces_members__asUser.serializer)
      ..add(GWorkspaceMembersData_viewer_workspaces_members__base.serializer)
      ..add(GWorkspaceMembersReq.serializer)
      ..add(GWorkspaceMembersVars.serializer)
      ..add(GWorkspaceMembershipInput.serializer)
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GAddWorkspaceMemberData_addWorkspaceMember_members)
          ]),
          () =>
              ListBuilder<GAddWorkspaceMemberData_addWorkspaceMember_members>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GChatRoomDetailData_chatRoom_messages_edges)
          ]),
          () => ListBuilder<GChatRoomDetailData_chatRoom_messages_edges>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(
                GChatRoomDetailData_chatRoom_messages_edges_node_mentions)
          ]),
          () => ListBuilder<
              GChatRoomDetailData_chatRoom_messages_edges_node_mentions>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(
                GChatRoomDetailData_chatRoom_messages_edges_node_referencedTags)
          ]),
          () => ListBuilder<
              GChatRoomDetailData_chatRoom_messages_edges_node_referencedTags>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GChatRoomDetailData_chatRoom_tags)]),
          () => ListBuilder<GChatRoomDetailData_chatRoom_tags>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GChatRoomDetailData_chatRoom_participants)
          ]),
          () => ListBuilder<GChatRoomDetailData_chatRoom_participants>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(GChatRoomSummaryData_tags)]),
          () => ListBuilder<GChatRoomSummaryData_tags>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GChatRoomSummaryData_participants)]),
          () => ListBuilder<GChatRoomSummaryData_participants>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(GCommentSummaryData_mentions)]),
          () => ListBuilder<GCommentSummaryData_mentions>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GCommentSummaryData_referencedTags)]),
          () => ListBuilder<GCommentSummaryData_referencedTags>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(GCommentSummaryData_reactions)]),
          () => ListBuilder<GCommentSummaryData_reactions>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GCreateChatRoomData_createChatRoom_tags)]),
          () => ListBuilder<GCreateChatRoomData_createChatRoom_tags>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GCreateChatRoomData_createChatRoom_participants)
          ]),
          () => ListBuilder<GCreateChatRoomData_createChatRoom_participants>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GCreateCommentData_createComment_mentions)
          ]),
          () => ListBuilder<GCreateCommentData_createComment_mentions>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GCreateCommentData_createComment_referencedTags)
          ]),
          () => ListBuilder<GCreateCommentData_createComment_referencedTags>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GCreateCommentData_createComment_reactions)
          ]),
          () => ListBuilder<GCreateCommentData_createComment_reactions>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(GCreateDMData_createDM_tags)]),
          () => ListBuilder<GCreateDMData_createDM_tags>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GCreateDMData_createDM_participants)]),
          () => ListBuilder<GCreateDMData_createDM_participants>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GCreatePostData_createPost_comments_edges)
          ]),
          () => ListBuilder<GCreatePostData_createPost_comments_edges>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GCreatePostData_createPost_mentions)]),
          () => ListBuilder<GCreatePostData_createPost_mentions>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GCreatePostData_createPost_referencedTags)
          ]),
          () => ListBuilder<GCreatePostData_createPost_referencedTags>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GCreatePostData_createPost_reactions)]),
          () => ListBuilder<GCreatePostData_createPost_reactions>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GEditMessageData_editMessage_mentions)]),
          () => ListBuilder<GEditMessageData_editMessage_mentions>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GEditMessageData_editMessage_referencedTags)
          ]),
          () => ListBuilder<GEditMessageData_editMessage_referencedTags>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GMentionPreviewTagData_tagBySlugPath_posts_edges)
          ]),
          () => ListBuilder<GMentionPreviewTagData_tagBySlugPath_posts_edges>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GMentionPreviewUserData_userByHandle_recentPosts)
          ]),
          () => ListBuilder<GMentionPreviewUserData_userByHandle_recentPosts>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GMessageAddedData_messageAdded_mentions)]),
          () => ListBuilder<GMessageAddedData_messageAdded_mentions>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GMessageAddedData_messageAdded_referencedTags)
          ]),
          () => ListBuilder<GMessageAddedData_messageAdded_referencedTags>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(GMessageSummaryData_mentions)]),
          () => ListBuilder<GMessageSummaryData_mentions>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GMessageSummaryData_referencedTags)]),
          () => ListBuilder<GMessageSummaryData_referencedTags>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GMyChatRoomsData_myChatRooms_edges)]),
          () => ListBuilder<GMyChatRoomsData_myChatRooms_edges>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GMyChatRoomsData_myChatRooms_edges_node_tags)
          ]),
          () => ListBuilder<GMyChatRoomsData_myChatRooms_edges_node_tags>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GMyChatRoomsData_myChatRooms_edges_node_participants)
          ]),
          () => ListBuilder<
              GMyChatRoomsData_myChatRooms_edges_node_participants>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(GMyDevicesData_myDevices)]),
          () => ListBuilder<GMyDevicesData_myDevices>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(
                GMyTagNotificationOverridesData_myTagNotificationOverrides)
          ]),
          () => ListBuilder<
              GMyTagNotificationOverridesData_myTagNotificationOverrides>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(GNotificationReason)]),
          () => ListBuilder<GNotificationReason>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GNotificationsInboxData_notifications_edges)
          ]),
          () => ListBuilder<GNotificationsInboxData_notifications_edges>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GPostChangedData_postChanged_comments_edges)
          ]),
          () => ListBuilder<GPostChangedData_postChanged_comments_edges>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GPostChangedData_postChanged_mentions)]),
          () => ListBuilder<GPostChangedData_postChanged_mentions>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GPostChangedData_postChanged_referencedTags)
          ]),
          () => ListBuilder<GPostChangedData_postChanged_referencedTags>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GPostChangedData_postChanged_reactions)]),
          () => ListBuilder<GPostChangedData_postChanged_reactions>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GPostDetailData_post_comments_edges)]),
          () => ListBuilder<GPostDetailData_post_comments_edges>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GPostDetailData_post_comments_edges_node_mentions)
          ]),
          () =>
              ListBuilder<GPostDetailData_post_comments_edges_node_mentions>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(
                GPostDetailData_post_comments_edges_node_referencedTags)
          ]),
          () => ListBuilder<
              GPostDetailData_post_comments_edges_node_referencedTags>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GPostDetailData_post_comments_edges_node_reactions)
          ]),
          () =>
              ListBuilder<GPostDetailData_post_comments_edges_node_reactions>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(GPostDetailData_post_mentions)]),
          () => ListBuilder<GPostDetailData_post_mentions>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GPostDetailData_post_referencedTags)]),
          () => ListBuilder<GPostDetailData_post_referencedTags>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GPostDetailData_post_reactions)]),
          () => ListBuilder<GPostDetailData_post_reactions>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(GPostDetailData_post_tags)]),
          () => ListBuilder<GPostDetailData_post_tags>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GPostSummaryData_comments_edges)]),
          () => ListBuilder<GPostSummaryData_comments_edges>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(GPostSummaryData_mentions)]),
          () => ListBuilder<GPostSummaryData_mentions>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GPostSummaryData_referencedTags)]),
          () => ListBuilder<GPostSummaryData_referencedTags>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(GPostSummaryData_reactions)]),
          () => ListBuilder<GPostSummaryData_reactions>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(GPostTagInput)]),
          () => ListBuilder<GPostTagInput>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GPostsForTagData_tag_posts_edges)]),
          () => ListBuilder<GPostsForTagData_tag_posts_edges>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GPostsForTagData_tag_posts_edges_node_comments_edges)
          ]),
          () => ListBuilder<
              GPostsForTagData_tag_posts_edges_node_comments_edges>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GPostsForTagData_tag_posts_edges_node_mentions)
          ]),
          () => ListBuilder<GPostsForTagData_tag_posts_edges_node_mentions>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GPostsForTagData_tag_posts_edges_node_referencedTags)
          ]),
          () => ListBuilder<
              GPostsForTagData_tag_posts_edges_node_referencedTags>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GPostsForTagData_tag_posts_edges_node_reactions)
          ]),
          () => ListBuilder<GPostsForTagData_tag_posts_edges_node_reactions>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GReactToPostData_reactToPost_reactions)]),
          () => ListBuilder<GReactToPostData_reactToPost_reactions>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(
                GRemoveWorkspaceMemberData_removeWorkspaceMember_members)
          ]),
          () => ListBuilder<
              GRemoveWorkspaceMemberData_removeWorkspaceMember_members>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GRoomChangedData_roomChanged_room_tags)]),
          () => ListBuilder<GRoomChangedData_roomChanged_room_tags>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GRoomChangedData_roomChanged_room_participants)
          ]),
          () => ListBuilder<GRoomChangedData_roomChanged_room_participants>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(GSearchData_search_edges)]),
          () => ListBuilder<GSearchData_search_edges>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(GSearchTagsData_searchTags)]),
          () => ListBuilder<GSearchTagsData_searchTags>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(GSearchUsersData_searchUsers)]),
          () => ListBuilder<GSearchUsersData_searchUsers>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GSendMessageData_sendMessage_mentions)]),
          () => ListBuilder<GSendMessageData_sendMessage_mentions>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GSendMessageData_sendMessage_referencedTags)
          ]),
          () => ListBuilder<GSendMessageData_sendMessage_referencedTags>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(GTagChildrenData_tag_children)]),
          () => ListBuilder<GTagChildrenData_tag_children>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GTagChildrenData_tag_children_children)]),
          () => ListBuilder<GTagChildrenData_tag_children_children>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GTagChildrenData_tag_children_children_children)
          ]),
          () => ListBuilder<GTagChildrenData_tag_children_children_children>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(GTagTreeData_myTagRoots)]),
          () => ListBuilder<GTagTreeData_myTagRoots>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GTagTreeData_myTagRoots_children)]),
          () => ListBuilder<GTagTreeData_myTagRoots_children>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GTagTreeData_myTagRoots_children_children)
          ]),
          () => ListBuilder<GTagTreeData_myTagRoots_children_children>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GTagTreeData_myTagRoots_children_children_children)
          ]),
          () =>
              ListBuilder<GTagTreeData_myTagRoots_children_children_children>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(GTaskTagInput)]),
          () => ListBuilder<GTaskTagInput>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(String)]),
          () => ListBuilder<String>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GUnreactToPostData_unreactToPost_reactions)
          ]),
          () => ListBuilder<GUnreactToPostData_unreactToPost_reactions>())
      ..addBuilderFactory(
          const FullType(
              BuiltList, const [const FullType(GViewerData_viewer_workspaces)]),
          () => ListBuilder<GViewerData_viewer_workspaces>())
      ..addBuilderFactory(
          const FullType(BuiltList,
              const [const FullType(GWorkspaceMembersData_viewer_workspaces)]),
          () => ListBuilder<GWorkspaceMembersData_viewer_workspaces>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [
            const FullType(GWorkspaceMembersData_viewer_workspaces_members)
          ]),
          () => ListBuilder<GWorkspaceMembersData_viewer_workspaces_members>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(String)]),
          () => ListBuilder<String>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(String)]),
          () => ListBuilder<String>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(String)]),
          () => ListBuilder<String>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(String)]),
          () => ListBuilder<String>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(String)]),
          () => ListBuilder<String>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(String)]),
          () => ListBuilder<String>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(String)]),
          () => ListBuilder<String>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(String)]),
          () => ListBuilder<String>()))
    .build();

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
