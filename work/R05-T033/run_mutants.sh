#!/usr/bin/env bash
set -o errexit
set -o nounset

repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
exercise_dir="$repo_root/exercises/practice/yacht"
mutants_dir="$repo_root/work/R05-T033/mutants"

total=0
killed=0
survived=0

for mutant in "$mutants_dir"/*.sh; do
    name=$(basename "$mutant")
    total=$((total + 1))

    tmp_dir=$(mktemp -d)
    cp "$mutant" "$tmp_dir/yacht.sh"
    cp "$exercise_dir/yacht.bats" "$tmp_dir/yacht.bats"
    cp "$exercise_dir"/bats-*.bash "$tmp_dir/"

    if output=$(cd "$tmp_dir" && BATS_RUN_SKIPPED=true bats yacht.bats 2>&1); then
        echo "SURVIVED: $name"
        survived=$((survived + 1))
    else
        failed_tests=$(printf '%s\n' "$output" | grep '^not ok ' | tr '\n' ';' | sed 's/;*$//')
        echo "KILLED:   $name ($failed_tests)"
        killed=$((killed + 1))
    fi

    rm -rf "$tmp_dir"
done

echo "---"
echo "Summary: total=$total killed=$killed survived=$survived"
