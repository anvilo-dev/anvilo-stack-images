#!/usr/bin/env bash
# A call to the portal with this job's own GitHub identity token: portal.sh METHOD PATH [curl arguments]. The token is on no command line.
set -euo pipefail
token="$(curl -fsS --retry 3 -H @<(printf 'Authorization: Bearer %s' "$ACTIONS_ID_TOKEN_REQUEST_TOKEN") \
  "$ACTIONS_ID_TOKEN_REQUEST_URL&audience=$(jq -rn --arg at "$PORTAL" '$at | @uri')" | jq -r .value)"
echo "::add-mask::$token" >&2
method="$1" path="$2"; shift 2
curl -fsS --retry 3 --retry-all-errors -X "$method" -H @<(printf 'Authorization: Bearer %s' "$token") "$@" "$PORTAL$path"
