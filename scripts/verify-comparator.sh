#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
case "${1:-}" in
  "") extra=() ;;
  --independent) extra=(--paranoid) ;;
  *) echo "Usage: $0 [--independent]" >&2; exit 2 ;;
esac
[[ $# -le 1 ]] || exit 2
mkdir -p .lake/release-verification
logs=$(mktemp -d .lake/release-verification/run.XXXXXX)
trap 'status=$?; printf "overall\t%s\n" "$status" >> "$logs/status.tsv"' EXIT
run() {
  local name=$1 status=0
  shift
  printf '%q ' "$@" > "$logs/$name.command"
  printf '\n' >> "$logs/$name.command"
  "$@" > "$logs/$name.log" 2>&1 || status=$?
  printf '%s\t%s\n' "$name" "$status" | tee -a "$logs/status.tsv"
  tail -n 10 "$logs/$name.log"
  return "$status"
}
echo "Verification evidence: $logs"
check_environment() {
  [[ $(uname -s) == Linux ]] || { echo 'Linux is required.' >&2; return 2; }
  python3 -c 'import sys; print(sys.version); sys.exit(0 if sys.version_info >= (3,11) else 2)'
}
check_toolchain() {
  cat lean-toolchain
  lean --version
  [[ $(cat lean-toolchain) == leanprover/lean4:v4.35.0 ]] || return 2
  [[ $(lean --version) == *"commit eb6cafb7290e8bd5f2937522d8d804f58f02bafc,"* ]] || return 2
}
# Limit the entire process tree, including builds started inside Bubblewrap.
if [[ -z ${DYSON_VERIFY_AFFINITY:-} ]]; then
  cpus=$(python3 -c 'import os; print(",".join(map(str, sorted(os.sched_getaffinity(0))[:2])))')
  exec env DYSON_VERIFY_AFFINITY=1 taskset --cpu-list "$cpus" bash "$0" "$@"
fi
run environment check_environment
run source-snapshot python3 verification/check.py --lightweight
run source-record cp verification/source.json "$logs/source.json"
run toolchain check_toolchain
sandbox=${COMPARATOR_BWRAP:-$(command -v bwrap)}
run sandbox-availability test -x "$sandbox"
if [[ -z ${COMPARATOR_BWRAP:-} ]]; then
  run sandbox "$sandbox" --unshare-all --ro-bind / / --dev /dev --proc /proc -- /bin/true
fi
run comparator timeout "${COMPARATOR_TIMEOUT:-90m}" lake comparator --config comparators/comparator.json "${extra[@]}"
run production-build lake build
run statement-and-axiom-check lake env lean --trust=0 verification/Check.lean
run axiom-policy python3 verification/check.py --axiom-log "$logs/statement-and-axiom-check.log"
