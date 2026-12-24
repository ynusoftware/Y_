#!/bin/sh
set -eu

source_file="$(mktemp --suffix=.yf ./interpolation.XXXXXX)"
executable="$(mktemp ./interpolation-bin.XXXXXX)"
output="$(mktemp)"
errors="$(mktemp)"
trap 'rm -f "$source_file" "$executable" "$output" "$errors"' EXIT

cat > "$source_file" <<'EOF'
!#hdinc <ytdio.yhl>;
dodef main() {
    stash x = 2;
    stash y = 3;
    stash text_x = "2";
    stash text_y = "3";
    writescrn >^ "Result: _:x*y:_";
    writescrn >^ "Input-style result: _:text_x*text_y:_";
    writescrn >^ "x is _:x:_ and y is _:y:_";
    writescrn >^ "Nested call: _:tostring(x + y):_";
};
EOF

./gyy -Icld "$source_file" -o "$executable"
"$executable" >"$output" 2>"$errors"
expected="$(printf 'Result: 6\nInput-style result: 6\nx is 2 and y is 3\nNested call: 5')"
if [ "$(cat "$output")" != "$expected" ]; then
    cat "$output"
    cat "$errors" >&2
    echo "FAIL: string interpolation produced unexpected output" >&2
    exit 1
fi

echo "PASS: string interpolation supports variables, arithmetic, and function calls"
