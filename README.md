# Pulse

Pulse is set up as a Flutter client, Go GraphQL API, and local PostgreSQL database managed by `devenv`.

## Requirements

- Nix with flakes enabled
- `devenv`
- `direnv`, optional but recommended

## Development

```sh
devenv shell
devenv up
```

`devenv up` starts PostgreSQL, RustFS (a local S3-compatible server, run via Docker), and the Go API. The API watches its source tree via `air` and restarts on save. It listens on `http://127.0.0.1:8080/graphql`.

PostgreSQL is provisioned with three databases:
- `pulse` — application data
- `pulse_dbos` — DBOS workflow state (auto-populated on first worker start)
- `pulse_conductor` — DBOS Console / Conductor metadata (only used when the console is running)

After the first `devenv up`, populate the workspace from another shell:

```sh
devenv shell
seed                # bootstraps admin@pulse.dev / pulse-dev plus demo users, tags, posts, comments
```

Run the Flutter app from another shell:

```sh
devenv shell
mobile-init         # one-time: flutter create + ferry codegen
mobile
```

Other commands available in the dev shell:

```sh
devenv test         # run go tests (requires a Docker daemon)
seed -fresh         # wipe the demo data (admin + org root preserved) and re-seed
reset-db            # drop the public schema, re-migrate, re-seed
mobile-codegen      # rerun build_runner once
mobile-watch        # run build_runner in watch mode
mobile-devtools-build     # rebuild the Pulse DevTools extension assets
mobile-devtools-validate  # analyze and validate the Pulse DevTools extension
dbshell             # psql against the local pulse database
migrate up          # apply pending migrations (also: down, status, create NAME sql)
```

The Go API embeds Goose and applies pending migrations on startup, so `migrate up` is only needed when iterating on migrations outside of an API restart. The seed CLI also runs migrations before inserting, so `reset-db` returns a clean schema at current head.

RustFS comes up alongside Postgres under `devenv up`; the seed CLI creates the `pulse-attachments` bucket on its first run.

GraphQL schema and operations are codegen'd:

- API (Go): `cd services/api && go run github.com/99designs/gqlgen generate`
- Mobile (Dart): `cd apps/mobile && dart run build_runner build`

Generated files (`internal/graphql/generated.go`, `lib/**/__generated__/`) are committed.

The Pulse-specific Flutter DevTools extension lives in `packages/pulse_devtools`.
After changing it, run `mobile-devtools-build` and `mobile-devtools-validate`.
The generated DevTools extension assets under
`packages/pulse_devtools/extension/devtools/build` are intentionally ignored;
each developer generates them locally before using the extension.

## DBOS Console

Pulse runs background work (notifications, retention sweep) on the [DBOS](https://docs.dbos.dev) Go SDK. The self-hosted DBOS Console is an optional web UI for inspecting workflow runs, cancelling/resuming/restarting them, and watching queue state.

One-time setup:

1. Sign up at https://console.dbos.dev and grab a **free dev license key** from https://console.dbos.dev/settings/license-key.
2. Create `.envrc.local` (gitignored, sourced by `.envrc`):

   ```sh
   export DBOS_CONDUCTOR_LICENSE_KEY=ck_...
   ```

3. `direnv allow` and `devenv up`. The `dbos-conductor` and `dbos-console` processes run alongside Postgres and the API (managed by `process-compose`), each `docker run`'ing the `dbosdev/conductor` and `dbosdev/console` images. Visit http://localhost.
4. In the local Console, register an app named `pulse-dev` and copy the API key:

   ```sh
   export DBOS_CONDUCTOR_API_KEY=...
   ```

5. Restart `devenv up`. The API binary now reports its workflow runs to your local Console.

Without `DBOS_CONDUCTOR_LICENSE_KEY` both processes idle (`sleep infinity`) and the API runs normally — the Console is purely an inspection tool.

Note: the free license is limited to one executor per app. Two-client tests (`mobile` + `mobile-b`) against a single API are fine; running two API processes against one Conductor is not.

## Environment overrides

`direnv` will automatically load `.env.dev` if it exists (see `.env.dev.example`). Use it for local-only overrides; defaults are baked into `devenv.nix` so the env works out of the box without it.

## Layout

- `apps/mobile`: Flutter app shell
- `services/api`: Go GraphQL API
- `db/migrations`: SQL migrations and schema history
- `docs/rich-text-editing-process.md`: process for introducing rich text editing
