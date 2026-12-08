#!/usr/bin/env bash
# Run the three clients against the configured database without loading fixtures.
set -euo pipefail
cd "$(dirname "$0")/.."

export SERVER_HOST=127.0.0.1 SERVICE_C_DEMO_AUTH=false WORKLOOM_TEST_FIXTURES=0
export SERVER_PORT="${SERVER_PORT:-9287}"
export WEB_PORT="${WEB_PORT:-3500}" WEBB_PORT="${WEBB_PORT:-3501}" WEBC_PORT="${WEBC_PORT:-3502}"

pnpm db:migrate
exec pnpm exec concurrently --kill-others --names server,pc,mobile,service \
  "pnpm -C apps/server start" \
  "pnpm -C apps/web exec vite --host 127.0.0.1 --strictPort" \
  "pnpm -C apps/webb exec vite --host 127.0.0.1 --strictPort" \
  "pnpm -C apps/webc exec vite --host 127.0.0.1 --strictPort"
