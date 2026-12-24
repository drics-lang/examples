#!/bin/sh
# Runs `drics fmt --check` and `drics test` on every project. DRICS names the binary.
set -eu
DRICS=${DRICS:-drics}
cd "$(dirname "$0")/.."
"$DRICS" fmt --check templates apps
fail=0
for toml in $(find templates apps -name drics.toml | sort); do
    dir=$(dirname "$toml")
    for f in "$dir"/*.drc; do
        echo "== $f"
        "$DRICS" test "$f" || fail=1
    done
done
exit $fail
