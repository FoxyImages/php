#!/usr/bin/env bash
set -euo pipefail

# CLI commands and applications without a schedule run directly.
if [[ "${1:-}" != frankenphp || "${2:-}" != run || -z "${APP_CRONTAB:-}" ]]; then
    exec "$@"
fi

# Fail before starting the HTTP server if the configured schedule is invalid.
supercronic -test "$APP_CRONTAB"
"$@" &
web_pid=$!
supercronic "$APP_CRONTAB" &
cron_pid=$!

shutdown() {
    trap '' TERM INT
    kill -TERM "$web_pid" "$cron_pid" 2>/dev/null || true
    wait "$web_pid" 2>/dev/null || true
    wait "$cron_pid" 2>/dev/null || true
}
trap 'shutdown; exit 0' TERM INT

# A dead scheduler must not leave the container apparently healthy.
status=0
wait -n "$web_pid" "$cron_pid" || status=$?
shutdown
if [[ "$status" == 0 ]]; then
    status=1
fi
exit "$status"
