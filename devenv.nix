{ pkgs, config, ... }:

{
  devenv.root =
    let
      devenvRoot = builtins.getEnv "DEVENV_ROOT";
    in
    if devenvRoot != "" then devenvRoot else builtins.toString ./.;

  packages = with pkgs; [
    air
    curl
    git
    golangci-lint
    goose
    jq
    libsecret
    nixfmt
    sqlite
  ];

  languages.go = {
    enable = true;
    package = pkgs.go_1_26;
    lsp.enable = true;
  };

  android = {
    enable = true;
    flutter.enable = true;
  };

  env = {
    APP_ENV = "development";
    API_ADDR = "127.0.0.1:8080";
    DATABASE_URL = "postgres://pulse:pulse@127.0.0.1:5432/pulse?sslmode=disable";
    GOCACHE = "${config.env.DEVENV_STATE}/go-cache";
    GOMODCACHE = "${config.env.DEVENV_STATE}/go-mod-cache";
    GOOSE_DBSTRING = "postgres://pulse:pulse@127.0.0.1:5432/pulse?sslmode=disable";
    GOOSE_DRIVER = "postgres";
    GOOSE_MIGRATION_DIR = "${config.devenv.root}/db/migrations";

    # DBOS workflow engine. The system DB stores workflow state +
    # queue + schedule rows; kept separate from the app DB so a schema
    # change on one side doesn't churn the other. Conductor + Console
    # come up as processes (dbos-conductor, dbos-console) when
    # DBOS_CONDUCTOR_LICENSE_KEY is set in .envrc.local; otherwise
    # those processes idle and the API runs without them.
    DBOS_SYSTEM_DATABASE_URL = "postgres://pulse:pulse@127.0.0.1:5432/pulse_dbos?sslmode=disable";
    DBOS_APP_NAME = "pulse";
    DBOS_CONDUCTOR_URL = "ws://localhost:8090/";

    # Local S3-compatible storage (RustFS, runs as a docker process — see
    # processes.rustfs below). Matches the test harness in
    # services/api/internal/pgtest/s3.go so attachments behave the same in
    # dev as in tests.
    S3_ENDPOINT = "http://127.0.0.1:9000";
    S3_REGION = "us-east-1";
    S3_BUCKET = "pulse-attachments";
    S3_ACCESS_KEY = "pulse-dev";
    S3_SECRET_KEY = "pulse-dev-secret";
    S3_PATH_STYLE = "true";

    # Flutter Linux desktop dlopens libsqlite3.so at runtime (drift/sqlite3
    # plugin). Nix doesn't put package libs on the loader path automatically.
    LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath [ pkgs.sqlite ];

    CHROME_EXECUTABLE = "${pkgs.chromium}/bin/chromium";
  };

  services.postgres = {
    enable = true;
    package = pkgs.postgresql_16;
    listen_addresses = "127.0.0.1";
    port = 5432;
    initialDatabases = [
      {
        name = "pulse";
        user = "pulse";
        pass = "pulse";
      }
      {
        # DBOS workflow checkpoints + queue + schedule state. Auto-
        # populated by dbos.Launch on first worker start.
        name = "pulse_dbos";
        user = "pulse";
        pass = "pulse";
      }
      {
        # Conductor's own metadata DB (license, registered apps,
        # operator users). Only used when running the Console.
        name = "pulse_conductor";
        user = "pulse";
        pass = "pulse";
      }
    ];
  };

  # Escalating shutdown for the postmaster: SIGINT (fast shutdown, clean
  # checkpoint) → SIGQUIT (immediate, no checkpoint, WAL recovery on next
  # start) → SIGKILL. Default process-compose sends one signal then
  # SIGKILLs on timeout, which has hung in the past when an orphan client
  # held a connection open.
  #
  # Second half: devenv 2.1.x wraps `services.postgres` in `devenv-tasks`
  # (a Rust supervisor) which process-compose actually tracks. When the
  # postmaster exits, devenv-tasks's grandchild bash also exits, but the
  # Rust runner itself sits idle on its Tokio runtime forever — it never
  # notices and never exits. process-compose then shows "postgres
  # terminating" indefinitely. Force-kill the wrapper here. $PPID is
  # process-compose; the sibling matches its argv.
  processes.postgres.process-compose.shutdown = {
    command = toString (
      pkgs.writeShellScript "pulse-pg-shutdown" ''
        pid=$(head -n1 "$PGDATA/postmaster.pid" 2>/dev/null) || pid=
        if [ -n "$pid" ]; then
          kill -INT "$pid" 2>/dev/null || true
          for _ in $(seq 1 15); do
            kill -0 "$pid" 2>/dev/null || break
            sleep 1
          done
          if kill -0 "$pid" 2>/dev/null; then
            kill -QUIT "$pid" 2>/dev/null || true
            for _ in $(seq 1 5); do
              kill -0 "$pid" 2>/dev/null || break
              sleep 1
            done
            kill -KILL "$pid" 2>/dev/null || true
          fi
        fi
        wrapper=$(${pkgs.procps}/bin/pgrep -P "$PPID" -f "devenv-tasks.*devenv:processes:postgres" 2>/dev/null | head -n1)
        if [ -n "$wrapper" ]; then
          kill -TERM "$wrapper" 2>/dev/null || true
          for _ in $(seq 1 3); do
            kill -0 "$wrapper" 2>/dev/null || break
            sleep 1
          done
          kill -KILL "$wrapper" 2>/dev/null || true
        fi
      ''
    );
    timeout_seconds = 30;
  };

  scripts.api.exec = ''
    go run ./services/api/cmd/api
  '';

  scripts.seed.exec = ''
    go run ./services/api/cmd/seed "$@"
  '';

  scripts.reset-db.exec = ''
    set -euo pipefail
    echo "Dropping and recreating public schema in $DATABASE_URL"
    psql "$DATABASE_URL" -v ON_ERROR_STOP=1 \
      -c 'DROP SCHEMA public CASCADE; CREATE SCHEMA public;'
    echo "Dropping and recreating dbos schema in $DBOS_SYSTEM_DATABASE_URL"
    psql "$DBOS_SYSTEM_DATABASE_URL" -v ON_ERROR_STOP=1 \
      -c 'DROP SCHEMA IF EXISTS dbos CASCADE; DROP SCHEMA public CASCADE; CREATE SCHEMA public;'
    go run ./services/api/cmd/seed
  '';

  scripts.mobile.exec = ''
    cd "$DEVENV_ROOT/apps/mobile"
    # Default client uses PULSE_INSTANCE_ID=devA so its prefs/keychain/sqlite
    # don't collide with a second client launched via `mobile-b`. Override per
    # invocation: PULSE_SERVER_URL=https://staging.example.com mobile
    flutter run \
      --dart-define=PULSE_INSTANCE_ID=devA \
      --dart-define=PULSE_SERVER_URL="''${PULSE_SERVER_URL:-http://127.0.0.1:8080}" \
      "$@"
  '';

  scripts.mobile-b.exec = ''
    cd "$DEVENV_ROOT/apps/mobile"
    # Second concurrent client. Pinned to -d linux because side-by-side
    # desktop is the explicit use case; a separate PULSE_INSTANCE_ID gives it
    # its own SharedPreferences keys, libsecret entries, and outbox sqlite.
    flutter run -d linux \
      --dart-define=PULSE_INSTANCE_ID=devB \
      --dart-define=PULSE_SERVER_URL="''${PULSE_SERVER_URL:-http://127.0.0.1:8080}" \
      "$@"
  '';

  scripts.mobile-init.exec = ''
    set -euo pipefail
    cd "$DEVENV_ROOT/apps/mobile"
    flutter create .
    flutter pub get
    mobile-codegen
  '';

  scripts.mobile-codegen.exec = ''
    set -euo pipefail
    cd "$DEVENV_ROOT/apps/mobile"
    dart run build_runner build --delete-conflicting-outputs
    # Compile the drift web worker. sqlite3.wasm is committed via git-lfs;
    # this produces its companion drift_worker.dart.js next to web/index.html.
    dart compile js -O4 web/drift_worker.dart -o web/drift_worker.dart.js
  '';

  scripts.mobile-devtools-build.exec = ''
    set -euo pipefail
    cd "$DEVENV_ROOT/packages/pulse_devtools"
    flutter pub get
    dart run devtools_extensions build_and_copy --source=. --dest=extension/devtools
  '';

  scripts.mobile-devtools-validate.exec = ''
    set -euo pipefail
    cd "$DEVENV_ROOT/packages/pulse_devtools"
    flutter analyze
    dart run devtools_extensions validate --package=.
  '';

  scripts.mobile-watch.exec = ''
    cd "$DEVENV_ROOT/apps/mobile"
    dart run build_runner watch --delete-conflicting-outputs
  '';

  scripts.dbshell.exec = ''
    psql "$DATABASE_URL"
  '';

  scripts.migrate.exec = ''
    goose "$@"
  '';

  scripts.test.exec = ''
    # Tests start their own Postgres + RustFS testcontainers; a Docker
    # daemon must be reachable (DOCKER_HOST or the local socket).
    go test ./services/api/...
  '';

  scripts.mobile-test.exec = ''
    cd "$DEVENV_ROOT/apps/mobile"
    flutter test --coverage "$@"
  '';

  processes.api = {
    # air watches services/api/{*.go,*.graphql,*.sql}, rebuilds, and
    # restarts the binary on every save. Config in services/api/.air.toml.
    exec = ''cd "$DEVENV_ROOT/services/api" && air'';
    process-compose.depends_on = {
      postgres.condition = "process_healthy";
      rustfs.condition = "process_started";
    };
  };

  # RustFS is the same S3-compatible server the integration tests use
  # (services/api/internal/pgtest/s3.go). Not packaged in nixpkgs, so we
  # run it via docker — `devenv test` already requires a docker daemon, so
  # this adds no new prerequisite. The seed CLI creates the bucket on
  # first run; running `seed` once after `devenv up` is the recommended
  # first step.
  processes.rustfs.exec = ''
    docker rm -f pulse-rustfs >/dev/null 2>&1 || true
    exec docker run --rm --name pulse-rustfs \
      -p 9000:9000 \
      -e RUSTFS_ACCESS_KEY=pulse-dev \
      -e RUSTFS_SECRET_KEY=pulse-dev-secret \
      rustfs/rustfs:latest
  '';

  # DBOS Conductor — the WebSocket gateway the API connects to. Skipped
  # if no license key is set, so `devenv up` still works for operators
  # who don't need the dashboard. Same docker-as-host-prereq pattern as
  # RustFS above. --network host lets it reach the devenv Postgres at
  # 127.0.0.1:5432 without per-container DNS plumbing.
  processes.dbos-conductor = {
    exec = ''
      if [ -z "''${DBOS_CONDUCTOR_LICENSE_KEY:-}" ]; then
        echo "dbos-conductor: DBOS_CONDUCTOR_LICENSE_KEY unset — skipping"
        echo "  (set it in .envrc.local to enable; see https://console.dbos.dev/settings/license-key)"
        exec sleep infinity
      fi
      docker rm -f pulse-conductor >/dev/null 2>&1 || true
      exec docker run --rm --name pulse-conductor \
        --network host \
        -e DBOS__CONDUCTOR_DB_URL=postgres://pulse:pulse@127.0.0.1:5432/pulse_conductor?sslmode=disable \
        -e DBOS_CONDUCTOR_LICENSE_KEY="$DBOS_CONDUCTOR_LICENSE_KEY" \
        dbosdev/conductor:latest
    '';
    process-compose.depends_on = {
      postgres.condition = "process_healthy";
    };
  };

  # DBOS Console — the web UI on http://localhost. Talks to the
  # conductor over the local websocket gateway.
  processes.dbos-console = {
    exec = ''
      if [ -z "''${DBOS_CONDUCTOR_LICENSE_KEY:-}" ]; then
        echo "dbos-console: DBOS_CONDUCTOR_LICENSE_KEY unset — skipping"
        exec sleep infinity
      fi
      docker rm -f pulse-dbos-console >/dev/null 2>&1 || true
      # OAuth env vars are only used by the React app at runtime, but the
      # nginx template inside dbosdev/console has literal OAUTH_*_PLACEHOLDER
      # tokens in proxy_pass directives that are only substituted when
      # DBOS_OAUTH_TOKEN_URL is set. Without that, nginx fails to boot
      # ("invalid URL prefix"). Pass dummy http:// URLs so the substitution
      # runs; the proxy targets are unreachable but harmless since dev
      # doesn't hit the OAuth endpoints.
      exec docker run --rm --name pulse-dbos-console \
        --network host \
        -e DBOS_CONDUCTOR_URL=127.0.0.1:8090 \
        -e DBOS_CONSOLE_PORT=80 \
        -e DBOS_OAUTH_TOKEN_URL=http://127.0.0.1/ \
        -e DBOS_OAUTH_USERINFO_URL=http://127.0.0.1/ \
        dbosdev/console:latest
    '';
    process-compose.depends_on = {
      dbos-conductor.condition = "process_started";
    };
  };

  enterShell = ''
    echo "Pulse dev shell"
    echo "Go $(go version | cut -d' ' -f3)"
    echo "  devenv up         # postgres + rustfs + API (with hot reload)"
    echo "  seed              # populate demo workspace (admin, users, tags, posts)"
    echo "  reset-db          # drop schema, re-migrate, re-seed"
    echo "  devenv test       # go tests (requires a Docker daemon)"
    echo "  mobile-init       # one-time flutter create + codegen"
    echo "  mobile-codegen    # rerun ferry / build_runner codegen"
    echo "  mobile            # flutter run"
    echo "  mobile-devtools-build     # rebuild Pulse DevTools extension assets"
    echo "  mobile-devtools-validate  # analyze and validate Pulse DevTools extension"
    echo "  dbshell           # psql"
    echo "  migrate ...       # goose passthrough (up, down, create NAME sql)"
    echo "                    # DBOS Console + Conductor start with devenv up if"
    echo "                    # DBOS_CONDUCTOR_LICENSE_KEY is set in .envrc.local"
  '';

  enterTest = ''
    go test ./services/api/...
  '';

  git-hooks.hooks = {
    gofmt.enable = true;
    govet.enable = true;
    golangci-lint.enable = true;
    nixfmt.enable = true;
  };

  # Expose process-compose's built-in control tools (pc_process_list,
  # pc_process_start, pc_process_stop, pc_process_logs) over SSE while
  # `devenv up` is running. Paired with the .mcp.json "process-compose" entry.
  process.managers.process-compose.settings.mcp_server = {
    host = "127.0.0.1";
    port = 3010;
    expose_control_tools = true;
  };
}
