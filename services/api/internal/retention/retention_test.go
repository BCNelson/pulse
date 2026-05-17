package retention_test

import (
	"context"
	"testing"
	"time"

	"github.com/bcnelson/pulse/services/api/internal/pgtest"
	"github.com/bcnelson/pulse/services/api/internal/retention"
	"github.com/bcnelson/pulse/services/api/pkg/ids"
)

func TestSweepPurgesPastCutoff(t *testing.T) {
	pool := pgtest.Pool(t)
	ctx := context.Background()

	// Create a workspace root tag and a workspace_config row with a
	// 30-day retention window.
	rootTagID := ids.New(ids.KindTag)
	if _, err := pool.Exec(ctx, `
        INSERT INTO tags (id, parent_id, slug, display_name, root_kind, defaults)
        VALUES ($1, NULL, 'workspace', 'Acme', 'workspace', '{}')
    `, rootTagID); err != nil {
		t.Fatalf("seed root tag: %v", err)
	}
	if _, err := pool.Exec(ctx,
		`INSERT INTO tag_closure (ancestor_id, descendant_id, depth) VALUES ($1, $1, 0)`,
		rootTagID); err != nil {
		t.Fatalf("closure: %v", err)
	}
	if _, err := pool.Exec(ctx, `
        INSERT INTO workspace_config (display_name, root_tag_id, retention_window_days)
        VALUES ('Acme', $1, 30)
    `, rootTagID); err != nil {
		t.Fatalf("workspace_config: %v", err)
	}

	// Seed: principal + posts. Soft-delete one fresh and one ancient.
	authorID := ids.New(ids.KindUser)
	if _, err := pool.Exec(ctx, `
        INSERT INTO principals (id, kind, status, global_uri, display_name, email)
        VALUES ($1, 'user', 'active', $2, 'A', 'a@example.com')
    `, authorID, "local://principals/"+ids.FormatID(authorID)); err != nil {
		t.Fatalf("seed: %v", err)
	}

	freshID := ids.New(ids.KindPost)
	oldID := ids.New(ids.KindPost)
	old := time.Now().Add(-90 * 24 * time.Hour)
	for _, p := range []struct {
		id        int64
		deletedAt *time.Time
	}{
		{freshID, ptrTime(time.Now().Add(-24 * time.Hour))}, // 1 day ago, kept
		{oldID, &old}, // 90 days ago, purged
	} {
		if _, err := pool.Exec(ctx, `
            INSERT INTO posts (id, title, body, author_id, deleted_at)
            VALUES ($1, 'old', 'old', $2, $3)
        `, p.id, authorID, p.deletedAt); err != nil {
			t.Fatalf("seed post %d: %v", p.id, err)
		}
		if _, err := pool.Exec(ctx,
			`INSERT INTO post_tags (post_id, tag_id) VALUES ($1, $2)`, p.id, rootTagID); err != nil {
			t.Fatalf("post_tag: %v", err)
		}
	}

	svc := &retention.Service{DB: pool}
	res, err := svc.Sweep(ctx)
	if err != nil {
		t.Fatalf("sweep: %v", err)
	}
	if res.Posts != 1 {
		t.Errorf("posts: got %d want 1 (only the 90-day-old one)", res.Posts)
	}
	var remaining int
	if err := pool.QueryRow(ctx, `SELECT count(*) FROM posts`).Scan(&remaining); err != nil {
		t.Fatalf("count: %v", err)
	}
	if remaining != 1 {
		t.Errorf("remaining: got %d want 1", remaining)
	}
}

func ptrTime(t time.Time) *time.Time { return &t }
