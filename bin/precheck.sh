#!/usr/bin/env sh
trap 'exit 0' PIPE
while IFS=, read -r pane host conf; do
  [ -z "$pane" ] && continue
  if nginx -t -c "$conf" >/dev/null 2>&1; then
    printf 'pane=%s host=%s reload=ok\n' "$pane" "$host"
  else
    printf 'pane=%s host=%s reload=fail\n' "$pane" "$host"
  fi
done