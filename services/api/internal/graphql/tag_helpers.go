package graphql

import (
	"context"
	"fmt"
)

// descendantTagIDs returns every tag id reachable from ancestor in the
// closure table (self included via the depth-0 self-edge). Kept here as
// a helper so gqlgen doesn't shuffle it out on regeneration.
func (r *Resolver) descendantTagIDs(ctx context.Context, ancestor int64) ([]int64, error) {
	rows, err := r.DB.Query(ctx,
		`SELECT descendant_id FROM tag_closure WHERE ancestor_id = $1`, ancestor)
	if err != nil {
		return nil, fmt.Errorf("descendants: %w", err)
	}
	defer rows.Close()
	var out []int64
	for rows.Next() {
		var id int64
		if err := rows.Scan(&id); err != nil {
			return nil, err
		}
		out = append(out, id)
	}
	if err := rows.Err(); err != nil {
		return nil, err
	}
	return out, nil
}
