package graphql

import "github.com/bcnelson/pulse/services/api/internal/graphql/model"

// mapRoomChangeKind translates the chat-room change-kind string emitted by
// the chat service into the GraphQL enum. Kept here (separate from
// schema.resolvers.go) so gqlgen regenerations don't churn it.
func mapRoomChangeKind(s string) model.ChatRoomChangeKind {
	switch s {
	case "room_created":
		return model.ChatRoomChangeKindRoomCreated
	case "message_added":
		return model.ChatRoomChangeKindMessageAdded
	case "archived":
		return model.ChatRoomChangeKindArchived
	default:
		return model.ChatRoomChangeKindParticipantChanged
	}
}
