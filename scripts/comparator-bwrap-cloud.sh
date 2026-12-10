#!/usr/bin/env bash
# The Cloud host can lack /run/user. Mask all of /run before Lake masks /run/user.
# Keep every subsequent mount, namespace and environment argument from Lake.
set -euo pipefail

if [[ ${1-} != --ro-bind || ${2-} != / || ${3-} != / ]]; then
  printf '%s\n' 'Unexpected Linux Comparator sandbox argument prefix.' >&2
  exit 125
fi
shift 3
exec /usr/bin/bwrap --ro-bind / / --tmpfs /run "$@"
