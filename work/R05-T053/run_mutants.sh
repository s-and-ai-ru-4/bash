#!/usr/bin/env bash
set -euo pipefail

export PATH="/opt/homebrew/bin:$PATH"

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
EX_DIR="$REPO_ROOT/exercises/practice/ocr-numbers"
ORIG="$EX_DIR/.meta/example.sh"
BATS_FILE="$EX_DIR/ocr_numbers.bats"

TMPDIR="$(mktemp -d)"
trap 'rm -rf "$TMPDIR"' EXIT

cp "$BATS_FILE" "$TMPDIR/ocr_numbers.bats"
cp "$EX_DIR/bats-extra.bash" "$TMPDIR/bats-extra.bash"

run_mutant() {
    local name="$1"
    local sed_expr="$2"
    sed -E "$sed_expr" "$ORIG" > "$TMPDIR/ocr_numbers.sh"
    if (cd "$TMPDIR" && BATS_RUN_SKIPPED=true bats ocr_numbers.bats > /dev/null 2>&1); then
        echo "SURVIVED: $name"
    else
        echo "KILLED:   $name"
    fi
}

run_mutant "m1_lines_mod_eq_3 (row check %4!=0 -> %4==3)" 's/% 4 != 0/% 4 == 3/'
run_mutant "m2_lines_eq_3 (row check %4!=0 -> ==3)" 's/\$\{#lines\[@\]\} % 4 != 0/${#lines[@]} == 3/'
run_mutant "m3_cols_mod_eq_1 (col check %3!=0 -> %3==1)" 's/% 3 != 0/% 3 == 1/'
run_mutant "m4_cols_eq_4 (col check %3!=0 -> ==4)" 's/\$\{#lines\[0\]\} % 3 != 0/${#lines[0]} == 4/'
run_mutant "m5_drop_stderr_lines (drop >&2 on row error)" 's/is not a multiple of four" >&2/is not a multiple of four"/'
run_mutant "m6_exit_2_cols (exit 1 -> exit 2)" 's/exit 1/exit 2/'
