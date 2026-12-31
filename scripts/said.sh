#!/usr/bin/env bash
# Runs a command, and keeps the end of what it printed where the last job finds it: said.sh STEP COMMAND...
set -uo pipefail
step="$1"; shift
mkdir -p said
"$@" 2>&1 | tee whole.log
code="${PIPESTATUS[0]}"
[ "$code" -eq 0 ] || { grep -vE '^(#[0-9]+ (sha256|extracting|DONE|CACHED)|[[:space:]]*$)' whole.log | cut -c1-300 | tail -n 12 >"said/$step"; }
exit "$code"
