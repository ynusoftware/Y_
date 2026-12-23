#!/bin/sh
set -eu
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT INT TERM
cat > "$tmp/oxy_stat.yf" <<'Y_SOURCE'
!#entryuse <oxy.yhl>;
dodef main() {
    stash ticks = 0;
    again:- {
        ticks = ticks + 1;
    };
    when ticks < 3 {
        oxy again;
    }; else {
        stat 19;
    };
    stat ticks;
};
Y_SOURCE
./gyy --check "$tmp/oxy_stat.yf"
./gyy "$tmp/oxy_stat.yf" -o "$tmp/oxy_stat"
set +e
"$tmp/oxy_stat"
status=$?
set -e
test "$status" -eq 3
cat > "$tmp/legacy.yf" <<'Y_SOURCE'
define legacy()
    stat 0
done
Y_SOURCE
if ./gyy --check "$tmp/legacy.yf" >/dev/null 2>&1; then
    echo "FAIL: legacy done syntax was accepted" >&2
    exit 1
fi
cat > "$tmp/top_level.yf" <<'Y_SOURCE'
stash not_allowed = 1;
dodef main() {
    stat 0;
};
Y_SOURCE
if ./gyy --check "$tmp/top_level.yf" >/dev/null 2>&1; then
    echo "FAIL: top-level executable statement was accepted" >&2
    exit 1
fi
cat > "$tmp/missing_semicolon.yf" <<'Y_SOURCE'
dodef main() {
    stat 0
    writescrn >^ "this must be separated";
}
Y_SOURCE
if ./gyy --check "$tmp/missing_semicolon.yf" >/dev/null 2>&1; then
    echo "FAIL: missing semicolon was accepted" >&2
    exit 1
fi
echo "PASS: oxy labels/jumps, stat exit status, strict blocks, and semicolon enforcement"
