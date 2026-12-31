#!/usr/bin/env bash
# The image is used as a run uses it: with no right it can gain, no network, and as an ordinary user, both the usual one and one it has never heard of.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
for user in 1000 54321; do
  echo "== as $user"
  docker run --rm --network none --user "$user:$user" --cap-drop ALL --security-opt no-new-privileges -v "$here/use.sh:/use.sh:ro" "$1" bash /use.sh
done
